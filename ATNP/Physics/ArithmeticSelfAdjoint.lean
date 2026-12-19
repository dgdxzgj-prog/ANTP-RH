module

public import ATNP.Physics.BostConnesDynamics
public import ATNP.Physics.StoneGenerator

@[expose] public section

/-!
# The arithmetic Hamiltonian `H ε_n = (log n) ε_n` (Month 06 · Week 03)

1. **Maximal multiplication.** For a real sequence `w`, `multOp w` is the partial linear map
   `f ↦ (w n f n)` on `ℓ²(ℕ+)` with domain `{f | (w n f n) ∈ ℓ²}` (`multDomain`). The domain
   contains the basis vectors and is dense (`dense_multDomain`, via `lp.hasSum_single`); the
   operator is symmetric (`multOp_isFormalAdjoint`) and **self-adjoint** (`multOp_adjoint`,
   `isSelfAdjoint_multOp`). Same conclusion as TauCeti
   `TauCeti/MeasureTheory/Function/Lp/MaximalMultiplication/Basic.lean ::
   MeasureTheory.Lp.isSelfAdjoint_maximalMultiplication` (general measures, cut-off sets); the
   discrete proof here tests against basis vectors. Not counted as original.
2. **Hamiltonian.** `bcHam = multOp arithEnergy`, self-adjoint (`isSelfAdjoint_bcHam`).
3. **Stone instance.** The Month 05 group `diagUnitary` is packaged as the Month 04
   `StronglyContinuousUnitaryGroup` `bcUnitaryGroup`. Its Month 04 generator
   (`G v = i lim (U_t v - v)/t`, formally `U_t = e^{-itG}`) **equals `-H`** as a partial linear map
   (`generator_bcUnitaryGroup`): same domain, same values. Hence `U_t = e^{itH}` in Stone's sense,
   and `StoneGeneratorStatement` holds for this group (`stoneGeneratorStatement_bcUnitaryGroup`),
   the first proved instance of the Month 04 interface.
4. **Point spectrum.** `H ε_n = (log n) ε_n` and the eigenvalues of `H` are exactly the `log n`
   (`hasEigenvalue_bcHam_iff`); the Week 02 Gibbs weights are `e^{-β log n} / Z(β)`.

**Boundary.** Stone's theorem is not proved in general and `e^{itH}` is not defined by a
functional calculus (Mathlib has none for unbounded operators): the identification is through the
generator only. The spectrum of `H` (as opposed to its eigenvalues), its resolvent and
compactness of the resolvent are not treated. Nothing here refers to `ζ` or its zeros.
-/

noncomputable section
namespace ATNP

open scoped ComplexConjugate InnerProductSpace
open Filter Topology
open scoped LinearPMap

/-! ### Maximal multiplication by a real sequence on `ℓ²(ℕ+)` -/

/-- `{f ∈ ℓ² | (w n f n) ∈ ℓ²}`. -/
def multDomain (w : ℕ+ → ℝ) : Submodule ℂ L2PNat where
  carrier := {f | Memℓp (fun n => (w n : ℂ) * f n) 2}
  zero_mem' := by
    change Memℓp (fun n => (w n : ℂ) * (0 : L2PNat) n) 2
    convert (zero_memℓp : Memℓp (0 : ℕ+ → ℂ) 2) using 1
    funext n; simp
  add_mem' {f g} hf hg := by
    change Memℓp (fun n => (w n : ℂ) * (f + g : L2PNat) n) 2
    convert hf.add hg using 1
    funext n; simp [mul_add]
  smul_mem' c f hf := by
    change Memℓp (fun n => (w n : ℂ) * (c • f : L2PNat) n) 2
    convert hf.const_smul c using 1
    funext n; simp; ring

theorem mem_multDomain {w : ℕ+ → ℝ} {f : L2PNat} :
    f ∈ multDomain w ↔ Memℓp (fun n => (w n : ℂ) * f n) 2 := Iff.rfl

/-- `f ↦ (w n f n)` on its maximal domain. -/
def multOp (w : ℕ+ → ℝ) : L2PNat →ₗ.[ℂ] L2PNat where
  domain := multDomain w
  toFun :=
    { toFun f := ⟨fun n => (w n : ℂ) * (f : L2PNat) n, f.prop⟩
      map_add' f g := by
        ext n
        change (w n : ℂ) * ((f : L2PNat) + g) n =
          (w n : ℂ) * (f : L2PNat) n + (w n : ℂ) * (g : L2PNat) n
        simp [mul_add]
      map_smul' c f := by
        ext n
        change (w n : ℂ) * (c • (f : L2PNat)) n = c * ((w n : ℂ) * (f : L2PNat) n)
        simp; ring }

