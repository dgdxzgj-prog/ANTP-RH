module

public import ATNP.Physics.BostConnes
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.PSeries
public import Mathlib.Analysis.PSeriesComplex
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.NumberTheory.EulerProduct.DirichletLSeries

@[expose] public section

/-!
# Truncated arithmetic Hamiltonian, partition function, Euler products (Month 05 · Week 02)

1. **Partition function.** `partitionFn β N = Z_N(β) = ∑_{n=1}^{N} n^{-β}` (real `β`), monotone in
   `N`, positive for `N ≥ 1`. For `β > 1`, `Z_N(β) → ζ(β)` (`tendsto_partitionFn_riemannZeta`, via
   Mathlib `zeta_eq_tsum_one_div_nat_add_one_cpow`; real axis only, no analytic continuation).
2. **Euler products, three layers.** (i) finite prime set, `β > 0`:
   `∑_{n s-factored} n^{-β} = ∏_{p ∈ s} (1 - p^{-β})⁻¹`, absolutely convergent
   (`hasSum_factoredNumbers_eulerFactor`); (ii) truncation comparison
   `Z_N(β) ≤ ∏_{p ≤ N} (1 - p^{-β})⁻¹` (`β > 0`) and `≤ ∑ n^{-β} = ζ(β)` (`β > 1`);
   (iii) the infinite product is Mathlib's `riemannZeta_eulerProduct`, read at real `β`.
3. **Truncated Hamiltonian.** `truncEnergy N = diag(log 1, …, log N)` on `ℂ^N` (as a real matrix),
   `exp(-β H_N) = diag(n^{-β})`, `tr exp(-β H_N) = Z_N(β)`.
4. **Finite Gibbs state.** `gibbsState β A = tr(e^{-βH_N} A) / Z_N(β)`: linear, `ω(1) = 1`,
   `ω(A^* A) ≥ 0`; invariant under `truncEvolution`; finite-dimensional KMS identity
   `ω(A B) = ω(B σ_{iβ}(A))` (`gibbsState_kms`). This is a statement about `N × N` matrices; it is
   **not** the classification of KMS states of the Bost–Connes system.
   Week 3 (review of Week 2): `σ_z(A) = e^{izH_N} A e^{-izH_N}` for all complex `z`
   (`truncEvolution_eq_conj`, real case `truncEvolution_real_eq_conj`); real time preserves `ᴴ`
   (`truncEvolution_conjTranspose`); finite-dimensional uniqueness: a linear functional with
   `ω(1) = 1` satisfying the KMS identity is `gibbsState` (`eq_gibbsState_of_kms`; positivity not
   assumed). Still finite-dimensional matrices only.
5. **`ℓ²(ℕ+)`.** `diagUnitary t` is a linear isometric equivalence of all of `ℓ²(ℕ+)` with
   `U_t e_n = n^{it} e_n`; group law, compatibility with the finitely supported `diagEvolution`,
   strong continuity (`continuous_diagUnitary_apply`, dominated convergence). The unbounded
   Hamiltonian `H`, its domain, and `U_t = e^{itH}` are **not** constructed.

Nothing here concerns the zeros of `ζ`: `ζ(β)` appears only for real `β > 1`.
-/

namespace ATNP


open Filter Topology

/-- `Z_N(β) = ∑_{n=1}^{N} n^{-β}`. -/
noncomputable def partitionFn (β : ℝ) (N : ℕ) : ℝ :=
  ∑ n ∈ Finset.range N, ((n : ℝ) + 1) ^ (-β)

theorem partitionFn_mono (β : ℝ) : Monotone (partitionFn β) := fun M N h =>
  Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono h)
    fun n _ _ => Real.rpow_nonneg (by positivity) _

