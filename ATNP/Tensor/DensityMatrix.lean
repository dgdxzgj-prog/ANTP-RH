module

public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

/-!
# Finite-dimensional density matrices, partial trace, entropy (Month 06 · Week 04)

Minimal interface for the finite tensor models of Month 07. Everything is finite-dimensional.

1. **States.** `IsDensityMatrix ρ`: positive semidefinite with trace `1`. Product states
   (`IsDensityMatrix.kronecker`) and pure states `|ψ⟩⟨ψ|` (`pureState`,
   `isDensityMatrix_pureState`, idempotent: `pureState_mul_self`).
2. **Partial trace.** `ptrace Y` on `Matrix (m × n) (m × n) ℂ`,
   `(Tr_B Y)_{ij} = ∑_k Y_{(i,k),(j,k)}`: trace preserving (`trace_ptrace`), positivity
   preserving (`posSemidef_ptrace`, as a sum of compressions), `Tr_B (A ⊗ B) = (tr B) A`
   (`ptrace_kronecker`). Same convention and proof route as TauCeti
   `TauCeti/LinearAlgebra/Matrix/Trace/Partial.lean :: Matrix.partialTraceRight`
   (`PosSemidef.partialTraceRight`); not counted as original.
3. **Reduced state on a set of sites.** For `ρ` on `⨂_{p ∈ ι} ℂ^n` (indices `ι → n`) and
   `A ⊆ ι`, `reducedState A ρ` traces out the sites outside `A`
   (via `Equiv.piEquivPiSubtypeProd`); it is a density matrix (`IsDensityMatrix.reducedState`).
4. **Entropy.** `entropy hρ = ∑_i η(λ_i)` (`η = Real.negMulLog`, `λ_i` the eigenvalues of the
   Hermitian `ρ`). Proved: `S ≥ 0` for density matrices (`entropy_nonneg`); `S = 0` for projections
   and pure states (`entropy_eq_zero_of_idempotent`, `entropy_pureState`); for real diagonal
   matrices `S = ∑ η(d_i)` (`entropy_diagonal`, via the characteristic polynomial);
   `S(I/d) = log d` (`entropy_maxMixed`). TauCeti defines the same quantity through the continuous
   functional calculus (`TauCeti/Analysis/Matrix/Entropy.lean :: Matrix.vonNeumannEntropy`, equal to
   ours by `IsHermitian.vonNeumannEntropy_eq_sum_negMulLog`); this project does not depend on it.

**Boundary.** Subadditivity, strong subadditivity, concavity and `S ≤ log d` are **not** proved
here; they are TauCeti theorems
(`PosSemidef.vonNeumannEntropy_le_partialTraceRight_add_partialTraceLeft`,
`PosSemidef.vonNeumannEntropy_strong_subadditivity`, `concaveOn_vonNeumannEntropy`,
`PosSemidef.vonNeumannEntropy_le_log_card`), cited only. No infinite tensor product, no
infinite-dimensional entropy, no information-gain bound.
-/

noncomputable section
namespace ATNP

open Matrix
open scoped Kronecker ComplexOrder

section
variable {m n : Type*} [Fintype m] [Fintype n]

/-- A **density matrix**: positive semidefinite with trace `1`. -/
def IsDensityMatrix (ρ : Matrix n n ℂ) : Prop := ρ.PosSemidef ∧ ρ.trace = 1

theorem IsDensityMatrix.posSemidef {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) : ρ.PosSemidef := h.1

theorem IsDensityMatrix.isHermitian {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) : ρ.IsHermitian :=
  h.1.1

theorem IsDensityMatrix.trace_eq {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) : ρ.trace = 1 := h.2

/-- The partial trace over the second factor, `(Tr_B Y)_{ij} = ∑_k Y_{(i,k),(j,k)}`, written as the
sum of the compressions to the slices `· × {k}`. -/
def ptrace (Y : Matrix (m × n) (m × n) ℂ) : Matrix m m ℂ :=
  ∑ k, Y.submatrix (fun i => (i, k)) (fun i => (i, k))

omit [Fintype m] in
theorem ptrace_apply (Y : Matrix (m × n) (m × n) ℂ) (i j : m) :
    ptrace Y i j = ∑ k, Y (i, k) (j, k) := by
  simp [ptrace, Matrix.sum_apply]

theorem trace_ptrace (Y : Matrix (m × n) (m × n) ℂ) : (ptrace Y).trace = Y.trace := by
  simp only [trace, diag, ptrace_apply, Fintype.sum_prod_type]

omit [Fintype m] in
theorem posSemidef_ptrace {Y : Matrix (m × n) (m × n) ℂ} (hY : Y.PosSemidef) :
    (ptrace Y).PosSemidef :=
  posSemidef_sum _ fun _ _ => hY.submatrix _

