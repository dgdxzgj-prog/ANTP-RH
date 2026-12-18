module

public import ATNP.Physics.BostConnes
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Module

@[expose] public section

/-!
# Local scattering channels (Month 05 · Week 03)

Finite-dimensional scattering-matrix *models*: no scattering pair `(H, H₀)`, wave operators or
asymptotic completeness are constructed.

Notation: `s = 1/2 + z`; the critical line is `z ∈ iℝ` (`criticalLine t = 1/2 + it`).

1. **Scalar channel (input disclosed).** `eulerRatio p s = (1 - p^{-s}) / (1 - p^{-(1-s)})`.
   This *is* a ratio of local Euler factors of `ζ`; it is an input, not a derivation. On the
   critical line `1 - s = conj s` and `1 - p^{-conj s} = conj (1 - p^{-s})`, so `|eulerRatio| = 1`
   (`norm_eulerRatio_criticalLine`).
2. **Matrix channel (no Euler factor).** For a Hermitian `K` with `K² = c` (`c ≥ 0` real),
   `cayleyS K c z = (1 - z²c)⁻¹ ((1 + z²c) + 2zK)`, which equals `(1 - zK)⁻¹(1 + zK)`
   (`cayleyS_cayley`). Functional equation `S(-z) S(z) = 1`, reflection `S(z)ᴴ = S(conj z)`, hence
   unitarity for `z = it` (`cayleyS_mem_unitary`).
3. **Local generator.** `localGen p = [[log p, 1], [1, -log p]]` uses only the energy
   `E(p) = log p` of Week 1 (`localGen_apply_zero_zero`) and a fixed coupling `1`, a modelling
   choice. `localS p s = cayleyS (localGen p) ((log p)² + 1) (s - 1/2)`:
   unitary on the critical line, `S_p(1-s) S_p(s) = 1`, `S_p(1/2) = 1`.
4. **What the determinant sees.** `det S_p(s) = 1` (`det_localS`): the determinant of this channel
   carries no arithmetic information. Different primes give non-commuting matrices off `s = 1/2`
   (`localS_mul_ne`), so global products must be ordered.

No `ζ`, `ξ` or zeros enter, and nothing is said about spectra. The scalar channel is the only
place where local Euler factors appear, and it is labelled as input.
-/

namespace ATNP
open Matrix ComplexConjugate

/-- The point `1/2 + it` of the critical line. -/
noncomputable def criticalLine (t : ℝ) : ℂ := 1 / 2 + t * Complex.I

theorem one_sub_criticalLine (t : ℝ) : 1 - criticalLine t = conj (criticalLine t) := by
  apply Complex.ext <;> simp [criticalLine]; norm_num

theorem criticalLine_sub_half (t : ℝ) : criticalLine t - 1 / 2 = t * Complex.I := by
  simp [criticalLine]

theorem criticalLine_re (t : ℝ) : (criticalLine t).re = 1 / 2 := by simp [criticalLine]

section Scalar

/-- Inverse local Euler factor `1 - p^{-s}`. **Input**: this is the local factor of `ζ`. -/
noncomputable def localEulerFactorInv (p : ℕ) (s : ℂ) : ℂ := 1 - (p : ℂ) ^ (-s)

/-- `(1 - p^{-s}) / (1 - p^{-(1-s)})`. **Input**: a ratio of local Euler factors of `ζ`. -/
noncomputable def eulerRatio (p : ℕ) (s : ℂ) : ℂ :=
  localEulerFactorInv p s / localEulerFactorInv p (1 - s)

theorem localEulerFactorInv_conj {p : ℕ} (s : ℂ) :
    localEulerFactorInv p (conj s) = conj (localEulerFactorInv p s) := by
  have harg : (p : ℂ).arg ≠ Real.pi := by
    rw [Complex.natCast_arg]; exact Real.pi_pos.ne
  rw [localEulerFactorInv, localEulerFactorInv, map_sub, map_one, ← map_neg,
    Complex.cpow_conj _ _ harg, Complex.conj_natCast]

theorem localEulerFactorInv_ne_zero {p : ℕ} (hp : 1 < p) {s : ℂ} (hs : 0 < s.re) :
    localEulerFactorInv p s ≠ 0 := by
  intro h
  have h1 : (p : ℂ) ^ (-s) = 1 := (sub_eq_zero.mp h).symm
  have h2 := congrArg norm h1
  rw [Complex.norm_natCast_cpow_of_pos (by omega), norm_one, Complex.neg_re] at h2
  have : (p : ℝ) ^ (-s.re) < 1 :=
    Real.rpow_lt_one_of_one_lt_of_neg (by exact_mod_cast hp) (by linarith)
  linarith

