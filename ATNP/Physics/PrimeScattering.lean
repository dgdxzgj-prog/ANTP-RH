module

public import ATNP.Physics.LocalScattering
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

/-!
# Finite prime scattering networks (Month 05 · Week 03)

`primesUpTo N` lists the primes `≤ N` in increasing order.

1. **Scheme A (one space, ordered product).** `schemeA S_∞ S N = S_∞ · S_{p₁} ⋯ S_{p_k}` on a fixed
   `ℂ^n`, `p₁ < ⋯ < p_k ≤ N`. Unitary if every factor is (`schemeA_mem_unitary`);
   `det = det S_∞ · ∏ det S_p` (`det_schemeA`). Reordering is allowed only when the factors commute
   pairwise (`schemeA_perm`); for the Cayley channels it is not (`localSchemeA_three_ne_reverse`).
2. **Scheme B (tensor product).** `piTensor S = ⨂_p S_p` on functions `ι → n`; multiplicative,
   compatible with `ᴴ`, unitary (`piTensor_mem_unitary`). The space grows with `N`. Determinant: for
   two factors `det (A ⊗ B) = det A ^ n · det B ^ n` (Mathlib `det_kronecker`); the formula for an
   arbitrary finite family is not proved here.
3. **Concrete models.** Cayley channels of `LocalScattering`: both schemes unitary on the critical
   line; `det = 1` (scheme A for all `N`, scheme B for two primes). Scalar Euler ratios: the ordered
   product has modulus one on the critical line (`norm_eulerRatioProduct_criticalLine`); this is a
   finite product of local Euler factor ratios put in by hand, and no identity with `ζ` is claimed.

`S_∞` is a free parameter here; a concrete archimedean channel is Week 4.

The two schemes are different structures and do not substitute for each other: tensoring in
scheme B does not remove the non-commutativity of scheme A, and their limits (if any) would live on
different spaces.
-/

namespace ATNP
open Matrix
open scoped Kronecker

/-- Primes `≤ N` in increasing order. -/
def primesUpTo (N : ℕ) : List ℕ := (List.range (N + 1)).filter Nat.Prime

theorem mem_primesUpTo {N p : ℕ} : p ∈ primesUpTo N ↔ p.Prime ∧ p ≤ N := by
  simp [primesUpTo, and_comm]

theorem primesUpTo_pairwise_lt (N : ℕ) : (primesUpTo N).Pairwise (· < ·) :=
  (List.pairwise_lt_range).filter _

theorem primesUpTo_nodup (N : ℕ) : (primesUpTo N).Nodup :=
  (primesUpTo_pairwise_lt N).imp (fun h => h.ne)

/-- Check: the primes up to `5`. -/
theorem primesUpTo_five : primesUpTo 5 = [2, 3, 5] := by decide

section SchemeA

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- Scheme A: `S_∞ · S_{p₁} ⋯ S_{p_k}` on one space `ℂ^n`, primes `p₁ < ⋯ < p_k ≤ N`. -/
noncomputable def schemeA (Sinf : Matrix n n ℂ) (S : ℕ → Matrix n n ℂ) (N : ℕ) : Matrix n n ℂ :=
  Sinf * ((primesUpTo N).map S).prod

theorem schemeA_mem_unitary {Sinf : Matrix n n ℂ} {S : ℕ → Matrix n n ℂ} (N : ℕ)
    (hinf : Sinf ∈ Matrix.unitaryGroup n ℂ) (hS : ∀ p, p.Prime → S p ∈ Matrix.unitaryGroup n ℂ) :
    schemeA Sinf S N ∈ Matrix.unitaryGroup n ℂ := by
  refine mul_mem hinf (list_prod_mem ?_)
  intro x hx
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hx
  exact hS p (mem_primesUpTo.mp hp).1

theorem det_schemeA (Sinf : Matrix n n ℂ) (S : ℕ → Matrix n n ℂ) (N : ℕ) :
    det (schemeA Sinf S N) = det Sinf * ((primesUpTo N).map fun p => det (S p)).prod := by
  rw [schemeA, det_mul, ← coe_detMonoidHom, map_list_prod, List.map_map]
  rfl

