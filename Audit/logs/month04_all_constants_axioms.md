commit: 3c5dcee2c39935063907c710da33c3b682767c5b

# Month 04 · 全常量公理审计与完整验证日志

在提交 `3c5dcee2c39935063907c710da33c3b682767c5b` 的干净工作树上（唯一的未跟踪文件 `Audit/week01_review_og.jpg` 不参与构建）依次运行下列命令。每条命令的退出码记录在其输出之后。

## 根模块中的 Month 04 导入

```
8:import ATNP.Physics.HilbertSpace
9:import ATNP.Physics.UnitaryFlow
10:import ATNP.Physics.Padic
11:import ATNP.Physics.Adeles
12:import ATNP.Physics.AdelicMeasure
13:import ATNP.Physics.UnitaryDilation
14:import ATNP.Physics.StrongContinuity
15:import ATNP.Physics.StoneGenerator
16:import ATNP.Physics.MellinDynamics
17:import ATNP.Physics.AdelicScaling
```

## `lake build`（只保留输出的最后 3 行；完整输出见 CI）

```
Build completed successfully (7933 jobs).
```

exit code: 0

## `lake env lean ATNP.lean`

```
```

exit code: 0

## `./scripts/verify_month04.sh`

```
commit: 3c5dcee2c39935063907c710da33c3b682767c5b
== root imports
10:import ATNP.Physics.Padic
11:import ATNP.Physics.Adeles
12:import ATNP.Physics.AdelicMeasure
13:import ATNP.Physics.UnitaryDilation
14:import ATNP.Physics.StrongContinuity
15:import ATNP.Physics.StoneGenerator
16:import ATNP.Physics.MellinDynamics
17:import ATNP.Physics.AdelicScaling
== key declarations
99:theorem rat_product_formula {q : ℚ} (hq : q ≠ 0) :
64:abbrev RatAdele := AdeleRing ℤ ℚ
70:abbrev RatIdeleClassGroup := IdeleClassGroup ℤ ℚ
92:theorem eventually_norm_finiteAdeleComponent_le_one (a : RatFiniteAdele) :
178:theorem ratAdele_norm_algebraMap_eq_one {q : ℚ} (hq : q ≠ 0) :
187:noncomputable def ratInfiniteAdeleEquivReal : InfiniteAdeleRing ℚ ≃+* ℝ :=
43:noncomputable def multHaar : Measure ℝ := Measure.map Real.exp volume
66:theorem multHaar_eq_withDensity :
55:noncomputable def dilation (t : ℝ) : L2mult →ₗᵢ[ℂ] L2mult :=
122:noncomputable def dilationHom : Multiplicative ℝ →* unitary (L2mult →L[ℂ] L2mult) where
177:noncomputable def logCoordEquiv : L2mult ≃ₗᵢ[ℂ] L2line :=
185:theorem logCoord_dilation (t : ℝ) (f : L2mult) :
54:theorem continuous_translation_apply (φ : L2line) : Continuous fun t : ℝ => translation t φ := by
64:theorem continuous_dilation_apply (f : L2mult) : Continuous fun t : ℝ => dilation t f := by
69:theorem tendsto_dilation_sub_zero (f : L2mult) :
94:theorem not_isLocallyFiniteMeasure_multHaar : ¬ IsLocallyFiniteMeasure multHaar := by
40:structure StronglyContinuousUnitaryGroup (E : Type*) [NormedAddCommGroup E]
108:noncomputable def generator : E →ₗ.[ℂ] E where
142:theorem generator_isFormalAdjoint : U.generator.IsFormalAdjoint U.generator := by
163:def StoneGeneratorStatement [CompleteSpace E] : Prop :=
214:noncomputable def dilationGroup : StronglyContinuousUnitaryGroup L2mult where
46:theorem mellin_dilation (f : ℝ → ℂ) (t : ℝ) (s : ℂ) :
76:theorem mellin_imagAxis_eq_fourier_logCoord (f : ℝ → ℂ) (τ : ℝ) :
82:theorem fourier_translate (φ : ℝ → ℂ) (t ξ : ℝ) :
114:theorem lintegral_sqrt_twist (f : ℝ → ℂ) (hf : Measurable f) :
43:noncomputable def adeleScale (c : ℝ) (a : RatAdele) : RatAdele := infiniteScale c * a
66:theorem adeleScale_orbit (c : ℝ) {a b : RatAdele} (h : ∃ q : ℚˣ, b = q • a) :
== StoneGeneratorStatement is never asserted unconditionally
== no sorry / axiom in ATNP sources
== build
Build completed successfully (7933 jobs).
root module OK
ATNP/Physics/Padic.lean OK
ATNP/Physics/Adeles.lean OK
ATNP/Physics/AdelicMeasure.lean OK
ATNP/Physics/UnitaryDilation.lean OK
ATNP/Physics/StrongContinuity.lean OK
ATNP/Physics/StoneGenerator.lean OK
ATNP/Physics/MellinDynamics.lean OK
ATNP/Physics/AdelicScaling.lean OK
== Mathlib survey names (#check)
survey names OK
== axioms
'ATNP.padicNorm_eq_one_of_not_dvd' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.finite_setOf_padicNorm_ne_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.eventually_padicNorm_eq_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.eventually_padicNorm_le_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.padicNorm_natCast_eq_inv_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.finprod_padicNorm_natCast' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.padicNorm_abs' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.rat_product_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.setOf_padicNorm_zero_ne_one_infinite' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ratAdele_algebraMap_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.finiteAdeleComponent_algebraMap' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.norm_finiteAdeleComponent_algebraMap' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.eventually_norm_finiteAdeleComponent_le_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.primeIdeal_asIdeal' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.absNorm_primeIdeal' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adicAbv_primeIdeal_natCast_prime' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adicAbv_primeIdeal_eq_padic' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.norm_embedding_primeIdeal' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.norm_ratFiniteAdele_algebraMap_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ratFiniteAdele_norm_algebraMap' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ratAdele_norm_algebraMap_eq_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ratInfiniteAdeleEquivReal' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ratInfiniteAdeleEquivReal_algebraMap' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.multHaar' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.measurePreserving_exp_multHaar' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.measurePreserving_log_multHaar' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.multHaar_Iic_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ae_multHaar_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.multHaar_eq_withDensity' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.measurePreserving_mul_left_multHaar' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.padicUnitBall_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.exists_padic_addHaar' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.coeFn_dilation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilation_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilation_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.norm_dilation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.inner_dilation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilation_neg_dilation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilationEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilationUnitary' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilationUnitary_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilationUnitary_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilationUnitary_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilationHom' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.translation_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.translation_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.logCoord_expCoord' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.expCoord_logCoord' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.logCoordEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.logCoord_dilation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilation_eq_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.shiftMap' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.continuous_translation_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.expCoord_logCoord_dilation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.continuous_dilation_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_dilation_sub_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_translation_sub_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.continuous_dilationUnitary_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.multHaar_Ioo_zero_eq_top' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.not_isLocallyFiniteMeasure_multHaar' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.norm_map' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.domain' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.derivative' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.generator' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.tendsto_diffQuot_generator' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.generator_eq_of_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.inner_diffQuot' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.generator_isFormalAdjoint' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.generator_isClosed_of_stone' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ATNP.StronglyContinuousUnitaryGroup.generator_trivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.inner_translation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.inner_dilation_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.translationGroup' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilationGroup' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.dilationGroup_generator_isFormalAdjoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.translationGroup_generator_isFormalAdjoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ofReal_exp_neg_cpow_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.mellin_dilation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.mellin_dilation_imagAxis' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.norm_mellin_dilation_imagAxis' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.mellin_imagAxis_eq_fourier' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.fourier_comp_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.mellin_imagAxis_eq_fourier_logCoord' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.fourier_translate' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.norm_fourier_translate' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.mellin_sqrt_twist' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.lintegral_sqrt_twist' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.infiniteScale' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.infiniteScale_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.infiniteScale_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adeleScale' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adeleScale_fst' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adeleScale_snd' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adeleScale_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adeleScale_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adeleScale_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adeleScale_orbit' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.infiniteScale_fst' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.adeleScale_algebraMap_fst' depends on axioms: [propext, Classical.choice, Quot.sound]
axioms OK (100 declarations, standard three only)
== all constants of the eight Month 04 modules (collectAxioms)
module ATNP.Physics.Padic: 14 constants
module ATNP.Physics.Adeles: 24 constants
module ATNP.Physics.AdelicMeasure: 14 constants
module ATNP.Physics.UnitaryDilation: 45 constants
module ATNP.Physics.StrongContinuity: 14 constants
module ATNP.Physics.StoneGenerator: 68 constants
module ATNP.Physics.MellinDynamics: 11 constants
module ATNP.Physics.AdelicScaling: 13 constants
constants scanned: 203; with non-standard axioms: 0
all-constants axioms OK
```