/-- Unitarity of the scalar Euler ratio on the critical line. -/
theorem norm_eulerRatio_criticalLine {p : ℕ} (hp : 1 < p) (t : ℝ) :
    ‖eulerRatio p (criticalLine t)‖ = 1 := by
  have h0 := localEulerFactorInv_ne_zero hp (s := criticalLine t)
    (by rw [criticalLine_re]; norm_num)
  rw [eulerRatio, one_sub_criticalLine, localEulerFactorInv_conj, norm_div, Complex.norm_conj,
    div_self (norm_ne_zero_iff.mpr h0)]

end Scalar

section Cayley

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- `S(z) = (1 - z²c)⁻¹ ((1 + z²c) + 2z K)`; for `K² = c` this is `(1 - zK)⁻¹ (1 + zK)`. -/
noncomputable def cayleyS (K : Matrix n n ℂ) (c : ℝ) (z : ℂ) : Matrix n n ℂ :=
  (1 - z ^ 2 * c)⁻¹ • ((1 + z ^ 2 * c) • (1 : Matrix n n ℂ) + (2 * z) • K)

theorem pair_mul {K : Matrix n n ℂ} {c : ℝ} (hK : K * K = (c : ℂ) • 1) (a b a' b' : ℂ) :
    (a • (1 : Matrix n n ℂ) + b • K) * (a' • 1 + b' • K) =
      (a * a' + b * b' * c) • 1 + (a * b' + b * a') • K := by
  simp only [add_mul, mul_add, smul_mul_smul, one_mul, mul_one, hK, smul_smul]
  module

theorem cayleyS_cayley {K : Matrix n n ℂ} {c : ℝ} (hK : K * K = (c : ℂ) • 1) {z : ℂ}
    (hD : 1 - z ^ 2 * c ≠ 0) : (1 - z • K) * cayleyS K c z = 1 + z • K := by
  have e1 : (1 : Matrix n n ℂ) - z • K = (1 : ℂ) • 1 + (-z) • K := by module
  have e2 : (1 : Matrix n n ℂ) + z • K = (1 : ℂ) • 1 + z • K := by module
  rw [cayleyS, mul_smul_comm, e1, e2, pair_mul hK, smul_add, smul_smul, smul_smul]
  congr 2 <;> field_simp <;> ring

theorem cayleyS_neg_mul {K : Matrix n n ℂ} {c : ℝ} (hK : K * K = (c : ℂ) • 1) {z : ℂ}
    (hD : 1 - z ^ 2 * c ≠ 0) : cayleyS K c (-z) * cayleyS K c z = 1 := by
  rw [cayleyS, cayleyS, smul_mul_smul, pair_mul hK]
  have h1 : (1 + (-z) ^ 2 * c) * (1 + z ^ 2 * c) + 2 * -z * (2 * z) * c = (1 - z ^ 2 * c) ^ 2 := by
    ring
  have h2 : (1 + (-z) ^ 2 * (c : ℂ)) * (2 * z) + 2 * -z * (1 + z ^ 2 * c) = 0 := by ring
  rw [h1, h2, zero_smul, add_zero, smul_smul, neg_sq]
  field_simp
  simp

omit [Fintype n] in
theorem cayleyS_conjTranspose {K : Matrix n n ℂ} (hK : Kᴴ = K) (c : ℝ) (z : ℂ) :
    (cayleyS K c z)ᴴ = cayleyS K c (conj z) := by
  simp [cayleyS, conjTranspose_smul, conjTranspose_add, hK]

omit [Fintype n] in
theorem cayleyS_zero (K : Matrix n n ℂ) (c : ℝ) : cayleyS K c 0 = 1 := by
  simp [cayleyS]

