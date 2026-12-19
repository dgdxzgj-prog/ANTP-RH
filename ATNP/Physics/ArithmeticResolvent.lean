module

public import ATNP.Physics.ArithmeticSelfAdjoint
public import Mathlib.Analysis.Normed.Operator.Compact.Basic

@[expose] public section

/-!
# The resolvent of `H = log n` is compact (Month 06 · Week 04, review item R13)

`H` is the Week 03 self-adjoint multiplication operator `bcHam = multOp arithEnergy`
(`ATNP/Physics/ArithmeticSelfAdjoint.lean`), `H f(n) = log n · f(n)` on its maximal domain.

1. **Bounded diagonal operators.** `diagOp d hd`, `f ↦ (d_n f_n)` for `‖d_n‖ ≤ C`, with
   `‖diagOp d hd‖ ≤ C` (`norm_diagOp_le`).
2. **Resolvent at `i`.** `bcResolvent = diagOp ((log n - i)^{-1})`, `‖·‖ ≤ 1`. It maps into the
   domain of `H` (`bcResolvent_mem_domain`) and inverts `H - i` on both sides:
   `(H - i) R g = g` (`bcHam_bcResolvent`) and `R (H - i) f = f` for `f ∈ dom H`
   (`bcResolvent_bcHam`).
3. **Compactness.** `isCompactOperator_bcResolvent`: `R` is the operator-norm limit of the
   finite-rank truncations `diagOp ((log n - i)^{-1} · 1_{n ≤ N})` with
   `‖R - R_N‖ ≤ 1 / log(N+1)` (`norm_bcResolvent_sub_trunc_le`); finite rank ⇒ compact via the
   finite-dimensional subspace `finSupp N` (`isCompactOperator_diagOp_trunc`), then
   `isCompactOperator_of_tendsto`.

**Boundary.** Only the resolvent at the single point `i` is constructed; the resolvent set,
the spectrum `σ(H)`, discreteness of the spectrum and multiplicities are **not** formalised
(the Week 03 result is about eigenvalues only: `hasEigenvalue_bcHam_iff`). A compact resolvent
of this `H` carries no information about the zeros of `ζ` and is not a spectral property
required for RH; nothing here relates `σ(H)` to `ζ`.
-/

noncomputable section
namespace ATNP

open Filter Topology
open scoped InnerProductSpace


theorem memℓp_mul_of_bounded {d : ℕ+ → ℂ} {C : ℝ} (hd : ∀ n, ‖d n‖ ≤ C) (f : L2PNat) :
    Memℓp (fun n => d n * f n) 2 := by
  rw [memℓp_gen_iff two_toReal_pos]
  have hf := (memℓp_gen_iff two_toReal_pos).mp f.memℓp'
  simp only [ENNReal.toReal_ofNat, Real.rpow_two] at hf ⊢
  refine (hf.mul_left (C ^ 2)).of_nonneg_of_le (fun n => by positivity) fun n => ?_
  rw [norm_mul, mul_pow]
  exact mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (norm_nonneg _) (hd n) 2) (by positivity)

theorem norm_diag_mul_le {d : ℕ+ → ℂ} {C : ℝ} (hd : ∀ n, ‖d n‖ ≤ C) (f : L2PNat) :
    ‖(⟨fun n => d n * f n, memℓp_mul_of_bounded hd f⟩ : L2PNat)‖ ≤ C * ‖f‖ := by
  have hC : 0 ≤ C := (norm_nonneg _).trans (hd 1)
  refine lp.norm_le_of_tsum_le two_toReal_pos (by positivity) ?_
  have hf := lp.norm_rpow_eq_tsum two_toReal_pos f
  rw [Real.mul_rpow hC (norm_nonneg _), hf, ← tsum_mul_left]
  have hs := (memℓp_gen_iff two_toReal_pos).mp f.memℓp'
  refine Summable.tsum_le_tsum (fun n => ?_) ?_ (hs.mul_left _)
  · change ‖d n * f n‖ ^ ENNReal.toReal 2 ≤ C ^ ENNReal.toReal 2 * ‖f n‖ ^ ENNReal.toReal 2
    rw [norm_mul, Real.mul_rpow (norm_nonneg _) (norm_nonneg _)]
    exact mul_le_mul_of_nonneg_right
      (Real.rpow_le_rpow (norm_nonneg _) (hd n) (by norm_num)) (by positivity)
  · exact (memℓp_gen_iff two_toReal_pos).mp (memℓp_mul_of_bounded hd f)