omit [Fintype m] in
theorem ptrace_kronecker (A : Matrix m m ℂ) (B : Matrix n n ℂ) :
    ptrace (A ⊗ₖ B) = B.trace • A := by
  ext i j
  simp [ptrace_apply, trace, Finset.sum_mul, mul_comm (A i j)]

theorem IsDensityMatrix.ptrace {ρ : Matrix (m × n) (m × n) ℂ} (h : IsDensityMatrix ρ) :
    IsDensityMatrix (ptrace ρ) :=
  ⟨posSemidef_ptrace h.1, (trace_ptrace ρ).trans h.2⟩

theorem IsDensityMatrix.kronecker {ρ : Matrix m m ℂ} {σ : Matrix n n ℂ} (hρ : IsDensityMatrix ρ)
    (hσ : IsDensityMatrix σ) : IsDensityMatrix (ρ ⊗ₖ σ) :=
  ⟨hρ.1.kronecker hσ.1, by rw [trace_kronecker, hρ.2, hσ.2, one_mul]⟩

/-- The pure state `|ψ⟩⟨ψ|`. -/
def pureState (ψ : n → ℂ) : Matrix n n ℂ := vecMulVec ψ (star ψ)

theorem isDensityMatrix_pureState {ψ : n → ℂ} (hψ : star ψ ⬝ᵥ ψ = 1) :
    IsDensityMatrix (pureState ψ) := by
  refine ⟨posSemidef_vecMulVec_self_star ψ, ?_⟩
  rw [← hψ]
  simp [pureState, trace, vecMulVec_apply, dotProduct, mul_comm]

theorem pureState_mul_self {ψ : n → ℂ} (hψ : star ψ ⬝ᵥ ψ = 1) :
    pureState ψ * pureState ψ = pureState ψ := by
  ext i j
  simp only [pureState, vecMulVec_apply]
  calc ∑ k, ψ i * star ψ k * (ψ k * star ψ j) = ψ i * (star ψ ⬝ᵥ ψ) * star ψ j := by
        simp only [dotProduct, Finset.mul_sum, Finset.sum_mul]
        exact Finset.sum_congr rfl fun k _ => by ring
    _ = ψ i * star ψ j := by rw [hψ, mul_one]

/-- The reduced state on the indices in `A` of a state on `⨂_{p ∈ ι} ℂ^n`. -/
def reducedState {ι : Type*} [Fintype ι] [DecidableEq ι] (A : Set ι) [DecidablePred (· ∈ A)]
    (ρ : Matrix (ι → n) (ι → n) ℂ) : Matrix (A → n) (A → n) ℂ :=
  ptrace (reindex (Equiv.piEquivPiSubtypeProd (· ∈ A) fun _ => n)
    (Equiv.piEquivPiSubtypeProd (· ∈ A) fun _ => n) ρ)

theorem IsDensityMatrix.reducedState {ι : Type*} [Fintype ι] [DecidableEq ι] (A : Set ι)
    [DecidablePred (· ∈ A)] {ρ : Matrix (ι → n) (ι → n) ℂ} (h : IsDensityMatrix ρ) :
    IsDensityMatrix (reducedState A ρ) := by
  refine IsDensityMatrix.ptrace ⟨h.1.submatrix _, ?_⟩
  rw [← h.2]
  simp only [trace, diag, reindex_apply, submatrix_apply]
  exact Equiv.sum_comp _ fun j => ρ j j

/-! ### Entropy -/

variable [DecidableEq n]

/-- The von Neumann entropy `S(ρ) = ∑_i η(λ_i)` of a Hermitian matrix, `η = Real.negMulLog`. -/
def entropy {ρ : Matrix n n ℂ} (hρ : ρ.IsHermitian) : ℝ := ∑ i, Real.negMulLog (hρ.eigenvalues i)

theorem IsDensityMatrix.eigenvalues_le_one {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) (i : n) :
    h.isHermitian.eigenvalues i ≤ 1 := by
  have hs : ∑ j, h.isHermitian.eigenvalues j = 1 := by
    have hc : ((∑ j, h.isHermitian.eigenvalues j : ℝ) : ℂ) = 1 := by
      rw [Complex.ofReal_sum]
      exact h.isHermitian.trace_eq_sum_eigenvalues.symm.trans h.trace_eq
    exact_mod_cast hc
  rw [← hs]
  exact Finset.single_le_sum (fun j _ => h.posSemidef.eigenvalues_nonneg j) (Finset.mem_univ i)

theorem entropy_nonneg {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) : 0 ≤ entropy h.isHermitian :=
  Finset.sum_nonneg fun i _ =>
    Real.negMulLog_nonneg (h.posSemidef.eigenvalues_nonneg i) (h.eigenvalues_le_one i)

