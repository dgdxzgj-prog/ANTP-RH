module

public import ATNP.NumberTheory.DworkDivisibility
public import ATNP.Tensor.KroneckerRank

@[expose] public section

/-!
# Local divisibility and tensor measurements (Month 09 · Week 04, main line A, Gate C)

Bridge module. Imports exactly `ATNP.NumberTheory.DworkDivisibility` (Week 02, unmodified) and
`ATNP.Tensor.KroneckerRank` (this week; tensor layer). No `ATNP.NumberTheory.PrimeExcess`, no `ζ`,
no L-series, no `ATNP.Weil`, no external code.

* **Precision.** `MinorDvd N r M` says that all `r × r` minors of the reduction of `M` mod `N`
  vanish (`minorDvd_natCast_iff`); for `N = p ^ k` this is the statement `w_p^{(r)}(M) ≥ k`.
* **Frobenius ⇒ minor divisibility (candidate 3).** If `p ^ j ∣ u - v` entrywise (`j ≥ 1`), the
  integer tensor with rows `u ^ p ^ r`, `v ^ p ^ r` has every `2 × 2` minor of its first flattening
  divisible by `p ^ (j + r)` (`minorDvd_iflat₁_frobTensor`). The input is the Week 02 congruence
  growth `pow_dvd_pow_pow_sub_pow_pow`; the step to minors is a row operation
  (`minorDvd_two_of_rows`).
* **Exactness.** For the family `u = (a, 1)`, `v = (b, 1)` with `p` odd, `p ∤ a` and
  `p ^ j ‖ a - b`, the weight is exactly `j + r`: the minors vanish mod `p ^ k` iff `k ≤ j + r`
  (`minorDvd_iflat₁_frobPair_iff`, `frobPair_precision_iff`). The input is the Week 02 lifting
  the exponent `not_pow_dvd_pow_pow_sub_pow_pow`. For `p = 2` exactness fails
  (`two_counterexample`, Week 02).
* **Blindness of the field ranks.** For the same family the first flattening rank is `2` over
  `ℚ` and `1` over `𝔽_p` for every `r` (`flatRank₁_castT_rat_frobPair`,
  `flatRank₁_castT_zmod_frobPair`): the rank drop exists already at `r = 0` and Frobenius
  iteration does not change any field rank. What grows with `r` is only the precision.
* **Tensor products.** The drop survives `⊗ S` iff `S` has positive `ℚ`-rank
  (`minorDvd_iflat₁_iTensorProd_frobPair`, with the rank-zero masking theorem of
  `KroneckerRank`).
* **Local to global (candidate 2).** For distinct primes `p ∈ s` with `p ^ k_p` dividing all
  `r × r` minors and one nonzero `r × r` minor `Δ`, `∏ p ^ k_p ≤ |Δ|`
  (`prod_pow_le_natAbs_of_minorDvd`); in particular the primes at which the rank drops have product
  at most `|Δ|` (`prod_le_natAbs_of_rank_drop`). This uses only coprimality, no independence.

No Strassen spectral point, no asymptotic statement, no entropy, no gain inequality of the
`ArithmeticGain` type. No claim about `ζ`, zeros, Weil positivity or RH.
-/

namespace ATNP

open Matrix

variable {m n ι : Type*}

/-! ## Minor divisibility at precision `N` -/

theorem minorDvd_natCast_iff (N r : ℕ) (M : Matrix m n ℤ) :
    MinorDvd (N : ℤ) r M ↔ ∀ (f : Fin r → m) (g : Fin r → n),
      ((M.map (Int.castRingHom (ZMod N))).submatrix f g).det = 0 := by
  refine forall_congr' fun f => forall_congr' fun g => ?_
  have hd : ((M.submatrix f g).map (Int.castRingHom (ZMod N))).det =
      Int.castRingHom (ZMod N) (M.submatrix f g).det := (RingHom.map_det _ _).symm
  rw [submatrix_map, hd, eq_intCast, ZMod.intCast_zmod_eq_zero_iff_dvd]

/-! ## Frobenius iteration and `2 × 2` minors -/

/-- Two rows congruent mod `d` entrywise: every `2 × 2` minor is divisible by `d`. -/
theorem minorDvd_two_of_rows {d : ℤ} {M : Matrix (Fin 2) n ℤ} (h : ∀ i, d ∣ M 0 i - M 1 i) :
    MinorDvd d 2 M := by
  have key : ∀ a b, d ∣ M 0 a * M 1 b - M 0 b * M 1 a := fun a b => by
    have e : M 0 a * M 1 b - M 0 b * M 1 a =
        M 0 b * (M 0 a - M 1 a) - M 0 a * (M 0 b - M 1 b) := by ring
    rw [e]
    exact dvd_sub (dvd_mul_of_dvd_right (h a) _) (dvd_mul_of_dvd_right (h b) _)
  intro f g
  rw [det_fin_two]
  simp only [submatrix_apply]
  generalize f 0 = x, f 1 = y, g 0 = a, g 1 = b
  fin_cases x <;> fin_cases y
  · simp [mul_comm]
  · exact key a b
  · have := key b a
    simp only [Fin.mk_one, Fin.zero_eta, Fin.isValue]
    convert this using 1
    ring
  · simp [mul_comm]