theorem multOp_apply (w : ℕ+ → ℝ) (f : (multOp w).domain) (n : ℕ+) :
    multOp w f n = (w n : ℂ) * (f : L2PNat) n := rfl

theorem single_mem_multDomain (w : ℕ+ → ℝ) (k : ℕ+) (c : ℂ) :
    (lp.single 2 k c : L2PNat) ∈ multDomain w := by
  have : (fun n => (w n : ℂ) * (lp.single 2 k c : L2PNat) n) =
      ⇑(lp.single 2 k ((w k : ℂ) * c) : L2PNat) := by
    funext n
    by_cases h : n = k
    · subst h; simp
    · simp [lp.single_apply_ne _ _ _ h]
  rw [mem_multDomain, this]
  exact lp.memℓp _

theorem bcBasis_mem_multDomain (w : ℕ+ → ℝ) (k : ℕ+) : bcBasis k ∈ multDomain w :=
  single_mem_multDomain w k 1

theorem dense_multDomain (w : ℕ+ → ℝ) : Dense (multDomain w : Set L2PNat) := by
  classical
  intro f
  have h := lp.hasSum_single (E := fun _ : ℕ+ => ℂ) (p := 2) (by norm_num) f
  refine mem_closure_of_tendsto h (Eventually.of_forall fun s => ?_)
  exact Submodule.sum_mem _ fun k _ => single_mem_multDomain w k _

