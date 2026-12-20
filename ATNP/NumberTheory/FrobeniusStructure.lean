module

public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.RingTheory.Frobenius
public import Mathlib.NumberTheory.PrimesCongruentOne
public import Mathlib.Dynamics.PeriodicPts.Defs

@[expose] public section

/-!
# Frobenius structure (Month 09 · Week 01)

Number-theory layer. Imports Mathlib only; no `ζ`, no L-series, no `ATNP.NumberTheory.PrimeExcess`,
no external code. Mathlib already proves that the Frobenius of a finite extension of finite fields
has order equal to the degree (`FiniteField.orderOf_frobeniusAlgEquivOfAlgebraic`) and supplies
arithmetic Frobenius elements (`arithFrobAt`, `isConj_arithFrobAt`); those are only used here.

What this module proves, organised by the information the Frobenius carries:

* **Finite fields (permutation, orbits).** With `Nat.card K = p ^ n`, the `d`-th Frobenius power
  fixes `x` iff the `gcd d n`-th one does (`pow_pow_eq_self_iff_gcd`); it has at most
  `p ^ gcd d n` fixed points (`card_fixed_pow_pow_le`); every orbit length divides `n`
  (`minimalPeriod_pow_dvd`); for `n ≥ 2` the Frobenius is not the identity
  (`exists_pow_ne_self`). Instance: `GF(4)` has an orbit of length `2`
  (`galoisField_two_two_minimalPeriod`).
* **`ℤ/p^r`, `r ≥ 2` (no finite-field transfer).** `x ↦ x ^ p` is not injective
  (`zmod_pow_not_injective`) and is not a ring endomorphism (`zmod_not_ringHom_pow`). Its iterates
  stabilise after `r - 1` steps (`zmod_pow_iterate_succ`): `x ↦ x ^ p ^ (r-1)` is a retraction
  onto the Frobenius-fixed points (`zmod_teichmuller_fixed`), so information is lost rather than
  accumulated. Fixed non-units are `0` (`zmod_eq_zero_of_pow_eq_self`); fixed units are roots of
  unity of order dividing `p - 1` (`zmod_pow_pred_eq_one`). Instances: `ℤ/9`, `ℤ/27`.
* **Number rings (identity).** The identity is an arithmetic Frobenius at a prime `Q` with finite
  residue field iff the residue degree is `1` (`isArithFrobAt_id_iff`). The Frobenius class over a
  prime of the base is well defined (`frobClass_eq`, a restatement of Mathlib).
