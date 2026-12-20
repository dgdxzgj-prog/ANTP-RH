module

public import ATNP.Weil.RestrictedGram
public import Mathlib.LinearAlgebra.Matrix.PosDef

@[expose] public section

/-!
# Sesquilinear expansion of the restricted Gram form (Month 09 · Week 04, main line B, P59)

Weil layer. Imports `ATNP.Weil.RestrictedGram` only, without modifying it or anything it imports.
No external code.

* **Linearity of the right-hand side.** `explicitFormulaRHS` is `ℂ`-linear in the test function
  (`explicitFormulaRHS_add`, `explicitFormulaRHS_smul`): the pole term by linearity of the
  Mellin transform, the prime term because it is a finite sum (`summable_primePowerTerm`), the
  Archimedean term because its integrand is integrable for every test function
  (`archimedeanIntegrable`, Month 03). No explicit formula is used or assumed.
* **Bilinearity of the convolution.** `mulConv` is `ℂ`-bilinear (`mulConv_add_left`, …) and the
  involution is conjugate-linear (`invol_add`, `invol_smul`).
* **Sesquilinear form.** Hence `W(g, h)` is linear in `g` and conjugate-linear in `h`
  (`weilGramₛₗ`), and for finitely many test functions
  `W(∑ cᵢ gᵢ, ∑ cⱼ gⱼ) = ∑ᵢ ∑ⱼ cᵢ conj(cⱼ) W(gᵢ, gⱼ)` (`weilGram_sum_sum`). The Gram matrix
  `Mᵢⱼ = W(gⱼ, gᵢ)` is Hermitian (`isHermitian_weilGramMatrix`), its quadratic form is `W` on the
  span (`weilGramMatrix_quadForm`), and so `W ≥ 0` on the span iff `M` is positive semidefinite
  (`posSemidef_weilGramMatrix_iff`). This is a reformulation, not a proof of either side.

There is no positivity statement here: nothing says `W(g, g) ≥ 0` or that the Gram matrix is
positive semidefinite. `ExplicitFormulaStatement` is not proved or assumed. Weil positivity and
RH are not claimed.
-/

namespace ATNP

open MeasureTheory Set
open scoped ComplexConjugate ComplexOrder

/-! ## Linearity of `explicitFormulaRHS` -/

theorem coe_add_weil (g h : WeilTestFunction) : ⇑(g + h) = ⇑g + ⇑h := rfl

theorem coe_smul_weil (c : ℂ) (g : WeilTestFunction) : ⇑(c • g) = c • ⇑g := rfl

theorem poleCorrection_add (g h : WeilTestFunction) :
    PoleCorrection (g + h) = PoleCorrection g + PoleCorrection h := by
  simp only [PoleCorrection, testMellin_add]
  ring

theorem poleCorrection_smul (c : ℂ) (g : WeilTestFunction) :
    PoleCorrection (c • g) = c * PoleCorrection g := by
  simp only [PoleCorrection, testMellin_smul]
  ring