/-- **Symmetry**: `⟪T f, g⟫ = ⟪f, T g⟫` on the domain. -/
theorem multOp_isFormalAdjoint (w : ℕ+ → ℝ) : (multOp w).IsFormalAdjoint (multOp w) := by
  intro f g
  rw [lp.inner_eq_tsum, lp.inner_eq_tsum]
  refine tsum_congr fun n => ?_
  rw [multOp_apply, multOp_apply]
  simp only [RCLike.inner_apply', map_mul, Complex.conj_ofReal]
  ring

theorem multOp_basis (w : ℕ+ → ℝ) (k : ℕ+) :
    multOp w ⟨bcBasis k, bcBasis_mem_multDomain w k⟩ = lp.single 2 k (w k : ℂ) := by
  ext n
  rw [multOp_apply]
  by_cases h : n = k
  · subst h; simp [bcBasis]
  · simp [bcBasis, lp.single_apply_ne _ _ _ h]

/-- The adjoint of the maximal multiplication operator is itself. Same conclusion as TauCeti
`MeasureTheory.Lp.isSelfAdjoint_maximalMultiplication`; the discrete proof tests against the
basis vectors `ε_n` instead of cut-off sets. -/
theorem multOp_adjoint (w : ℕ+ → ℝ) : (multOp w)† = multOp w := by
  have hd := dense_multDomain w
  have hle : multOp w ≤ (multOp w)† := (multOp_isFormalAdjoint w).le_adjoint hd
  have hdom : (multOp w)†.domain ≤ multDomain w := by
    intro g hg
    have key : ∀ n, (multOp w)† ⟨g, hg⟩ n = (w n : ℂ) * g n := by
      intro n
      have h := LinearPMap.adjoint_isFormalAdjoint hd ⟨g, hg⟩
        ⟨bcBasis n, bcBasis_mem_multDomain w n⟩
      rw [multOp_basis] at h
      change ⟪(multOp w)† ⟨g, hg⟩, lp.single 2 n 1⟫_ℂ = ⟪g, lp.single 2 n (w n : ℂ)⟫_ℂ at h
      rw [lp.inner_single_right, lp.inner_single_right] at h
      simp only [RCLike.inner_apply', mul_one] at h
      have := congrArg conj h
      simpa [mul_comm] using this
    rw [mem_multDomain]
    convert lp.memℓp ((multOp w)† ⟨g, hg⟩) using 1
    funext n; exact (key n).symm
  exact (LinearPMap.eq_of_le_of_domain_eq hle (le_antisymm hle.1 hdom)).symm

theorem isSelfAdjoint_multOp (w : ℕ+ → ℝ) : IsSelfAdjoint (multOp w) :=
  LinearPMap.isSelfAdjoint_def.mpr (multOp_adjoint w)

theorem multOp_neg (w : ℕ+ → ℝ) : multOp (-w) = -multOp w := by
  refine LinearPMap.ext ?_ fun f hf hg => ?_
  · ext f
    change Memℓp _ 2 ↔ Memℓp _ 2
    constructor <;> intro h <;> convert h.neg using 1 <;> funext n <;> simp
  · ext n
    rw [LinearPMap.neg_apply, FunLike.coe_neg, Pi.neg_apply, multOp_apply, multOp_apply]
    simp

/-! ### The arithmetic Hamiltonian `H ε_n = (log n) ε_n` -/

/-- `H = multOp arithEnergy`, `(H f)(n) = log n · f(n)` on its maximal domain. -/
abbrev bcHam : L2PNat →ₗ.[ℂ] L2PNat := multOp arithEnergy

theorem isSelfAdjoint_bcHam : IsSelfAdjoint bcHam := isSelfAdjoint_multOp _

/-! ### The Month 05 unitary group as a Month 04 `StronglyContinuousUnitaryGroup` -/

theorem inner_diagUnitary (t : ℝ) (v w : L2PNat) :
    ⟪diagUnitary t v, w⟫_ℂ = ⟪v, diagUnitary (-t) w⟫_ℂ := by
  conv_lhs => rw [← diagUnitary_zero w, ← add_neg_cancel t, diagUnitary_add]
  exact (diagUnitary t).inner_map_map v _

/-- `U_t f(n) = n^{it} f(n)` (Month 05 `diagUnitary`) as a Month 04 strongly continuous unitary
group. -/
def bcUnitaryGroup : StronglyContinuousUnitaryGroup L2PNat where
  op t := (diagUnitary t : L2PNat →L[ℂ] L2PNat)
  map_zero := diagUnitary_zero
  map_add := diagUnitary_add
  inner_map := inner_diagUnitary
  continuous_apply := continuous_diagUnitary_apply

theorem diffQuot_bcUnitaryGroup_apply (f : L2PNat) (t : ℝ) (n : ℕ+) :
    bcUnitaryGroup.diffQuot f t n = ((t : ℂ)⁻¹ * (phase arithEnergy t n - 1)) * f n := by
  simp only [StronglyContinuousUnitaryGroup.diffQuot, bcUnitaryGroup]
  rw [FunLike.coe_smul, Pi.smul_apply, FunLike.coe_sub, Pi.sub_apply]
  change t⁻¹ • (diagUnitary t f n - f n) = _
  rw [diagUnitary_apply, Complex.real_smul]
  push_cast; ring

theorem hasDerivAt_phase (E : ℕ+ → ℝ) (n : ℕ+) :
    HasDerivAt (fun t : ℝ => phase E t n) (Complex.I * E n) 0 := by
  have h := (((hasDerivAt_id (0 : ℝ)).mul_const (E n)).ofReal_comp.mul_const Complex.I).cexp
  convert h using 1
  · funext t; simp [phase]
  · simp; ring

theorem tendsto_slope_phase (E : ℕ+ → ℝ) (n : ℕ+) :
    Tendsto (fun t : ℝ => (t : ℂ)⁻¹ * (phase E t n - 1)) (𝓝[≠] 0) (𝓝 (Complex.I * E n)) := by
  have h := hasDerivAt_iff_tendsto_slope.mp (hasDerivAt_phase E n)
  refine h.congr fun t => ?_
  rw [slope_def_module, phase_zero, sub_zero, Complex.real_smul]
  push_cast; ring

theorem norm_slope_phase_sub_le (E : ℕ+ → ℝ) (n : ℕ+) (t : ℝ) :
    ‖(t : ℂ)⁻¹ * (phase E t n - 1) - Complex.I * E n‖ ≤ 2 * |E n| := by
  have h1 : ‖phase E t n - 1‖ ≤ |t| * |E n| := by
    have := Real.norm_exp_I_mul_ofReal_sub_one_le (x := t * E n)
    rw [Real.norm_eq_abs, abs_mul] at this
    rwa [phase, mul_comm]
  have h2 : ‖(t : ℂ)⁻¹ * (phase E t n - 1)‖ ≤ |E n| := by
    rw [norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs]
    rcases eq_or_ne t 0 with rfl | ht
    · simp
    · calc |t|⁻¹ * ‖phase E t n - 1‖ ≤ |t|⁻¹ * (|t| * |E n|) :=
            mul_le_mul_of_nonneg_left h1 (by positivity)
        _ = |E n| := by field_simp
  calc _ ≤ ‖(t : ℂ)⁻¹ * (phase E t n - 1)‖ + ‖Complex.I * E n‖ := norm_sub_le _ _
    _ ≤ |E n| + |E n| := by
        gcongr
        rw [norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_eq_abs]
    _ = 2 * |E n| := by ring

theorem tendsto_lp_zero {l : Filter ℝ} {x : ℝ → L2PNat}
    (h : Tendsto (fun t => ∑' n, ‖x t n‖ ^ (2 : ℝ)) l (𝓝 0)) : Tendsto x l (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  have := h.rpow_const (p := 1 / 2) (Or.inr (by norm_num))
  rw [Real.zero_rpow (by norm_num)] at this
  refine this.congr fun t => ?_
  rw [lp.norm_eq_tsum_rpow two_toReal_pos]
  norm_num

/-- The candidate derivative `i H f` for `f` in the domain of `H`. -/
def bcHamDeriv (f : bcHam.domain) : L2PNat := Complex.I • bcHam f

theorem bcHamDeriv_apply (f : bcHam.domain) (n : ℕ+) :
    bcHamDeriv f n = Complex.I * arithEnergy n * (f : L2PNat) n := by
  rw [bcHamDeriv, FunLike.coe_smul, Pi.smul_apply, smul_eq_mul, multOp_apply, mul_assoc]

/-- On the domain of `H`: `(U_t f - f)/t → i H f` in `ℓ²` (dominated convergence for series). -/
theorem tendsto_diffQuot_bcUnitaryGroup (f : bcHam.domain) :
    Tendsto (bcUnitaryGroup.diffQuot f) (𝓝[≠] 0) (𝓝 (bcHamDeriv f)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero, ← tendsto_zero_iff_norm_tendsto_zero]
  apply tendsto_lp_zero
  have hcoord : ∀ t n, (bcUnitaryGroup.diffQuot f t - bcHamDeriv f) n =
      ((t : ℂ)⁻¹ * (phase arithEnergy t n - 1) - Complex.I * arithEnergy n) * (f : L2PNat) n := by
    intro t n
    rw [FunLike.coe_sub, Pi.sub_apply, diffQuot_bcUnitaryGroup_apply, bcHamDeriv_apply]; ring
  simp_rw [hcoord]
  have hsum := (Memℓp.summable two_toReal_pos f.prop).mul_left (2 ^ (2 : ℝ))
  rw [show 𝓝 (0 : ℝ) = 𝓝 (∑' _ : ℕ+, (0 : ℝ)) by simp]
  refine tendsto_tsum_of_dominated_convergence (bound := fun n =>
    2 ^ (2 : ℝ) * ‖(arithEnergy n : ℂ) * (f : L2PNat) n‖ ^ (2 : ℝ)) (by simpa using hsum)
    (fun n => ?_) (Eventually.of_forall fun t n => ?_)
  · have h := ((tendsto_slope_phase arithEnergy n).sub_const (Complex.I * arithEnergy n)).mul_const
      ((f : L2PNat) n)
    rw [sub_self, zero_mul] at h
    have h2 := h.norm.rpow_const (p := 2) (Or.inr (by norm_num))
    rwa [norm_zero, Real.zero_rpow (by norm_num)] at h2
  · rw [Real.norm_eq_abs, abs_of_nonneg (by positivity),
      ← Real.mul_rpow (by norm_num) (norm_nonneg _)]
    refine Real.rpow_le_rpow (norm_nonneg _) ?_ (by norm_num)
    rw [norm_mul, norm_mul, Complex.norm_real, Real.norm_eq_abs, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right (norm_slope_phase_sub_le arithEnergy n t) (norm_nonneg _)

/-- Conversely, if `(U_t f - f)/t` converges in `ℓ²`, then `f` is in the domain of `H`. -/
theorem mem_multDomain_of_tendsto {f w : L2PNat}
    (h : Tendsto (bcUnitaryGroup.diffQuot f) (𝓝[≠] 0) (𝓝 w)) :
    f ∈ multDomain arithEnergy ∧ ∀ n, w n = Complex.I * arithEnergy n * f n := by
  have hw : ∀ n, w n = Complex.I * arithEnergy n * f n := by
    intro n
    have h1 : Tendsto (fun t => bcUnitaryGroup.diffQuot f t n) (𝓝[≠] 0) (𝓝 (w n)) := by
      rw [tendsto_iff_norm_sub_tendsto_zero] at h ⊢
      refine squeeze_zero (fun _ => norm_nonneg _) (fun t => ?_) h
      rw [← Pi.sub_apply, ← FunLike.coe_sub]
      exact lp.norm_apply_le_norm (by norm_num) _ n
    have h2 := (tendsto_slope_phase arithEnergy n).mul_const (f n)
    simp_rw [← diffQuot_bcUnitaryGroup_apply] at h2
    exact tendsto_nhds_unique h1 h2
  refine ⟨?_, hw⟩
  rw [mem_multDomain]
  convert (lp.memℓp w).const_smul (-Complex.I) using 1
  funext n
  rw [Pi.smul_apply, hw, smul_eq_mul, ← mul_assoc, ← mul_assoc, neg_mul, Complex.I_mul_I]
  ring

/-- **The Month 04 generator of `U_t` is `-H`** (Month 04 convention `G v = i lim (U_t v - v)/t`,
formally `U_t = e^{-itG}`); equivalently `U_t = e^{itH}` in Stone's sense. Equality of partial
linear maps: same domain, same values. -/
theorem generator_bcUnitaryGroup : bcUnitaryGroup.generator = -bcHam := by
  refine LinearPMap.ext ?_ fun f hf hg => ?_
  · ext f
    rw [LinearPMap.neg_domain]
    constructor
    · rintro ⟨w, hw⟩; exact (mem_multDomain_of_tendsto hw).1
    · intro hf; exact ⟨_, tendsto_diffQuot_bcUnitaryGroup ⟨f, hf⟩⟩
  · obtain ⟨hv, hgen⟩ := bcUnitaryGroup.generator_eq_of_tendsto
      (tendsto_diffQuot_bcUnitaryGroup ⟨f, (LinearPMap.neg_domain bcHam) ▸ hg⟩)
    rw [show (⟨f, hf⟩ : bcUnitaryGroup.generator.domain) = ⟨f, hv⟩ from rfl, hgen,
      LinearPMap.neg_apply]
    ext n
    rw [FunLike.coe_smul, Pi.smul_apply, bcHamDeriv_apply, FunLike.coe_neg, Pi.neg_apply,
      multOp_apply,
      smul_eq_mul, ← mul_assoc, ← mul_assoc, Complex.I_mul_I]
    simp only [neg_mul, one_mul]

/-- **Stone's conclusion for this group** (Month 04 `StoneGeneratorStatement`): the generator is
densely defined and self-adjoint. The first proved instance of the Month 04 interface; not a
proof of Stone's theorem in general. -/
theorem stoneGeneratorStatement_bcUnitaryGroup : bcUnitaryGroup.StoneGeneratorStatement := by
  rw [StronglyContinuousUnitaryGroup.StoneGeneratorStatement, generator_bcUnitaryGroup,
    ← multOp_neg]
  exact ⟨dense_multDomain _, isSelfAdjoint_multOp _⟩

/-! ### Spectral interface: eigenvectors and eigenvalues (point spectrum only) -/

theorem bcBasis_mem_bcHam_domain (k : ℕ+) : bcBasis k ∈ bcHam.domain :=
  bcBasis_mem_multDomain _ k

/-- `H ε_k = (log k) ε_k`. -/
theorem bcHam_basis (k : ℕ+) :
    bcHam ⟨bcBasis k, bcBasis_mem_bcHam_domain k⟩ = (arithEnergy k : ℂ) • bcBasis k := by
  rw [multOp_basis]
  ext n
  by_cases h : n = k
  · subst h; simp [bcBasis]
  · simp [bcBasis, lp.single_apply_ne _ _ _ h]

/-- The **eigenvalues** of `H` are exactly the `log n`. This is the point spectrum only; the full
spectrum and the resolvent are not treated. -/
theorem hasEigenvalue_bcHam_iff (c : ℂ) :
    (∃ f : bcHam.domain, (f : L2PNat) ≠ 0 ∧ bcHam f = c • (f : L2PNat)) ↔
      ∃ n : ℕ+, c = arithEnergy n := by
  constructor
  · rintro ⟨f, hf0, hf⟩
    obtain ⟨n, hn⟩ : ∃ n, (f : L2PNat) n ≠ 0 := by
      by_contra h
      push Not at h
      exact hf0 (lp.ext (funext h))
    refine ⟨n, ?_⟩
    have := congrArg (fun g : L2PNat => g n) hf
    simp only [multOp_apply, FunLike.coe_smul, Pi.smul_apply, smul_eq_mul] at this
    exact (mul_right_cancel₀ hn this).symm
  · rintro ⟨n, rfl⟩
    refine ⟨⟨bcBasis n, bcBasis_mem_bcHam_domain n⟩, ?_, bcHam_basis n⟩
    intro h
    have := norm_bcBasis n
    rw [show bcBasis n = 0 from h, norm_zero] at this
    exact zero_ne_one this

/-- The Gibbs weight of Week 02 is `e^{-β E_n} / Z(β)` with `E_n = log n` the eigenvalue of `H`. -/
theorem bcWeight_eq_exp (β : ℝ) (n : ℕ+) :
    bcWeight β n = Real.exp (-β * arithEnergy n) / bcPartition β := by
  rw [bcWeight, Real.rpow_def_of_pos (by positivity), arithEnergy, mul_comm]

end ATNP
