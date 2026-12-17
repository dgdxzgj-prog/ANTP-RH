module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.Spectrum
public import Mathlib.Analysis.Matrix.Hermitian
public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.LinearAlgebra.Matrix.Hermitian

@[expose] public section

/-!
# Finite-dimensional complex Hilbert space

This file does not rebuild functional analysis. It names Mathlib's objects and records
the finite-dimensional facts used later.

`LinearMap.IsSymmetric` means `⟪T x, y⟫ = ⟪x, T y⟫` for an operator defined on the whole
space. `IsSymmetric.continuous` is the Hellinger–Toeplitz theorem: such an operator on a
complete space is bounded. That statement does not apply to an operator defined only on a
dense subspace, and it is not essential self-adjointness.
-/

namespace ATNP

open scoped ComplexConjugate

/-- The standard complex Euclidean space of dimension `n`. -/
abbrev FiniteHilbert (n : ℕ) := EuclideanSpace ℂ (Fin n)

theorem finiteHilbert_inner_conj_symm (n : ℕ) (x y : FiniteHilbert n) :
    conj (inner ℂ x y) = inner ℂ y x :=
  inner_conj_symm y x

theorem finiteHilbert_norm_sq (n : ℕ) (x : FiniteHilbert n) :
    ‖x‖ ^ 2 = RCLike.re (inner ℂ x x) :=
  InnerProductSpace.norm_sq_eq_re_inner (𝕜 := ℂ) x

theorem finiteHilbert_complete (n : ℕ) : CompleteSpace (FiniteHilbert n) :=
  inferInstance

theorem finiteHilbert_finiteDimensional (n : ℕ) :
    FiniteDimensional ℂ (FiniteHilbert n) :=
  inferInstance

/-- A real diagonal matrix is Hermitian. The index type `Fin n` records that the dimension
is finite. -/
theorem real_diagonal_isHermitian {n : ℕ} (d : Fin n → ℝ) :
    (Matrix.diagonal (fun i => (d i : ℂ))).IsHermitian := by
  rw [Matrix.isHermitian_diagonal_iff]
  intro i
  simp [IsSelfAdjoint, Complex.conj_ofReal]

/-- An eigenvalue of a Hermitian matrix, viewed as an operator on Euclidean space, is fixed
by complex conjugation. The eigenvalue supplied by `Matrix.IsHermitian.eigenvalues` is
already a real number; this lemma is the conjugation form of the same fact. -/
theorem hermitian_eigenvalue_conj_eq {n : ℕ} {A : Matrix (Fin n) (Fin n) ℂ}
    (hA : A.IsHermitian) {μ : ℂ} (hμ : Module.End.HasEigenvalue A.toEuclideanLin μ) :
    conj μ = μ :=
  (Matrix.isSymmetric_toEuclideanLin_iff.mpr hA).conj_eigenvalue_eq_self hμ

theorem hermitian_eigenvalues_mem_real_spectrum {n : ℕ} {A : Matrix (Fin n) (Fin n) ℂ}
    (hA : A.IsHermitian) (i : Fin n) : hA.eigenvalues i ∈ spectrum ℝ A :=
  hA.eigenvalues_mem_spectrum_real i

/-- Finite-dimensional spectral theorem: a Hermitian matrix is the unitary conjugate of the
real diagonal of its eigenvalues. This is Mathlib's `Matrix.IsHermitian.spectral_theorem`.

Three layers stay separate. `hermitian_eigenvalue_conj_eq` says each eigenvalue is fixed by
conjugation. `hermitian_eigenvalues_mem_real_spectrum` places the chosen eigenvalues in
`spectrum ℝ`. This theorem is the unitary diagonalization. It is not an unbounded spectral
theorem, not Stone's theorem, and not a statement about zeros of `riemannZeta`. -/
theorem hermitian_spectral_theorem {n : ℕ} {A : Matrix (Fin n) (Fin n) ℂ}
    (hA : A.IsHermitian) :
    A = Unitary.conjStarAlgAut ℂ (Matrix (Fin n) (Fin n) ℂ) hA.eigenvectorUnitary
      (Matrix.diagonal (RCLike.ofReal ∘ hA.eigenvalues)) :=
  hA.spectral_theorem

/-- Hellinger–Toeplitz, cited from Mathlib. `T` is defined on every vector of `E`. -/
theorem symmetric_on_complete_space_continuous
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {T : E →ₗ[ℂ] E} (hT : T.IsSymmetric) : Continuous T :=
  hT.continuous

end ATNP