/-- Rows `u ^ p ^ r` and `v ^ p ^ r` (entrywise) as a `2 × ι × 1` integer tensor. -/
def frobTensor (p r : ℕ) (u v : ι → ℤ) : Tensor3 ℤ (Fin 2) ι Unit :=
  fun x i _ => ![u i, v i] x ^ p ^ r

/-- **Frobenius ⇒ minor divisibility.** -/
theorem minorDvd_iflat₁_frobTensor {p j : ℕ} (hj : 1 ≤ j) {u v : ι → ℤ}
    (h : ∀ i, (p : ℤ) ^ j ∣ u i - v i) (r : ℕ) :
    MinorDvd ((p : ℤ) ^ (j + r)) 2 (iflat₁ (frobTensor p r u v)) :=
  minorDvd_two_of_rows fun q => by
    simpa [iflat₁, frobTensor] using pow_dvd_pow_pow_sub_pow_pow hj (h q.1) r

/-- The family `u = (a, 1)`, `v = (b, 1)`. -/
def frobPair (p r : ℕ) (a b : ℤ) : Tensor3 ℤ (Fin 2) (Fin 2) Unit :=
  frobTensor p r ![a, 1] ![b, 1]

theorem det_frobPair_minor (p r : ℕ) (a b : ℤ) :
    ((iflat₁ (frobPair p r a b)).submatrix ![0, 1] ![(0, ()), (1, ())]).det =
      a ^ p ^ r - b ^ p ^ r := by
  rw [det_fin_two]
  simp [iflat₁, frobPair, frobTensor]

section Exact