/-- Order is irrelevant when the local factors commute pairwise. -/
theorem schemeA_perm {S : ℕ → Matrix n n ℂ} {l : List ℕ} (Sinf : Matrix n n ℂ) (N : ℕ)
    (hl : l.Perm (primesUpTo N))
    (hc : ∀ p ∈ primesUpTo N, ∀ q ∈ primesUpTo N, Commute (S p) (S q)) :
    Sinf * (l.map S).prod = schemeA Sinf S N := by
  rw [schemeA]
  congr 1
  refine (List.Perm.prod_eq' (hl.symm.map S) ?_).symm
  rw [List.pairwise_map]
  exact List.Pairwise.imp_of_mem (fun hp hq _ => hc _ hp _ hq)
    (List.pairwise_of_forall fun _ _ => trivial)

end SchemeA

section SchemeB

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {n : Type*} [Fintype n] [DecidableEq n]

/-- Scheme B: `⨂_{p ∈ ι} S_p` on `⨂_p ℂ^n`, indexed by `ι → n`. -/
def piTensor (S : ι → Matrix n n ℂ) : Matrix (ι → n) (ι → n) ℂ :=
  of fun x y => ∏ p, S p (x p) (y p)

omit [DecidableEq n] in
theorem piTensor_mul (S T : ι → Matrix n n ℂ) :
    piTensor S * piTensor T = piTensor fun p => S p * T p := by
  ext x y
  simp only [piTensor, Matrix.mul_apply, of_apply, ← Finset.prod_mul_distrib]
  rw [Finset.prod_univ_sum]
  simp [Fintype.piFinset_univ]

omit [DecidableEq ι] [Fintype n] in
theorem piTensor_one : piTensor (fun _ : ι => (1 : Matrix n n ℂ)) = 1 := by
  ext x y
  simp only [piTensor, of_apply, Matrix.one_apply]
  by_cases h : x = y
  · subst h; simp
  · obtain ⟨p, hp⟩ := Function.ne_iff.mp h
    simp only [h, ↓reduceIte]
    exact Finset.prod_eq_zero (Finset.mem_univ p) (by simp [hp])

omit [DecidableEq ι] [Fintype n] [DecidableEq n] in
theorem piTensor_conjTranspose (S : ι → Matrix n n ℂ) :
    (piTensor S)ᴴ = piTensor fun p => (S p)ᴴ := by
  ext x y
  simp [piTensor, conjTranspose_apply]

theorem piTensor_mem_unitary {S : ι → Matrix n n ℂ} (hS : ∀ p, S p ∈ Matrix.unitaryGroup n ℂ) :
    piTensor S ∈ Matrix.unitaryGroup (ι → n) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff, star_eq_conjTranspose, piTensor_conjTranspose, piTensor_mul]
  have : (fun p => S p * (S p)ᴴ) = fun _ => (1 : Matrix n n ℂ) := by
    funext p; rw [← star_eq_conjTranspose]; exact Matrix.mem_unitaryGroup_iff.mp (hS p)
  rw [this, piTensor_one]