* **Auxiliary primes.** `AuxPrimeCond N B p`: `p` prime, `B < p`, `p ≡ 1 [MOD N]`. Any number of
  distinct such primes exist (`exists_auxPrimes`, via Mathlib's cyclotomic proof, no L-series);
  they are coprime to `N` and do not divide any nonzero `D ≤ B`. Primes in other residue classes
  need Dirichlet's theorem, which is not used in this layer.

Fermat's little theorem (`x ^ p = x` on `ℤ/p`) is the identity case and is not an amplification.
None of these statements says anything about tensors.
-/

namespace ATNP

open Function Polynomial

section FiniteField

theorem isPeriodicPt_pow_iff {M : Type*} [Monoid M] (p d : ℕ) (x : M) :
    IsPeriodicPt (fun y : M => y ^ p) d x ↔ x ^ p ^ d = x := by
  simp [IsPeriodicPt, IsFixedPt, pow_iterate]

/-- In a finite domain, `x ↦ x ^ m` (`m > 1`) has at most `m` fixed points. -/
theorem card_fixed_pow_le {K : Type*} [CommRing K] [IsDomain K] [Finite K] {m : ℕ} (hm : 1 < m) :
    Nat.card {x : K // x ^ m = x} ≤ m := by
  classical
  have := Fintype.ofFinite K
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  refine (card_le_degree_of_subset_roots ?_).trans (natDegree_X_pow_sub_X (R := K) hm).le
  intro x hx
  rw [mem_roots (X_pow_sub_X_ne_zero hm)]
  simp only [Finset.mem_val, Finset.mem_filter, Finset.mem_univ, true_and] at hx
  simp [IsRoot, hx]

variable {K : Type*} [Field K] [Finite K]

theorem pow_card_eq_self_of_card {p n : ℕ} (hK : Nat.card K = p ^ n) (x : K) : x ^ p ^ n = x := by
  have := Fintype.ofFinite K
  rw [← hK, Nat.card_eq_fintype_card, FiniteField.pow_card]

/-- The `d`-th Frobenius power fixes `x` iff the `gcd d n`-th one does. -/
theorem pow_pow_eq_self_iff_gcd {p n : ℕ} (hK : Nat.card K = p ^ n) (d : ℕ) (x : K) :
    x ^ p ^ d = x ↔ x ^ p ^ Nat.gcd d n = x := by
  rw [← isPeriodicPt_pow_iff, ← isPeriodicPt_pow_iff]
  constructor
  · intro h
    exact h.gcd ((isPeriodicPt_pow_iff p n x).2 (pow_card_eq_self_of_card hK x))
  · intro h
    obtain ⟨k, hk⟩ := Nat.gcd_dvd_left d n
    rw [hk]
    exact h.mul_const k

/-- Every Frobenius orbit has length dividing `n`. -/
theorem minimalPeriod_pow_dvd {p n : ℕ} (hK : Nat.card K = p ^ n) (x : K) :
    minimalPeriod (fun y : K => y ^ p) x ∣ n :=
  ((isPeriodicPt_pow_iff p n x).2 (pow_card_eq_self_of_card hK x)).minimalPeriod_dvd

/-- The `d`-th Frobenius power has at most `p ^ gcd d n` fixed points. -/
theorem card_fixed_pow_pow_le {p n : ℕ} (hp : p.Prime) (hn : n ≠ 0) (hK : Nat.card K = p ^ n)
    (d : ℕ) : Nat.card {x : K // x ^ p ^ d = x} ≤ p ^ Nat.gcd d n := by
  have hpos : 0 < Nat.gcd d n := Nat.gcd_pos_of_pos_right _ (Nat.pos_of_ne_zero hn)
  calc Nat.card {x : K // x ^ p ^ d = x} = Nat.card {x : K // x ^ p ^ Nat.gcd d n = x} :=
        Nat.card_congr (Equiv.subtypeEquivRight fun x => pow_pow_eq_self_iff_gcd hK d x)
    _ ≤ p ^ Nat.gcd d n := card_fixed_pow_le (Nat.one_lt_pow hpos.ne' hp.one_lt)

/-- For `n ≥ 2` the Frobenius `x ↦ x ^ p` is not the identity. -/
theorem exists_pow_ne_self {p n : ℕ} (hp : p.Prime) (hn : 2 ≤ n) (hK : Nat.card K = p ^ n) :
    ∃ x : K, x ^ p ≠ x := by
  by_contra h
  simp only [not_exists, not_not] at h
  have hle := card_fixed_pow_le (K := K) hp.one_lt
  rw [Nat.card_congr (Equiv.subtypeUnivEquiv h), hK] at hle
  have : p ^ 1 < p ^ n := Nat.pow_lt_pow_right hp.one_lt (by omega)
  rw [pow_one] at this
  omega

theorem galoisField_two_two_exists_pow_ne_self : ∃ x : GaloisField 2 2, x ^ 2 ≠ x :=
  exists_pow_ne_self Nat.prime_two le_rfl (GaloisField.card 2 2 two_ne_zero)

/-- `GF(4)` has a Frobenius orbit of length `2`. -/
theorem galoisField_two_two_minimalPeriod :
    ∃ x : GaloisField 2 2, minimalPeriod (fun y : GaloisField 2 2 => y ^ 2) x = 2 := by
  obtain ⟨x, hx⟩ := galoisField_two_two_exists_pow_ne_self
  refine ⟨x, ?_⟩
  have hK := GaloisField.card 2 2 two_ne_zero
  have hper := (isPeriodicPt_pow_iff 2 2 x).2 (pow_card_eq_self_of_card hK x)
  have hdvd := minimalPeriod_pow_dvd hK x
  have hpos := hper.minimalPeriod_pos (by norm_num)
  have hne : minimalPeriod (fun y : GaloisField 2 2 => y ^ 2) x ≠ 1 := by
    rw [Ne, minimalPeriod_eq_one_iff_isFixedPt]
    exact hx
  have hle := Nat.le_of_dvd (by norm_num) hdvd
  omega

end FiniteField

section PrimePower

variable {p : ℕ} [hp : Fact p.Prime]

theorem zmod_natCast_pow_pred_ne_zero {r : ℕ} (hr : 1 ≤ r) :
    ((p ^ (r - 1) : ℕ) : ZMod (p ^ r)) ≠ 0 := by
  rw [Ne, ZMod.natCast_eq_zero_iff]
  intro h
  have h1 := Nat.le_of_dvd (pow_pos hp.out.pos _) h
  have h2 : p ^ (r - 1) < p ^ r := Nat.pow_lt_pow_right hp.out.one_lt (by omega)
  omega

omit hp in
theorem zmod_pow_eq_zero_of_dvd {r k : ℕ} (hk : r ≤ k) (x : ZMod (p ^ r))
    (hx : (p : ZMod (p ^ r)) ∣ x) : x ^ k = 0 := by
  obtain ⟨y, rfl⟩ := hx
  have : (p : ZMod (p ^ r)) ^ k = 0 := by
    rw [← Nat.cast_pow, ZMod.natCast_eq_zero_iff]
    exact Nat.pow_dvd_pow p hk
  rw [mul_pow, this, zero_mul]

theorem zmod_dvd_of_not_isUnit {r : ℕ} (hr : r ≠ 0) (x : ZMod (p ^ r)) (hx : ¬IsUnit x) :
    (p : ZMod (p ^ r)) ∣ x := by
  have : NeZero (p ^ r) := ⟨pow_ne_zero _ hp.out.ne_zero⟩
  rw [← ZMod.natCast_zmod_val x] at hx ⊢
  rw [ZMod.isUnit_iff_coprime, Nat.coprime_pow_right_iff (Nat.pos_of_ne_zero hr),
    Nat.coprime_comm, hp.out.coprime_iff_not_dvd, not_not] at hx
  obtain ⟨c, hc⟩ := hx
  exact ⟨c, by rw [hc, Nat.cast_mul]⟩

theorem le_prime_pow_pred (r : ℕ) (hr : r ≠ 0) : r ≤ p ^ (r - 1) := by
  have h2 : r - 1 < 2 ^ (r - 1) := Nat.lt_two_pow_self
  have h3 : 2 ^ (r - 1) ≤ p ^ (r - 1) := Nat.pow_le_pow_left hp.out.two_le _
  have h4 : 1 ≤ r := Nat.one_le_iff_ne_zero.2 hr
  omega

/-- On `ℤ/p^r` (`r ≥ 2`) the map `x ↦ x ^ p` is not injective: `p^(r-1)` and `0` collide. -/
theorem zmod_pow_not_injective {r : ℕ} (hr : 2 ≤ r) :
    ¬Injective (fun x : ZMod (p ^ r) => x ^ p) := by
  intro h
  apply zmod_natCast_pow_pred_ne_zero (p := p) (by omega : 1 ≤ r)
  apply h
  change ((p ^ (r - 1) : ℕ) : ZMod (p ^ r)) ^ p = 0 ^ p
  have hle : r ≤ (r - 1) * p := by
    obtain ⟨s, rfl⟩ : ∃ s, r = s + 2 := ⟨r - 2, by omega⟩
    have e : s + 2 - 1 = s + 1 := by omega
    rw [e]
    nlinarith [hp.out.two_le]
  rw [zero_pow hp.out.ne_zero, ← Nat.cast_pow, ← pow_mul, ZMod.natCast_eq_zero_iff]
  exact Nat.pow_dvd_pow p hle

/-- On `ℤ/p^r` (`r ≥ 2`) the map `x ↦ x ^ p` is not a ring endomorphism (the only one is `id`). -/
theorem zmod_not_ringHom_pow {r : ℕ} (hr : 2 ≤ r) :
    ¬∃ f : ZMod (p ^ r) →+* ZMod (p ^ r), ∀ x, f x = x ^ p := by
  rintro ⟨f, hf⟩
  apply zmod_pow_not_injective (p := p) hr
  have : (fun x : ZMod (p ^ r) => x ^ p) = id := by
    funext x
    rw [← hf, RingHom.ext_zmod f (RingHom.id _)]
    rfl
  rw [this]
  exact injective_id

/-- Frobenius iterates on `ℤ/p^r` stabilise: `x ^ p ^ r = x ^ p ^ (r-1)`. -/
theorem zmod_pow_pow_eq {r : ℕ} (hr : r ≠ 0) (x : ZMod (p ^ r)) :
    x ^ p ^ r = x ^ p ^ (r - 1) := by
  by_cases hu : IsUnit x
  · obtain ⟨u, rfl⟩ := hu
    have ht := ZMod.pow_totient u
    rw [Nat.totient_prime_pow hp.out (Nat.pos_of_ne_zero hr)] at ht
    have hsplit : p ^ r = p ^ (r - 1) + p ^ (r - 1) * (p - 1) := by
      obtain ⟨s, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
      obtain ⟨q, hq⟩ : ∃ q, p = q + 1 := ⟨p - 1, by have := hp.out.one_lt; omega⟩
      rw [Nat.add_sub_cancel, hq, Nat.add_sub_cancel]
      ring
    calc (u : ZMod (p ^ r)) ^ p ^ r
        = (u : ZMod (p ^ r)) ^ (p ^ (r - 1) + p ^ (r - 1) * (p - 1)) := by rw [← hsplit]
      _ = (u : ZMod (p ^ r)) ^ p ^ (r - 1) := by
        rw [pow_add, ← Units.val_pow_eq_pow_val u (p ^ (r - 1) * (p - 1)), ht, Units.val_one,
          mul_one]
  · have hd := zmod_dvd_of_not_isUnit hr x hu
    have h1 := le_prime_pow_pred (p := p) r hr
    have h4 : p ^ (r - 1) ≤ p ^ r := Nat.pow_le_pow_right hp.out.pos (by omega)
    rw [zmod_pow_eq_zero_of_dvd (by omega) x hd, zmod_pow_eq_zero_of_dvd h1 x hd]

theorem zmod_pow_iterate_succ {r : ℕ} (hr : r ≠ 0) :
    (fun x : ZMod (p ^ r) => x ^ p)^[r] = (fun x : ZMod (p ^ r) => x ^ p)^[r - 1] := by
  rw [pow_iterate, pow_iterate]
  funext x
  exact zmod_pow_pow_eq hr x

/-- `x ^ p ^ (r-1)` is fixed by the Frobenius (Teichmüller representative). -/
theorem zmod_teichmuller_fixed {r : ℕ} (hr : r ≠ 0) (x : ZMod (p ^ r)) :
    (x ^ p ^ (r - 1)) ^ p = x ^ p ^ (r - 1) := by
  rw [← pow_mul, ← pow_succ, Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.2 hr), zmod_pow_pow_eq hr]

omit hp in
/-- On Frobenius-fixed points, `x ↦ x ^ p ^ k` is the identity. -/
theorem zmod_teichmuller_of_fixed {r : ℕ} {x : ZMod (p ^ r)} (hx : x ^ p = x) (k : ℕ) :
    x ^ p ^ k = x := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ, pow_mul, ih, hx]

theorem zmod_eq_zero_of_pow_eq_self {r : ℕ} (hr : r ≠ 0) {x : ZMod (p ^ r)} (hx : x ^ p = x)
    (hu : ¬IsUnit x) : x = 0 := by
  rw [← zmod_teichmuller_of_fixed hx r]
  have : r < p ^ r := Nat.lt_pow_self hp.out.one_lt
  exact zmod_pow_eq_zero_of_dvd this.le x (zmod_dvd_of_not_isUnit hr x hu)

theorem zmod_pow_pred_eq_one {r : ℕ} {x : ZMod (p ^ r)} (hx : x ^ p = x) (hu : IsUnit x) :
    x ^ (p - 1) = 1 := by
  apply hu.mul_left_cancel
  rw [mul_one, ← pow_succ', Nat.sub_add_cancel hp.out.pos, hx]

theorem zmod9_fixed_pow_three :
    (Finset.univ.filter fun x : ZMod 9 => x ^ 3 = x) = {0, 1, 8} := by
  decide

theorem zmod9_image_pow_three : (Finset.univ.image fun x : ZMod 9 => x ^ 3) = {0, 1, 8} := by
  decide

theorem zmod27_card_image_pow_three : (Finset.univ.image fun x : ZMod 27 => x ^ 3).card = 7 := by
  decide

theorem zmod27_image_pow_nine : (Finset.univ.image fun x : ZMod 27 => x ^ 9) = {0, 1, 26} := by
  decide

theorem zmod27_fixed_pow_three :
    (Finset.univ.filter fun x : ZMod 27 => x ^ 3 = x) = {0, 1, 26} := by
  decide

end PrimePower

section Arithmetic

variable {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]

attribute [local instance] Ideal.Quotient.field in
/-- The identity is an arithmetic Frobenius at `Q` iff the residue degree at `Q` is `1`. -/
theorem isArithFrobAt_id_iff (Q : Ideal S) [Q.IsPrime] [Finite (S ⧸ Q)] :
    (AlgHom.id R S).IsArithFrobAt Q ↔ Nat.card (S ⧸ Q) = Nat.card (R ⧸ Q.under R) := by
  have : Q.IsMaximal := Ideal.Quotient.maximal_of_isField _ (Finite.isField_of_domain (S ⧸ Q))
  have hinj := Ideal.algebraMap_quotient_injective (R := R) (I := Q)
  have : Finite (R ⧸ Q.under R) := .of_injective _ hinj
  have hle : Nat.card (R ⧸ Q.under R) ≤ Nat.card (S ⧸ Q) := Nat.card_le_card_of_injective _ hinj
  have : Nontrivial (R ⧸ Q.under R) :=
    Ideal.Quotient.nontrivial_iff.2 (Ideal.IsPrime.ne_top inferInstance)
  have hq : 1 < Nat.card (R ⧸ Q.under R) := Finite.one_lt_card
  constructor
  · intro H
    have hall : ∀ y : S ⧸ Q, y ^ Nat.card (R ⧸ Q.under R) = y := by
      intro y
      obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective y
      rw [← map_pow, Ideal.Quotient.eq]
      have := Q.neg_mem (H x)
      simpa using this
    have hc := card_fixed_pow_le (K := S ⧸ Q) hq
    rw [Nat.card_congr (Equiv.subtypeUnivEquiv hall)] at hc
    omega
  · intro h x
    have := Fintype.ofFinite (S ⧸ Q)
    have hpow : (Ideal.Quotient.mk Q x) ^ Nat.card (R ⧸ Q.under R) = Ideal.Quotient.mk Q x := by
      rw [← h, Nat.card_eq_fintype_card, FiniteField.pow_card]
    rw [← map_pow, Ideal.Quotient.eq] at hpow
    have := Q.neg_mem hpow
    simpa using this

/-- The conjugacy class of the arithmetic Frobenius at `Q`. -/
noncomputable def frobClass (R : Type*) {S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (G : Type*) [Group G] [MulSemiringAction G S] [SMulCommClass G R S] [Finite G]
    [Algebra.IsInvariant R S G] (Q : Ideal S) [Q.IsPrime] [Finite (S ⧸ Q)] : ConjClasses G :=
  ConjClasses.mk (arithFrobAt R G Q)

/-- The Frobenius class depends only on the prime of `R` below `Q` (Mathlib's
`isConj_arithFrobAt`). -/
theorem frobClass_eq (G : Type*) [Group G] [MulSemiringAction G S] [SMulCommClass G R S]
    [Finite G] [Algebra.IsInvariant R S G] (Q Q' : Ideal S) [Q.IsPrime] [Finite (S ⧸ Q)]
    [Q'.IsPrime] [Finite (S ⧸ Q')] (h : Q.under R = Q'.under R) :
    frobClass R G Q = frobClass R G Q' :=
  ConjClasses.mk_eq_mk_iff_isConj.2 (isConj_arithFrobAt R G Q Q' h)

end Arithmetic

section AuxiliaryPrimes

/-- Selection conditions for an auxiliary prime: prime, larger than `B`, `≡ 1 [MOD N]`. -/
def AuxPrimeCond (N B p : ℕ) : Prop :=
  p.Prime ∧ B < p ∧ p ≡ 1 [MOD N]

theorem AuxPrimeCond.coprime {N B p : ℕ} (h : AuxPrimeCond N B p) : Nat.Coprime p N := by
  have := h.2.2.gcd_eq
  simpa [Nat.Coprime] using this

theorem AuxPrimeCond.not_dvd {N B p D : ℕ} (h : AuxPrimeCond N B p) (hD : D ≠ 0) (hDB : D ≤ B) :
    ¬p ∣ D := by
  intro hd
  have := Nat.le_of_dvd (Nat.pos_of_ne_zero hD) hd
  have := h.2.1
  omega

/-- For `N ≠ 0`, any number of distinct auxiliary primes exist. -/
theorem exists_auxPrimes {N : ℕ} (hN : N ≠ 0) (B k : ℕ) :
    ∃ s : Finset ℕ, s.card = k ∧ ∀ p ∈ s, AuxPrimeCond N B p := by
  induction k with
  | zero => exact ⟨∅, rfl, by simp⟩
  | succ k ih =>
    obtain ⟨s, hs, hsP⟩ := ih
    obtain ⟨p, hp, hlt, hmod⟩ := Nat.exists_prime_gt_modEq_one (B + s.sum id) hN
    have hns : p ∉ s := fun hm => by
      have : p ≤ s.sum id := Finset.single_le_sum (f := id) (fun _ _ => Nat.zero_le _) hm
      omega
    refine ⟨insert p s, by rw [Finset.card_insert_of_notMem hns, hs], ?_⟩
    intro q hq
    rcases Finset.mem_insert.1 hq with rfl | hq
    · exact ⟨hp, by omega, hmod⟩
    · exact hsP q hq

end AuxiliaryPrimes

end ATNP