variable {p j : ℕ} (hp : p.Prime) (hodd : Odd p) (hj : 1 ≤ j) {a b : ℤ}
  (h : (p : ℤ) ^ j ∣ a - b) (h' : ¬ (p : ℤ) ^ (j + 1) ∣ a - b) (ha : ¬ (p : ℤ) ∣ a)
include hp hodd hj h h' ha

theorem not_minorDvd_iflat₁_frobPair (r : ℕ) :
    ¬ MinorDvd ((p : ℤ) ^ (j + r + 1)) 2 (iflat₁ (frobPair p r a b)) := fun hM => by
  have := hM ![0, 1] ![(0, ()), (1, ())]
  rw [det_frobPair_minor] at this
  exact not_pow_dvd_pow_pow_sub_pow_pow hp hodd hj h h' ha r this

omit hp hodd hj h' ha in
theorem frobPair_rows : ∀ i, (p : ℤ) ^ j ∣ ![a, 1] i - ![b, 1] i := by
  intro i
  fin_cases i <;> simp [h]

/-- **Exact weight.** The `2 × 2` minors are divisible by `p ^ k` iff `k ≤ j + r`. -/
theorem minorDvd_iflat₁_frobPair_iff (r k : ℕ) :
    MinorDvd ((p : ℤ) ^ k) 2 (iflat₁ (frobPair p r a b)) ↔ k ≤ j + r := by
  constructor
  · intro hk
    by_contra hlt
    push Not at hlt
    exact not_minorDvd_iflat₁_frobPair hp hodd hj h h' ha r (hk.dvd (pow_dvd_pow _ hlt))
  · intro hk
    exact (minorDvd_iflat₁_frobTensor hj (frobPair_rows h) r).dvd (pow_dvd_pow _ hk)

/-- **Precision form.** The `2 × 2` minors of the first flattening vanish mod `p ^ k` iff
`k ≤ j + r`. -/
theorem frobPair_precision_iff (r k : ℕ) :
    (∀ (f : Fin 2 → Fin 2) (g : Fin 2 → Fin 2 × Unit),
      (((iflat₁ (frobPair p r a b)).map (Int.castRingHom (ZMod (p ^ k)))).submatrix f g).det =
        0) ↔ k ≤ j + r := by
  rw [← minorDvd_natCast_iff, Nat.cast_pow]
  exact minorDvd_iflat₁_frobPair_iff hp hodd hj h h' ha r k

/-- **Blindness over `ℚ`.** The first flattening rank is `2` for every `r`. -/
theorem flatRank₁_castT_rat_frobPair (r : ℕ) : flatRank₁ (castT ℚ (frobPair p r a b)) = 2 := by
  rw [flatRank₁_castT]
  refine le_antisymm ?_ (not_lt.mp fun hlt => ?_)
  · simpa using rank_le_card_height ((iflat₁ (frobPair p r a b)).map (Int.castRingHom ℚ))
  · exact not_minorDvd_iflat₁_frobPair hp hodd hj h h' ha r fun f g => by
      have := ((rank_map_rat_lt_iff _ 2).mp hlt) f g
      rw [zero_dvd_iff] at this
      rw [this]
      exact dvd_zero _

omit hodd h' ha in
/-- **Blindness over `𝔽_p`.** The first flattening rank is `1` for every `r`. -/
theorem flatRank₁_castT_zmod_frobPair [Fact p.Prime] (r : ℕ) :
    flatRank₁ (castT (ZMod p) (frobPair p r a b)) = 1 := by
  rw [flatRank₁_castT]
  refine le_antisymm (Nat.lt_succ_iff.mp ?_) (not_lt.mp fun hlt => ?_)
  · refine (rank_map_zmod_lt_iff p _ 2).mpr ?_
    refine (minorDvd_iflat₁_frobTensor hj (frobPair_rows h) r).dvd ?_
    exact dvd_pow_self _ (by omega)
  · have := ((rank_map_zmod_lt_iff p _ 1).mp hlt) ![1] ![(1, ())]
    have e : ((iflat₁ (frobPair p r a b)).submatrix ![1] ![(1, ())]).det = 1 := by
      rw [det_unique]
      simp [iflat₁, frobPair, frobTensor]
    rw [e] at this
    exact not_natCast_dvd_one hp this

/-- **Tensor products.** The Frobenius drop survives `⊗ S` iff `S` has positive `ℚ`-rank. -/
theorem minorDvd_iflat₁_iTensorProd_frobPair {α' β' γ' : Type*} [Finite α'] [Finite β']
    [Finite γ'] [Fact p.Prime] (r : ℕ) (S : Tensor3 ℤ α' β' γ') :
    MinorDvd p (2 * flatRank₁ (castT ℚ S)) (iflat₁ (iTensorProd (frobPair p r a b) S)) ↔
      0 < flatRank₁ (castT ℚ S) := by
  have h2 := flatRank₁_castT_rat_frobPair hp hodd hj h h' ha r
  have hd : MinorDvd p 2 (iflat₁ (frobPair p r a b)) :=
    (minorDvd_iflat₁_frobTensor hj (frobPair_rows h) r).dvd (dvd_pow_self _ (by omega))
  have key := minorDvd_iflat₁_iTensorProd_iff p (frobPair p r a b) S
  rw [h2] at key
  rw [key]
  constructor
  · exact fun hx => hx.1.2
  · exact fun hS => ⟨⟨by omega, hS⟩, Or.inl hd⟩

end Exact

/-! ## Local to global -/

/-- **Global accumulation.** Distinct primes `p ∈ s` with `p ^ k_p` dividing every `r × r` minor
satisfy `∏ p ^ k_p ≤ |Δ|` for any nonzero `r × r` minor `Δ`. -/
theorem prod_pow_le_natAbs_of_minorDvd {r : ℕ} {M : Matrix m n ℤ} (s : Finset ℕ)
    (hs : ∀ p ∈ s, p.Prime) (k : ℕ → ℕ) (hk : ∀ p ∈ s, MinorDvd ((p : ℤ) ^ k p) r M)
    (f : Fin r → m) (g : Fin r → n) (hΔ : (M.submatrix f g).det ≠ 0) :
    ∏ p ∈ s, p ^ k p ≤ (M.submatrix f g).det.natAbs := by
  have hdvd : (∏ p ∈ s, (p : ℤ) ^ k p) ∣ (M.submatrix f g).det := by
    refine Finset.prod_dvd_of_coprime (fun p hp q hq hpq => ?_) fun p hp => hk p hp f g
    simp only [Function.onFun]
    rw [← Nat.cast_pow, ← Nat.cast_pow, Nat.isCoprime_iff_coprime]
    exact Nat.Coprime.pow _ _ ((Nat.coprime_primes (hs p hp) (hs q hq)).mpr hpq)
  have := Int.natAbs_dvd_natAbs.mpr hdvd
  simp only [Int.natAbs_prod, Int.natAbs_pow, Int.natAbs_natCast] at this
  exact Nat.le_of_dvd (Int.natAbs_pos.mpr hΔ) this

/-- The primes at which the rank drops, mod `p` against `ℚ`, have product at most `|Δ|`. -/
theorem prod_le_natAbs_of_rank_drop [Finite m] [Finite n] {M : Matrix m n ℤ} (s : Finset ℕ)
    (hs : ∀ p ∈ s, p.Prime)
    (hdrop : ∀ p ∈ s, MinorDvd (p : ℤ) (M.map (Int.castRingHom ℚ)).rank M)
    (f : Fin (M.map (Int.castRingHom ℚ)).rank → m) (g : Fin (M.map (Int.castRingHom ℚ)).rank → n)
    (hΔ : (M.submatrix f g).det ≠ 0) :
    ∏ p ∈ s, p ≤ (M.submatrix f g).det.natAbs := by
  simpa using prod_pow_le_natAbs_of_minorDvd s hs (fun _ => 1) (fun p hp => by
    simpa using hdrop p hp) f g hΔ

end ATNP