theorem partitionFn_pos (β : ℝ) {N : ℕ} (hN : 0 < N) : 0 < partitionFn β N :=
  Finset.sum_pos (fun n _ => Real.rpow_pos_of_pos (by positivity) _)
    (Finset.nonempty_range_iff.mpr hN.ne')

theorem tendsto_partitionFn_riemannZeta {β : ℝ} (hβ : 1 < β) :
    Tendsto (fun N => (partitionFn β N : ℂ)) atTop (𝓝 (riemannZeta β)) := by
  have hs : 1 < (β : ℂ).re := by simpa using hβ
  rw [zeta_eq_tsum_one_div_nat_add_one_cpow hs]
  have hsum : Summable (fun n : ℕ => 1 / ((n : ℂ) + 1) ^ (β : ℂ)) := by
    have := (Complex.summable_one_div_nat_cpow.mpr hs)
    exact (summable_nat_add_iff 1).mpr this |>.congr fun n => by push_cast; rfl
  refine (hsum.hasSum.tendsto_sum_nat).congr fun N => ?_
  simp only [partitionFn]
  push_cast
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [one_div, ← Complex.cpow_neg, ← Complex.ofReal_natCast, ← Complex.ofReal_one,
    ← Complex.ofReal_add, ← Complex.ofReal_neg, Complex.ofReal_cpow (by positivity)]

/-- `n ↦ n^{-β}` as a monoid hom (`0 ↦ 0` for `β ≠ 0`). -/
noncomputable def rpowNegHom (β : ℝ) : ℕ →* ℝ where
  toFun n := (n : ℝ) ^ (-β)
  map_one' := by simp
  map_mul' m n := by push_cast; exact Real.mul_rpow (by positivity) (by positivity)

theorem hasSum_factoredNumbers_eulerFactor {β : ℝ} (hβ : 0 < β) (s : Finset ℕ) :
    HasSum (fun m : Nat.factoredNumbers s => ((m : ℕ) : ℝ) ^ (-β))
      (∏ p ∈ s with p.Prime, (1 - (p : ℝ) ^ (-β))⁻¹) := by
  have h : ∀ {p : ℕ}, p.Prime → ‖rpowNegHom β p‖ < 1 := by
    intro p hp
    simp only [rpowNegHom, MonoidHom.coe_mk, OneHom.coe_mk, Real.norm_eq_abs]
    rw [abs_of_nonneg (by positivity)]
    exact Real.rpow_lt_one_of_one_lt_of_neg (by exact_mod_cast hp.one_lt) (by linarith)
  exact (EulerProduct.summable_and_hasSum_factoredNumbers_prod_filter_prime_geometric h s).2

theorem hasSum_smoothNumbers_eulerFactor {β : ℝ} (hβ : 0 < β) (N : ℕ) :
    HasSum ((N.smoothNumbers).indicator fun m : ℕ => (m : ℝ) ^ (-β))
      (∏ p ∈ N.primesBelow, (1 - (p : ℝ) ^ (-β))⁻¹) := by
  have h : ∀ {p : ℕ}, p.Prime → ‖rpowNegHom β p‖ < 1 := by
    intro p hp
    simp only [rpowNegHom, MonoidHom.coe_mk, OneHom.coe_mk, Real.norm_eq_abs]
    rw [abs_of_nonneg (by positivity)]
    exact Real.rpow_lt_one_of_one_lt_of_neg (by exact_mod_cast hp.one_lt) (by linarith)
  exact hasSum_subtype_iff_indicator.mp
    (EulerProduct.summable_and_hasSum_smoothNumbers_prod_primesBelow_geometric h N).2

theorem partitionFn_eq_sum_Ico (β : ℝ) (N : ℕ) :
    partitionFn β N = ∑ m ∈ Finset.Ico 1 (N + 1), (m : ℝ) ^ (-β) := by
  rw [partitionFn, Finset.sum_Ico_eq_sum_range]
  simp [add_comm]

/-- `Z_N(β) ≤ ∏_{p ≤ N} (1 - p^{-β})⁻¹` for `β > 0`. -/
theorem partitionFn_le_eulerProduct {β : ℝ} (hβ : 0 < β) (N : ℕ) :
    partitionFn β N ≤ ∏ p ∈ (N + 1).primesBelow, (1 - (p : ℝ) ^ (-β))⁻¹ := by
  have H := hasSum_smoothNumbers_eulerFactor hβ (N + 1)
  rw [partitionFn_eq_sum_Ico]
  calc ∑ m ∈ Finset.Ico 1 (N + 1), (m : ℝ) ^ (-β)
      = ∑ m ∈ Finset.Ico 1 (N + 1), ((N + 1).smoothNumbers.indicator
          (fun m : ℕ => (m : ℝ) ^ (-β)) m) := by
        refine Finset.sum_congr rfl fun m hm => ?_
        rw [Finset.mem_Ico] at hm
        rw [Set.indicator_of_mem (Nat.mem_smoothNumbers_of_lt hm.1 hm.2)]
    _ ≤ _ := sum_le_hasSum _ (fun m _ => Set.indicator_nonneg
          (fun m _ => Real.rpow_nonneg (Nat.cast_nonneg m) _) m) H

theorem hasSum_rpow_neg {β : ℝ} (hβ : 1 < β) :
    HasSum (fun n : ℕ => (n : ℝ) ^ (-β)) (∑' n : ℕ, (n : ℝ) ^ (-β)) := by
  refine (Summable.hasSum ?_)
  simpa [Real.rpow_neg (Nat.cast_nonneg _)] using Real.summable_nat_rpow_inv.mpr hβ

/-- The real series `∑ n^{-β}` is `ζ(β)` for `β > 1`. -/
theorem ofReal_tsum_rpow_neg {β : ℝ} (hβ : 1 < β) :
    ((∑' n : ℕ, (n : ℝ) ^ (-β) : ℝ) : ℂ) = riemannZeta β := by
  have hs : 1 < (β : ℂ).re := by simpa using hβ
  rw [zeta_eq_tsum_one_div_nat_cpow hs, Complex.ofReal_tsum]
  refine tsum_congr fun n => ?_
  rw [one_div, ← Complex.cpow_neg, ← Complex.ofReal_natCast, ← Complex.ofReal_neg,
    Complex.ofReal_cpow (Nat.cast_nonneg n)]

/-- `∏_{p < N} (1 - p^{-β})⁻¹ ≤ ∑ n^{-β}` for `β > 1`. -/
theorem eulerProduct_le_tsum {β : ℝ} (hβ : 1 < β) (N : ℕ) :
    ∏ p ∈ N.primesBelow, (1 - (p : ℝ) ^ (-β))⁻¹ ≤ ∑' n : ℕ, (n : ℝ) ^ (-β) :=
  hasSum_le (fun m => Set.indicator_le_self' (fun m _ => Real.rpow_nonneg (Nat.cast_nonneg m) _) m)
    (hasSum_smoothNumbers_eulerFactor (by linarith) N) (hasSum_rpow_neg hβ)

/-- The infinite layer, from Mathlib `riemannZeta_eulerProduct` (`Re s > 1`), read at real `β`. -/
theorem tendsto_eulerProduct_riemannZeta {β : ℝ} (hβ : 1 < β) :
    Tendsto (fun N : ℕ => ((∏ p ∈ N.primesBelow, (1 - (p : ℝ) ^ (-β))⁻¹ : ℝ) : ℂ)) atTop
      (𝓝 (riemannZeta β)) := by
  have hs : 1 < (β : ℂ).re := by simpa using hβ
  refine (riemannZeta_eulerProduct hs).congr fun N => ?_
  push_cast
  refine Finset.prod_congr rfl fun p _ => ?_
  rw [← Complex.ofReal_natCast, ← Complex.ofReal_neg, Complex.ofReal_cpow (Nat.cast_nonneg p)]

/-- Check: `Z_1(β) = 1`. -/
theorem partitionFn_one (β : ℝ) : partitionFn β 1 = 1 := by simp [partitionFn]

/-- Check: `Z_N(0) = N`. -/
theorem partitionFn_zero_left (N : ℕ) : partitionFn 0 N = N := by simp [partitionFn]

section Matrix

open Matrix

variable {N : ℕ}

/-- `E` on the basis index `j ∈ Fin N`, standing for `n = j + 1`. -/
noncomputable def truncLevel (j : Fin N) : ℝ := Real.log ((j : ℝ) + 1)

/-- `H_N = diag(log 1, …, log N)`. -/
noncomputable def truncEnergy (N : ℕ) : Matrix (Fin N) (Fin N) ℝ := diagonal truncLevel

/-- Gibbs weights `n^{-β}`, `n = j + 1`. -/
noncomputable def gibbsWeight (β : ℝ) (j : Fin N) : ℝ := ((j : ℝ) + 1) ^ (-β)

theorem gibbsWeight_pos (β : ℝ) (j : Fin N) : 0 < gibbsWeight β j :=
  Real.rpow_pos_of_pos (by positivity) _

theorem exp_neg_smul_truncEnergy (β : ℝ) :
    NormedSpace.exp (-(β • truncEnergy N)) = diagonal (gibbsWeight β) := by
  rw [truncEnergy, ← Matrix.diagonal_smul, diagonal_neg, exp_diagonal]
  congr 1
  funext j
  rw [Pi.coe_exp, ← Real.exp_eq_exp_ℝ, gibbsWeight, Real.rpow_def_of_pos (by positivity)]
  simp [truncLevel, mul_comm]

theorem trace_gibbsWeight (β : ℝ) :
    trace (diagonal (gibbsWeight β : Fin N → ℝ)) = partitionFn β N := by
  rw [trace_diagonal, partitionFn, ← Fin.sum_univ_eq_sum_range (fun n => ((n : ℝ) + 1) ^ (-β))]
  rfl

theorem trace_exp_neg_smul_truncEnergy (β : ℝ) :
    trace (NormedSpace.exp (-(β • truncEnergy N))) = partitionFn β N := by
  rw [exp_neg_smul_truncEnergy, trace_gibbsWeight]

/-- `ω_{β,N}(A) = tr(e^{-β H_N} A) / Z_N(β)` on `N × N` complex matrices. -/
noncomputable def gibbsState (β : ℝ) (A : Matrix (Fin N) (Fin N) ℂ) : ℂ :=
  (∑ j, (gibbsWeight β j : ℂ) * A j j) / (partitionFn β N : ℂ)

theorem gibbsState_eq_trace (β : ℝ) (A : Matrix (Fin N) (Fin N) ℂ) :
    gibbsState β A = trace (diagonal (fun j => (gibbsWeight β j : ℂ)) * A) / (partitionFn β N : ℂ) := by
  simp [gibbsState, trace, diagonal_mul]

theorem gibbsState_add (β : ℝ) (A B : Matrix (Fin N) (Fin N) ℂ) :
    gibbsState β (A + B) = gibbsState β A + gibbsState β B := by
  simp only [gibbsState, Matrix.add_apply, mul_add, Finset.sum_add_distrib, add_div]

theorem gibbsState_smul (β : ℝ) (c : ℂ) (A : Matrix (Fin N) (Fin N) ℂ) :
    gibbsState β (c • A) = c * gibbsState β A := by
  simp only [gibbsState, Matrix.smul_apply, smul_eq_mul, mul_div_assoc', Finset.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun j _ => by ring

theorem gibbsState_one (β : ℝ) (hN : 0 < N) : gibbsState β (1 : Matrix (Fin N) (Fin N) ℂ) = 1 := by
  have hZ : (partitionFn β N : ℂ) ≠ 0 := by exact_mod_cast (partitionFn_pos β hN).ne'
  rw [gibbsState, div_eq_one_iff_eq hZ, ← trace_gibbsWeight]
  simp [trace_diagonal]

open ComplexOrder in
theorem gibbsState_conjTranspose_mul_self_nonneg (β : ℝ) (hN : 0 < N)
    (A : Matrix (Fin N) (Fin N) ℂ) : 0 ≤ gibbsState β (Aᴴ * A) := by
  have hval : gibbsState β (Aᴴ * A) =
      ((∑ j, gibbsWeight β j * ∑ k, ‖A k j‖ ^ 2) / partitionFn β N : ℝ) := by
    simp only [gibbsState, Matrix.mul_apply, conjTranspose_apply]
    push_cast
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Complex.star_def, ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq]
    push_cast; ring
  rw [hval]
  exact Complex.zero_le_real.mpr (div_nonneg (Finset.sum_nonneg fun j _ =>
    mul_nonneg (gibbsWeight_pos β j).le (Finset.sum_nonneg fun k _ => by positivity))
    (partitionFn_pos β hN).le)

/-- `σ_z` on `N × N` matrices: the `(j, k)` entry is multiplied by `exp(i z (E_j - E_k))`.
For real `z = t` this is `A ↦ e^{itH_N} A e^{-itH_N}`; `z = iβ` is its analytic continuation. -/
noncomputable def truncEvolution (z : ℂ) (A : Matrix (Fin N) (Fin N) ℂ) : Matrix (Fin N) (Fin N) ℂ :=
  of fun j k => Complex.exp (z * Complex.I * ((truncLevel j : ℂ) - truncLevel k)) * A j k

theorem truncEvolution_zero (A : Matrix (Fin N) (Fin N) ℂ) : truncEvolution 0 A = A := by
  ext j k; simp [truncEvolution]

theorem truncEvolution_add (z w : ℂ) (A : Matrix (Fin N) (Fin N) ℂ) :
    truncEvolution (z + w) A = truncEvolution z (truncEvolution w A) := by
  ext j k
  simp only [truncEvolution, of_apply, ← mul_assoc, ← Complex.exp_add]
  congr 2; ring

theorem truncEvolution_mul (z : ℂ) (A B : Matrix (Fin N) (Fin N) ℂ) :
    truncEvolution z (A * B) = truncEvolution z A * truncEvolution z B := by
  ext j k
  simp only [truncEvolution, of_apply, Matrix.mul_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  have : Complex.exp (z * Complex.I * ((truncLevel j : ℂ) - truncLevel k)) =
      Complex.exp (z * Complex.I * ((truncLevel j : ℂ) - truncLevel l)) *
        Complex.exp (z * Complex.I * ((truncLevel l : ℂ) - truncLevel k)) := by
    rw [← Complex.exp_add]; congr 1; ring
  rw [this]; ring

theorem gibbsState_truncEvolution (β : ℝ) (z : ℂ) (A : Matrix (Fin N) (Fin N) ℂ) :
    gibbsState β (truncEvolution z A) = gibbsState β A := by
  simp [gibbsState, truncEvolution]

theorem exp_truncEvolution_I_mul (β : ℝ) (j k : Fin N) :
    Complex.exp ((β : ℂ) * Complex.I * Complex.I * ((truncLevel j : ℂ) - truncLevel k)) =
      (gibbsWeight β j / gibbsWeight β k : ℝ) := by
  rw [gibbsWeight, gibbsWeight, Real.rpow_def_of_pos (by positivity),
    Real.rpow_def_of_pos (by positivity), ← Real.exp_sub, Complex.ofReal_exp]
  congr 1
  rw [mul_assoc (β : ℂ) Complex.I Complex.I, Complex.I_mul_I]
  simp only [truncLevel]
  push_cast; ring

/-- Finite-dimensional KMS identity: `ω(A B) = ω(B σ_{iβ}(A))`. -/
theorem gibbsState_kms (β : ℝ) (A B : Matrix (Fin N) (Fin N) ℂ) :
    gibbsState β (A * B) = gibbsState β (B * truncEvolution ((β : ℂ) * Complex.I) A) := by
  simp only [gibbsState, Matrix.mul_apply, truncEvolution, of_apply, exp_truncEvolution_I_mul]
  congr 1
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
  have hk : (gibbsWeight β k : ℂ) ≠ 0 := by exact_mod_cast (gibbsWeight_pos β k).ne'
  have hj : (gibbsWeight β j : ℂ) ≠ 0 := by exact_mod_cast (gibbsWeight_pos β j).ne'
  push_cast
  field_simp

/-- Check: at `β = 0` the Gibbs state is the normalised trace. -/
theorem gibbsState_zero (A : Matrix (Fin N) (Fin N) ℂ) :
    gibbsState 0 A = trace A / N := by
  simp [gibbsState, gibbsWeight, partitionFn_zero_left, trace]

/-- `H_N` as a complex diagonal matrix. -/
noncomputable def truncEnergyC (N : ℕ) : Matrix (Fin N) (Fin N) ℂ :=
  diagonal fun j => (truncLevel j : ℂ)

theorem exp_smul_truncEnergyC (z : ℂ) :
    NormedSpace.exp (z • truncEnergyC N) = diagonal fun j => Complex.exp (z * truncLevel j) := by
  rw [truncEnergyC, ← Matrix.diagonal_smul, exp_diagonal]
  congr 1; funext j
  rw [Pi.coe_exp, ← Complex.exp_eq_exp_ℂ]; rfl

/-- `σ_z(A) = e^{izH_N} A e^{-izH_N}` for every complex `z`. -/
theorem truncEvolution_eq_conj (z : ℂ) (A : Matrix (Fin N) (Fin N) ℂ) :
    truncEvolution z A = NormedSpace.exp ((z * Complex.I) • truncEnergyC N) * A *
      NormedSpace.exp ((-(z * Complex.I)) • truncEnergyC N) := by
  rw [exp_smul_truncEnergyC, exp_smul_truncEnergyC]
  ext j k
  simp only [truncEvolution, of_apply, diagonal_mul, mul_diagonal]
  have e : Complex.exp (z * Complex.I * truncLevel j) *
      Complex.exp (-(z * Complex.I) * truncLevel k) =
      Complex.exp (z * Complex.I * ((truncLevel j : ℂ) - truncLevel k)) := by
    rw [← Complex.exp_add]; congr 1; ring
  rw [← e]; ring

/-- Real time: `σ_t(A) = e^{itH_N} A e^{-itH_N}`. -/
theorem truncEvolution_real_eq_conj (t : ℝ) (A : Matrix (Fin N) (Fin N) ℂ) :
    truncEvolution (t : ℂ) A = NormedSpace.exp (((t : ℂ) * Complex.I) • truncEnergyC N) * A *
      NormedSpace.exp ((-((t : ℂ) * Complex.I)) • truncEnergyC N) :=
  truncEvolution_eq_conj _ A

/-- Real time preserves the star operation: `σ_t(Aᴴ) = σ_t(A)ᴴ`. -/
theorem truncEvolution_conjTranspose (t : ℝ) (A : Matrix (Fin N) (Fin N) ℂ) :
    truncEvolution (t : ℂ) Aᴴ = (truncEvolution (t : ℂ) A)ᴴ := by
  ext j k
  simp only [truncEvolution, of_apply, conjTranspose_apply, star_mul', Complex.star_def,
    ← Complex.exp_conj, map_mul, map_sub, Complex.conj_ofReal, Complex.conj_I]
  congr 2; ring

theorem truncEvolution_single (β : ℝ) (j k : Fin N) :
    truncEvolution ((β : ℂ) * Complex.I) (single j k (1 : ℂ)) =
      single j k ((gibbsWeight β j / gibbsWeight β k : ℝ) : ℂ) := by
  ext a b
  by_cases h : j = a ∧ k = b
  · obtain ⟨rfl, rfl⟩ := h
    simp [truncEvolution, exp_truncEvolution_I_mul]
  · simp only [truncEvolution, of_apply, single_apply_of_ne (h := h), mul_zero]

/-- Finite-dimensional uniqueness: a linear functional with `ω(1) = 1` that satisfies the KMS
identity at `β` for `H_N` is the Gibbs state. Positivity is not assumed; it follows. -/
theorem eq_gibbsState_of_kms (β : ℝ) (ω : Matrix (Fin N) (Fin N) ℂ →ₗ[ℂ] ℂ)
    (h1 : ω 1 = 1)
    (hkms : ∀ A B, ω (A * B) = ω (B * truncEvolution ((β : ℂ) * Complex.I) A))
    (A : Matrix (Fin N) (Fin N) ℂ) : ω A = gibbsState β A := by
  set w : Fin N → ℂ := fun j => (gibbsWeight β j : ℂ)
  have hw : ∀ j, w j ≠ 0 := fun j => by simp only [w]; exact_mod_cast (gibbsWeight_pos β j).ne'
  have hoff : ∀ j k, j ≠ k → ω (single j k 1) = 0 := by
    intro j k hjk
    have := hkms (single j j 1) (single j k 1)
    rw [single_mul_single_same, truncEvolution_single, div_self (gibbsWeight_pos β j).ne',
      single_mul_single_of_ne _ _ _ _ hjk.symm, map_zero] at this
    simpa using this
  have hdiag : ∀ j k, ω (single j j 1) * w k = w j * ω (single k k 1) := by
    intro j k
    have := hkms (single j k 1) (single k j 1)
    rw [single_mul_single_same, truncEvolution_single, single_mul_single_same, mul_one] at this
    have h' : single k k (((gibbsWeight β j / gibbsWeight β k : ℝ)) : ℂ) =
        ((gibbsWeight β j / gibbsWeight β k : ℝ) : ℂ) • single k k (1 : ℂ) := by
      rw [smul_single, smul_eq_mul, mul_one]
    rw [this, one_mul, h', map_smul, smul_eq_mul]
    simp only [w]
    have := (gibbsWeight_pos β k).ne'
    push_cast
    field_simp
  have hsum1 : ∑ k, ω (single k k 1) = 1 := by
    have := congrArg ω (sum_single_one (m := Fin N) (α := ℂ))
    rwa [map_sum, h1] at this
  have hZ : ∑ k, w k = (partitionFn β N : ℂ) := by
    simp only [w]; rw [← Complex.ofReal_sum]; congr 1
    rw [← trace_gibbsWeight, trace_diagonal]
  have hjj : ∀ j, ω (single j j 1) = w j / (partitionFn β N : ℂ) := by
    intro j
    have hN : (partitionFn β N : ℂ) ≠ 0 := by
      exact_mod_cast (partitionFn_pos β (Fin.pos j)).ne'
    have : ω (single j j 1) * ∑ k, w k = w j * ∑ k, ω (single k k 1) := by
      rw [Finset.mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => hdiag j k
    rw [hsum1, mul_one, hZ] at this
    field_simp; exact this
  conv_lhs => rw [matrix_eq_sum_single A]
  simp only [map_sum]
  have hs : ∀ i j, ω (single i j (A i j)) = A i j * ω (single i j 1) := fun i j => by
    have e : single i j (A i j) = A i j • single i j (1 : ℂ) := by
      rw [smul_single, smul_eq_mul, mul_one]
    rw [e, map_smul, smul_eq_mul]
  simp only [hs]
  rw [gibbsState, Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_eq_single i (fun j _ hji => by rw [hoff i j (Ne.symm hji), mul_zero])
    (by simp), hjj]
  simp only [w]; ring

end Matrix

section L2

open scoped ENNReal

/-- `ℓ²(ℕ+)`. -/
abbrev L2PNat := lp (fun _ : ℕ+ => ℂ) 2

theorem two_toReal_pos : 0 < (2 : ℝ≥0∞).toReal := by norm_num

theorem memℓp_phase_mul (t : ℝ) (f : L2PNat) :
    Memℓp (fun n : ℕ+ => phase arithEnergy t n * f n) 2 := by
  rw [memℓp_gen_iff two_toReal_pos]
  have := (memℓp_gen_iff two_toReal_pos).mp f.2
  simpa [norm_mul, norm_phase] using this

/-- `U_t e_n = n^{it} e_n` on `ℓ²(ℕ+)`, as a linear map. -/
noncomputable def diagUnitaryLinear (t : ℝ) : L2PNat →ₗ[ℂ] L2PNat where
  toFun f := ⟨fun n => phase arithEnergy t n * f n, memℓp_phase_mul t f⟩
  map_add' f g := by ext n; simp [mul_add]
  map_smul' c f := by ext n; simp; ring

theorem diagUnitaryLinear_apply (t : ℝ) (f : L2PNat) (n : ℕ+) :
    diagUnitaryLinear t f n = phase arithEnergy t n * f n := rfl

theorem diagUnitaryLinear_add (t s : ℝ) (f : L2PNat) :
    diagUnitaryLinear (t + s) f = diagUnitaryLinear t (diagUnitaryLinear s f) := by
  ext n; simp only [diagUnitaryLinear_apply, phase_add, mul_assoc]

theorem diagUnitaryLinear_zero (f : L2PNat) : diagUnitaryLinear 0 f = f := by
  ext n; simp [diagUnitaryLinear_apply, phase_zero]

theorem norm_diagUnitaryLinear (t : ℝ) (f : L2PNat) : ‖diagUnitaryLinear t f‖ = ‖f‖ := by
  rw [lp.norm_eq_tsum_rpow two_toReal_pos, lp.norm_eq_tsum_rpow two_toReal_pos]
  simp [diagUnitaryLinear_apply, norm_phase]

/-- The diagonal unitary group `U_t e_n = n^{it} e_n` on all of `ℓ²(ℕ+)`. -/
noncomputable def diagUnitary (t : ℝ) : L2PNat ≃ₗᵢ[ℂ] L2PNat where
  toLinearEquiv :=
    { diagUnitaryLinear t with
      invFun := diagUnitaryLinear (-t)
      left_inv := fun f => by
        change diagUnitaryLinear (-t) (diagUnitaryLinear t f) = f
        rw [← diagUnitaryLinear_add, neg_add_cancel, diagUnitaryLinear_zero]
      right_inv := fun f => by
        change diagUnitaryLinear t (diagUnitaryLinear (-t) f) = f
        rw [← diagUnitaryLinear_add, add_neg_cancel, diagUnitaryLinear_zero] }
  norm_map' := norm_diagUnitaryLinear t

theorem diagUnitary_apply (t : ℝ) (f : L2PNat) (n : ℕ+) :
    diagUnitary t f n = phase arithEnergy t n * f n := rfl

theorem diagUnitary_add (t s : ℝ) (f : L2PNat) :
    diagUnitary (t + s) f = diagUnitary t (diagUnitary s f) := diagUnitaryLinear_add t s f

theorem diagUnitary_zero (f : L2PNat) : diagUnitary 0 f = f := diagUnitaryLinear_zero f

/-- Compatibility with the finitely supported evolution of Week 01. -/
theorem diagUnitary_apply_eq_diagEvolution (t : ℝ) (f : ℕ+ →₀ ℂ) (g : L2PNat)
    (hg : ∀ n, g n = f n) (n : ℕ+) : diagUnitary t g n = diagEvolution t f n := by
  rw [diagUnitary_apply, hg]; rfl

theorem continuous_phase {ι : Type*} (E : ι → ℝ) (i : ι) : Continuous fun t => phase E t i := by
  unfold phase; fun_prop

/-- Strong continuity: `t ↦ U_t f` is continuous in `ℓ²(ℕ+)`. -/
theorem continuous_diagUnitary_apply (f : L2PNat) : Continuous fun t => diagUnitary t f := by
  rw [continuous_iff_continuousAt]
  intro t₀
  rw [ContinuousAt, tendsto_iff_norm_sub_tendsto_zero]
  have hsq : ∀ t, ‖diagUnitary t f - diagUnitary t₀ f‖ =
      (∑' n, ‖(phase arithEnergy t n - phase arithEnergy t₀ n) * f n‖ ^ (2 : ℝ)) ^ (1 / (2 : ℝ)) := by
    intro t
    rw [lp.norm_eq_tsum_rpow two_toReal_pos]
    simp [diagUnitary_apply, sub_mul]
  simp_rw [hsq]
  have hf := (memℓp_gen_iff two_toReal_pos).mp f.2
  have hlim : Tendsto (fun t => ∑' n, ‖(phase arithEnergy t n - phase arithEnergy t₀ n) * f n‖ ^ (2 : ℝ))
      (𝓝 t₀) (𝓝 (∑' _ : ℕ+, (0 : ℝ))) := by
    refine tendsto_tsum_of_dominated_convergence (bound := fun n => 4 * ‖f n‖ ^ (2 : ℝ))
      ((hf.mul_left 4).congr fun n => by simp) (fun n => ?_) (Eventually.of_forall fun t n => ?_)
    · have hc : Continuous fun t => ‖(phase arithEnergy t n - phase arithEnergy t₀ n) * f n‖ ^ (2 : ℝ) :=
        by have := continuous_phase arithEnergy n; fun_prop
      simpa using hc.tendsto t₀
    · rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), norm_mul]
      have h2 : ‖phase arithEnergy t n - phase arithEnergy t₀ n‖ ≤ 2 := by
        calc _ ≤ ‖phase arithEnergy t n‖ + ‖phase arithEnergy t₀ n‖ := norm_sub_le _ _
          _ = 2 := by rw [norm_phase, norm_phase]; norm_num
      rw [Real.mul_rpow (norm_nonneg _) (norm_nonneg _)]
      have : ‖phase arithEnergy t n - phase arithEnergy t₀ n‖ ^ (2 : ℝ) ≤ 4 := by
        rw [Real.rpow_two]; nlinarith [norm_nonneg (phase arithEnergy t n - phase arithEnergy t₀ n)]
      exact mul_le_mul_of_nonneg_right this (by positivity)
  rw [tsum_zero] at hlim
  have := ((Real.continuous_rpow_const (by norm_num : (0 : ℝ) ≤ 1 / 2)).tendsto 0).comp hlim
  simpa [Function.comp_def, Real.zero_rpow (by norm_num : (1 / 2 : ℝ) ≠ 0)] using this

end L2

end ATNP