theorem cayleyS_mem_unitary {K : Matrix n n ℂ} {c : ℝ} (hc : 0 ≤ c) (hK : Kᴴ = K)
    (hKK : K * K = (c : ℂ) • 1) (t : ℝ) :
    cayleyS K c (t * Complex.I) ∈ Matrix.unitaryGroup n ℂ := by
  rw [Matrix.mem_unitaryGroup_iff', star_eq_conjTranspose, cayleyS_conjTranspose hK]
  have hconj : conj ((t : ℂ) * Complex.I) = -(t * Complex.I) := by simp
  rw [hconj]
  refine cayleyS_neg_mul hKK ?_
  have : 1 - ((t : ℂ) * Complex.I) ^ 2 * c = ((1 + t ^ 2 * c : ℝ) : ℂ) := by
    push_cast; ring_nf; rw [Complex.I_sq]; ring
  rw [this]; exact_mod_cast (by positivity : (0 : ℝ) < 1 + t ^ 2 * c).ne'

end Cayley

section Local

/-- `[[a, 1], [1, -a]]` for real `a`. -/
def genOf (a : ℝ) : Matrix (Fin 2) (Fin 2) ℂ := !![(a : ℂ), 1; 1, -(a : ℂ)]

theorem genOf_conjTranspose (a : ℝ) : (genOf a)ᴴ = genOf a := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [genOf]

theorem genOf_mul_self (a : ℝ) : genOf a * genOf a = ((a ^ 2 + 1 : ℝ) : ℂ) • 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [genOf, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- Local generator `K_p = [[log p, 1], [1, -log p]]` built from the energy `E(p) = log p`. -/
noncomputable def localGen (p : ℕ) : Matrix (Fin 2) (Fin 2) ℂ := genOf (Real.log p)

/-- Check: the diagonal entry of `K_p` is the Week 1 energy `E(p)`. -/
theorem localGen_apply_zero_zero (p : ℕ+) : localGen p 0 0 = (arithEnergy p : ℂ) := by
  simp [localGen, genOf, arithEnergy]

/-- `K_p² = c_p`, `c_p = (log p)² + 1`. -/
noncomputable def localGenSq (p : ℕ) : ℝ := Real.log p ^ 2 + 1

theorem localGen_conjTranspose (p : ℕ) : (localGen p)ᴴ = localGen p := genOf_conjTranspose _

theorem localGen_mul_self (p : ℕ) : localGen p * localGen p = (localGenSq p : ℂ) • 1 :=
  genOf_mul_self _

theorem localGenSq_pos (p : ℕ) : 0 < localGenSq p := by unfold localGenSq; positivity

/-- Local scattering matrix `S_p(s)`, `z = s - 1/2`. No Euler factor enters. -/
noncomputable def localS (p : ℕ) (s : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  cayleyS (localGen p) (localGenSq p) (s - 1 / 2)

theorem localS_mem_unitary (p : ℕ) (t : ℝ) :
    localS p (criticalLine t) ∈ Matrix.unitaryGroup (Fin 2) ℂ := by
  rw [localS, criticalLine_sub_half]
  exact cayleyS_mem_unitary (localGenSq_pos p).le (localGen_conjTranspose p) (localGen_mul_self p) t

theorem localS_one_sub_mul (p : ℕ) {s : ℂ} (hD : 1 - (s - 1 / 2) ^ 2 * localGenSq p ≠ 0) :
    localS p (1 - s) * localS p s = 1 := by
  rw [localS, localS, show 1 - s - 1 / 2 = -(s - 1 / 2) by ring]
  exact cayleyS_neg_mul (localGen_mul_self p) hD

theorem localS_conjTranspose (p : ℕ) (s : ℂ) : (localS p s)ᴴ = localS p (conj s) := by
  rw [localS, localS, cayleyS_conjTranspose (localGen_conjTranspose p)]
  congr 1; rw [map_sub, map_div₀, map_one, map_ofNat]

theorem localS_half (p : ℕ) : localS p (1 / 2) = 1 := by
  simp [localS, cayleyS_zero]

theorem localS_apply (p : ℕ) (s : ℂ) :
    localS p s = (1 - (s - 1 / 2) ^ 2 * localGenSq p)⁻¹ •
      !![1 + (s - 1 / 2) ^ 2 * localGenSq p + 2 * (s - 1 / 2) * Real.log p, 2 * (s - 1 / 2);
        2 * (s - 1 / 2), 1 + (s - 1 / 2) ^ 2 * localGenSq p - 2 * (s - 1 / 2) * Real.log p] := by
  rw [localS, cayleyS]
  congr 1
  ext i j; fin_cases i <;> fin_cases j <;> simp [localGen, genOf, sub_eq_add_neg]

/-- The determinant carries no arithmetic information: `det S_p(s) = 1`. -/
theorem det_localS (p : ℕ) {s : ℂ} (hD : 1 - (s - 1 / 2) ^ 2 * localGenSq p ≠ 0) :
    det (localS p s) = 1 := by
  rw [localS_apply, det_smul, det_fin_two_of, Fintype.card_fin]
  set z := s - 1 / 2
  have hc : ((localGenSq p : ℝ) : ℂ) = (Real.log p : ℂ) ^ 2 + 1 := by simp [localGenSq]
  rw [hc] at hD ⊢
  set L := (Real.log p : ℂ)
  rw [show (1 + z ^ 2 * (L ^ 2 + 1) + 2 * z * L) * (1 + z ^ 2 * (L ^ 2 + 1) - 2 * z * L) -
      2 * z * (2 * z) = (1 - z ^ 2 * (L ^ 2 + 1)) ^ 2 by ring, inv_pow,
    inv_mul_cancel₀ (pow_ne_zero 2 hD)]

theorem commutator_pair (K K' : Matrix (Fin 2) (Fin 2) ℂ) (a b a' b' : ℂ) :
    (a • (1 : Matrix (Fin 2) (Fin 2) ℂ) + b • K) * (a' • 1 + b' • K') -
      (a' • 1 + b' • K') * (a • 1 + b • K) = (b * b') • (K * K' - K' * K) := by
  simp only [add_mul, mul_add, smul_mul_smul, one_mul, mul_one, smul_sub]
  rw [mul_comm b' b]
  module

theorem genOf_commutator_apply (a b : ℝ) :
    (genOf a * genOf b - genOf b * genOf a) 0 1 = 2 * ((a : ℂ) - b) := by
  simp [genOf]; ring

theorem localS_eq_pair (p : ℕ) (s : ℂ) :
    localS p s =
      ((1 - (s - 1 / 2) ^ 2 * localGenSq p)⁻¹ * (1 + (s - 1 / 2) ^ 2 * localGenSq p)) • 1 +
      ((1 - (s - 1 / 2) ^ 2 * localGenSq p)⁻¹ * (2 * (s - 1 / 2))) • localGen p := by
  rw [localS, cayleyS, smul_add, smul_smul, smul_smul]

/-- Different primes give non-commuting local matrices off `s = 1/2`. -/
theorem localS_mul_ne {p q : ℕ} (hp : 0 < p) (hq : 0 < q) (hpq : p ≠ q) {s : ℂ}
    (hs : s ≠ 1 / 2) (hDp : 1 - (s - 1 / 2) ^ 2 * localGenSq p ≠ 0)
    (hDq : 1 - (s - 1 / 2) ^ 2 * localGenSq q ≠ 0) :
    localS p s * localS q s ≠ localS q s * localS p s := by
  intro h
  have h0 := sub_eq_zero.mpr h
  rw [localS_eq_pair, localS_eq_pair, commutator_pair] at h0
  have h01 := congrFun (congrFun h0 0) 1
  rw [Matrix.smul_apply, localGen, localGen, genOf_commutator_apply, smul_eq_mul,
    Matrix.zero_apply] at h01
  have hz : s - 1 / 2 ≠ 0 := sub_ne_zero.mpr hs
  have hlog : (Real.log p : ℂ) - Real.log q ≠ 0 := by
    rw [sub_ne_zero]
    intro e
    have := Real.log_injOn_pos (Set.mem_Ioi.mpr (Nat.cast_pos.mpr hp))
      (Set.mem_Ioi.mpr (Nat.cast_pos.mpr hq)) (by exact_mod_cast e)
    exact hpq (by exact_mod_cast this)
  have : (1 - (s - 1 / 2) ^ 2 * (localGenSq p : ℂ))⁻¹ * (2 * (s - 1 / 2)) *
      ((1 - (s - 1 / 2) ^ 2 * (localGenSq q : ℂ))⁻¹ * (2 * (s - 1 / 2))) *
        (2 * ((Real.log p : ℂ) - Real.log q)) ≠ 0 := by
    have h2 : (2 : ℂ) ≠ 0 := two_ne_zero
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (inv_ne_zero hDp) (mul_ne_zero h2 hz))
      (mul_ne_zero (inv_ne_zero hDq) (mul_ne_zero h2 hz))) (mul_ne_zero h2 hlog)
  exact this h01

end Local

end ATNP