/-- Scheme B over the primes `≤ N`. -/
noncomputable def schemeB (S : ℕ → Matrix n n ℂ) (N : ℕ) :
    Matrix ({p // p ∈ primesUpTo N} → n) ({p // p ∈ primesUpTo N} → n) ℂ :=
  piTensor fun p : {p // p ∈ primesUpTo N} => S p

theorem schemeB_mem_unitary {S : ℕ → Matrix n n ℂ} (N : ℕ)
    (hS : ∀ p, p.Prime → S p ∈ Matrix.unitaryGroup n ℂ) :
    schemeB S N ∈ Matrix.unitaryGroup _ ℂ :=
  piTensor_mem_unitary fun p => hS p (mem_primesUpTo.mp p.property).1

end SchemeB

section Concrete

theorem localS_denom_ne_zero (p : ℕ) (t : ℝ) :
    1 - (criticalLine t - 1 / 2) ^ 2 * localGenSq p ≠ 0 := by
  rw [criticalLine_sub_half]
  have : 1 - ((t : ℂ) * Complex.I) ^ 2 * localGenSq p = ((1 + t ^ 2 * localGenSq p : ℝ) : ℂ) := by
    push_cast; ring_nf; rw [Complex.I_sq]; ring
  rw [this]
  have h := (localGenSq_pos p).le
  exact_mod_cast (by positivity : (0 : ℝ) < 1 + t ^ 2 * localGenSq p).ne'

theorem criticalLine_ne_half {t : ℝ} (ht : t ≠ 0) : criticalLine t ≠ 1 / 2 := by
  intro h
  have := criticalLine_sub_half t
  rw [h, sub_self] at this
  exact mul_ne_zero (Complex.ofReal_ne_zero.mpr ht) Complex.I_ne_zero this.symm

/-- Scheme A for the Cayley channels with `S_∞ = 1` (the archimedean channel is Week 4). -/
noncomputable def localSchemeA (N : ℕ) (s : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  schemeA 1 (fun p => localS p s) N

theorem localSchemeA_mem_unitary (N : ℕ) (t : ℝ) :
    localSchemeA N (criticalLine t) ∈ Matrix.unitaryGroup (Fin 2) ℂ :=
  schemeA_mem_unitary N (one_mem _) fun p _ => localS_mem_unitary p t

theorem det_localSchemeA (N : ℕ) (t : ℝ) : det (localSchemeA N (criticalLine t)) = 1 := by
  rw [localSchemeA, det_schemeA, det_one, one_mul]
  refine List.prod_eq_one fun x hx => ?_
  obtain ⟨p, -, rfl⟩ := List.mem_map.mp hx
  exact det_localS p (localS_denom_ne_zero p t)

/-- Check: up to `3` the ordered product is `S_2 S_3`. -/
theorem localSchemeA_three (s : ℂ) : localSchemeA 3 s = localS 2 s * localS 3 s := by
  rw [localSchemeA, schemeA, show primesUpTo 3 = [2, 3] by decide]
  simp

/-- The order of the primes matters: reversing it changes the product. -/
theorem localSchemeA_three_ne_reverse {t : ℝ} (ht : t ≠ 0) :
    localS 3 (criticalLine t) * localS 2 (criticalLine t) ≠ localSchemeA 3 (criticalLine t) := by
  rw [localSchemeA_three]
  exact (localS_mul_ne (by norm_num) (by norm_num) (by norm_num) (criticalLine_ne_half ht)
    (localS_denom_ne_zero 2 t) (localS_denom_ne_zero 3 t)).symm

/-- Scheme B for the Cayley channels. -/
noncomputable def localSchemeB (N : ℕ) (s : ℂ) :
    Matrix ({p // p ∈ primesUpTo N} → Fin 2) ({p // p ∈ primesUpTo N} → Fin 2) ℂ :=
  schemeB (fun p => localS p s) N

theorem localSchemeB_mem_unitary (N : ℕ) (t : ℝ) :
    localSchemeB N (criticalLine t) ∈ Matrix.unitaryGroup _ ℂ :=
  schemeB_mem_unitary N fun p _ => localS_mem_unitary p t

theorem det_localS_kronecker (p q : ℕ) (t : ℝ) :
    det (localS p (criticalLine t) ⊗ₖ localS q (criticalLine t)) = 1 := by
  rw [det_kronecker, det_localS p (localS_denom_ne_zero p t),
    det_localS q (localS_denom_ne_zero q t)]
  simp

/-- Scalar scheme A for the Euler ratios: `∏_{p ≤ N} (1 - p^{-s}) / (1 - p^{-(1-s)})`.
**Input**: local Euler factors of `ζ`. No identity with `ζ` is claimed. -/
noncomputable def eulerRatioProduct (N : ℕ) (s : ℂ) : ℂ :=
  ((primesUpTo N).map fun p => eulerRatio p s).prod

theorem norm_eulerRatioProduct_criticalLine (N : ℕ) (t : ℝ) :
    ‖eulerRatioProduct N (criticalLine t)‖ = 1 := by
  rw [eulerRatioProduct, List.norm_prod, List.map_map]
  refine List.prod_eq_one fun x hx => ?_
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hx
  exact norm_eulerRatio_criticalLine (mem_primesUpTo.mp hp).1.one_lt t

end Concrete

end ATNP