theorem eigenvalues_sq_of_idempotent {ρ : Matrix n n ℂ} (hρ : ρ.IsHermitian) (hp : ρ * ρ = ρ)
    (i : n) : hρ.eigenvalues i ^ 2 = hρ.eigenvalues i := by
  set v : n → ℂ := ⇑(hρ.eigenvectorBasis i)
  have hv : v ≠ 0 := (WithLp.ofLp_eq_zero 2).ne.2 (hρ.eigenvectorBasis.orthonormal.ne_zero i)
  have h1 := hρ.mulVec_eigenvectorBasis i
  have h2 : ρ *ᵥ (ρ *ᵥ v) = ρ *ᵥ v := by rw [mulVec_mulVec, hp]
  rw [h1, mulVec_smul, h1, smul_smul] at h2
  have h3 : (hρ.eigenvalues i * hρ.eigenvalues i - hρ.eigenvalues i) • v = 0 := by
    rw [sub_smul, h2, sub_self]
  have := (smul_eq_zero.mp h3).resolve_right hv
  rw [pow_two]
  exact sub_eq_zero.mp this

/-- An idempotent Hermitian matrix (a projection) has entropy `0`. -/
theorem entropy_eq_zero_of_idempotent {ρ : Matrix n n ℂ} (hρ : ρ.IsHermitian) (hp : ρ * ρ = ρ) :
    entropy hρ = 0 := by
  refine Finset.sum_eq_zero fun i _ => ?_
  have h := eigenvalues_sq_of_idempotent hρ hp i
  have : hρ.eigenvalues i = 0 ∨ hρ.eigenvalues i = 1 := by
    have : hρ.eigenvalues i * (hρ.eigenvalues i - 1) = 0 := by rw [mul_sub, ← pow_two, h]; ring
    rcases mul_eq_zero.mp this with h0 | h1
    · exact Or.inl h0
    · exact Or.inr (sub_eq_zero.mp h1)
  rcases this with h0 | h1
  · rw [h0, Real.negMulLog_zero]
  · rw [h1, Real.negMulLog_one]

/-- A pure state has entropy `0`. -/
theorem entropy_pureState {ψ : n → ℂ} (hψ : star ψ ⬝ᵥ ψ = 1) :
    entropy (isDensityMatrix_pureState hψ).isHermitian = 0 :=
  entropy_eq_zero_of_idempotent _ (pureState_mul_self hψ)

/-- The eigenvalues of a real diagonal matrix are its diagonal entries, as a multiset. -/
theorem map_eigenvalues_diagonal (d : n → ℝ) (h : (diagonal fun i => (d i : ℂ)).IsHermitian) :
    Multiset.map h.eigenvalues Finset.univ.val = Multiset.map d Finset.univ.val := by
  have h1 := h.roots_charpoly_eq_eigenvalues
  rw [charpoly_diagonal, Polynomial.roots_prod _ _ (by
    simp [Finset.prod_ne_zero_iff, Polynomial.X_sub_C_ne_zero])] at h1
  have h2 : Multiset.map ((RCLike.ofReal : ℝ → ℂ) ∘ h.eigenvalues) Finset.univ.val =
      Multiset.map ((RCLike.ofReal : ℝ → ℂ) ∘ d) Finset.univ.val := by
    rw [← h1]
    simp [Polynomial.roots_X_sub_C]
  rw [← Multiset.map_map, ← Multiset.map_map] at h2
  exact Multiset.map_injective (RCLike.ofReal_injective (K := ℂ)) h2

/-- The entropy of a real diagonal matrix is `∑ η(d_i)`. -/
theorem entropy_diagonal (d : n → ℝ) (h : (diagonal fun i => (d i : ℂ)).IsHermitian) :
    entropy h = ∑ i, Real.negMulLog (d i) := by
  change (Multiset.map (Real.negMulLog ∘ h.eigenvalues) Finset.univ.val).sum =
    (Multiset.map (Real.negMulLog ∘ d) Finset.univ.val).sum
  rw [← Multiset.map_map, map_eigenvalues_diagonal, Multiset.map_map]

/-- The maximally mixed state `I/d`. -/
def maxMixed : Matrix n n ℂ := diagonal fun _ => (((Fintype.card n : ℝ)⁻¹ : ℝ) : ℂ)

theorem isHermitian_maxMixed : (maxMixed : Matrix n n ℂ).IsHermitian :=
  isHermitian_diagonal_of_self_adjoint _ (by ext; simp)

/-- `S(I/d) = log d`. -/
theorem entropy_maxMixed [Nonempty n] :
    entropy (isHermitian_maxMixed : (maxMixed : Matrix n n ℂ).IsHermitian) =
      Real.log (Fintype.card n) := by
  refine (entropy_diagonal (fun _ => (Fintype.card n : ℝ)⁻¹) isHermitian_maxMixed).trans ?_
  have hc : (Fintype.card n : ℝ) * (Fintype.card n : ℝ)⁻¹ = 1 :=
    mul_inv_cancel₀ (by exact_mod_cast Fintype.card_ne_zero)
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Real.negMulLog, Real.log_inv]
  linear_combination Real.log (Fintype.card n) * hc

end

end ATNP