theorem primePowerTerm_add (f f' : ℝ → ℂ) (n : ℕ) :
    primePowerTerm (f + f') n = primePowerTerm f n + primePowerTerm f' n := by
  simp only [primePowerTerm, Pi.add_apply]
  ring

theorem primePowerTerm_smul (c : ℂ) (f : ℝ → ℂ) (n : ℕ) :
    primePowerTerm (c • f) n = c * primePowerTerm f n := by
  simp only [primePowerTerm, Pi.smul_apply, smul_eq_mul]
  ring

theorem primePowerContribution_add (g h : WeilTestFunction) :
    PrimePowerContribution (g + h) = PrimePowerContribution g + PrimePowerContribution h := by
  simp only [PrimePowerContribution, coe_add_weil, primePowerTerm_add]
  exact (summable_primePowerTerm g).tsum_add (summable_primePowerTerm h)

theorem primePowerContribution_smul (c : ℂ) (g : WeilTestFunction) :
    PrimePowerContribution (c • g) = c * PrimePowerContribution g := by
  simp only [PrimePowerContribution, coe_smul_weil, primePowerTerm_smul]
  exact tsum_mul_left

theorem archimedeanIntegrand_add (f f' : ℝ → ℂ) (x : ℝ) :
    archimedeanIntegrand (f + f') x = archimedeanIntegrand f x + archimedeanIntegrand f' x := by
  simp only [archimedeanIntegrand, Pi.add_apply]
  rw [← add_div]
  ring_nf

theorem archimedeanIntegrand_smul (c : ℂ) (f : ℝ → ℂ) (x : ℝ) :
    archimedeanIntegrand (c • f) x = c * archimedeanIntegrand f x := by
  simp only [archimedeanIntegrand, Pi.smul_apply, smul_eq_mul]
  rw [mul_div_assoc']
  ring_nf

theorem archimedeanContribution_add (g h : WeilTestFunction) :
    ArchimedeanContribution (g + h) = ArchimedeanContribution g + ArchimedeanContribution h := by
  have hI : ∫ x in Ioi (1 : ℝ), archimedeanIntegrand (⇑(g + h)) x =
      (∫ x in Ioi (1 : ℝ), archimedeanIntegrand (⇑g) x) +
        ∫ x in Ioi (1 : ℝ), archimedeanIntegrand (⇑h) x := by
    simp only [coe_add_weil, archimedeanIntegrand_add]
    exact integral_add (archimedeanIntegrable g) (archimedeanIntegrable h)
  rw [ArchimedeanContribution, ArchimedeanContribution, ArchimedeanContribution, hI,
    coe_add_weil, Pi.add_apply]
  ring

theorem archimedeanContribution_smul (c : ℂ) (g : WeilTestFunction) :
    ArchimedeanContribution (c • g) = c * ArchimedeanContribution g := by
  have hI : ∫ x in Ioi (1 : ℝ), archimedeanIntegrand (⇑(c • g)) x =
      c * ∫ x in Ioi (1 : ℝ), archimedeanIntegrand (⇑g) x := by
    simp only [coe_smul_weil, archimedeanIntegrand_smul]
    exact integral_const_mul c _
  rw [ArchimedeanContribution, ArchimedeanContribution, hI, coe_smul_weil, Pi.smul_apply,
    smul_eq_mul]
  ring

theorem explicitFormulaRHS_add (g h : WeilTestFunction) :
    explicitFormulaRHS (g + h) = explicitFormulaRHS g + explicitFormulaRHS h := by
  simp only [explicitFormulaRHS, poleCorrection_add, primePowerContribution_add,
    archimedeanContribution_add]
  ring

theorem explicitFormulaRHS_smul (c : ℂ) (g : WeilTestFunction) :
    explicitFormulaRHS (c • g) = c * explicitFormulaRHS g := by
  simp only [explicitFormulaRHS, poleCorrection_smul, primePowerContribution_smul,
    archimedeanContribution_smul]
  ring

/-! ## Bilinearity of `mulConv`, conjugate-linearity of `invol` -/

theorem integrable_logConv_integrand (g h : WeilTestFunction) (u : ℝ) :
    Integrable fun t => mellinLogPullback g t * mellinLogPullback h (u - t) := by
  refine Continuous.integrable_of_hasCompactSupport ?_ ?_
  · exact (mellinLogPullback_contDiff g).continuous.mul
      ((mellinLogPullback_contDiff h).continuous.comp (continuous_const.sub continuous_id))
  · exact (mellinLogPullback_hasCompactSupport g).mul_right

theorem logConv_add_left (g g' h : WeilTestFunction) (u : ℝ) :
    logConv (g + g') h u = logConv g h u + logConv g' h u := by
  simp only [logConv_apply]
  rw [← integral_add (integrable_logConv_integrand g h u) (integrable_logConv_integrand g' h u)]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  simp only [mellinLogPullback, coe_add_weil, Pi.add_apply]
  ring

theorem logConv_add_right (g h h' : WeilTestFunction) (u : ℝ) :
    logConv g (h + h') u = logConv g h u + logConv g h' u := by
  simp only [logConv_apply]
  rw [← integral_add (integrable_logConv_integrand g h u) (integrable_logConv_integrand g h' u)]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  simp only [mellinLogPullback, coe_add_weil, Pi.add_apply]
  ring

theorem logConv_smul_left (c : ℂ) (g h : WeilTestFunction) (u : ℝ) :
    logConv (c • g) h u = c * logConv g h u := by
  simp only [logConv_apply]
  rw [← integral_const_mul]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  simp only [mellinLogPullback, coe_smul_weil, Pi.smul_apply, smul_eq_mul]
  ring

theorem logConv_smul_right (c : ℂ) (g h : WeilTestFunction) (u : ℝ) :
    logConv g (c • h) u = c * logConv g h u := by
  simp only [logConv_apply]
  rw [← integral_const_mul]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  simp only [mellinLogPullback, coe_smul_weil, Pi.smul_apply, smul_eq_mul]
  ring

theorem mulConv_apply (g h : WeilTestFunction) (x : ℝ) :
    mulConv g h x = expPush (logConv g h) x := rfl

theorem mulConv_add_left (g g' h : WeilTestFunction) :
    mulConv (g + g') h = mulConv g h + mulConv g' h := by
  ext x
  simp only [coe_add_weil, Pi.add_apply, mulConv_apply, expPush]
  split_ifs
  · exact logConv_add_left g g' h _
  · simp

theorem mulConv_add_right (g h h' : WeilTestFunction) :
    mulConv g (h + h') = mulConv g h + mulConv g h' := by
  ext x
  simp only [coe_add_weil, Pi.add_apply, mulConv_apply, expPush]
  split_ifs
  · exact logConv_add_right g h h' _
  · simp

theorem mulConv_smul_left (c : ℂ) (g h : WeilTestFunction) :
    mulConv (c • g) h = c • mulConv g h := by
  ext x
  simp only [coe_smul_weil, Pi.smul_apply, smul_eq_mul, mulConv_apply, expPush]
  split_ifs
  · exact logConv_smul_left c g h _
  · simp

theorem mulConv_smul_right (c : ℂ) (g h : WeilTestFunction) :
    mulConv g (c • h) = c • mulConv g h := by
  ext x
  simp only [coe_smul_weil, Pi.smul_apply, smul_eq_mul, mulConv_apply, expPush]
  split_ifs
  · exact logConv_smul_right c g h _
  · simp

theorem invol_add (g h : WeilTestFunction) : invol (g + h) = invol g + invol h := by
  ext x
  rcases le_or_gt x 0 with hx | hx
  · simp only [WeilTestFunction.zero_of_nonpos _ hx]
  · simp only [coe_add_weil, Pi.add_apply, invol_apply hx, map_add]
    ring

theorem invol_smul (c : ℂ) (g : WeilTestFunction) : invol (c • g) = conj c • invol g := by
  ext x
  rcases le_or_gt x 0 with hx | hx
  · simp only [WeilTestFunction.zero_of_nonpos _ hx]
  · simp only [coe_smul_weil, Pi.smul_apply, invol_apply hx, smul_eq_mul, map_mul]
    ring

/-! ## The sesquilinear form -/

theorem weilGram_add_left (g g' h : WeilTestFunction) :
    weilGram (g + g') h = weilGram g h + weilGram g' h := by
  rw [weilGram, mulConv_add_left, explicitFormulaRHS_add]
  rfl

theorem weilGram_smul_left (c : ℂ) (g h : WeilTestFunction) :
    weilGram (c • g) h = c * weilGram g h := by
  rw [weilGram, mulConv_smul_left, explicitFormulaRHS_smul]
  rfl

theorem weilGram_add_right (g h h' : WeilTestFunction) :
    weilGram g (h + h') = weilGram g h + weilGram g h' := by
  rw [weilGram, invol_add, mulConv_add_right, explicitFormulaRHS_add]
  rfl

theorem weilGram_smul_right (c : ℂ) (g h : WeilTestFunction) :
    weilGram g (c • h) = conj c * weilGram g h := by
  rw [weilGram, invol_smul, mulConv_smul_right, explicitFormulaRHS_smul]
  rfl

/-- `W` as a sesquilinear form: linear in the first argument, conjugate-linear in the second. -/
noncomputable def weilGramₛₗ : WeilTestFunction →ₗ[ℂ] WeilTestFunction →ₗ⋆[ℂ] ℂ :=
  LinearMap.mk₂'ₛₗ (RingHom.id ℂ) (starRingEnd ℂ) weilGram weilGram_add_left
    weilGram_smul_left weilGram_add_right weilGram_smul_right

theorem weilGramₛₗ_apply (g h : WeilTestFunction) : weilGramₛₗ g h = weilGram g h := rfl

/-- **P59.** `W(∑ cᵢ gᵢ, ∑ cⱼ gⱼ) = ∑ᵢ ∑ⱼ cᵢ conj(cⱼ) W(gᵢ, gⱼ)`. -/
theorem weilGram_sum_sum {ι : Type*} (s : Finset ι) (c : ι → ℂ) (g : ι → WeilTestFunction) :
    weilGram (∑ i ∈ s, c i • g i) (∑ j ∈ s, c j • g j) =
      ∑ i ∈ s, ∑ j ∈ s, c i * conj (c j) * weilGram (g i) (g j) := by
  rw [← weilGramₛₗ_apply]
  simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply,
    LinearMap.map_smulₛₗ, smul_eq_mul, weilGramₛₗ_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-- The Gram matrix `Mᵢⱼ = W(gⱼ, gᵢ)`, oriented so that `star x ⬝ M x = W(∑ xᵢ gᵢ)`. -/
noncomputable def weilGramMatrix {ι : Type*} (g : ι → WeilTestFunction) : Matrix ι ι ℂ :=
  Matrix.of fun i j => weilGram (g j) (g i)

theorem isHermitian_weilGramMatrix {ι : Type*} (g : ι → WeilTestFunction) :
    (weilGramMatrix g).IsHermitian := by
  ext i j
  simp only [weilGramMatrix, Matrix.conjTranspose_apply, Matrix.of_apply]
  rw [weilGram_swap (g j) (g i)]
  exact Complex.conj_conj _

/-- The quadratic form of the Gram matrix is `W` on the span. -/
theorem weilGramMatrix_quadForm {ι : Type*} (g : ι → WeilTestFunction) (x : ι →₀ ℂ) :
    (x.sum fun i xi => x.sum fun j xj => star xi * weilGramMatrix g i j * xj) =
      weilGram (x.sum fun i c => c • g i) (x.sum fun i c => c • g i) := by
  simp only [Finsupp.sum, weilGramMatrix, Matrix.of_apply]
  rw [weilGram_sum_sum, Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [Complex.star_def]
  ring

/-- **Restricted positivity ⇔ Gram positive semidefinite.** `W` is nonnegative on the span of
`(gᵢ)` iff the Gram matrix is positive semidefinite. Neither side is proved here. -/
theorem posSemidef_weilGramMatrix_iff {ι : Type*} (g : ι → WeilTestFunction) :
    (weilGramMatrix g).PosSemidef ↔
      ∀ x : ι →₀ ℂ, 0 ≤ weilGram (x.sum fun i c => c • g i) (x.sum fun i c => c • g i) := by
  refine ⟨fun h x => weilGramMatrix_quadForm g x ▸ h.2 x, fun h => ⟨isHermitian_weilGramMatrix g,
    fun x => (weilGramMatrix_quadForm g x).symm ▸ h x⟩⟩

end ATNP