/-- The bounded diagonal operator `f ↦ (d_n f_n)` for a bounded sequence `d`. -/
def diagOp (d : ℕ+ → ℂ) {C : ℝ} (hd : ∀ n, ‖d n‖ ≤ C) : L2PNat →L[ℂ] L2PNat :=
  LinearMap.mkContinuous
    { toFun f := ⟨fun n => d n * f n, memℓp_mul_of_bounded hd f⟩
      map_add' f g := by ext n; simp [mul_add]
      map_smul' c f := by ext n; simp; ring }
    C (norm_diag_mul_le hd)

theorem diagOp_apply (d : ℕ+ → ℂ) {C : ℝ} (hd : ∀ n, ‖d n‖ ≤ C) (f : L2PNat) (n : ℕ+) :
    diagOp d hd f n = d n * f n := rfl

theorem norm_diagOp_le (d : ℕ+ → ℂ) {C : ℝ} (hd : ∀ n, ‖d n‖ ≤ C) : ‖diagOp d hd‖ ≤ C :=
  LinearMap.mkContinuous_norm_le _ ((norm_nonneg _).trans (hd 1)) _

/-! ### The resolvent of `H` at `i` -/

theorem one_le_norm_arithEnergy_sub_I (n : ℕ+) : 1 ≤ ‖(arithEnergy n : ℂ) - Complex.I‖ := by
  have h := Complex.abs_im_le_norm ((arithEnergy n : ℂ) - Complex.I)
  simpa using h

theorem norm_arithEnergy_le_norm_sub_I (n : ℕ+) :
    ‖(arithEnergy n : ℂ)‖ ≤ ‖(arithEnergy n : ℂ) - Complex.I‖ := by
  have h := Complex.abs_re_le_norm ((arithEnergy n : ℂ) - Complex.I)
  simpa [Complex.norm_real] using h

/-- `(log n - i)^{-1}`. -/
def resolventCoeff (n : ℕ+) : ℂ := ((arithEnergy n : ℂ) - Complex.I)⁻¹

theorem arithEnergy_sub_I_ne_zero (n : ℕ+) : (arithEnergy n : ℂ) - Complex.I ≠ 0 := fun h => by
  have := one_le_norm_arithEnergy_sub_I n
  rw [h, norm_zero] at this
  norm_num at this

theorem norm_resolventCoeff_le (n : ℕ+) : ‖resolventCoeff n‖ ≤ 1 := by
  rw [resolventCoeff, norm_inv]
  exact inv_le_one_of_one_le₀ (one_le_norm_arithEnergy_sub_I n)

theorem norm_arithEnergy_mul_resolventCoeff_le (n : ℕ+) :
    ‖(arithEnergy n : ℂ) * resolventCoeff n‖ ≤ 1 := by
  rw [resolventCoeff, norm_mul, norm_inv, ← div_eq_mul_inv]
  exact div_le_one_of_le₀ (norm_arithEnergy_le_norm_sub_I n) (norm_nonneg _)

/-- **The resolvent** `R = (H - i)^{-1}` as a bounded diagonal operator,
`R ε_n = (log n - i)^{-1} ε_n`. -/
def bcResolvent : L2PNat →L[ℂ] L2PNat := diagOp resolventCoeff norm_resolventCoeff_le

theorem bcResolvent_apply (g : L2PNat) (n : ℕ+) : bcResolvent g n = resolventCoeff n * g n := rfl

theorem bcResolvent_mem_domain (g : L2PNat) : bcResolvent g ∈ bcHam.domain := by
  change Memℓp (fun n => (arithEnergy n : ℂ) * bcResolvent g n) 2
  simp only [bcResolvent_apply, ← mul_assoc]
  exact memℓp_mul_of_bounded norm_arithEnergy_mul_resolventCoeff_le g

/-- `(H - i) R g = g`. -/
theorem bcHam_bcResolvent (g : L2PNat) :
    bcHam ⟨bcResolvent g, bcResolvent_mem_domain g⟩ - Complex.I • bcResolvent g = g := by
  ext n
  rw [FunLike.coe_sub, Pi.sub_apply, multOp_apply, FunLike.coe_smul, Pi.smul_apply, smul_eq_mul]
  change (arithEnergy n : ℂ) * (resolventCoeff n * g n) - Complex.I * (resolventCoeff n * g n) = g n
  rw [← sub_mul, ← mul_assoc, resolventCoeff, mul_inv_cancel₀ (arithEnergy_sub_I_ne_zero n),
    one_mul]

/-- `R (H - i) f = f` on the domain. -/
theorem bcResolvent_bcHam (f : bcHam.domain) :
    bcResolvent (bcHam f - Complex.I • (f : L2PNat)) = f := by
  ext n
  rw [bcResolvent_apply, FunLike.coe_sub, Pi.sub_apply, multOp_apply, FunLike.coe_smul,
    Pi.smul_apply, smul_eq_mul, ← sub_mul, ← mul_assoc, resolventCoeff,
    inv_mul_cancel₀ (arithEnergy_sub_I_ne_zero n), one_mul]

/-! ### Compactness -/

/-- Sequences supported in `{1, …, N}`. -/
def finSupp (N : ℕ) : Submodule ℂ L2PNat where
  carrier := {f | ∀ n : ℕ+, N < (n : ℕ) → f n = 0}
  zero_mem' n _ := rfl
  add_mem' hf hg n hn := by simp [hf n hn, hg n hn]
  smul_mem' c f hf n hn := by simp [hf n hn]

/-- `f ↦ (f_1, …, f_N)`. -/
def restrictFin (N : ℕ) : L2PNat →ₗ[ℂ] (Fin N → ℂ) where
  toFun f j := f (j : ℕ).succPNat
  map_add' f g := by ext j; simp
  map_smul' c f := by ext j; simp

instance finiteDimensional_finSupp (N : ℕ) : FiniteDimensional ℂ (finSupp N) := by
  refine Module.Finite.of_injective ((restrictFin N).comp (finSupp N).subtype) fun f g h => ?_
  ext n
  by_cases hn : (n : ℕ) ≤ N
  · have := congrFun h ⟨n.natPred, by have := n.pos; rw [PNat.natPred]; omega⟩
    simpa [restrictFin] using this
  · rw [f.property n (by omega), g.property n (by omega)]

/-- Finitely supported coefficient sequence `d · 1_{n ≤ N}` gives a compact operator. -/
theorem isCompactOperator_diagOp_trunc (d : ℕ+ → ℂ) {C : ℝ} (N : ℕ)
    (hdN : ∀ n : ℕ+, ‖(if (n : ℕ) ≤ N then d n else 0)‖ ≤ C) :
    IsCompactOperator (diagOp (fun n => if (n : ℕ) ≤ N then d n else 0) hdN) := by
  have hmem : ∀ f, diagOp (fun n => if (n : ℕ) ≤ N then d n else 0) hdN f ∈ finSupp N :=
    fun f n hn => by rw [diagOp_apply]; simp [show ¬ (n : ℕ) ≤ N by omega]
  have hc := isCompactOperator_of_locallyCompactSpace_dom
    ((diagOp (fun n => if (n : ℕ) ≤ N then d n else 0) hdN).codRestrict (finSupp N) hmem)
  exact hc.clm_comp (finSupp N).subtypeL

theorem norm_resolventCoeff_le_of_lt {N : ℕ} (hN : 0 < N) {n : ℕ+} (hn : N < (n : ℕ)) :
    ‖resolventCoeff n‖ ≤ (Real.log ((N : ℝ) + 1))⁻¹ := by
  have hpos : 0 < Real.log ((N : ℝ) + 1) :=
    Real.log_pos (by norm_cast; omega)
  have hle : Real.log ((N : ℝ) + 1) ≤ arithEnergy n := by
    rw [arithEnergy]
    exact Real.log_le_log (by positivity) (by exact_mod_cast hn)
  rw [resolventCoeff, norm_inv]
  refine inv_anti₀ hpos (hle.trans ?_)
  have := norm_arithEnergy_le_norm_sub_I n
  rw [Complex.norm_real, Real.norm_eq_abs] at this
  exact (le_abs_self _).trans this

theorem norm_truncCoeff_le (N : ℕ) (n : ℕ+) :
    ‖(if (n : ℕ) ≤ N then resolventCoeff n else 0)‖ ≤ 1 := by
  split_ifs
  · exact norm_resolventCoeff_le n
  · simp

theorem norm_bcResolvent_sub_trunc_le {N : ℕ} (hN : 0 < N) :
    ‖bcResolvent - diagOp (fun n => if (n : ℕ) ≤ N then resolventCoeff n else 0)
        (norm_truncCoeff_le N)‖ ≤
      (Real.log ((N : ℝ) + 1))⁻¹ := by
  have hg : ∀ n : ℕ+, ‖(if N < (n : ℕ) then resolventCoeff n else 0)‖ ≤
      (Real.log ((N : ℝ) + 1))⁻¹ := fun n => by
    split_ifs with h
    · exact norm_resolventCoeff_le_of_lt hN h
    · rw [norm_zero]
      exact inv_nonneg.mpr (Real.log_nonneg (by have : (0 : ℝ) ≤ N := N.cast_nonneg; linarith))
  have : bcResolvent - diagOp (fun n => if (n : ℕ) ≤ N then resolventCoeff n else 0)
      (norm_truncCoeff_le N) =
      diagOp (fun n => if N < (n : ℕ) then resolventCoeff n else 0) hg := by
    ext f n
    change bcResolvent f n - diagOp _ _ f n = _
    rw [bcResolvent_apply, diagOp_apply, diagOp_apply]
    split_ifs with h1 h2 h2 <;> first | omega | ring
  rw [this]
  exact norm_diagOp_le _ hg

/-- **R13.** The resolvent `(H - i)^{-1}` is a compact operator. -/
theorem isCompactOperator_bcResolvent : IsCompactOperator bcResolvent := by
  have hb := norm_truncCoeff_le
  refine isCompactOperator_of_tendsto (l := atTop)
    (F := fun N => diagOp (fun n => if (n : ℕ) ≤ N then resolventCoeff n else 0) (hb N)) ?_
    (Eventually.of_forall fun N => isCompactOperator_diagOp_trunc _ N (hb N))
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have hlog : Tendsto (fun N : ℕ => (Real.log ((N : ℝ) + 1))⁻¹) atTop (𝓝 0) :=
    (Real.tendsto_log_atTop.comp (tendsto_atTop_add_const_right _ 1
      tendsto_natCast_atTop_atTop)).inv_tendsto_atTop
  refine squeeze_zero' (Eventually.of_forall fun N => norm_nonneg _)
    ((eventually_gt_atTop 0).mono fun N hN => ?_) hlog
  rw [norm_sub_rev]
  exact norm_bcResolvent_sub_trunc_le hN

end ATNP
