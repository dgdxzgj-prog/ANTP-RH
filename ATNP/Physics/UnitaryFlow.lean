module

public import ATNP.Physics.HilbertSpace
public import Mathlib.Algebra.Star.SelfAdjoint
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Analysis.Normed.Algebra.Exponential
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential

@[expose] public section

/-!
# Finite-dimensional unitary flow

For a Hermitian matrix `H` and `t : ℝ`,

`unitaryFlow H t = exp((-t) * I • H)`.

The norm on matrices is Mathlib's L2 operator norm, the operator norm of the map on
`EuclideanSpace ℂ (Fin n)`. The generator is a finite matrix, hence bounded.
Norm-continuity of this path is the finite-dimensional form of strong continuity.
This file does not state Stone's theorem and does not treat an unbounded operator.
-/

namespace ATNP

open Complex
open scoped Matrix.Norms.L2Operator

variable {n : ℕ}

/-- `U(t) = exp(-i t H)` for a square matrix `H`. -/
noncomputable def unitaryFlow (H : Matrix (Fin n) (Fin n) ℂ) (t : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  NormedSpace.exp ((-(t : ℂ) * I) • H)

theorem ofReal_mul_I_mem_skewAdjoint (t : ℝ) : (t : ℂ) * I ∈ skewAdjoint ℂ := by
  rw [skewAdjoint.mem_iff]
  simp [Complex.conj_ofReal, Complex.conj_I, mul_comm]

theorem neg_ofReal_mul_I_mem_skewAdjoint (t : ℝ) : -(t : ℂ) * I ∈ skewAdjoint ℂ := by
  rw [skewAdjoint.mem_iff]
  simp [Complex.conj_ofReal, Complex.conj_I, mul_comm]

theorem unitaryFlow_mem_unitary (H : Matrix (Fin n) (Fin n) ℂ) (hH : H.IsHermitian) (t : ℝ) :
    unitaryFlow H t ∈ unitary (Matrix (Fin n) (Fin n) ℂ) := by
  unfold unitaryFlow
  let +nondep : NormedAlgebra ℚ (Matrix (Fin n) (Fin n) ℂ) :=
    NormedAlgebra.restrictScalars ℚ ℂ _
  refine NormedSpace.exp_mem_unitary_of_mem_skewAdjoint
    (𝔸 := Matrix (Fin n) (Fin n) ℂ) ?_
  rw [skewAdjoint.mem_iff, star_smul, hH.isSelfAdjoint]
  have hr : star (-(t : ℂ) * I) = -(-(t : ℂ) * I) :=
    (skewAdjoint.mem_iff).1 (neg_ofReal_mul_I_mem_skewAdjoint t)
  rw [hr, neg_smul]

theorem unitaryFlow_zero (H : Matrix (Fin n) (Fin n) ℂ) : unitaryFlow H 0 = 1 := by
  unfold unitaryFlow
  simp [NormedSpace.exp_zero]

theorem unitaryFlow_add (H : Matrix (Fin n) (Fin n) ℂ) (t s : ℝ) :
    unitaryFlow H (t + s) = unitaryFlow H t * unitaryFlow H s := by
  unfold unitaryFlow
  let +nondep : NormedAlgebra ℚ (Matrix (Fin n) (Fin n) ℂ) :=
    NormedAlgebra.restrictScalars ℚ ℂ _
  have hcomm : Commute ((-(t : ℂ) * I) • H) ((-(s : ℂ) * I) • H) :=
    ((Commute.refl H).smul_left _).smul_right _
  rw [← NormedSpace.exp_add_of_commute (𝔸 := Matrix (Fin n) (Fin n) ℂ) hcomm]
  congr 1
  simp [ofReal_add, add_mul, add_smul, add_comm]

theorem continuous_unitaryFlow (H : Matrix (Fin n) (Fin n) ℂ) : Continuous (unitaryFlow H) := by
  unfold unitaryFlow
  let +nondep : NormedAlgebra ℚ (Matrix (Fin n) (Fin n) ℂ) :=
    NormedAlgebra.restrictScalars ℚ ℂ _
  refine (NormedSpace.exp_continuous (𝔸 := Matrix (Fin n) (Fin n) ℂ)).comp ?_
  continuity

theorem unitaryFlow_real_diagonal (d : Fin n → ℝ) (t : ℝ) :
    unitaryFlow (Matrix.diagonal (fun i => (d i : ℂ))) t =
      Matrix.diagonal (NormedSpace.exp (fun i => (-(t : ℂ) * I) * (d i : ℂ))) := by
  unfold unitaryFlow
  let +nondep : NormedAlgebra ℚ (Matrix (Fin n) (Fin n) ℂ) :=
    NormedAlgebra.restrictScalars ℚ ℂ _
  have hdiag : (-(t : ℂ) * I) • Matrix.diagonal (fun i => (d i : ℂ)) =
      Matrix.diagonal (fun i => (-(t : ℂ) * I) * (d i : ℂ)) := by
    ext i j
    simp [Matrix.diagonal, smul_eq_mul, mul_assoc]
  rw [hdiag, Matrix.exp_diagonal]

end ATNP
