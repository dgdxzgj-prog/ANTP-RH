module

public import ATNP.Tensor.DensityMatrix
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Data.ZMod.QuotientRing
public import Mathlib.NumberTheory.Primorial
public import Mathlib.NumberTheory.PrimeCounting

@[expose] public section

/-!
# A finite arithmetic tensor model (Month 07 · Week 01)

Everything is finite-dimensional. For pairwise coprime moduli `a : ι → ℕ` the Chinese
remainder theorem identifies `ℓ²(ℤ/M)`, `M = ∏ a_i`, with `⨂_i ℓ²(ℤ/a_i)`
(index type `SiteIdx a`).

1. **General product vectors (dependent site types).** `prodVec φ = ⊗_i φ_i`, `IsProductVec`,
   `dotProduct_prodVec(_self)` (normalisation), the exchange identity
   `IsProductVec.mul_swap` (`ψ x ψ y = ψ (x with y_i) ψ (y with x_i)`, used to refute
   product form). `reducedStateDep A ρ` traces out the sites outside `A` for dependent site types;
   it is a density matrix (`IsDensityMatrix.reducedStateDep`) and is definitionally the Month 06
   `reducedState` for constant site types (`reducedStateDep_const`). The marginal of a normalised
   product vector is the pure product state on `A` (`reducedStateDep_pureState_prodVec`), with
   entropy `0` (`entropy_reducedStateDep_prodVec`).
2. **CRT model.** `crtEquiv a h := ZMod.prodEquivPi a h` (Mathlib), component `k mod a_i`
   (`crtEquiv_apply_val`); `crtVec` is the induced basis-to-basis map (`crtVec_single`), unitary
   (`dotProduct_crtVec`); dimension `∏ a_i` (`card_siteIdx`).
3. **Product examples.** Sets defined by a conjunction of site-wise conditions give product vectors
   (`crtVec_indicator_conj`); in particular the indicator of the units
   (`crtVec_unitIndicator`, `isProductVec_unitIndicator`).
4. **Entangled example.** The ring isomorphism fixes `0` and `1`, so `(|0⟩ + |1⟩)/√2` is sent to the
   GHZ vector (`crtVec_zeroOne`), normalised (`dotProduct_ghzVec`), not a product vector once two
   sites have modulus `> 1` (`not_isProductVec_ghzVec`); every marginal with both sides nontrivial
   is `(|0⟩⟨0| + |1⟩⟨1|)/2` (`reducedStateDep_pureState_ghzVec`), of entropy `log 2`
   (`entropy_reducedStateDep_ghzVec`).
5. **Main model** `d_p = p`: sites `PrimeSites n` (primes `p ≤ n`), modulus `primeMod n`,
   `M = n#` (`prod_primeMod`, `card_siteIdx_primeMod`); the coprime indicator is a product vector
   (`crtVec_coprimeIndicator_primeMod`); for `n ≥ 3` the GHZ image is entangled
   (`not_isProductVec_ghzVec_primeMod`) and its nontrivial marginals have entropy `log 2`
   (`entropy_reducedStateDep_ghzVec_primeMod`). Check `M = 6`: `crtEquiv_sixMod_table`.
6. **Control model** `d_p = 2`: `qubitMod`, dimension `2^|ι|` (`card_siteIdx_qubitMod`);
   `reducedStateDep` is the Month 06 `reducedState` (`reducedStateDep_qubitMod`).

**Provenance.** CRT, primorial and `Nat.primesLE` are Mathlib; partial trace, reduced state and
entropy are Month 06 `ATNP.Tensor.DensityMatrix` (partial-trace convention as in TauCeti, cited
there). Everything else is new this week.

**Boundary.** No infinite tensor product, no limit `n → ∞`, no `ζ`, no Euler factors, no `n^{-s}`
weights, no statement about the zeros of `ζ`. The CRT is a ring isomorphism of finite rings; that
it transports some vectors to product vectors and others to entangled vectors is a statement about
these finite vectors only.
-/

noncomputable section
namespace ATNP

open Matrix Finset Function
open scoped ComplexOrder

/-! ### Product vectors and reduced states on `⨂_i ℂ^{π i}` (dependent site types) -/

section General

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {π : ι → Type*} [∀ i, Fintype (π i)]