exit code: 0

## `./scripts/verify_month03.sh`

```
commit: 3c5dcee2c39935063907c710da33c3b682767c5b
== root imports
21:import ATNP.Weil.ZeroSum
22:import ATNP.Weil.ZeroSumConvergence
23:import ATNP.Weil.ZeroSymmetry
24:import ATNP.Weil.ExplicitFormula
25:import ATNP.Weil.WeilQuadraticForm
== type definitions
220:def ZeroSumWeightedAbsConv (G : ℂ → ℂ) (zeros : Set ℂ) (weight : ℂ → ℕ) : Prop :=
281:structure MultiplicityZeroSum where
151:def PositiveZeroCountingBound (C : ℝ) (d : ℕ) : Prop :=
258:def RiemannVonMangoldtStatement : Prop :=
413:def ExplicitFormulaStatement (g : WeilTestFunction) : Prop :=
245:theorem archimedeanIntegrable (g : WeilTestFunction) : ArchimedeanIntegrable g := by
77:noncomputable def weilQuadraticFormTruncated (T : ℝ) : RealFunctional :=
163:noncomputable def weilQuadraticForm : RealFunctional :=
== no sorry / axiom in ATNP sources
== build
Build completed successfully (7933 jobs).
root module OK
ATNP/Weil/ZeroSum.lean OK
ATNP/Weil/ZeroSumConvergence.lean OK
ATNP/Weil/ZeroSymmetry.lean OK
ATNP/Weil/ExplicitFormula.lean OK
ATNP/Weil/WeilQuadraticForm.lean OK
== axioms
'ATNP.one_le_zeroMultiplicity_of_nontrivialZero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nontrivialZerosImBounded_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.infinite_trivialZeros_in_height_zero_slice' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroCountingFunctionUnweighted_le_zeroCountingFunction' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ZeroSumFinite.absConv_unweighted' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ZeroSumWeightedAbsConv.of_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ZeroSumFinite.absConv_weighted' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ZeroSumFinite.sum_eq_tsum' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.MultiplicityZeroSum.summable' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ZeroSumFinite.toMultiplicityZeroSum_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroSumFinite_nontrivialImBounded_sum_of_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ZeroSumFinite.sum_empty' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.weightedSummable_of_countingBound_of_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.ZeroSumWeightedAbsConv.of_countingBound_of_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.WeightedCountingBound.of_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.rapidDecayOn_zeroPairTerm_testMellin' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nontrivialZeroSum_weightedAbsConv_of_countingBound' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.analyticOrderAt_riemannZeta_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroMultiplicity_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nontrivialZero_conj_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nontrivialZero_one_sub_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nontrivialZerosAbsImBounded_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroCountingFunction_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.positiveZeroCountingBound_of_nontrivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nontrivialZeroCountingBound_of_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.positiveZeroCountingBound_of_riemannVonMangoldt' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nontrivialZeroCountingBound_of_riemannVonMangoldt' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ATNP.primePowerTerm_mellinDual' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.summable_primePowerTerm' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.primePowerContribution_eq_truncation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_primePowerTruncation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.archimedeanIntegrand_mellinDual' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_archimedeanTruncation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.rapidDecayOn_testMellin' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroContributionAbsConv_of_countingBound' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_zeroContributionTruncation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.explicitFormulaStatement_iff_of_countingBound' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroContributionAbsConv_of_riemannVonMangoldt' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.mellin_mellinDual' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.mellin_mellinDual_testFunction' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.poleCorrection_mellinDual' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.archimedeanIntegrable' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_archimedeanTruncation_unconditional' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroPairTerm_conj_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroPairTerm_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.weilPairingSumTruncated_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.weilQuadraticFormTruncated_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.weilPairingSumTruncated_conj_eq_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.weilPairingSumTruncated_im_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.weilQuadraticFormTruncated_nonneg_of_RH' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.weilPairingSum_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.weilQuadraticForm_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_weilPairingSumTruncated' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_weilQuadraticFormTruncated' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.tendsto_weilQuadraticFormTruncated_of_riemannVonMangoldt' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ATNP.weilQuadraticForm_isPositive_of_hilbertRep' depends on axioms: [propext, Classical.choice, Quot.sound]
axioms OK (57 declarations, standard three only)
== explicit-formula normalisation (numerical sanity check, not a proof)
center x=2     zeros=-0.198235651712 rhs=-0.198235651735 diff=+2.32e-11
center x=1     zeros=+0.174571042992 rhs=+0.174571092997 diff=-5.00e-08
center x=1/2   zeros=-0.103314532198 rhs=-0.103314532205 diff=+7.58e-12
OK (max |diff| = 5.00e-08)
```

exit code: 0

## `lake env lean scripts/Month04AxiomsAll.lean`

```
module ATNP.Physics.Padic: 14 constants
module ATNP.Physics.Adeles: 24 constants
module ATNP.Physics.AdelicMeasure: 14 constants
module ATNP.Physics.UnitaryDilation: 45 constants
module ATNP.Physics.StrongContinuity: 14 constants
module ATNP.Physics.StoneGenerator: 68 constants
module ATNP.Physics.MellinDynamics: 11 constants
module ATNP.Physics.AdelicScaling: 13 constants
constants scanned: 203; with non-standard axioms: 0
```

exit code: 0