/-- The product vector `⊗_i φ_i`. -/
def prodVec (φ : ∀ i, π i → ℂ) : (∀ i, π i) → ℂ := fun x => ∏ i, φ i (x i)

/-- A vector is a **product vector** if it is `⊗_i φ_i` for some family `φ`. -/
def IsProductVec (ψ : (∀ i, π i) → ℂ) : Prop := ∃ φ : ∀ i, π i → ℂ, ψ = prodVec φ

theorem dotProduct_prodVec (φ χ : ∀ i, π i → ℂ) :
    star (prodVec φ) ⬝ᵥ prodVec χ = ∏ i, (star (φ i) ⬝ᵥ χ i) := by
  classical
  simp only [dotProduct, prodVec, Pi.star_apply, star_prod]
  rw [Finset.prod_univ_sum]
  simp only [Fintype.piFinset_univ, ← Finset.prod_mul_distrib]

theorem dotProduct_prodVec_self {φ : ∀ i, π i → ℂ} (hφ : ∀ i, star (φ i) ⬝ᵥ φ i = 1) :
    star (prodVec φ) ⬝ᵥ prodVec φ = 1 := by
  rw [dotProduct_prodVec]
  simp [hφ]

omit [∀ i, Fintype (π i)] in
/-- The exchange identity of product vectors: swapping the `i`-th entries of two indices does not
change `ψ x · ψ y`. -/
theorem prodVec_mul_swap (φ : ∀ i, π i → ℂ) (x y : ∀ i, π i) (i : ι) :
    prodVec φ x * prodVec φ y =
      prodVec φ (update x i (y i)) * prodVec φ (update y i (x i)) := by
  simp only [prodVec, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun j _ => ?_
  by_cases hj : j = i
  · subst hj
    simp [mul_comm]
  · simp [update_of_ne hj]

omit [∀ i, Fintype (π i)] in
theorem IsProductVec.mul_swap {ψ : (∀ i, π i) → ℂ} (hψ : IsProductVec ψ) (x y : ∀ i, π i)
    (i : ι) : ψ x * ψ y = ψ (update x i (y i)) * ψ (update y i (x i)) := by
  obtain ⟨φ, rfl⟩ := hψ
  exact prodVec_mul_swap φ x y i

/-- The reduced state on the sites in `A`, for dependent site types: the sites outside `A` are
traced out. For constant site types this is the Month 06 `reducedState`
(`reducedStateDep_const`). -/
def reducedStateDep (A : Set ι) [DecidablePred (· ∈ A)] (ρ : Matrix (∀ i, π i) (∀ i, π i) ℂ) :
    Matrix (∀ i : A, π i) (∀ i : A, π i) ℂ :=
  ptrace (reindex (Equiv.piEquivPiSubtypeProd (· ∈ A) π)
    (Equiv.piEquivPiSubtypeProd (· ∈ A) π) ρ)

theorem reducedStateDep_apply (A : Set ι) [DecidablePred (· ∈ A)]
    (ρ : Matrix (∀ i, π i) (∀ i, π i) ℂ) (u v : ∀ i : A, π i) :
    reducedStateDep A ρ u v = ∑ x : (∀ i : {i // i ∉ A}, π i),
      ρ ((Equiv.piEquivPiSubtypeProd (· ∈ A) π).symm (u, x))
        ((Equiv.piEquivPiSubtypeProd (· ∈ A) π).symm (v, x)) := by
  simp [reducedStateDep, ptrace_apply, reindex_apply]

theorem reducedStateDep_const {n : Type*} [Fintype n] (A : Set ι) [DecidablePred (· ∈ A)]
    (ρ : Matrix (ι → n) (ι → n) ℂ) :
    reducedStateDep (π := fun _ => n) A ρ = reducedState A ρ := rfl

theorem IsDensityMatrix.reducedStateDep (A : Set ι) [DecidablePred (· ∈ A)]
    {ρ : Matrix (∀ i, π i) (∀ i, π i) ℂ} (h : IsDensityMatrix ρ) :
    IsDensityMatrix (reducedStateDep A ρ) := by
  refine IsDensityMatrix.ptrace ⟨h.1.submatrix _, ?_⟩
  rw [← h.2]
  simp only [trace, Matrix.diag, reindex_apply, submatrix_apply]
  exact Equiv.sum_comp _ fun j => ρ j j

/-- The restriction of a product vector to the sites in `A`. -/
def prodVecOn (A : Set ι) [DecidablePred (· ∈ A)] (φ : ∀ i, π i → ℂ) : (∀ i : A, π i) → ℂ :=
  prodVec (fun i : A => φ i)

theorem dotProduct_prodVecOn_self (A : Set ι) [DecidablePred (· ∈ A)] {φ : ∀ i, π i → ℂ}
    (hφ : ∀ i, star (φ i) ⬝ᵥ φ i = 1) : star (prodVecOn A φ) ⬝ᵥ prodVecOn A φ = 1 :=
  dotProduct_prodVec_self fun i => hφ i

/-- **The reduced state of a normalised product vector is the pure product state on `A`.** -/
theorem reducedStateDep_pureState_prodVec (A : Set ι) [DecidablePred (· ∈ A)]
    {φ : ∀ i, π i → ℂ} (hφ : ∀ i, star (φ i) ⬝ᵥ φ i = 1) :
    reducedStateDep A (pureState (prodVec φ)) = pureState (prodVecOn A φ) := by
  ext u v
  rw [reducedStateDep_apply]
  have split : ∀ (w : ∀ i : A, π i) (x : ∀ i : {i // i ∉ A}, π i),
      prodVec φ ((Equiv.piEquivPiSubtypeProd (· ∈ A) π).symm (w, x)) =
        prodVecOn A φ w * ∏ j : {i // i ∉ A}, φ j (x j) := by
    intro w x
    simp only [prodVec, prodVecOn]
    rw [← Fintype.prod_subtype_mul_prod_subtype (· ∈ A)]
    congr 1
    · exact Finset.prod_congr rfl fun i _ => by simp [Equiv.piEquivPiSubtypeProd, i.property]
    · exact Finset.prod_congr rfl fun i _ => by simp [Equiv.piEquivPiSubtypeProd, i.property]
  have hrest : ∑ x : (∀ i : {i // i ∉ A}, π i),
      (∏ j : {i // i ∉ A}, φ j (x j)) * star (∏ j : {i // i ∉ A}, φ j (x j)) = 1 := by
    have := dotProduct_prodVec_self (π := fun j : {i // i ∉ A} => π j)
      (φ := fun j => φ j) fun j => hφ j
    rw [← this]
    simp [dotProduct, prodVec, mul_comm]
  simp only [pureState, vecMulVec_apply, Pi.star_apply, split, star_mul]
  calc ∑ x : (∀ i : {i // i ∉ A}, π i), prodVecOn A φ u * (∏ j : {i // i ∉ A}, φ j (x j)) *
        (star (∏ j : {i // i ∉ A}, φ j (x j)) * star (prodVecOn A φ v))
      = prodVecOn A φ u * star (prodVecOn A φ v) * ∑ x : (∀ i : {i // i ∉ A}, π i),
          (∏ j : {i // i ∉ A}, φ j (x j)) * star (∏ j : {i // i ∉ A}, φ j (x j)) := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun x _ => by ring
    _ = prodVecOn A φ u * star (prodVecOn A φ v) := by rw [hrest, mul_one]

/-- The reduced state of a normalised product vector has entropy `0`. -/
theorem entropy_reducedStateDep_prodVec (A : Set ι) [DecidablePred (· ∈ A)]
    [∀ i, DecidableEq (π i)] {φ : ∀ i, π i → ℂ} (hφ : ∀ i, star (φ i) ⬝ᵥ φ i = 1)
    (hρ : (reducedStateDep A (pureState (prodVec φ))).IsHermitian) : entropy hρ = 0 := by
  revert hρ
  rw [reducedStateDep_pureState_prodVec A hφ]
  intro hρ
  exact entropy_pureState (dotProduct_prodVecOn_self A hφ)

end General

/-! ### The CRT model `ℂ[ℤ/M] ≅ ⨂_i ℂ[ℤ/a_i]` -/

section Model

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → ℕ) [∀ i, NeZero (a i)]

/-- Site indices of `⨂_i ℂ[ℤ/a_i]`. -/
abbrev SiteIdx := (i : ι) → ZMod (a i)

/-- The CRT ring isomorphism `ℤ/∏ a_i ≃ Π_i ℤ/a_i` (Mathlib `ZMod.prodEquivPi`). -/
def crtEquiv (h : Pairwise (Nat.Coprime on a)) : ZMod (∏ i, a i) ≃+* SiteIdx a :=
  ZMod.prodEquivPi a h

omit [DecidableEq ι] [∀ i, NeZero (a i)] in
theorem crtEquiv_apply (h : Pairwise (Nat.Coprime on a)) (k : ZMod (∏ i, a i)) (i : ι) :
    crtEquiv a h k i = ZMod.castHom (dvd_prod_of_mem a (mem_univ i)) _ k :=
  ZMod.prodEquivPi_apply a h k i

omit [DecidableEq ι] in
instance neZero_prod : NeZero (∏ i, a i) :=
  ⟨Finset.prod_ne_zero_iff.2 fun i _ => NeZero.ne (a i)⟩

omit [DecidableEq ι] in
/-- The CRT component at site `i` is reduction mod `a i`. -/
theorem crtEquiv_apply_val (h : Pairwise (Nat.Coprime on a)) (k : ZMod (∏ i, a i)) (i : ι) :
    crtEquiv a h k i = (k.val : ZMod (a i)) := by
  rw [crtEquiv_apply]
  rw [ZMod.castHom_apply, ZMod.cast_eq_val]

/-- The dimension of `⨂_i ℂ[ℤ/a_i]` is `∏_i a_i`. -/
theorem card_siteIdx : Fintype.card (SiteIdx a) = ∏ i, a i := by
  simp [Fintype.card_pi, ZMod.card]

/-- Transport of a vector of `ℓ²(ℤ/M)`, `M = ∏ a_i`, to `⨂_i ℓ²(ℤ/a_i)` along the CRT. -/
def crtVec (h : Pairwise (Nat.Coprime on a)) (ψ : ZMod (∏ i, a i) → ℂ) : SiteIdx a → ℂ :=
  ψ ∘ (crtEquiv a h).symm

omit [DecidableEq ι] [∀ i, NeZero (a i)] in
/-- The CRT sends basis vectors to basis vectors: `|k⟩ ↦ |(k mod a_i)_i⟩`. -/
theorem crtVec_single (h : Pairwise (Nat.Coprime on a)) (k : ZMod (∏ i, a i)) :
    crtVec a h (Pi.single k 1) = Pi.single (crtEquiv a h k) 1 := by
  ext x
  simp only [crtVec, Function.comp_apply, Pi.single_apply]
  congr 1
  exact propext (crtEquiv a h).symm_apply_eq

/-- The CRT transport preserves the inner product (it is unitary). -/
theorem dotProduct_crtVec (h : Pairwise (Nat.Coprime on a)) (φ ψ : ZMod (∏ i, a i) → ℂ) :
    star (crtVec a h φ) ⬝ᵥ crtVec a h ψ = star φ ⬝ᵥ ψ := by
  simp only [dotProduct, crtVec, Pi.star_apply, Function.comp_apply]
  exact Equiv.sum_comp (crtEquiv a h).symm.toEquiv fun k => star (φ k) * ψ k

omit [DecidableEq ι] [∀ i, NeZero (a i)] in
/-- **Sets defined prime by prime give product vectors.** If `A = {k : ∀ i, k mod a_i ∈ A_i}`, the
indicator of `A` is carried by the CRT to the product of the indicators of the `A_i`. -/
theorem crtVec_indicator_conj (h : Pairwise (Nat.Coprime on a)) (A : ∀ i, Set (ZMod (a i)))
    [∀ i, DecidablePred (· ∈ A i)] :
    crtVec a h (fun k => if ∀ i, crtEquiv a h k i ∈ A i then 1 else 0) =
      prodVec fun i u => if u ∈ A i then 1 else 0 := by
  ext x
  simp only [crtVec, Function.comp_apply, RingEquiv.apply_symm_apply, prodVec]
  rw [Finset.prod_boole]
  simp

omit [DecidableEq ι] in
/-- The indicator of the **units** of `ℤ/M` (the residues prime to `M`) is carried by the CRT to a
product vector. -/
theorem crtVec_unitIndicator (h : Pairwise (Nat.Coprime on a)) :
    crtVec a h (fun k => if IsUnit k then 1 else 0) =
      prodVec fun _ u => if IsUnit u then 1 else 0 := by
  ext x
  simp only [crtVec, Function.comp_apply, prodVec]
  rw [Finset.prod_boole]
  congr 1
  apply propext
  rw [isUnit_map_iff (crtEquiv a h).symm, Pi.isUnit_iff]
  simp

omit [DecidableEq ι] in
theorem isProductVec_unitIndicator (h : Pairwise (Nat.Coprime on a)) :
    IsProductVec (crtVec a h fun k => if IsUnit k then 1 else 0) :=
  ⟨_, crtVec_unitIndicator a h⟩

/-- The amplitude `1/√2`. -/
def invSqrtTwo : ℂ := ((Real.sqrt 2)⁻¹ : ℝ)

theorem star_invSqrtTwo_mul_self : star invSqrtTwo * invSqrtTwo = 1 / 2 := by
  have h : (Real.sqrt 2)⁻¹ * (Real.sqrt 2)⁻¹ = (1 / 2 : ℝ) := by
    rw [← mul_inv, Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2), one_div]
  simp only [invSqrtTwo, Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_mul, h]
  push_cast
  ring

/-- The GHZ vector `(|0…0⟩ + |1…1⟩)/√2` on the sites. -/
def ghzVec : SiteIdx a → ℂ := fun x => if x = 0 ∨ x = 1 then invSqrtTwo else 0

omit [DecidableEq ι] [∀ i, NeZero (a i)] in
/-- **The CRT sends `(|0⟩ + |1⟩)/√2 ∈ ℓ²(ℤ/M)` to the GHZ vector on the prime sites**, because the
CRT is a ring isomorphism (`0 ↦ 0`, `1 ↦ 1`). -/
theorem crtVec_zeroOne (h : Pairwise (Nat.Coprime on a)) :
    crtVec a h (fun k => if k = 0 ∨ k = 1 then invSqrtTwo else 0) = ghzVec a := by
  ext x
  simp only [crtVec, Function.comp_apply, ghzVec]
  congr 1
  apply propext
  rw [(crtEquiv a h).symm_apply_eq, (crtEquiv a h).symm_apply_eq, map_zero, map_one]

/-- The GHZ vector is normalised when the site space is nontrivial (`0 ≠ 1`). -/
theorem dotProduct_ghzVec (h01 : (0 : SiteIdx a) ≠ 1) : star (ghzVec a) ⬝ᵥ ghzVec a = 1 := by
  rw [dotProduct, Finset.sum_eq_add (0 : SiteIdx a) 1 h01]
  · have h2 := star_invSqrtTwo_mul_self
    rw [Complex.star_def] at h2
    simp [ghzVec, h2]
    norm_num
  · intro x _ hx
    simp [ghzVec, hx.1, hx.2]
  · simp
  · simp

omit [DecidableEq ι] [∀ i, NeZero (a i)] in
/-- **The GHZ vector is entangled**: it is not a product vector once two distinct sites have modulus
`> 1`. -/
theorem not_isProductVec_ghzVec {i j : ι} (hij : i ≠ j) (hi : 1 < a i) (hj : 1 < a j) :
    ¬ IsProductVec (ghzVec a) := by
  classical
  intro hψ
  have hswap := hψ.mul_swap 0 1 i
  simp only [Pi.one_apply, Pi.zero_apply] at hswap
  have : Fact (1 < a i) := ⟨hi⟩
  have : Fact (1 < a j) := ⟨hj⟩
  have h01i : (0 : ZMod (a i)) ≠ 1 := zero_ne_one
  have h01j : (0 : ZMod (a j)) ≠ 1 := zero_ne_one
  have hz0 : update (0 : SiteIdx a) i 1 ≠ 0 := fun e => h01i (by simpa using (congrFun e i).symm)
  have hz1 : update (0 : SiteIdx a) i 1 ≠ 1 := fun e => h01j (by
    simpa [update_of_ne hij.symm] using congrFun e j)
  have hw0 : update (1 : SiteIdx a) i 0 ≠ 0 := fun e => h01j (by
    simpa [update_of_ne hij.symm] using (congrFun e j).symm)
  have hw1 : update (1 : SiteIdx a) i 0 ≠ 1 := fun e => h01i (by simpa using congrFun e i)
  have hne : invSqrtTwo ≠ 0 := by simp [invSqrtTwo]
  simp only [ghzVec, true_or, ↓reduceIte, or_true, hz0, hz1, or_self, hw0, hw1, mul_zero,
    mul_eq_zero] at hswap
  exact hne hswap

omit [DecidableEq ι] [∀ i, NeZero (a i)] in
theorem ghzVec_join (A : Set ι) [DecidablePred (· ∈ A)] (u : ∀ i : A, ZMod (a i))
    (x : ∀ i : {i // i ∉ A}, ZMod (a i)) :
    ghzVec a ((Equiv.piEquivPiSubtypeProd (· ∈ A) fun i => ZMod (a i)).symm (u, x)) =
      if (u = 0 ∧ x = 0) ∨ (u = 1 ∧ x = 1) then invSqrtTwo else 0 := by
  simp only [ghzVec]
  congr 1
  apply propext
  rw [Equiv.symm_apply_eq, Equiv.symm_apply_eq]
  change (u, x) = (0, 0) ∨ (u, x) = (1, 1) ↔ _
  simp only [Prod.mk.injEq]

/-- **The reduced state of the GHZ vector** on a set `A` of sites, when the complement is
nontrivial, is `(|0⟩⟨0| + |1⟩⟨1|)/2`. -/
theorem reducedStateDep_pureState_ghzVec (A : Set ι) [DecidablePred (· ∈ A)]
    (hrest : (0 : ∀ i : {i // i ∉ A}, ZMod (a i)) ≠ 1) (u v : ∀ i : A, ZMod (a i)) :
    reducedStateDep A (pureState (ghzVec a)) u v =
      1 / 2 * ((if u = 0 ∧ v = 0 then 1 else 0) + (if u = 1 ∧ v = 1 then 1 else 0)) := by
  have h2 : invSqrtTwo * (starRingEnd ℂ) invSqrtTwo = 1 / 2 := by
    rw [mul_comm, ← Complex.star_def]
    exact star_invSqrtTwo_mul_self
  rw [reducedStateDep_apply, Finset.sum_eq_add (0 : ∀ i : {i // i ∉ A}, ZMod (a i)) 1 hrest]
  · simp only [pureState, vecMulVec_apply, Pi.star_apply, ghzVec_join, hrest, hrest.symm, and_false,
      or_false, false_or, and_true]
    split_ifs <;> simp_all; ring
  · intro x _ hx
    simp [pureState, vecMulVec_apply, ghzVec_join, hx.1, hx.2]
  · simp
  · simp

/-- The weights `1/2` on `0` and `1`. -/
def halfHalf (A : Set ι) [DecidablePred (· ∈ A)] : (∀ i : A, ZMod (a i)) → ℝ :=
  fun u => if u = 0 ∨ u = 1 then 1 / 2 else 0

/-- **The reduced state of the GHZ vector has entropy `log 2`** when both `A` and its complement are
nontrivial. -/
theorem entropy_reducedStateDep_ghzVec (A : Set ι) [DecidablePred (· ∈ A)]
    (hrest : (0 : ∀ i : {i // i ∉ A}, ZMod (a i)) ≠ 1) (hA : (0 : ∀ i : A, ZMod (a i)) ≠ 1)
    (hρ : (reducedStateDep A (pureState (ghzVec a))).IsHermitian) :
    entropy hρ = Real.log 2 := by
  have heq : reducedStateDep A (pureState (ghzVec a)) =
      diagonal fun u => ((halfHalf a A u : ℝ) : ℂ) := by
    ext u v
    rw [reducedStateDep_pureState_ghzVec a A hrest, diagonal_apply]
    by_cases huv : u = v
    · subst huv
      by_cases hu0 : u = 0
      · subst hu0
        simp [halfHalf, hA]
      · by_cases hu1 : u = 1
        · subst hu1
          simp [halfHalf, hA.symm]
        · simp [halfHalf, hu0, hu1]
    · have h1 : ¬ (u = 0 ∧ v = 0) := fun h => huv (h.1.trans h.2.symm)
      have h2 : ¬ (u = 1 ∧ v = 1) := fun h => huv (h.1.trans h.2.symm)
      simp [h1, h2, huv]
  revert hρ
  rw [heq]
  intro hρ
  rw [entropy_diagonal, Finset.sum_eq_add (0 : ∀ i : A, ZMod (a i)) 1 hA]
  · simp only [halfHalf, true_or, or_true, ite_true]
    rw [Real.negMulLog, one_div, Real.log_inv]
    ring
  · intro x _ hx
    simp [halfHalf, hx.1, hx.2]
  · simp
  · simp

end Model

/-! ### Nontriviality of site configurations -/

theorem pi_zero_ne_one {κ : Type*} {β : κ → Type*} [∀ k, Zero (β k)] [∀ k, One (β k)] (k : κ)
    (h : (0 : β k) ≠ 1) : (0 : ∀ k, β k) ≠ 1 :=
  fun e => h (congrFun e k)

theorem zmod_zero_ne_one {m : ℕ} (hm : 1 < m) : (0 : ZMod m) ≠ 1 := by
  have : Fact (1 < m) := ⟨hm⟩
  exact zero_ne_one

/-! ### The main model: prime sites `p ≤ n`, `M = n#` -/

section Primes

/-- The prime sites `p ≤ n`. -/
abbrev PrimeSites (n : ℕ) := {p // p ∈ Nat.primesLE n}

/-- The modulus of the prime site `p` is `p` itself. -/
abbrev primeMod (n : ℕ) : PrimeSites n → ℕ := Subtype.val

instance (n : ℕ) (p : PrimeSites n) : NeZero (primeMod n p) :=
  ⟨(Nat.prime_of_mem_primesLE p.property).ne_zero⟩

theorem primeMod_one_lt {n : ℕ} (p : PrimeSites n) : 1 < primeMod n p :=
  Nat.one_lt_of_mem_primesLE p.property

/-- Distinct primes are coprime. -/
theorem pairwise_coprime_primeMod (n : ℕ) : Pairwise (Nat.Coprime on primeMod n) := by
  intro p q hpq
  exact (Nat.coprime_primes (Nat.prime_of_mem_primesLE p.property)
    (Nat.prime_of_mem_primesLE q.property)).2
    fun h => hpq (Subtype.ext h)

/-- The total modulus of the prime-site model is the primorial `n#`. -/
theorem prod_primeMod (n : ℕ) : ∏ p, primeMod n p = primorial n := by
  exact Finset.prod_coe_sort (Nat.primesLE n) fun p => p

/-- **The dimension of the main model is `n#`.** -/
theorem card_siteIdx_primeMod (n : ℕ) : Fintype.card (SiteIdx (primeMod n)) = primorial n := by
  rw [card_siteIdx, prod_primeMod]

/-- The CRT of the main model: `ℤ/n# ≃ Π_{p ≤ n} ℤ/p`. -/
def primeCrtEquiv (n : ℕ) : ZMod (∏ p, primeMod n p) ≃+* SiteIdx (primeMod n) :=
  crtEquiv (primeMod n) (pairwise_coprime_primeMod n)

theorem two_mem_primesLE {n : ℕ} (hn : 3 ≤ n) : 2 ∈ Nat.primesLE n :=
  Nat.mem_primesLE.2 ⟨by omega, Nat.prime_two⟩

theorem three_mem_primesLE {n : ℕ} (hn : 3 ≤ n) : 3 ∈ Nat.primesLE n :=
  Nat.mem_primesLE.2 ⟨hn, Nat.prime_three⟩

/-- **In the main model with `n ≥ 3` the image of `(|0⟩ + |1⟩)/√2` is entangled**
(sites `2`, `3`). -/
theorem not_isProductVec_ghzVec_primeMod {n : ℕ} (hn : 3 ≤ n) :
    ¬ IsProductVec (ghzVec (primeMod n)) :=
  not_isProductVec_ghzVec (primeMod n) (i := ⟨2, two_mem_primesLE hn⟩)
    (j := ⟨3, three_mem_primesLE hn⟩) (by simp) (primeMod_one_lt _) (primeMod_one_lt _)

/-- **The coprime indicator is a product vector in the main model**: `gcd(k, n#) = 1` iff
`k ≢ 0 (mod p)` for every `p ≤ n`. -/
theorem crtVec_coprimeIndicator_primeMod (n : ℕ) :
    crtVec (primeMod n) (pairwise_coprime_primeMod n)
        (fun k => if Nat.Coprime k.val (∏ p, primeMod n p) then 1 else 0) =
      prodVec fun _ u => if u ≠ 0 then 1 else 0 := by
  have hk : ∀ k : ZMod (∏ p, primeMod n p), Nat.Coprime k.val (∏ p, primeMod n p) ↔ IsUnit k :=
    fun k => by rw [← ZMod.isUnit_iff_coprime, ZMod.natCast_zmod_val]
  simp_rw [hk]
  rw [crtVec_unitIndicator]
  congr 1
  funext p u
  have : Fact (primeMod n p).Prime := ⟨Nat.prime_of_mem_primesLE p.property⟩
  by_cases hu : u = 0 <;> simp [hu]

/-- **GHZ marginals in the main model have entropy `log 2`**: for every bipartition of the prime
sites with both sides nonempty, the reduced state of the GHZ image has entropy `log 2`. -/
theorem entropy_reducedStateDep_ghzVec_primeMod {n : ℕ} (A : Set (PrimeSites n))
    [DecidablePred (· ∈ A)] {p q : PrimeSites n} (hp : p ∈ A) (hq : q ∉ A)
    (hρ : (reducedStateDep A (pureState (ghzVec (primeMod n)))).IsHermitian) :
    entropy hρ = Real.log 2 :=
  entropy_reducedStateDep_ghzVec (primeMod n) A
    (pi_zero_ne_one (β := fun i : {i // i ∉ A} => ZMod (primeMod n i)) ⟨q, hq⟩
      (zmod_zero_ne_one (primeMod_one_lt q)))
    (pi_zero_ne_one (β := fun i : A => ZMod (primeMod n i)) ⟨p, hp⟩
      (zmod_zero_ne_one (primeMod_one_lt p))) hρ

end Primes

/-! ### Check: `M = 6 = 2 · 3` -/

section Six

/-- The moduli `(2, 3)` of `ℤ/6`. -/
def sixMod : Fin 2 → ℕ := ![2, 3]

instance (i : Fin 2) : NeZero (sixMod i) := ⟨by fin_cases i <;> decide⟩

theorem pairwise_coprime_sixMod : Pairwise (Nat.Coprime on sixMod) := by
  intro i j hij
  fin_cases i <;> fin_cases j
  · exact absurd rfl hij
  · decide
  · decide
  · exact absurd rfl hij

theorem prod_sixMod : ∏ i, sixMod i = 6 := by decide

/-- **Check**: the CRT `ℤ/6 ≃ ℤ/2 × ℤ/3` sends `0,…,5` to
`(0,0), (1,1), (0,2), (1,0), (0,1), (1,2)`. -/
theorem crtEquiv_sixMod_table : (List.range 6).map (fun k : ℕ =>
    ((crtEquiv sixMod pairwise_coprime_sixMod k 0).val,
      (crtEquiv sixMod pairwise_coprime_sixMod k 1).val)) =
    [(0, 0), (1, 1), (0, 2), (1, 0), (0, 1), (1, 2)] := by
  simp only [crtEquiv_apply_val]
  decide

end Six

/-! ### The control model: every site has dimension `2` -/

section Control

variable (ι : Type*) [Fintype ι] [DecidableEq ι]

/-- The control model `d_p = 2` on the site set `ι`. -/
abbrev qubitMod : ι → ℕ := fun _ => 2

/-- The control model has dimension `2^|ι|`. -/
theorem card_siteIdx_qubitMod : Fintype.card (SiteIdx (qubitMod ι)) = 2 ^ Fintype.card ι := by
  rw [card_siteIdx]
  simp

/-- In the control model the dependent reduced state is the Month 06 `reducedState`. -/
theorem reducedStateDep_qubitMod (A : Set ι) [DecidablePred (· ∈ A)]
    (ρ : Matrix (SiteIdx (qubitMod ι)) (SiteIdx (qubitMod ι)) ℂ) :
    reducedStateDep A ρ = reducedState (n := ZMod 2) A ρ := rfl

end Control

end ATNP
