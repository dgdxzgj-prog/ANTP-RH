# 阶段总审附录：`文件 :: 声明` 清单（机械生成）

由 `Experiments/Month11/stage_audit_decls.py` 从 `ATNP/**/*.lean` 与冻结清单 `scripts/Month0{7,8,9}Final.sha256` 生成；路线归类是人工指定的文件前缀表（脚本内 `ROUTES`）。只列顶层声明；`private` 声明计数但不逐条列出。

**图例.** 冻结：所在文件属于哪个冻结清单（空 = 未冻结）。封闭 `Prop` 陈述：不带参数、值为 `Prop` 的 `def`，即**未证陈述**（如 `RHStatement`、`ExplicitFormulaStatement`），不是定理；谓词定义：带参数、值为 `Prop` 的 `def`（如 `IsPositive`），只是定义；名字以 `Statement` 结尾的带参数 `Prop` 定义（如 `ExplicitFormulaStatement g`）单列为带参数未证陈述。判据是文本层面的（`:= ` 前是否有绑定括号），不是类型检查。本附录不判断数学意义，只供 `StageAudit.md` 引用。

**局限.** 这是文本扫描，不是 Lean 语法解析或内核确认：声明计数依赖行首正则；`Prop` 陈述分类依赖声明后六行的文本模式；宏或 `variable` 生成的声明不计入。数字应读作「机械扫描统计」，不是 Lean 环境中的声明总量。

RH 未由本项目证明。

## 汇总

| 路线 | 文件 | 冻结文件 | 顶层声明 | theorem/lemma | 未证 `Prop` 陈述 | 谓词定义 |
|---|---|---|---|---|---|---|
| R0 基础设施（RH 陈述、定义） | 3 | 0 | 23 | 15 | 1 | 2 |
| R1 Weil 显式公式与二次型 | 15 | 3 | 384 | 287 | 3 | 18 |
| R2 阿代尔与缩放动力学 | 10 | 8 | 151 | 118 | 1 | 0 |
| R3 Bost–Connes、算术 Hamiltonian 与散射 | 14 | 14 | 518 | 418 | 0 | 3 |
| R4 熵型张量模型 | 7 | 7 | 184 | 148 | 0 | 4 |
| R5 外部路线的有限模型 | 4 | 4 | 111 | 81 | 1 | 10 |
| R6 Frobenius–Dwork 与子式整除 | 5 | 5 | 184 | 164 | 0 | 5 |
| 合计 | 58 | 41 | 1555 | 1231 | 6 | 42 |

全部文件中 `sorry` 出现 0 次，`axiom` 声明 0 个（文本扫描，注释已剔除）。未归类文件：无。冻结清单中不在 `ATNP/` 的条目：无。

R7（饱和斜率）、R8（零点入口框架）没有 Lean 模块。

## R0. 基础设施（RH 陈述、定义）

### `ATNP/Basic/Definitions.lean`

顶层声明 4（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Basic/Definitions.lean :: CriticalLine` | 谓词定义（`Prop` 值） | 17 |
| `ATNP/Basic/Definitions.lean :: NontrivialZero` | 谓词定义（`Prop` 值） | 21 |
| `ATNP/Basic/Definitions.lean :: RHStatement` | **封闭 `Prop` 陈述（未证）** | 30 |
| `ATNP/Basic/Definitions.lean :: one_half_on_criticalLine` | theorem | 34 |

### `ATNP/Basic/LeanBasics.lean`

顶层声明 18（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Basic/LeanBasics.lean :: addition_comm` | theorem | 16 |
| `ATNP/Basic/LeanBasics.lean :: identity_function` | theorem | 19 |
| `ATNP/Basic/LeanBasics.lean :: int_neg_neg` | theorem | 22 |
| `ATNP/Basic/LeanBasics.lean :: real_add_zero` | theorem | 25 |
| `ATNP/Basic/LeanBasics.lean :: complex_re_add` | theorem | 28 |
| `ATNP/Basic/LeanBasics.lean :: and_from_proofs` | theorem | 31 |
| `ATNP/Basic/LeanBasics.lean :: or_from_left` | theorem | 34 |
| `ATNP/Basic/LeanBasics.lean :: double` | def | 37 |
| `ATNP/Basic/LeanBasics.lean :: double_zero` | theorem | 40 |
| `ATNP/Basic/LeanBasics.lean :: evens` | def | 44 |
| `ATNP/Basic/LeanBasics.lean :: zero_mem_evens` | theorem | 47 |
| `ATNP/Basic/LeanBasics.lean :: add_zero_forall` | theorem | 50 |
| `ATNP/Basic/LeanBasics.lean :: exists_zero` | theorem | 53 |
| `ATNP/Basic/LeanBasics.lean :: SamplePoint` | structure | 56 |
| `ATNP/Basic/LeanBasics.lean :: origin` | def | 60 |
| `ATNP/Basic/LeanBasics.lean :: origin_x` | theorem | 63 |
| `ATNP/Basic/LeanBasics.lean :: HasLabel` | class | 66 |
| `ATNP/Basic/LeanBasics.lean :: samplePoint_label` | theorem | 72 |

### `ATNP/Basic/RHStatement.lean`

顶层声明 1（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Basic/RHStatement.lean :: mathlib_RH_implies_RHStatement` | theorem | 27 |

## R1. Weil 显式公式与二次型

### `ATNP/Analysis/CompletedZeta.lean`

顶层声明 35（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Analysis/CompletedZeta.lean :: re_one_sub` | lemma | 41 |
| `ATNP/Analysis/CompletedZeta.lean :: xi` | def | 45 |
| `ATNP/Analysis/CompletedZeta.lean :: Xi` | def | 49 |
| `ATNP/Analysis/CompletedZeta.lean :: completedRiemannZeta_eq_Gammaℝ_mul_zeta` | theorem | 53 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_eq_half_mul_completedRiemannZeta` | theorem | 57 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_eq_half_mul_completedRiemannZeta₀` | theorem | 63 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_one_sub` | theorem | 73 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_eq_half_mul_completed_of_strip` | theorem | 82 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_one_sub_of_strip` | theorem | 90 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_eq_zero_iff_riemannZeta_eq_zero_of_strip` | theorem | 105 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_eq_zero_of_nontrivialZero` | theorem | 132 |
| `ATNP/Analysis/CompletedZeta.lean :: nontrivialZero_of_xi_eq_zero_of_strip` | theorem | 136 |
| `ATNP/Analysis/CompletedZeta.lean :: nontrivialZero_one_sub` | theorem | 142 |
| `ATNP/Analysis/CompletedZeta.lean :: not_nontrivialZero_zero` | theorem | 155 |
| `ATNP/Analysis/CompletedZeta.lean :: not_nontrivialZero_one` | theorem | 160 |
| `ATNP/Analysis/CompletedZeta.lean :: not_nontrivialZero_of_Gammaℝ_eq_zero` | theorem | 166 |
| `ATNP/Analysis/CompletedZeta.lean :: Gammaℝ_zero_re_nonpos` | theorem | 172 |
| `ATNP/Analysis/CompletedZeta.lean :: Gammaℝ_eq_zero_at_trivialZero` | theorem | 182 |
| `ATNP/Analysis/CompletedZeta.lean :: re_one_half_add_it` | theorem | 187 |
| `ATNP/Analysis/CompletedZeta.lean :: criticalLine_one_half_add_it` | theorem | 190 |
| `ATNP/Analysis/CompletedZeta.lean :: Xi_eq_zero_iff_riemannZeta_eq_zero` | theorem | 195 |
| `ATNP/Analysis/CompletedZeta.lean :: Xi_neg` | theorem | 205 |
| `ATNP/Analysis/CompletedZeta.lean :: classicalXi` | def | 229 |
| `ATNP/Analysis/CompletedZeta.lean :: differentiable_classicalXi` | theorem | 232 |
| `ATNP/Analysis/CompletedZeta.lean :: classicalXi_one_sub` | theorem | 241 |
| `ATNP/Analysis/CompletedZeta.lean :: classicalXi_zero` | theorem | 246 |
| `ATNP/Analysis/CompletedZeta.lean :: classicalXi_one` | theorem | 250 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_zero` | theorem | 254 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_one` | theorem | 258 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_ne_classicalXi_zero` | theorem | 262 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_ne_classicalXi_one` | theorem | 266 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_eq_zero_of_Gammaℝ_eq_zero` | theorem | 270 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_eq_classicalXi` | theorem | 276 |
| `ATNP/Analysis/CompletedZeta.lean :: xi_eq_classicalXi_of_strip` | theorem | 302 |
| `ATNP/Analysis/CompletedZeta.lean :: classicalXi_eq_xi_on_critical_line` | theorem | 313 |

### `ATNP/Analysis/ZetaBasics.lean`

顶层声明 7（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Analysis/ZetaBasics.lean :: trivialZero_outside_strip` | theorem | 26 |
| `ATNP/Analysis/ZetaBasics.lean :: RHStatement_implies_RiemannHypothesis` | theorem | 48 |
| `ATNP/Analysis/ZetaBasics.lean :: RHStatement_iff_RiemannHypothesis` | theorem | 64 |
| `ATNP/Analysis/ZetaBasics.lean :: zeta_dirichletSeries_of_one_lt_re` | theorem | 75 |
| `ATNP/Analysis/ZetaBasics.lean :: zeta_differentiableAt_off_one` | theorem | 80 |
| `ATNP/Analysis/ZetaBasics.lean :: riemannZeta_one_sub_applicable_of_strip` | theorem | 90 |
| `ATNP/Analysis/ZetaBasics.lean :: riemannZeta_one_sub_of_strip` | theorem | 103 |

### `ATNP/Weil/ExplicitFormula.lean`

顶层声明 39（其中 private 3）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/ExplicitFormula.lean :: mellinDual` | def | 60 |
| `ATNP/Weil/ExplicitFormula.lean :: mellinDual_one` | lemma | 62 |
| `ATNP/Weil/ExplicitFormula.lean :: mellin_mellinDual` | theorem | 67 |
| `ATNP/Weil/ExplicitFormula.lean :: mellin_mellinDual_testFunction` | theorem | 80 |
| `ATNP/Weil/ExplicitFormula.lean :: primePowerTerm` | def | 87 |
| `ATNP/Weil/ExplicitFormula.lean :: primePowerTruncation` | def | 91 |
| `ATNP/Weil/ExplicitFormula.lean :: PrimePowerContribution` | def | 95 |
| `ATNP/Weil/ExplicitFormula.lean :: primePowerTerm_mellinDual` | theorem | 98 |
| `ATNP/Weil/ExplicitFormula.lean :: primePowerTerm_eventually_zero` | theorem | 109 |
| `ATNP/Weil/ExplicitFormula.lean :: summable_primePowerTerm` | theorem | 126 |
| `ATNP/Weil/ExplicitFormula.lean :: primePowerContribution_eq_truncation` | theorem | 133 |
| `ATNP/Weil/ExplicitFormula.lean :: tendsto_primePowerTruncation` | theorem | 139 |
| `ATNP/Weil/ExplicitFormula.lean :: PoleCorrection` | def | 151 |
| `ATNP/Weil/ExplicitFormula.lean :: poleCorrection_mellinDual` | theorem | 155 |
| `ATNP/Weil/ExplicitFormula.lean :: archimedeanConstant` | def | 163 |
| `ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrand` | def | 167 |
| `ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrand_mellinDual` | theorem | 170 |
| `ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrand_numerator_one` | theorem | 179 |
| `ATNP/Weil/ExplicitFormula.lean :: ArchimedeanIntegrable` | 谓词定义（`Prop` 值） | 186 |
| `ATNP/Weil/ExplicitFormula.lean :: ArchimedeanContribution` | def | 191 |
| `ATNP/Weil/ExplicitFormula.lean :: archimedeanTruncation` | def | 195 |
| `ATNP/Weil/ExplicitFormula.lean :: tendsto_archimedeanTruncation` | theorem | 198 |
| `ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrable` | theorem | 245 |
| `ATNP/Weil/ExplicitFormula.lean :: tendsto_archimedeanTruncation_unconditional` | theorem | 335 |
| `ATNP/Weil/ExplicitFormula.lean :: zeroTerm` | def | 342 |
| `ATNP/Weil/ExplicitFormula.lean :: zeroContributionTruncation` | 谓词定义（`Prop` 值） | 347 |
| `ATNP/Weil/ExplicitFormula.lean :: ZeroContributionAbsConv` | 谓词定义（`Prop` 值） | 351 |
| `ATNP/Weil/ExplicitFormula.lean :: ZeroContribution` | def | 355 |
| `ATNP/Weil/ExplicitFormula.lean :: rapidDecayOn_testMellin` | theorem | 359 |
| `ATNP/Weil/ExplicitFormula.lean :: zeroContributionAbsConv_of_countingBound` | theorem | 370 |
| `ATNP/Weil/ExplicitFormula.lean :: summable_zeroTerm_of_absConv` | theorem | 376 |
| `ATNP/Weil/ExplicitFormula.lean :: tendsto_zeroContributionTruncation` | theorem | 383 |
| `ATNP/Weil/ExplicitFormula.lean :: explicitFormulaRHS` | def | 407 |
| `ATNP/Weil/ExplicitFormula.lean :: ExplicitFormulaStatement` | **带参数 `Prop` 陈述（未证）** | 413 |
| `ATNP/Weil/ExplicitFormula.lean :: explicitFormulaStatement_iff_of_countingBound` | theorem | 420 |
| `ATNP/Weil/ExplicitFormula.lean :: zeroContributionAbsConv_of_riemannVonMangoldt` | theorem | 432 |

### `ATNP/Weil/GramExpansion.lean`（冻结：Month09）

顶层声明 37（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/GramExpansion.lean :: coe_add_weil` | theorem | 40 |
| `ATNP/Weil/GramExpansion.lean :: coe_smul_weil` | theorem | 42 |
| `ATNP/Weil/GramExpansion.lean :: poleCorrection_add` | theorem | 44 |
| `ATNP/Weil/GramExpansion.lean :: poleCorrection_smul` | theorem | 49 |
| `ATNP/Weil/GramExpansion.lean :: primePowerTerm_add` | theorem | 54 |
| `ATNP/Weil/GramExpansion.lean :: primePowerTerm_smul` | theorem | 59 |
| `ATNP/Weil/GramExpansion.lean :: primePowerContribution_add` | theorem | 64 |
| `ATNP/Weil/GramExpansion.lean :: primePowerContribution_smul` | theorem | 69 |
| `ATNP/Weil/GramExpansion.lean :: archimedeanIntegrand_add` | theorem | 74 |
| `ATNP/Weil/GramExpansion.lean :: archimedeanIntegrand_smul` | theorem | 80 |
| `ATNP/Weil/GramExpansion.lean :: archimedeanContribution_add` | theorem | 86 |
| `ATNP/Weil/GramExpansion.lean :: archimedeanContribution_smul` | theorem | 97 |
| `ATNP/Weil/GramExpansion.lean :: explicitFormulaRHS_add` | theorem | 107 |
| `ATNP/Weil/GramExpansion.lean :: explicitFormulaRHS_smul` | theorem | 113 |
| `ATNP/Weil/GramExpansion.lean :: integrable_logConv_integrand` | theorem | 121 |
| `ATNP/Weil/GramExpansion.lean :: logConv_add_left` | theorem | 128 |
| `ATNP/Weil/GramExpansion.lean :: logConv_add_right` | theorem | 136 |
| `ATNP/Weil/GramExpansion.lean :: logConv_smul_left` | theorem | 144 |
| `ATNP/Weil/GramExpansion.lean :: logConv_smul_right` | theorem | 152 |
| `ATNP/Weil/GramExpansion.lean :: mulConv_apply` | theorem | 160 |
| `ATNP/Weil/GramExpansion.lean :: mulConv_add_left` | theorem | 163 |
| `ATNP/Weil/GramExpansion.lean :: mulConv_add_right` | theorem | 171 |
| `ATNP/Weil/GramExpansion.lean :: mulConv_smul_left` | theorem | 179 |
| `ATNP/Weil/GramExpansion.lean :: mulConv_smul_right` | theorem | 187 |
| `ATNP/Weil/GramExpansion.lean :: invol_add` | theorem | 195 |
| `ATNP/Weil/GramExpansion.lean :: invol_smul` | theorem | 202 |
| `ATNP/Weil/GramExpansion.lean :: weilGram_add_left` | theorem | 211 |
| `ATNP/Weil/GramExpansion.lean :: weilGram_smul_left` | theorem | 216 |
| `ATNP/Weil/GramExpansion.lean :: weilGram_add_right` | theorem | 221 |
| `ATNP/Weil/GramExpansion.lean :: weilGram_smul_right` | theorem | 226 |
| `ATNP/Weil/GramExpansion.lean :: weilGramₛₗ` | def | 232 |
| `ATNP/Weil/GramExpansion.lean :: weilGramₛₗ_apply` | theorem | 236 |
| `ATNP/Weil/GramExpansion.lean :: weilGram_sum_sum` | theorem | 239 |
| `ATNP/Weil/GramExpansion.lean :: weilGramMatrix` | def | 252 |
| `ATNP/Weil/GramExpansion.lean :: isHermitian_weilGramMatrix` | theorem | 255 |
| `ATNP/Weil/GramExpansion.lean :: weilGramMatrix_quadForm` | theorem | 263 |
| `ATNP/Weil/GramExpansion.lean :: posSemidef_weilGramMatrix_iff` | theorem | 274 |

### `ATNP/Weil/HilbertRepresentation.lean`

顶层声明 17（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/HilbertRepresentation.lean :: LinearInnerRepresentation` | structure | 35 |
| `ATNP/Weil/HilbertRepresentation.lean :: HilbertInnerRepresentation` | structure | 41 |
| `ATNP/Weil/HilbertRepresentation.lean :: HilbertInnerRepresentation.toLinearInnerRepresentation` | def | 46 |
| `ATNP/Weil/HilbertRepresentation.lean :: LinearInnerRepresentation.IsContinuous` | 谓词定义（`Prop` 值） | 52 |
| `ATNP/Weil/HilbertRepresentation.lean :: LinearInnerRepresentation.IsBoundedWith` | 谓词定义（`Prop` 值） | 59 |
| `ATNP/Weil/HilbertRepresentation.lean :: LinearInnerRepresentation.normSquare` | def | 65 |
| `ATNP/Weil/HilbertRepresentation.lean :: LinearInnerRepresentation.normSquare_eq_re_inner` | theorem | 70 |
| `ATNP/Weil/HilbertRepresentation.lean :: LinearInnerRepresentation.normSquare_nonneg` | theorem | 78 |
| `ATNP/Weil/HilbertRepresentation.lean :: RepresentsByNormSquare` | 谓词定义（`Prop` 值） | 85 |
| `ATNP/Weil/HilbertRepresentation.lean :: RepresentsByNormSquare.isPositive` | theorem | 90 |
| `ATNP/Weil/HilbertRepresentation.lean :: RepresentsByNormSquare.toNormSquareRepresentation` | def | 100 |
| `ATNP/Weil/HilbertRepresentation.lean :: WeilNormSquareRepresentationExists` | 谓词定义（`Prop` 值） | 109 |
| `ATNP/Weil/HilbertRepresentation.lean :: zeroLinearInnerRepresentation` | def | 116 |
| `ATNP/Weil/HilbertRepresentation.lean :: zeroLinearInnerRepresentation_normSquare` | theorem | 119 |
| `ATNP/Weil/HilbertRepresentation.lean :: zero_represents_zeroFunctional` | theorem | 124 |
| `ATNP/Weil/HilbertRepresentation.lean :: zeroHilbertInnerRepresentation` | def | 130 |
| `ATNP/Weil/HilbertRepresentation.lean :: zero_hilbert_represents_zeroFunctional` | theorem | 133 |

### `ATNP/Weil/MellinTransform.lean`

顶层声明 56（其中 private 11）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.exists_pos_le_of_mem_tsupport` | theorem | 50 |
| `ATNP/Weil/MellinTransform.lean :: mellinIntegrand` | def | 63 |
| `ATNP/Weil/MellinTransform.lean :: mellinIntegrand_eq_smul` | theorem | 66 |
| `ATNP/Weil/MellinTransform.lean :: mellinIntegrand_eq_zero_of_eq_zero` | theorem | 70 |
| `ATNP/Weil/MellinTransform.lean :: continuous_mellinIntegrand_of_vanishes_below` | theorem | 75 |
| `ATNP/Weil/MellinTransform.lean :: hasCompactSupport_mellinIntegrand` | theorem | 92 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.eq_zero_of_le_of_tsupport_lb` | theorem | 100 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.testMellinConvergent` | theorem | 111 |
| `ATNP/Weil/MellinTransform.lean :: testMellinConvergent_nonzeroWeilTestFunction` | theorem | 129 |
| `ATNP/Weil/MellinTransform.lean :: testMellin_eq` | theorem | 133 |
| `ATNP/Weil/MellinTransform.lean :: testMellin_add` | theorem | 138 |
| `ATNP/Weil/MellinTransform.lean :: testMellin_smul` | theorem | 156 |
| `ATNP/Weil/MellinTransform.lean :: testMellin_linear` | theorem | 160 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.exists_le_of_mem_tsupport` | theorem | 168 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.eventuallyEq_zero_atTop` | theorem | 176 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.eventuallyEq_zero_nhdsWithin_zero` | theorem | 184 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.isBigO_rpow_atTop` | theorem | 194 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.isBigO_rpow_nhdsWithin_zero` | theorem | 198 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.locallyIntegrableOn_Ioi` | theorem | 202 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.differentiable_testMellin` | theorem | 206 |
| `ATNP/Weil/MellinTransform.lean :: WeilTestFunction.hasDerivAt_testMellin` | theorem | 217 |
| `ATNP/Weil/MellinTransform.lean :: entire_testMellin` | theorem | 227 |
| `ATNP/Weil/MellinTransform.lean :: differentiable_testMellin_nonzeroWeilTestFunction` | theorem | 231 |
| `ATNP/Weil/MellinTransform.lean :: weilContDiffOrder` | abbrev | 235 |
| `ATNP/Weil/MellinTransform.lean :: mellinLogPullback` | def | 237 |
| `ATNP/Weil/MellinTransform.lean :: mellinLogPullback_contDiff` | theorem | 240 |
| `ATNP/Weil/MellinTransform.lean :: mellinLogPullback_hasCompactSupport` | theorem | 245 |
| `ATNP/Weil/MellinTransform.lean :: testMellin_eq_logIntegral` | theorem | 269 |
| `ATNP/Weil/MellinTransform.lean :: mellinFourierKernel` | def | 304 |
| `ATNP/Weil/MellinTransform.lean :: mellinFourierKernel_hasCompactSupport` | theorem | 307 |
| `ATNP/Weil/MellinTransform.lean :: contDiff_rexp_neg_mul` | theorem | 325 |
| `ATNP/Weil/MellinTransform.lean :: contDiff_ofReal_rexp_neg_mul` | theorem | 331 |
| `ATNP/Weil/MellinTransform.lean :: mellinFourierKernel_contDiff` | theorem | 335 |
| `ATNP/Weil/MellinTransform.lean :: hasCompactSupport_iteratedDeriv_real` | theorem | 341 |
| `ATNP/Weil/MellinTransform.lean :: integrable_iteratedDeriv_mellinFourierKernel` | theorem | 353 |
| `ATNP/Weil/MellinTransform.lean :: testMellin_vertical_eq_fourier` | theorem | 364 |
| `ATNP/Weil/MellinTransform.lean :: exists_vertical_decay_bound` | theorem | 372 |
| `ATNP/Weil/MellinTransform.lean :: mellinFourierBase` | def | 392 |
| `ATNP/Weil/MellinTransform.lean :: mellinFourierKernel_eq_mul` | theorem | 395 |
| `ATNP/Weil/MellinTransform.lean :: mellinFourierBase_hasCompactSupport` | theorem | 403 |
| `ATNP/Weil/MellinTransform.lean :: mellinFourierBase_contDiff` | theorem | 411 |
| `ATNP/Weil/MellinTransform.lean :: rexp_neg_mul_le_endpoint_max` | theorem | 417 |
| `ATNP/Weil/MellinTransform.lean :: uniformDerivMajorant` | def | 528 |
| `ATNP/Weil/MellinTransform.lean :: uniformVerticalDecayConstant` | def | 536 |
| `ATNP/Weil/MellinTransform.lean :: exists_uniform_vertical_decay_bound` | theorem | 591 |

### `ATNP/Weil/MulConvolution.lean`（冻结：Month09）

顶层声明 29（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/MulConvolution.lean :: expPush` | def | 42 |
| `ATNP/Weil/MulConvolution.lean :: expPush_exp` | theorem | 45 |
| `ATNP/Weil/MulConvolution.lean :: support_expPush_subset` | theorem | 48 |
| `ATNP/Weil/MulConvolution.lean :: tsupport_expPush_subset` | theorem | 63 |
| `ATNP/Weil/MulConvolution.lean :: contDiff_expPush` | theorem | 68 |
| `ATNP/Weil/MulConvolution.lean :: WeilTestFunction.ofLog` | def | 82 |
| `ATNP/Weil/MulConvolution.lean :: WeilTestFunction.ofLog_apply` | theorem | 95 |
| `ATNP/Weil/MulConvolution.lean :: mellinLogPullback_ofLog` | theorem | 99 |
| `ATNP/Weil/MulConvolution.lean :: logConv` | def | 105 |
| `ATNP/Weil/MulConvolution.lean :: logConv_apply` | theorem | 108 |
| `ATNP/Weil/MulConvolution.lean :: logConv_contDiff` | theorem | 111 |
| `ATNP/Weil/MulConvolution.lean :: logConv_hasCompactSupport` | theorem | 116 |
| `ATNP/Weil/MulConvolution.lean :: mulConv` | def | 123 |
| `ATNP/Weil/MulConvolution.lean :: mellinLogPullback_mulConv` | theorem | 126 |
| `ATNP/Weil/MulConvolution.lean :: mellinWeighted` | def | 131 |
| `ATNP/Weil/MulConvolution.lean :: mellinWeighted_integrable` | theorem | 134 |
| `ATNP/Weil/MulConvolution.lean :: integral_mellinWeighted` | theorem | 141 |
| `ATNP/Weil/MulConvolution.lean :: mellinWeighted_logConv` | theorem | 146 |
| `ATNP/Weil/MulConvolution.lean :: testMellin_mulConv` | theorem | 161 |
| `ATNP/Weil/MulConvolution.lean :: involLog` | def | 171 |
| `ATNP/Weil/MulConvolution.lean :: involLog_contDiff` | theorem | 174 |
| `ATNP/Weil/MulConvolution.lean :: involLog_hasCompactSupport` | theorem | 181 |
| `ATNP/Weil/MulConvolution.lean :: invol` | def | 190 |
| `ATNP/Weil/MulConvolution.lean :: invol_apply` | theorem | 193 |
| `ATNP/Weil/MulConvolution.lean :: testMellin_invol` | theorem | 201 |
| `ATNP/Weil/MulConvolution.lean :: testMellin_mulConv_invol` | theorem | 216 |
| `ATNP/Weil/MulConvolution.lean :: mulConv_invol_support` | theorem | 222 |
| `ATNP/Weil/MulConvolution.lean :: primePowerContribution_mulConv_invol` | theorem | 251 |
| `ATNP/Weil/MulConvolution.lean :: poleCorrection_mulConv_invol` | theorem | 277 |

### `ATNP/Weil/Positivity.lean`

顶层声明 3（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/Positivity.lean :: IsPositive` | 谓词定义（`Prop` 值） | 32 |
| `ATNP/Weil/Positivity.lean :: normSquareRepresentation_implies_positive` | theorem | 35 |
| `ATNP/Weil/Positivity.lean :: zeroRealFunctional_isPositive` | theorem | 43 |

### `ATNP/Weil/QuadraticForm.lean`

顶层声明 20（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/QuadraticForm.lean :: RealFunctional` | abbrev | 31 |
| `ATNP/Weil/QuadraticForm.lean :: TestQuadraticForm` | abbrev | 34 |
| `ATNP/Weil/QuadraticForm.lean :: HermitianSesquilinearForm` | structure | 37 |
| `ATNP/Weil/QuadraticForm.lean :: HermitianSesquilinearForm.zero` | def | 46 |
| `ATNP/Weil/QuadraticForm.lean :: HermitianSesquilinearForm.diagonal_conj_eq` | theorem | 54 |
| `ATNP/Weil/QuadraticForm.lean :: HermitianSesquilinearForm.diagonal_im_eq_zero` | theorem | 58 |
| `ATNP/Weil/QuadraticForm.lean :: HermitianSesquilinearForm.toRealFunctional` | def | 65 |
| `ATNP/Weil/QuadraticForm.lean :: HermitianSesquilinearForm.zero_toRealFunctional` | theorem | 69 |
| `ATNP/Weil/QuadraticForm.lean :: NormSquareRepresentation` | structure | 75 |
| `ATNP/Weil/QuadraticForm.lean :: HasNormSquareRepresentation` | 谓词定义（`Prop` 值） | 81 |
| `ATNP/Weil/QuadraticForm.lean :: zeroRealFunctional_hasNormSquare` | theorem | 86 |
| `ATNP/Weil/QuadraticForm.lean :: zeroPairTerm` | 谓词定义（`Prop` 值） | 95 |
| `ATNP/Weil/QuadraticForm.lean :: ZeroSumAbsConv` | 谓词定义（`Prop` 值） | 100 |
| `ATNP/Weil/QuadraticForm.lean :: ZeroSumCandidate` | structure | 105 |
| `ATNP/Weil/QuadraticForm.lean :: ZeroSumCandidate.sum` | def | 115 |
| `ATNP/Weil/QuadraticForm.lean :: ZeroSumCandidate.summable_norm` | theorem | 120 |
| `ATNP/Weil/QuadraticForm.lean :: ZeroSumAbsConv.of_finite` | theorem | 127 |
| `ATNP/Weil/QuadraticForm.lean :: ExplicitFormulaCandidate` | structure | 134 |
| `ATNP/Weil/QuadraticForm.lean :: trivialZeroSumCandidate` | def | 144 |
| `ATNP/Weil/QuadraticForm.lean :: trivialZeroSumCandidate_sum` | theorem | 150 |

### `ATNP/Weil/RestrictedGram.lean`（冻结：Month09）

顶层声明 16（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/RestrictedGram.lean :: logConv_invol_swap` | theorem | 35 |
| `ATNP/Weil/RestrictedGram.lean :: mulConv_invol_swap` | theorem | 50 |
| `ATNP/Weil/RestrictedGram.lean :: mulConv_invol_swap_one` | theorem | 58 |
| `ATNP/Weil/RestrictedGram.lean :: poleCorrection_swap` | theorem | 62 |
| `ATNP/Weil/RestrictedGram.lean :: primePowerTerm_swap` | theorem | 68 |
| `ATNP/Weil/RestrictedGram.lean :: primePowerContribution_swap` | theorem | 81 |
| `ATNP/Weil/RestrictedGram.lean :: archimedeanIntegrand_swap` | theorem | 87 |
| `ATNP/Weil/RestrictedGram.lean :: archimedeanContribution_swap` | theorem | 98 |
| `ATNP/Weil/RestrictedGram.lean :: weilGram` | def | 110 |
| `ATNP/Weil/RestrictedGram.lean :: weilGram_swap` | theorem | 113 |
| `ATNP/Weil/RestrictedGram.lean :: weilGram_self_im` | theorem | 118 |
| `ATNP/Weil/RestrictedGram.lean :: mulConv_invol_self_one` | theorem | 124 |
| `ATNP/Weil/RestrictedGram.lean :: archimedeanConstant_pos` | theorem | 135 |
| `ATNP/Weil/RestrictedGram.lean :: poleCorrection_mulConv_invol_self` | theorem | 143 |
| `ATNP/Weil/RestrictedGram.lean :: archimedeanConstTerm_self_nonpos` | theorem | 153 |
| `ATNP/Weil/RestrictedGram.lean :: weilGram_self_of_small_support` | theorem | 165 |

### `ATNP/Weil/TestFunctions.lean`

顶层声明 29（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/TestFunctions.lean :: positiveRay` | def | 34 |
| `ATNP/Weil/TestFunctions.lean :: WeilTestFunction` | abbrev | 40 |
| `ATNP/Weil/TestFunctions.lean :: WeilTestFunction.nonempty` | theorem | 43 |
| `ATNP/Weil/TestFunctions.lean :: WeilTestFunction.coe_zero` | theorem | 47 |
| `ATNP/Weil/TestFunctions.lean :: WeilTestFunction.instTopologicalSpace` | instance | 51 |
| `ATNP/Weil/TestFunctions.lean :: WeilTestFunction.tsupport_subset_positiveRay` | theorem | 55 |
| `ATNP/Weil/TestFunctions.lean :: WeilTestFunction.zero_of_nonpos` | theorem | 61 |
| `ATNP/Weil/TestFunctions.lean :: standardRealBump` | def | 70 |
| `ATNP/Weil/TestFunctions.lean :: standardRealBump_tsupport_eq` | theorem | 76 |
| `ATNP/Weil/TestFunctions.lean :: standardRealBump_tsupport_subset_Icc` | theorem | 80 |
| `ATNP/Weil/TestFunctions.lean :: standardRealBump_tsupport_subset_positiveRay` | theorem | 87 |
| `ATNP/Weil/TestFunctions.lean :: standardRealBump_one` | theorem | 95 |
| `ATNP/Weil/TestFunctions.lean :: standardComplexBump` | def | 100 |
| `ATNP/Weil/TestFunctions.lean :: standardComplexBump_contDiff` | theorem | 103 |
| `ATNP/Weil/TestFunctions.lean :: standardComplexBump_hasCompactSupport` | theorem | 106 |
| `ATNP/Weil/TestFunctions.lean :: standardComplexBump_tsupport_subset_positiveRay` | theorem | 109 |
| `ATNP/Weil/TestFunctions.lean :: standardComplexBump_tsupport_subset_Icc` | theorem | 113 |
| `ATNP/Weil/TestFunctions.lean :: standardComplexBump_one` | theorem | 117 |
| `ATNP/Weil/TestFunctions.lean :: nonzeroWeilTestFunction` | def | 121 |
| `ATNP/Weil/TestFunctions.lean :: nonzeroWeilTestFunction_apply` | theorem | 128 |
| `ATNP/Weil/TestFunctions.lean :: nonzeroWeilTestFunction_one` | theorem | 132 |
| `ATNP/Weil/TestFunctions.lean :: nonzeroWeilTestFunction_ne_zero` | theorem | 135 |
| `ATNP/Weil/TestFunctions.lean :: exists_pos_ne_zero_nonzeroWeilTestFunction` | theorem | 141 |
| `ATNP/Weil/TestFunctions.lean :: nonzeroWeilTestFunction_tsupport_subset_Icc` | theorem | 146 |
| `ATNP/Weil/TestFunctions.lean :: nonzeroWeilTestFunction_tsupport_away_from_zero` | theorem | 151 |
| `ATNP/Weil/TestFunctions.lean :: nonzeroWeilTestFunction_hasCompactSupport` | theorem | 156 |
| `ATNP/Weil/TestFunctions.lean :: exists_nonzero_WeilTestFunction` | theorem | 161 |
| `ATNP/Weil/TestFunctions.lean :: testMellin` | 谓词定义（`Prop` 值） | 165 |
| `ATNP/Weil/TestFunctions.lean :: testMellinConvergent` | 谓词定义（`Prop` 值） | 170 |

### `ATNP/Weil/WeilQuadraticForm.lean`

顶层声明 21（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/WeilQuadraticForm.lean :: zeroPairTerm_conj_eq` | theorem | 52 |
| `ATNP/Weil/WeilQuadraticForm.lean :: zeroPairTerm_smul` | theorem | 56 |
| `ATNP/Weil/WeilQuadraticForm.lean :: zeroPairTerm_zero` | theorem | 65 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilPairingSumTruncated` | def | 72 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilQuadraticFormTruncated` | def | 77 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilPairingSumTruncated_smul` | theorem | 80 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilQuadraticFormTruncated_smul` | theorem | 89 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilQuadraticFormTruncated_zero` | theorem | 94 |
| `ATNP/Weil/WeilQuadraticForm.lean :: MultiplicityOneSubConjInvariant` | **封闭 `Prop` 陈述（未证）** | 102 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilPairingSumTruncated_conj_eq_self` | theorem | 107 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilPairingSumTruncated_im_eq_zero` | theorem | 127 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilQuadraticFormTruncated_nonneg_of_RH` | theorem | 136 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilPairingSum` | def | 159 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilQuadraticForm` | def | 163 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilPairingSum_smul` | theorem | 166 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilQuadraticForm_smul` | theorem | 175 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilQuadraticForm_zero` | theorem | 180 |
| `ATNP/Weil/WeilQuadraticForm.lean :: tendsto_weilPairingSumTruncated` | theorem | 186 |
| `ATNP/Weil/WeilQuadraticForm.lean :: tendsto_weilQuadraticFormTruncated` | theorem | 216 |
| `ATNP/Weil/WeilQuadraticForm.lean :: tendsto_weilQuadraticFormTruncated_of_riemannVonMangoldt` | theorem | 223 |
| `ATNP/Weil/WeilQuadraticForm.lean :: weilQuadraticForm_isPositive_of_hilbertRep` | theorem | 235 |

### `ATNP/Weil/ZeroSum.lean`

顶层声明 31（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/ZeroSum.lean :: zeroMultiplicity` | def | 53 |
| `ATNP/Weil/ZeroSum.lean :: analyticAt_riemannZeta_of_ne_one` | lemma | 56 |
| `ATNP/Weil/ZeroSum.lean :: nontrivialZero_ne_one` | lemma | 60 |
| `ATNP/Weil/ZeroSum.lean :: analyticOrderAt_riemannZeta_ne_top` | lemma | 67 |
| `ATNP/Weil/ZeroSum.lean :: one_le_zeroMultiplicity_of_nontrivialZero` | theorem | 85 |
| `ATNP/Weil/ZeroSum.lean :: nontrivialZerosImBounded` | def | 108 |
| `ATNP/Weil/ZeroSum.lean :: nontrivialZerosImBounded_subset_riemannZetaZeros` | lemma | 111 |
| `ATNP/Weil/ZeroSum.lean :: nontrivialZerosImBounded_eq_empty_of_nonpos` | lemma | 116 |
| `ATNP/Weil/ZeroSum.lean :: nontrivialZerosImBounded_subset_closedBall` | lemma | 124 |
| `ATNP/Weil/ZeroSum.lean :: nontrivialZerosImBounded_finite` | theorem | 137 |
| `ATNP/Weil/ZeroSum.lean :: infinite_trivialZeros_in_height_zero_slice` | theorem | 147 |
| `ATNP/Weil/ZeroSum.lean :: zeroCountingFunction` | def | 172 |
| `ATNP/Weil/ZeroSum.lean :: zeroCountingFunctionUnweighted` | def | 176 |
| `ATNP/Weil/ZeroSum.lean :: zeroCountingFunctionUnweighted_le_zeroCountingFunction` | theorem | 179 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite` | structure | 197 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite.sum` | def | 207 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite.absConv_unweighted` | theorem | 212 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumWeightedAbsConv` | 谓词定义（`Prop` 值） | 220 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumWeightedAbsConv.of_finite` | theorem | 225 |
| `ATNP/Weil/ZeroSum.lean :: norm_weighted_zeroPairTerm` | lemma | 233 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite.absConv_weighted` | theorem | 238 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite.sum_eq_tsum` | theorem | 243 |
| `ATNP/Weil/ZeroSum.lean :: zeroSumFinite_nontrivialImBounded` | def | 252 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite.sum_empty` | theorem | 261 |
| `ATNP/Weil/ZeroSum.lean :: zeroSumFinite_nontrivialImBounded_sum_of_nonpos` | theorem | 267 |
| `ATNP/Weil/ZeroSum.lean :: MultiplicityZeroSum` | structure | 281 |
| `ATNP/Weil/ZeroSum.lean :: MultiplicityZeroSum.sum` | def | 289 |
| `ATNP/Weil/ZeroSum.lean :: MultiplicityZeroSum.summable` | theorem | 293 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite.toMultiplicityZeroSum` | def | 300 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite.toMultiplicityZeroSum_sum` | theorem | 308 |
| `ATNP/Weil/ZeroSum.lean :: ZeroSumFinite.toZeroSumCandidate` | def | 315 |

### `ATNP/Weil/ZeroSumConvergence.lean`

顶层声明 16（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/ZeroSumConvergence.lean :: WeightedCountingBound` | 谓词定义（`Prop` 值） | 45 |
| `ATNP/Weil/ZeroSumConvergence.lean :: RapidDecayOn` | 谓词定义（`Prop` 值） | 50 |
| `ATNP/Weil/ZeroSumConvergence.lean :: one_div_nat_add_one_sq_summable` | lemma | 55 |
| `ATNP/Weil/ZeroSumConvergence.lean :: nat_add_two_pow_le` | lemma | 61 |
| `ATNP/Weil/ZeroSumConvergence.lean :: shell_bound` | lemma | 70 |
| `ATNP/Weil/ZeroSumConvergence.lean :: weightedSummable_of_countingBound_of_decay` | theorem | 89 |
| `ATNP/Weil/ZeroSumConvergence.lean :: ZeroSumWeightedAbsConv.of_countingBound_of_decay` | theorem | 149 |
| `ATNP/Weil/ZeroSumConvergence.lean :: WeightedCountingBound.of_finite` | theorem | 158 |
| `ATNP/Weil/ZeroSumConvergence.lean :: one_add_pow_le_two_pow_mul` | lemma | 169 |
| `ATNP/Weil/ZeroSumConvergence.lean :: mellin_bound_rescale` | lemma | 180 |
| `ATNP/Weil/ZeroSumConvergence.lean :: rapidDecayOn_zeroPairTerm_testMellin` | theorem | 209 |
| `ATNP/Weil/ZeroSumConvergence.lean :: nontrivialZeroSet` | def | 245 |
| `ATNP/Weil/ZeroSumConvergence.lean :: nontrivialZeroSet_re_mem_Icc` | lemma | 247 |
| `ATNP/Weil/ZeroSumConvergence.lean :: NontrivialZeroCountingBound` | 谓词定义（`Prop` 值） | 254 |
| `ATNP/Weil/ZeroSumConvergence.lean :: nontrivialZeroSum_weightedAbsConv_of_countingBound` | theorem | 260 |
| `ATNP/Weil/ZeroSumConvergence.lean :: nontrivialMultiplicityZeroSum` | def | 269 |

### `ATNP/Weil/ZeroSymmetry.lean`

顶层声明 28（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Weil/ZeroSymmetry.lean :: riemannZeta_conj_conj` | lemma | 58 |
| `ATNP/Weil/ZeroSymmetry.lean :: iteratedDeriv_conj_conj` | lemma | 62 |
| `ATNP/Weil/ZeroSymmetry.lean :: iteratedDeriv_riemannZeta_conj` | lemma | 68 |
| `ATNP/Weil/ZeroSymmetry.lean :: conj_ne_one` | lemma | 75 |
| `ATNP/Weil/ZeroSymmetry.lean :: analyticOrderAt_riemannZeta_conj` | theorem | 81 |
| `ATNP/Weil/ZeroSymmetry.lean :: zeroMultiplicity_conj` | theorem | 99 |
| `ATNP/Weil/ZeroSymmetry.lean :: nontrivialZero_conj` | theorem | 104 |
| `ATNP/Weil/ZeroSymmetry.lean :: nontrivialZero_conj_iff` | theorem | 107 |
| `ATNP/Weil/ZeroSymmetry.lean :: nontrivialZero_one_sub_conj` | theorem | 111 |
| `ATNP/Weil/ZeroSymmetry.lean :: nontrivialZerosAbsImBounded` | def | 118 |
| `ATNP/Weil/ZeroSymmetry.lean :: nontrivialZerosAbsImBounded_finite` | theorem | 121 |
| `ATNP/Weil/ZeroSymmetry.lean :: realAxisNontrivialZeros` | def | 134 |
| `ATNP/Weil/ZeroSymmetry.lean :: realAxisNontrivialZeros_finite` | theorem | 137 |
| `ATNP/Weil/ZeroSymmetry.lean :: realAxisZeroWeight` | def | 141 |
| `ATNP/Weil/ZeroSymmetry.lean :: realAxisZeroWeight_nonneg` | lemma | 144 |
| `ATNP/Weil/ZeroSymmetry.lean :: PositiveZeroCountingBound` | 谓词定义（`Prop` 值） | 151 |
| `ATNP/Weil/ZeroSymmetry.lean :: zeroCountingFunction_cast` | lemma | 154 |
| `ATNP/Weil/ZeroSymmetry.lean :: zeroCountingFunction_mono` | theorem | 159 |
| `ATNP/Weil/ZeroSymmetry.lean :: sum_le_zeroCountingFunction_of_pos` | lemma | 168 |
| `ATNP/Weil/ZeroSymmetry.lean :: sum_le_zeroCountingFunction_of_neg` | lemma | 177 |
| `ATNP/Weil/ZeroSymmetry.lean :: sum_le_realAxisZeroWeight` | lemma | 194 |
| `ATNP/Weil/ZeroSymmetry.lean :: positiveZeroCountingBound_of_nontrivial` | theorem | 203 |
| `ATNP/Weil/ZeroSymmetry.lean :: nontrivialZeroCountingBound_of_positive` | theorem | 214 |
| `ATNP/Weil/ZeroSymmetry.lean :: RiemannVonMangoldtStatement` | **封闭 `Prop` 陈述（未证）** | 258 |
| `ATNP/Weil/ZeroSymmetry.lean :: zeroCountingFunction_le_of_rvm` | lemma | 265 |
| `ATNP/Weil/ZeroSymmetry.lean :: positiveZeroCountingBound_of_riemannVonMangoldt` | theorem | 290 |
| `ATNP/Weil/ZeroSymmetry.lean :: nontrivialZeroCountingBound_of_riemannVonMangoldt` | theorem | 308 |
| `ATNP/Weil/ZeroSymmetry.lean :: nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt` | theorem | 317 |

## R2. 阿代尔与缩放动力学

### `ATNP/Physics/Adeles.lean`（冻结：Month07）

顶层声明 19（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/Adeles.lean :: RatAdele` | abbrev | 64 |
| `ATNP/Physics/Adeles.lean :: RatFiniteAdele` | abbrev | 67 |
| `ATNP/Physics/Adeles.lean :: RatIdeleClassGroup` | abbrev | 70 |
| `ATNP/Physics/Adeles.lean :: ratAdele_algebraMap_injective` | theorem | 72 |
| `ATNP/Physics/Adeles.lean :: primeIdeal` | def | 76 |
| `ATNP/Physics/Adeles.lean :: finiteAdeleComponent` | def | 80 |
| `ATNP/Physics/Adeles.lean :: finiteAdeleComponent_algebraMap` | theorem | 83 |
| `ATNP/Physics/Adeles.lean :: norm_finiteAdeleComponent_algebraMap` | theorem | 88 |
| `ATNP/Physics/Adeles.lean :: eventually_norm_finiteAdeleComponent_le_one` | theorem | 92 |
| `ATNP/Physics/Adeles.lean :: primeIdeal_asIdeal` | theorem | 106 |
| `ATNP/Physics/Adeles.lean :: absNorm_primeIdeal` | theorem | 115 |
| `ATNP/Physics/Adeles.lean :: adicAbv_primeIdeal_natCast_prime` | theorem | 120 |
| `ATNP/Physics/Adeles.lean :: adicAbv_primeIdeal_eq_padic` | theorem | 142 |
| `ATNP/Physics/Adeles.lean :: norm_embedding_primeIdeal` | theorem | 152 |
| `ATNP/Physics/Adeles.lean :: norm_ratFiniteAdele_algebraMap_apply` | theorem | 157 |
| `ATNP/Physics/Adeles.lean :: ratFiniteAdele_norm_algebraMap` | theorem | 165 |
| `ATNP/Physics/Adeles.lean :: ratAdele_norm_algebraMap_eq_one` | theorem | 178 |
| `ATNP/Physics/Adeles.lean :: ratInfiniteAdeleEquivReal` | def | 187 |
| `ATNP/Physics/Adeles.lean :: ratInfiniteAdeleEquivReal_algebraMap` | theorem | 191 |

### `ATNP/Physics/AdelicMeasure.lean`（冻结：Month07）

顶层声明 10（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/AdelicMeasure.lean :: multHaar` | def | 43 |
| `ATNP/Physics/AdelicMeasure.lean :: measurePreserving_exp_multHaar` | theorem | 45 |
| `ATNP/Physics/AdelicMeasure.lean :: measurePreserving_log_multHaar` | theorem | 48 |
| `ATNP/Physics/AdelicMeasure.lean :: multHaar_Iic_zero` | theorem | 54 |
| `ATNP/Physics/AdelicMeasure.lean :: ae_multHaar_pos` | theorem | 60 |
| `ATNP/Physics/AdelicMeasure.lean :: multHaar_eq_withDensity` | theorem | 66 |
| `ATNP/Physics/AdelicMeasure.lean :: measurePreserving_mul_left_multHaar` | theorem | 86 |
| `ATNP/Physics/AdelicMeasure.lean :: padicUnitBall` | def | 98 |
| `ATNP/Physics/AdelicMeasure.lean :: padicUnitBall_eq` | theorem | 106 |
| `ATNP/Physics/AdelicMeasure.lean :: exists_padic_addHaar` | theorem | 112 |

### `ATNP/Physics/AdelicScaling.lean`（冻结：Month07）

顶层声明 12（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/AdelicScaling.lean :: infiniteScale` | def | 32 |
| `ATNP/Physics/AdelicScaling.lean :: infiniteScale_one` | theorem | 35 |
| `ATNP/Physics/AdelicScaling.lean :: infiniteScale_mul` | theorem | 38 |
| `ATNP/Physics/AdelicScaling.lean :: adeleScale` | def | 43 |
| `ATNP/Physics/AdelicScaling.lean :: adeleScale_fst` | theorem | 45 |
| `ATNP/Physics/AdelicScaling.lean :: adeleScale_snd` | theorem | 50 |
| `ATNP/Physics/AdelicScaling.lean :: adeleScale_one` | theorem | 53 |
| `ATNP/Physics/AdelicScaling.lean :: adeleScale_mul` | theorem | 56 |
| `ATNP/Physics/AdelicScaling.lean :: adeleScale_smul` | theorem | 61 |
| `ATNP/Physics/AdelicScaling.lean :: adeleScale_orbit` | theorem | 66 |
| `ATNP/Physics/AdelicScaling.lean :: infiniteScale_fst` | theorem | 74 |
| `ATNP/Physics/AdelicScaling.lean :: adeleScale_algebraMap_fst` | theorem | 79 |

### `ATNP/Physics/HilbertSpace.lean`

顶层声明 10（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/HilbertSpace.lean :: FiniteHilbert` | abbrev | 29 |
| `ATNP/Physics/HilbertSpace.lean :: finiteHilbert_inner_conj_symm` | theorem | 31 |
| `ATNP/Physics/HilbertSpace.lean :: finiteHilbert_norm_sq` | theorem | 35 |
| `ATNP/Physics/HilbertSpace.lean :: finiteHilbert_complete` | theorem | 39 |
| `ATNP/Physics/HilbertSpace.lean :: finiteHilbert_finiteDimensional` | theorem | 42 |
| `ATNP/Physics/HilbertSpace.lean :: real_diagonal_isHermitian` | theorem | 48 |
| `ATNP/Physics/HilbertSpace.lean :: hermitian_eigenvalue_conj_eq` | theorem | 57 |
| `ATNP/Physics/HilbertSpace.lean :: hermitian_eigenvalues_mem_real_spectrum` | theorem | 62 |
| `ATNP/Physics/HilbertSpace.lean :: hermitian_spectral_theorem` | theorem | 73 |
| `ATNP/Physics/HilbertSpace.lean :: symmetric_on_complete_space_continuous` | theorem | 80 |

### `ATNP/Physics/MellinDynamics.lean`（冻结：Month07）

顶层声明 11（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/MellinDynamics.lean :: ofReal_exp_neg_cpow_neg` | theorem | 38 |
| `ATNP/Physics/MellinDynamics.lean :: mellin_dilation` | theorem | 46 |
| `ATNP/Physics/MellinDynamics.lean :: mellin_dilation_imagAxis` | theorem | 51 |
| `ATNP/Physics/MellinDynamics.lean :: norm_mellin_dilation_imagAxis` | theorem | 58 |
| `ATNP/Physics/MellinDynamics.lean :: mellin_imagAxis_eq_fourier` | theorem | 63 |
| `ATNP/Physics/MellinDynamics.lean :: fourier_comp_neg` | theorem | 69 |
| `ATNP/Physics/MellinDynamics.lean :: mellin_imagAxis_eq_fourier_logCoord` | theorem | 76 |
| `ATNP/Physics/MellinDynamics.lean :: fourier_translate` | theorem | 82 |
| `ATNP/Physics/MellinDynamics.lean :: norm_fourier_translate` | theorem | 98 |
| `ATNP/Physics/MellinDynamics.lean :: mellin_sqrt_twist` | theorem | 106 |
| `ATNP/Physics/MellinDynamics.lean :: lintegral_sqrt_twist` | theorem | 114 |

### `ATNP/Physics/Padic.lean`（冻结：Month07）

顶层声明 10（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/Padic.lean :: instFactPrimeNatPrimes` | instance | 31 |
| `ATNP/Physics/Padic.lean :: padicNorm_eq_one_of_not_dvd` | theorem | 33 |
| `ATNP/Physics/Padic.lean :: finite_setOf_padicNorm_ne_one` | theorem | 38 |
| `ATNP/Physics/Padic.lean :: eventually_padicNorm_eq_one` | theorem | 54 |
| `ATNP/Physics/Padic.lean :: eventually_padicNorm_le_one` | theorem | 58 |
| `ATNP/Physics/Padic.lean :: padicNorm_natCast_eq_inv_pow` | theorem | 64 |
| `ATNP/Physics/Padic.lean :: finprod_padicNorm_natCast` | theorem | 69 |
| `ATNP/Physics/Padic.lean :: padicNorm_abs` | theorem | 95 |
| `ATNP/Physics/Padic.lean :: rat_product_formula` | theorem | 99 |
| `ATNP/Physics/Padic.lean :: setOf_padicNorm_zero_ne_one_infinite` | theorem | 124 |

### `ATNP/Physics/StoneGenerator.lean`（冻结：Month07）

顶层声明 27（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup` | structure | 40 |
| `ATNP/Physics/StoneGenerator.lean :: norm_map` | theorem | 53 |
| `ATNP/Physics/StoneGenerator.lean :: diffQuot` | def | 60 |
| `ATNP/Physics/StoneGenerator.lean :: diffQuot_add` | theorem | 62 |
| `ATNP/Physics/StoneGenerator.lean :: diffQuot_smul` | theorem | 67 |
| `ATNP/Physics/StoneGenerator.lean :: domain` | def | 72 |
| `ATNP/Physics/StoneGenerator.lean :: tendsto_diffQuot_limUnder` | theorem | 89 |
| `ATNP/Physics/StoneGenerator.lean :: derivative` | def | 94 |
| `ATNP/Physics/StoneGenerator.lean :: generator` | def | 108 |
| `ATNP/Physics/StoneGenerator.lean :: generator_apply` | theorem | 112 |
| `ATNP/Physics/StoneGenerator.lean :: tendsto_diffQuot_generator` | theorem | 116 |
| `ATNP/Physics/StoneGenerator.lean :: generator_eq_of_tendsto` | theorem | 122 |
| `ATNP/Physics/StoneGenerator.lean :: tendsto_neg_nhdsNE_zero` | theorem | 129 |
| `ATNP/Physics/StoneGenerator.lean :: inner_diffQuot` | theorem | 134 |
| `ATNP/Physics/StoneGenerator.lean :: generator_isFormalAdjoint` | theorem | 142 |
| `ATNP/Physics/StoneGenerator.lean :: StoneGeneratorStatement` | **带参数 `Prop` 陈述（未证）** | 163 |
| `ATNP/Physics/StoneGenerator.lean :: generator_isClosed_of_stone` | theorem | 167 |
| `ATNP/Physics/StoneGenerator.lean :: trivial` | def | 174 |
| `ATNP/Physics/StoneGenerator.lean :: generator_trivial` | theorem | 181 |
| `ATNP/Physics/StoneGenerator.lean :: inner_translation` | theorem | 195 |
| `ATNP/Physics/StoneGenerator.lean :: inner_dilation_neg` | theorem | 200 |
| `ATNP/Physics/StoneGenerator.lean :: translationGroup` | def | 206 |
| `ATNP/Physics/StoneGenerator.lean :: dilationGroup` | def | 214 |
| `ATNP/Physics/StoneGenerator.lean :: dilationGroup_op_apply` | theorem | 221 |
| `ATNP/Physics/StoneGenerator.lean :: translationGroup_op_apply` | theorem | 223 |
| `ATNP/Physics/StoneGenerator.lean :: dilationGroup_generator_isFormalAdjoint` | theorem | 227 |
| `ATNP/Physics/StoneGenerator.lean :: translationGroup_generator_isFormalAdjoint` | theorem | 231 |

### `ATNP/Physics/StrongContinuity.lean`（冻结：Month07）

顶层声明 12（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/StrongContinuity.lean :: shiftMap` | def | 40 |
| `ATNP/Physics/StrongContinuity.lean :: shiftMap_apply` | theorem | 43 |
| `ATNP/Physics/StrongContinuity.lean :: measurePreserving_shiftMap` | theorem | 45 |
| `ATNP/Physics/StrongContinuity.lean :: translation_eq_shiftMap` | theorem | 49 |
| `ATNP/Physics/StrongContinuity.lean :: continuous_translation_apply` | theorem | 54 |
| `ATNP/Physics/StrongContinuity.lean :: expCoord_logCoord_dilation` | theorem | 59 |
| `ATNP/Physics/StrongContinuity.lean :: continuous_dilation_apply` | theorem | 64 |
| `ATNP/Physics/StrongContinuity.lean :: tendsto_dilation_sub_zero` | theorem | 69 |
| `ATNP/Physics/StrongContinuity.lean :: tendsto_translation_sub_zero` | theorem | 75 |
| `ATNP/Physics/StrongContinuity.lean :: continuous_dilationUnitary_apply` | theorem | 82 |
| `ATNP/Physics/StrongContinuity.lean :: multHaar_Ioo_zero_eq_top` | theorem | 88 |
| `ATNP/Physics/StrongContinuity.lean :: not_isLocallyFiniteMeasure_multHaar` | theorem | 94 |

### `ATNP/Physics/UnitaryDilation.lean`（冻结：Month07）

顶层声明 32（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/UnitaryDilation.lean :: L2mult` | abbrev | 37 |
| `ATNP/Physics/UnitaryDilation.lean :: L2line` | abbrev | 40 |
| `ATNP/Physics/UnitaryDilation.lean :: compMeasurePreserving_congr_fun` | theorem | 42 |
| `ATNP/Physics/UnitaryDilation.lean :: measurePreserving_dilation` | theorem | 50 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation` | def | 55 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_apply` | theorem | 58 |
| `ATNP/Physics/UnitaryDilation.lean :: coeFn_dilation` | theorem | 61 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_zero` | theorem | 65 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_add` | theorem | 70 |
| `ATNP/Physics/UnitaryDilation.lean :: norm_dilation` | theorem | 76 |
| `ATNP/Physics/UnitaryDilation.lean :: inner_dilation` | theorem | 79 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_neg_dilation` | theorem | 83 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_dilation_neg` | theorem | 86 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationEquiv` | def | 90 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationEquiv_symm` | theorem | 97 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationUnitary` | def | 101 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationUnitary_apply` | theorem | 104 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationUnitary_zero` | theorem | 107 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationUnitary_add` | theorem | 110 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationUnitary_neg` | theorem | 115 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationHom` | def | 122 |
| `ATNP/Physics/UnitaryDilation.lean :: translation` | def | 130 |
| `ATNP/Physics/UnitaryDilation.lean :: coeFn_translation` | theorem | 133 |
| `ATNP/Physics/UnitaryDilation.lean :: translation_zero` | theorem | 137 |
| `ATNP/Physics/UnitaryDilation.lean :: translation_add` | theorem | 142 |
| `ATNP/Physics/UnitaryDilation.lean :: logCoord` | def | 152 |
| `ATNP/Physics/UnitaryDilation.lean :: expCoord` | def | 156 |
| `ATNP/Physics/UnitaryDilation.lean :: logCoord_expCoord` | theorem | 159 |
| `ATNP/Physics/UnitaryDilation.lean :: expCoord_logCoord` | theorem | 167 |
| `ATNP/Physics/UnitaryDilation.lean :: logCoordEquiv` | def | 177 |
| `ATNP/Physics/UnitaryDilation.lean :: logCoord_dilation` | theorem | 185 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_eq_conj` | theorem | 194 |

### `ATNP/Physics/UnitaryFlow.lean`

顶层声明 8（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/UnitaryFlow.lean :: unitaryFlow` | def | 32 |
| `ATNP/Physics/UnitaryFlow.lean :: ofReal_mul_I_mem_skewAdjoint` | theorem | 36 |
| `ATNP/Physics/UnitaryFlow.lean :: neg_ofReal_mul_I_mem_skewAdjoint` | theorem | 40 |
| `ATNP/Physics/UnitaryFlow.lean :: unitaryFlow_mem_unitary` | theorem | 44 |
| `ATNP/Physics/UnitaryFlow.lean :: unitaryFlow_zero` | theorem | 56 |
| `ATNP/Physics/UnitaryFlow.lean :: unitaryFlow_add` | theorem | 60 |
| `ATNP/Physics/UnitaryFlow.lean :: continuous_unitaryFlow` | theorem | 71 |
| `ATNP/Physics/UnitaryFlow.lean :: unitaryFlow_real_diagonal` | theorem | 78 |

## R3. Bost–Connes、算术 Hamiltonian 与散射

### `ATNP/Physics/ArchimedeanChannel.lean`（冻结：Month07）

顶层声明 8（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/ArchimedeanChannel.lean :: gaussianC` | def | 33 |
| `ATNP/Physics/ArchimedeanChannel.lean :: archZeta` | def | 37 |
| `ATNP/Physics/ArchimedeanChannel.lean :: archZeta_eq_Gammaℝ` | theorem | 40 |
| `ATNP/Physics/ArchimedeanChannel.lean :: archZeta_conj` | theorem | 59 |
| `ATNP/Physics/ArchimedeanChannel.lean :: archS` | def | 70 |
| `ATNP/Physics/ArchimedeanChannel.lean :: norm_archS_criticalLine` | theorem | 73 |
| `ATNP/Physics/ArchimedeanChannel.lean :: archS_eq_Gammaℝ_div` | theorem | 81 |
| `ATNP/Physics/ArchimedeanChannel.lean :: norm_archS_mul_eulerRatioProduct` | theorem | 88 |

### `ATNP/Physics/ArithmeticHamiltonian.lean`（冻结：Month07）

顶层声明 58（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/ArithmeticHamiltonian.lean :: partitionFn` | def | 51 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: partitionFn_mono` | theorem | 54 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: partitionFn_pos` | theorem | 58 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: tendsto_partitionFn_riemannZeta` | theorem | 62 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: rpowNegHom` | def | 77 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: hasSum_factoredNumbers_eulerFactor` | theorem | 82 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: hasSum_smoothNumbers_eulerFactor` | theorem | 92 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: partitionFn_eq_sum_Ico` | theorem | 103 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: partitionFn_le_eulerProduct` | theorem | 109 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: hasSum_rpow_neg` | theorem | 122 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: ofReal_tsum_rpow_neg` | theorem | 128 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: eulerProduct_le_tsum` | theorem | 137 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: tendsto_eulerProduct_riemannZeta` | theorem | 143 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: partitionFn_one` | theorem | 153 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: partitionFn_zero_left` | theorem | 156 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncLevel` | def | 165 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEnergy` | def | 168 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsWeight` | def | 171 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsWeight_pos` | theorem | 173 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: exp_neg_smul_truncEnergy` | theorem | 176 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: trace_gibbsWeight` | theorem | 184 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: trace_exp_neg_smul_truncEnergy` | theorem | 189 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState` | def | 194 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState_eq_trace` | theorem | 197 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState_add` | theorem | 201 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState_smul` | theorem | 205 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState_one` | theorem | 211 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState_conjTranspose_mul_self_nonneg` | theorem | 217 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEvolution` | def | 236 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEvolution_zero` | theorem | 239 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEvolution_add` | theorem | 242 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEvolution_mul` | theorem | 248 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState_truncEvolution` | theorem | 259 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: exp_truncEvolution_I_mul` | theorem | 263 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState_kms` | theorem | 274 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: gibbsState_zero` | theorem | 287 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEnergyC` | def | 292 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: exp_smul_truncEnergyC` | theorem | 295 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEvolution_eq_conj` | theorem | 302 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEvolution_real_eq_conj` | theorem | 315 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEvolution_conjTranspose` | theorem | 321 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: truncEvolution_single` | theorem | 328 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: eq_gibbsState_of_kms` | theorem | 339 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: L2PNat` | abbrev | 397 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: two_toReal_pos` | theorem | 399 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: memℓp_phase_mul` | theorem | 401 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitaryLinear` | def | 408 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitaryLinear_apply` | theorem | 413 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitaryLinear_add` | theorem | 416 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitaryLinear_zero` | theorem | 420 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: norm_diagUnitaryLinear` | theorem | 423 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitary` | def | 428 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitary_apply` | theorem | 440 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitary_add` | theorem | 443 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitary_zero` | theorem | 446 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitary_apply_eq_diagEvolution` | theorem | 449 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: continuous_phase` | theorem | 453 |
| `ATNP/Physics/ArithmeticHamiltonian.lean :: continuous_diagUnitary_apply` | theorem | 457 |

### `ATNP/Physics/ArithmeticResolvent.lean`（冻结：Month07）

顶层声明 24（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/ArithmeticResolvent.lean :: memℓp_mul_of_bounded` | theorem | 40 |
| `ATNP/Physics/ArithmeticResolvent.lean :: norm_diag_mul_le` | theorem | 50 |
| `ATNP/Physics/ArithmeticResolvent.lean :: diagOp` | def | 65 |
| `ATNP/Physics/ArithmeticResolvent.lean :: diagOp_apply` | theorem | 72 |
| `ATNP/Physics/ArithmeticResolvent.lean :: norm_diagOp_le` | theorem | 75 |
| `ATNP/Physics/ArithmeticResolvent.lean :: one_le_norm_arithEnergy_sub_I` | theorem | 80 |
| `ATNP/Physics/ArithmeticResolvent.lean :: norm_arithEnergy_le_norm_sub_I` | theorem | 84 |
| `ATNP/Physics/ArithmeticResolvent.lean :: resolventCoeff` | def | 90 |
| `ATNP/Physics/ArithmeticResolvent.lean :: arithEnergy_sub_I_ne_zero` | theorem | 92 |
| `ATNP/Physics/ArithmeticResolvent.lean :: norm_resolventCoeff_le` | theorem | 97 |
| `ATNP/Physics/ArithmeticResolvent.lean :: norm_arithEnergy_mul_resolventCoeff_le` | theorem | 101 |
| `ATNP/Physics/ArithmeticResolvent.lean :: bcResolvent` | def | 108 |
| `ATNP/Physics/ArithmeticResolvent.lean :: bcResolvent_apply` | theorem | 110 |
| `ATNP/Physics/ArithmeticResolvent.lean :: bcResolvent_mem_domain` | theorem | 112 |
| `ATNP/Physics/ArithmeticResolvent.lean :: bcHam_bcResolvent` | theorem | 118 |
| `ATNP/Physics/ArithmeticResolvent.lean :: bcResolvent_bcHam` | theorem | 127 |
| `ATNP/Physics/ArithmeticResolvent.lean :: finSupp` | def | 137 |
| `ATNP/Physics/ArithmeticResolvent.lean :: restrictFin` | def | 144 |
| `ATNP/Physics/ArithmeticResolvent.lean :: finiteDimensional_finSupp` | instance | 149 |
| `ATNP/Physics/ArithmeticResolvent.lean :: isCompactOperator_diagOp_trunc` | theorem | 158 |
| `ATNP/Physics/ArithmeticResolvent.lean :: norm_resolventCoeff_le_of_lt` | theorem | 167 |
| `ATNP/Physics/ArithmeticResolvent.lean :: norm_truncCoeff_le` | theorem | 180 |
| `ATNP/Physics/ArithmeticResolvent.lean :: norm_bcResolvent_sub_trunc_le` | theorem | 186 |
| `ATNP/Physics/ArithmeticResolvent.lean :: isCompactOperator_bcResolvent` | theorem | 207 |

### `ATNP/Physics/ArithmeticSelfAdjoint.lean`（冻结：Month07）

顶层声明 31（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multDomain` | def | 45 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: mem_multDomain` | theorem | 60 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multOp` | def | 64 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multOp_apply` | theorem | 78 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: single_mem_multDomain` | theorem | 81 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcBasis_mem_multDomain` | theorem | 92 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: dense_multDomain` | theorem | 95 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multOp_isFormalAdjoint` | theorem | 103 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multOp_basis` | theorem | 111 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multOp_adjoint` | theorem | 122 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: isSelfAdjoint_multOp` | theorem | 142 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multOp_neg` | theorem | 145 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcHam` | abbrev | 157 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: isSelfAdjoint_bcHam` | theorem | 159 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: inner_diagUnitary` | theorem | 163 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcUnitaryGroup` | def | 170 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: diffQuot_bcUnitaryGroup_apply` | theorem | 177 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: hasDerivAt_phase` | theorem | 185 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: tendsto_slope_phase` | theorem | 192 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: norm_slope_phase_sub_le` | theorem | 199 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: tendsto_lp_zero` | theorem | 218 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcHamDeriv` | def | 228 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcHamDeriv_apply` | theorem | 230 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: tendsto_diffQuot_bcUnitaryGroup` | theorem | 235 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: mem_multDomain_of_tendsto` | theorem | 261 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: generator_bcUnitaryGroup` | theorem | 284 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: stoneGeneratorStatement_bcUnitaryGroup` | theorem | 304 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcBasis_mem_bcHam_domain` | theorem | 311 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcHam_basis` | theorem | 315 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: hasEigenvalue_bcHam_iff` | theorem | 325 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcWeight_eq_exp` | theorem | 346 |

### `ATNP/Physics/BostConnes.lean`（冻结：Month07）

顶层声明 65（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/BostConnes.lean :: RatCircle` | abbrev | 43 |
| `ATNP/Physics/BostConnes.lean :: ratCircleAction` | def | 48 |
| `ATNP/Physics/BostConnes.lean :: ratCircleAction_apply` | theorem | 51 |
| `ATNP/Physics/BostConnes.lean :: torsion` | def | 57 |
| `ATNP/Physics/BostConnes.lean :: mem_torsion` | theorem | 59 |
| `ATNP/Physics/BostConnes.lean :: torsionGen` | def | 62 |
| `ATNP/Physics/BostConnes.lean :: addOrderOf_torsionGen` | theorem | 64 |
| `ATNP/Physics/BostConnes.lean :: torsion_eq_zmultiples` | theorem | 67 |
| `ATNP/Physics/BostConnes.lean :: natCard_torsion` | theorem | 81 |
| `ATNP/Physics/BostConnes.lean :: ncard_torsion` | theorem | 85 |
| `ATNP/Physics/BostConnes.lean :: exists_nsmul_eq` | theorem | 91 |
| `ATNP/Physics/BostConnes.lean :: ncard_fiber` | theorem | 98 |
| `ATNP/Physics/BostConnes.lean :: finite_torsion` | theorem | 110 |
| `ATNP/Physics/BostConnes.lean :: torsionFinset` | def | 116 |
| `ATNP/Physics/BostConnes.lean :: mem_torsionFinset` | theorem | 118 |
| `ATNP/Physics/BostConnes.lean :: card_torsionFinset` | theorem | 121 |
| `ATNP/Physics/BostConnes.lean :: coe_intCast_div_mem_torsion` | theorem | 125 |
| `ATNP/Physics/BostConnes.lean :: mem_torsion_gcd_iff` | theorem | 131 |
| `ATNP/Physics/BostConnes.lean :: torsion_le_torsion_lcm_left` | theorem | 135 |
| `ATNP/Physics/BostConnes.lean :: torsion_le_torsion_lcm_right` | theorem | 140 |
| `ATNP/Physics/BostConnes.lean :: exists_add_of_mem_torsion_lcm` | theorem | 147 |
| `ATNP/Physics/BostConnes.lean :: card_filter_add_eq` | theorem | 191 |
| `ATNP/Physics/BostConnes.lean :: heckeSum` | def | 222 |
| `ATNP/Physics/BostConnes.lean :: heckeProj` | def | 227 |
| `ATNP/Physics/BostConnes.lean :: single_mul_heckeSum` | theorem | 230 |
| `ATNP/Physics/BostConnes.lean :: heckeSum_mul_self` | theorem | 240 |
| `ATNP/Physics/BostConnes.lean :: heckeProj_mul_self` | theorem | 247 |
| `ATNP/Physics/BostConnes.lean :: single_mul_heckeProj` | theorem | 253 |
| `ATNP/Physics/BostConnes.lean :: heckeSum_mul_heckeSum` | theorem | 257 |
| `ATNP/Physics/BostConnes.lean :: heckeProj_mul` | theorem | 273 |
| `ATNP/Physics/BostConnes.lean :: arithEnergy` | def | 287 |
| `ATNP/Physics/BostConnes.lean :: arithEnergy_mul` | theorem | 289 |
| `ATNP/Physics/BostConnes.lean :: arithEnergy_one` | theorem | 293 |
| `ATNP/Physics/BostConnes.lean :: arithEnergy_strictMono` | theorem | 295 |
| `ATNP/Physics/BostConnes.lean :: arithEnergy_nonneg` | theorem | 298 |
| `ATNP/Physics/BostConnes.lean :: arithEnergy_eq_zero_iff` | theorem | 301 |
| `ATNP/Physics/BostConnes.lean :: phase` | def | 316 |
| `ATNP/Physics/BostConnes.lean :: norm_phase` | theorem | 319 |
| `ATNP/Physics/BostConnes.lean :: phase_zero` | theorem | 322 |
| `ATNP/Physics/BostConnes.lean :: phase_add` | theorem | 324 |
| `ATNP/Physics/BostConnes.lean :: phaseEvolution` | def | 332 |
| `ATNP/Physics/BostConnes.lean :: phaseEvolution_apply` | theorem | 340 |
| `ATNP/Physics/BostConnes.lean :: phaseEvolution_zero` | theorem | 343 |
| `ATNP/Physics/BostConnes.lean :: phaseEvolution_add` | theorem | 346 |
| `ATNP/Physics/BostConnes.lean :: phaseEvolution_single` | theorem | 350 |
| `ATNP/Physics/BostConnes.lean :: norm_phaseEvolution_apply` | theorem | 358 |
| `ATNP/Physics/BostConnes.lean :: support_phaseEvolution` | theorem | 362 |
| `ATNP/Physics/BostConnes.lean :: sum_norm_sq_phaseEvolution` | theorem | 369 |
| `ATNP/Physics/BostConnes.lean :: phaseEvolution_single_of_eq_zero` | theorem | 374 |
| `ATNP/Physics/BostConnes.lean :: BCIndex` | abbrev | 384 |
| `ATNP/Physics/BostConnes.lean :: bcEnergy` | def | 387 |
| `ATNP/Physics/BostConnes.lean :: bcEvolution` | def | 392 |
| `ATNP/Physics/BostConnes.lean :: bcEvolution_zero` | theorem | 395 |
| `ATNP/Physics/BostConnes.lean :: bcEvolution_add` | theorem | 397 |
| `ATNP/Physics/BostConnes.lean :: bcEvolution_single_one_one` | theorem | 401 |
| `ATNP/Physics/BostConnes.lean :: norm_bcEvolution_apply` | theorem | 405 |
| `ATNP/Physics/BostConnes.lean :: phase_bcEnergy_eq_cpow` | theorem | 409 |
| `ATNP/Physics/BostConnes.lean :: diagEvolution` | def | 422 |
| `ATNP/Physics/BostConnes.lean :: diagEvolution_norm` | theorem | 427 |
| `ATNP/Physics/BostConnes.lean :: ratCircleAction_one` | theorem | 435 |
| `ATNP/Physics/BostConnes.lean :: torsionGen_ne_zero` | theorem | 438 |
| `ATNP/Physics/BostConnes.lean :: torsionGen_mem_torsion` | theorem | 444 |
| `ATNP/Physics/BostConnes.lean :: torsionFinset_one` | theorem | 447 |
| `ATNP/Physics/BostConnes.lean :: heckeProj_one` | theorem | 452 |
| `ATNP/Physics/BostConnes.lean :: bcEvolution_single_mu` | theorem | 456 |

### `ATNP/Physics/BostConnesAlgebra.lean`（冻结：Month07）

顶层声明 78（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/BostConnesAlgebra.lean :: BCGroupAlg` | abbrev | 46 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcInstStar` | instance | 49 |
| `ATNP/Physics/BostConnesAlgebra.lean :: coeff_star` | theorem | 53 |
| `ATNP/Physics/BostConnesAlgebra.lean :: star_single` | theorem | 57 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcInstInvolutiveStar` | instance | 64 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcInstStarAddMonoid` | instance | 67 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcInstStarRing` | instance | 70 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcInstStarModule` | instance | 82 |
| `ATNP/Physics/BostConnesAlgebra.lean :: star_single_mul_self` | theorem | 85 |
| `ATNP/Physics/BostConnesAlgebra.lean :: star_single_zero` | theorem | 89 |
| `ATNP/Physics/BostConnesAlgebra.lean :: star_heckeSum` | theorem | 91 |
| `ATNP/Physics/BostConnesAlgebra.lean :: star_heckeProj` | theorem | 97 |
| `ATNP/Physics/BostConnesAlgebra.lean :: periodic_ratExp` | theorem | 103 |
| `ATNP/Physics/BostConnesAlgebra.lean :: ratChar` | def | 109 |
| `ATNP/Physics/BostConnesAlgebra.lean :: ratChar_coe` | theorem | 112 |
| `ATNP/Physics/BostConnesAlgebra.lean :: ratChar_add` | theorem | 114 |
| `ATNP/Physics/BostConnesAlgebra.lean :: ratChar_zero` | theorem | 123 |
| `ATNP/Physics/BostConnesAlgebra.lean :: ratChar_neg` | theorem | 126 |
| `ATNP/Physics/BostConnesAlgebra.lean :: ratChar_eq_one_iff` | theorem | 129 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcChar` | def | 147 |
| `ATNP/Physics/BostConnesAlgebra.lean :: norm_bcChar` | theorem | 149 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcChar_add` | theorem | 151 |
| `ATNP/Physics/BostConnesAlgebra.lean :: conj_bcChar` | theorem | 155 |
| `ATNP/Physics/BostConnesAlgebra.lean :: memℓp_unitMul` | theorem | 168 |
| `ATNP/Physics/BostConnesAlgebra.lean :: unitMul` | def | 174 |
| `ATNP/Physics/BostConnesAlgebra.lean :: unitMul_apply` | theorem | 185 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcPhase` | def | 190 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcPhase_apply` | theorem | 192 |
| `ATNP/Physics/BostConnesAlgebra.lean :: norm_rpow_extend` | theorem | 200 |
| `ATNP/Physics/BostConnesAlgebra.lean :: memℓp_extend` | theorem | 208 |
| `ATNP/Physics/BostConnesAlgebra.lean :: memℓp_comp` | theorem | 215 |
| `ATNP/Physics/BostConnesAlgebra.lean :: pushL2` | def | 220 |
| `ATNP/Physics/BostConnesAlgebra.lean :: pushL2_apply_self` | theorem | 240 |
| `ATNP/Physics/BostConnesAlgebra.lean :: pushL2_apply_of_not_mem` | theorem | 243 |
| `ATNP/Physics/BostConnesAlgebra.lean :: pullL2` | def | 248 |
| `ATNP/Physics/BostConnesAlgebra.lean :: pullL2_apply` | theorem | 262 |
| `ATNP/Physics/BostConnesAlgebra.lean :: inner_pushL2` | theorem | 264 |
| `ATNP/Physics/BostConnesAlgebra.lean :: adjoint_pushL2` | theorem | 275 |
| `ATNP/Physics/BostConnesAlgebra.lean :: pullL2_comp_pushL2` | theorem | 279 |
| `ATNP/Physics/BostConnesAlgebra.lean :: mul_left_injective_pnat` | theorem | 284 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso` | def | 288 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIsoAdj` | def | 291 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_apply_mul` | theorem | 293 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_apply_of_not_dvd` | theorem | 296 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIsoAdj_apply` | theorem | 300 |
| `ATNP/Physics/BostConnesAlgebra.lean :: adjoint_bcIso` | theorem | 302 |
| `ATNP/Physics/BostConnesAlgebra.lean :: pnat_dvd_cases` | theorem | 306 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_one` | theorem | 311 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIsoAdj_mul_bcIso` | theorem | 317 |
| `ATNP/Physics/BostConnesAlgebra.lean :: adjoint_bcIso_mul_bcIso` | theorem | 319 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_two_mul_adjoint_ne_one` | theorem | 323 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_mul` | theorem | 330 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_mul_adjoint_comm` | theorem | 344 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcPhase_zero` | theorem | 357 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcPhase_add` | theorem | 360 |
| `ATNP/Physics/BostConnesAlgebra.lean :: adjoint_bcPhase` | theorem | 365 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcChar_nsmul` | theorem | 375 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIsoAdj_mul_bcPhase_mul_bcIso` | theorem | 379 |
| `ATNP/Physics/BostConnesAlgebra.lean :: adjoint_bcIso_mul_bcPhase_mul_bcIso` | theorem | 386 |
| `ATNP/Physics/BostConnesAlgebra.lean :: finite_fiber` | theorem | 390 |
| `ATNP/Physics/BostConnesAlgebra.lean :: fiberFinset` | def | 394 |
| `ATNP/Physics/BostConnesAlgebra.lean :: mem_fiberFinset` | theorem | 397 |
| `ATNP/Physics/BostConnesAlgebra.lean :: card_fiberFinset` | theorem | 400 |
| `ATNP/Physics/BostConnesAlgebra.lean :: fiberFinset_zero` | theorem | 404 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcChar_torsionGen_ne_one` | theorem | 407 |
| `ATNP/Physics/BostConnesAlgebra.lean :: sum_fiberFinset_bcChar_of_not_dvd` | theorem | 415 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_mul_bcPhase_mul_adjoint` | theorem | 432 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_mul_adjoint` | theorem | 450 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcPhaseHom` | def | 458 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcRegularAlg` | def | 464 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcRegularAlg_single` | theorem | 467 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcRegularAlg_star` | theorem | 471 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcRegular` | def | 480 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcRegular_single` | theorem | 483 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcRegular_star` | theorem | 486 |
| `ATNP/Physics/BostConnesAlgebra.lean :: bcIso_mul_adjoint_eq_heckeProj` | theorem | 490 |
| `ATNP/Physics/BostConnesAlgebra.lean :: BCRep` | structure | 500 |
| `ATNP/Physics/BostConnesAlgebra.lean :: BCRep.regular` | def | 516 |

### `ATNP/Physics/BostConnesDynamics.lean`（冻结：Month07）

顶层声明 74（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/BostConnesDynamics.lean :: μ_one` | theorem | 59 |
| `ATNP/Physics/BostConnesDynamics.lean :: e_mem_unitary` | theorem | 65 |
| `ATNP/Physics/BostConnesDynamics.lean :: μ_mul_adjoint_idem` | theorem | 71 |
| `ATNP/Physics/BostConnesDynamics.lean :: star_μ_mul_adjoint` | theorem | 76 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcU` | def | 86 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcU_apply` | theorem | 89 |
| `ATNP/Physics/BostConnesDynamics.lean :: star_bcU_apply` | theorem | 92 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcU_add` | theorem | 99 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcU_zero` | theorem | 105 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol` | def | 111 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_apply` | theorem | 114 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_zero` | theorem | 118 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_add` | theorem | 121 |
| `ATNP/Physics/BostConnesDynamics.lean :: norm_bcEvol` | theorem | 125 |
| `ATNP/Physics/BostConnesDynamics.lean :: phase_arithEnergy_mul` | theorem | 129 |
| `ATNP/Physics/BostConnesDynamics.lean :: phase_mul_phase_neg` | theorem | 134 |
| `ATNP/Physics/BostConnesDynamics.lean :: conj_phase` | theorem | 138 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_bcPhase` | theorem | 144 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_bcIso` | theorem | 151 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_bcIsoAdj` | theorem | 162 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_bcIso_one` | theorem | 167 |
| `ATNP/Physics/BostConnesDynamics.lean :: star_phase_mul_phase` | theorem | 172 |
| `ATNP/Physics/BostConnesDynamics.lean :: phase_mul_star_phase` | theorem | 176 |
| `ATNP/Physics/BostConnesDynamics.lean :: adjoint_smul` | theorem | 185 |
| `ATNP/Physics/BostConnesDynamics.lean :: smul_mul_mul_smul` | theorem | 189 |
| `ATNP/Physics/BostConnesDynamics.lean :: twist` | def | 195 |
| `ATNP/Physics/BostConnesDynamics.lean :: twist_e` | theorem | 213 |
| `ATNP/Physics/BostConnesDynamics.lean :: twist_μ` | theorem | 215 |
| `ATNP/Physics/BostConnesDynamics.lean :: twist_zero_μ` | theorem | 217 |
| `ATNP/Physics/BostConnesDynamics.lean :: twist_twist_μ` | theorem | 220 |
| `ATNP/Physics/BostConnesDynamics.lean :: regular_twist_μ` | theorem | 227 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcGen` | def | 234 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcAlg` | def | 238 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcPhase_mem_bcAlg` | theorem | 240 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcIso_mem_bcAlg` | theorem | 243 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_mem_bcAlg` | theorem | 246 |
| `ATNP/Physics/BostConnesDynamics.lean :: isometry_bcEvol` | theorem | 259 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcEvol_mem_bcAlg_closure` | theorem | 262 |
| `ATNP/Physics/BostConnesDynamics.lean :: continuous_bcEvol_bcPhase` | theorem | 269 |
| `ATNP/Physics/BostConnesDynamics.lean :: continuous_bcEvol_bcIso` | theorem | 273 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcContSub` | def | 277 |
| `ATNP/Physics/BostConnesDynamics.lean :: isClosed_bcContSub` | theorem | 289 |
| `ATNP/Physics/BostConnesDynamics.lean :: continuous_bcEvol_of_mem_closure` | theorem | 298 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcBasis` | def | 312 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcBasis_apply_self` | theorem | 314 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcBasis_apply_ne` | theorem | 316 |
| `ATNP/Physics/BostConnesDynamics.lean :: norm_bcBasis` | theorem | 318 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcBasis_ext` | theorem | 321 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcPhase_basis` | theorem | 329 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcIso_basis` | theorem | 336 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcIsoAdj_basis_mul` | theorem | 347 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcIsoAdj_basis_of_not_dvd` | theorem | 356 |
| `ATNP/Physics/BostConnesDynamics.lean :: star_bcU_basis` | theorem | 363 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcPartition` | def | 372 |
| `ATNP/Physics/BostConnesDynamics.lean :: summable_rpow_neg` | theorem | 374 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcPartition_pos` | theorem | 378 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcWeight` | def | 382 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcWeight_nonneg` | theorem | 384 |
| `ATNP/Physics/BostConnesDynamics.lean :: summable_bcWeight` | theorem | 388 |
| `ATNP/Physics/BostConnesDynamics.lean :: tsum_bcWeight` | theorem | 391 |
| `ATNP/Physics/BostConnesDynamics.lean :: bcWeight_mul` | theorem | 395 |
| `ATNP/Physics/BostConnesDynamics.lean :: norm_diag_le` | theorem | 400 |
| `ATNP/Physics/BostConnesDynamics.lean :: summable_kms` | theorem | 404 |
| `ATNP/Physics/BostConnesDynamics.lean :: kmsState` | def | 411 |
| `ATNP/Physics/BostConnesDynamics.lean :: kmsState_apply` | theorem | 429 |
| `ATNP/Physics/BostConnesDynamics.lean :: kmsState_one` | theorem | 432 |
| `ATNP/Physics/BostConnesDynamics.lean :: diag_eq_inner` | theorem | 437 |
| `ATNP/Physics/BostConnesDynamics.lean :: kmsState_star_mul_self_nonneg` | theorem | 443 |
| `ATNP/Physics/BostConnesDynamics.lean :: kmsState_bcEvol` | theorem | 455 |
| `ATNP/Physics/BostConnesDynamics.lean :: kms_bcPhase` | theorem | 464 |
| `ATNP/Physics/BostConnesDynamics.lean :: kms_bcIso` | theorem | 472 |
| `ATNP/Physics/BostConnesDynamics.lean :: kms_bcIsoAdj` | theorem | 492 |
| `ATNP/Physics/BostConnesDynamics.lean :: kms_monomial` | theorem | 515 |
| `ATNP/Physics/BostConnesDynamics.lean :: kmsState_bcIso_mul_adjoint` | theorem | 525 |

### `ATNP/Physics/BostConnesKMS.lean`（冻结：Month07）

顶层声明 52（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/BostConnesKMS.lean :: ext` | theorem | 50 |
| `ATNP/Physics/BostConnesKMS.lean :: twist_zero` | theorem | 53 |
| `ATNP/Physics/BostConnesKMS.lean :: twist_add` | theorem | 55 |
| `ATNP/Physics/BostConnesKMS.lean :: adjoint_mul'` | theorem | 62 |
| `ATNP/Physics/BostConnesKMS.lean :: bcPhase_mul_bcIso` | theorem | 66 |
| `ATNP/Physics/BostConnesKMS.lean :: adjoint_bcIso_mul_bcPhase` | theorem | 75 |
| `ATNP/Physics/BostConnesKMS.lean :: adjoint_bcIso_mul_bcIso_gcd` | theorem | 81 |
| `ATNP/Physics/BostConnesKMS.lean :: bcMono` | def | 87 |
| `ATNP/Physics/BostConnesKMS.lean :: bcMono_mul_of_coprime` | theorem | 90 |
| `ATNP/Physics/BostConnesKMS.lean :: bcMono_mul` | theorem | 101 |
| `ATNP/Physics/BostConnesKMS.lean :: adjoint_bcMono` | theorem | 117 |
| `ATNP/Physics/BostConnesKMS.lean :: bcMono_one_zero_one` | theorem | 122 |
| `ATNP/Physics/BostConnesKMS.lean :: bcPhase_eq_bcMono` | theorem | 126 |
| `ATNP/Physics/BostConnesKMS.lean :: bcIso_eq_bcMono` | theorem | 129 |
| `ATNP/Physics/BostConnesKMS.lean :: bcMonoSet` | def | 136 |
| `ATNP/Physics/BostConnesKMS.lean :: bcMono_mem_bcMonoSet` | theorem | 139 |
| `ATNP/Physics/BostConnesKMS.lean :: mul_mem_span_bcMonoSet` | theorem | 142 |
| `ATNP/Physics/BostConnesKMS.lean :: star_mem_span_bcMonoSet` | theorem | 153 |
| `ATNP/Physics/BostConnesKMS.lean :: bcMonoAlg` | def | 165 |
| `ATNP/Physics/BostConnesKMS.lean :: bcMono_mem_bcAlg` | theorem | 174 |
| `ATNP/Physics/BostConnesKMS.lean :: bcAlg_eq_bcMonoAlg` | theorem | 180 |
| `ATNP/Physics/BostConnesKMS.lean :: mem_bcAlg_iff` | theorem | 192 |
| `ATNP/Physics/BostConnesKMS.lean :: bcEvol_bcMono` | theorem | 198 |
| `ATNP/Physics/BostConnesKMS.lean :: monoCoef` | def | 205 |
| `ATNP/Physics/BostConnesKMS.lean :: monoCoef_ofReal` | theorem | 208 |
| `ATNP/Physics/BostConnesKMS.lean :: differentiable_monoCoef` | theorem | 213 |
| `ATNP/Physics/BostConnesKMS.lean :: monoCoef_mul_I` | theorem | 216 |
| `ATNP/Physics/BostConnesKMS.lean :: IsEntireExt` | 谓词定义（`Prop` 值） | 228 |
| `ATNP/Physics/BostConnesKMS.lean :: tendsto_ofReal_nhdsNE` | theorem | 231 |
| `ATNP/Physics/BostConnesKMS.lean :: IsEntireExt.unique` | theorem | 237 |
| `ATNP/Physics/BostConnesKMS.lean :: isEntireExt_bcMono` | theorem | 244 |
| `ATNP/Physics/BostConnesKMS.lean :: exists_entireExt_kms` | theorem | 251 |
| `ATNP/Physics/BostConnesKMS.lean :: exists_entireExt` | theorem | 278 |
| `ATNP/Physics/BostConnesKMS.lean :: kms_entireExt` | theorem | 285 |
| `ATNP/Physics/BostConnesKMS.lean :: entireExt_mem_bcAlg` | theorem | 293 |
| `ATNP/Physics/BostConnesKMS.lean :: bcCStarAlg` | abbrev | 303 |
| `ATNP/Physics/BostConnesKMS.lean :: isClosed_bcCStarAlg` | theorem | 305 |
| `ATNP/Physics/BostConnesKMS.lean :: bcEvolA` | def | 309 |
| `ATNP/Physics/BostConnesKMS.lean :: coe_bcEvolA` | theorem | 313 |
| `ATNP/Physics/BostConnesKMS.lean :: bcEvolA_zero` | theorem | 316 |
| `ATNP/Physics/BostConnesKMS.lean :: bcEvolA_add` | theorem | 319 |
| `ATNP/Physics/BostConnesKMS.lean :: norm_bcEvolA` | theorem | 322 |
| `ATNP/Physics/BostConnesKMS.lean :: continuous_bcEvolA` | theorem | 325 |
| `ATNP/Physics/BostConnesKMS.lean :: kmsStateA` | def | 329 |
| `ATNP/Physics/BostConnesKMS.lean :: kmsStateA_apply` | theorem | 332 |
| `ATNP/Physics/BostConnesKMS.lean :: kmsStateA_one` | theorem | 335 |
| `ATNP/Physics/BostConnesKMS.lean :: kmsStateA_star_mul_self_nonneg` | theorem | 337 |
| `ATNP/Physics/BostConnesKMS.lean :: kmsStateA_bcEvolA` | theorem | 340 |
| `ATNP/Physics/BostConnesKMS.lean :: BCKMSCondition` | 谓词定义（`Prop` 值） | 348 |
| `ATNP/Physics/BostConnesKMS.lean :: bcKMSCondition_kmsStateA` | theorem | 358 |
| `ATNP/Physics/BostConnesKMS.lean :: IsBCKMSState` | 谓词定义（`Prop` 值） | 365 |
| `ATNP/Physics/BostConnesKMS.lean :: isBCKMSState_kmsStateA` | theorem | 368 |

### `ATNP/Physics/BostConnesTruncation.lean`（冻结：Month07）

顶层声明 33（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/BostConnesTruncation.lean :: tsum_ite_le` | theorem | 48 |
| `ATNP/Physics/BostConnesTruncation.lean :: partitionFn_eq_tsum` | theorem | 66 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncWeight` | def | 73 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncWeight_nonneg` | theorem | 76 |
| `ATNP/Physics/BostConnesTruncation.lean :: summable_truncWeight` | theorem | 82 |
| `ATNP/Physics/BostConnesTruncation.lean :: tsum_truncWeight` | theorem | 94 |
| `ATNP/Physics/BostConnesTruncation.lean :: summable_truncState` | theorem | 101 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncState` | def | 108 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncState_apply` | theorem | 125 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncState_one` | theorem | 128 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncState_star_mul_self_nonneg` | theorem | 133 |
| `ATNP/Physics/BostConnesTruncation.lean :: bcEvol_diag` | theorem | 145 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncState_bcEvol` | theorem | 151 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncState_eq_sum` | theorem | 156 |
| `ATNP/Physics/BostConnesTruncation.lean :: compress` | def | 167 |
| `ATNP/Physics/BostConnesTruncation.lean :: gibbsState_compress` | theorem | 171 |
| `ATNP/Physics/BostConnesTruncation.lean :: gibbsDensity` | def | 181 |
| `ATNP/Physics/BostConnesTruncation.lean :: isDensityMatrix_gibbsDensity` | theorem | 184 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncState_eq_trace` | theorem | 194 |
| `ATNP/Physics/BostConnesTruncation.lean :: entropy_gibbsDensity` | theorem | 202 |
| `ATNP/Physics/BostConnesTruncation.lean :: tsum_ite_le_bcWeight` | theorem | 223 |
| `ATNP/Physics/BostConnesTruncation.lean :: partitionFn_le_bcPartition` | theorem | 230 |
| `ATNP/Physics/BostConnesTruncation.lean :: summable_ite_bcWeight` | theorem | 243 |
| `ATNP/Physics/BostConnesTruncation.lean :: tsum_tail_bcWeight` | theorem | 250 |
| `ATNP/Physics/BostConnesTruncation.lean :: abs_truncWeight_sub_bcWeight` | theorem | 260 |
| `ATNP/Physics/BostConnesTruncation.lean :: tsum_abs_truncWeight_sub_bcWeight` | theorem | 273 |
| `ATNP/Physics/BostConnesTruncation.lean :: norm_truncState_sub_kmsState_apply_le` | theorem | 283 |
| `ATNP/Physics/BostConnesTruncation.lean :: norm_truncState_sub_kmsState_le` | theorem | 296 |
| `ATNP/Physics/BostConnesTruncation.lean :: tendsto_partitionFn_bcPartition` | theorem | 304 |
| `ATNP/Physics/BostConnesTruncation.lean :: tendsto_truncError` | theorem | 316 |
| `ATNP/Physics/BostConnesTruncation.lean :: tendsto_truncState_apply` | theorem | 324 |
| `ATNP/Physics/BostConnesTruncation.lean :: truncState_bcIso_mul_adjoint` | theorem | 334 |
| `ATNP/Physics/BostConnesTruncation.lean :: not_kms_truncState` | theorem | 351 |

### `ATNP/Physics/BostConnesZeta.lean`（冻结：Month07）

顶层声明 1（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/BostConnesZeta.lean :: ofReal_bcPartition_eq_riemannZeta` | theorem | 26 |

### `ATNP/Physics/GlobalScattering.lean`（冻结：Month07）

顶层声明 25（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/GlobalScattering.lean :: orderedProd` | def | 45 |
| `ATNP/Physics/GlobalScattering.lean :: orderedProd_zero` | theorem | 47 |
| `ATNP/Physics/GlobalScattering.lean :: orderedProd_succ` | theorem | 49 |
| `ATNP/Physics/GlobalScattering.lean :: cauchySeq_orderedProd` | theorem | 54 |
| `ATNP/Physics/GlobalScattering.lean :: exists_tendsto_orderedProd` | theorem | 60 |
| `ATNP/Physics/GlobalScattering.lean :: orderedProd_mem_unitary` | theorem | 74 |
| `ATNP/Physics/GlobalScattering.lean :: tendsto_orderedProd_unitary` | theorem | 82 |
| `ATNP/Physics/GlobalScattering.lean :: norm_cayleyS_sub_one_le` | theorem | 92 |
| `ATNP/Physics/GlobalScattering.lean :: tendsto_orderedProd_cayleyS` | theorem | 127 |
| `ATNP/Physics/GlobalScattering.lean :: primesUpTo_succ` | theorem | 142 |
| `ATNP/Physics/GlobalScattering.lean :: schemeA_prime` | theorem | 147 |
| `ATNP/Physics/GlobalScattering.lean :: cayleyDen` | def | 158 |
| `ATNP/Physics/GlobalScattering.lean :: cayleyDen_pos` | theorem | 160 |
| `ATNP/Physics/GlobalScattering.lean :: localS_criticalLine` | theorem | 164 |
| `ATNP/Physics/GlobalScattering.lean :: tendsto_cayleyDen_atTop` | theorem | 185 |
| `ATNP/Physics/GlobalScattering.lean :: tendsto_cayley_diag` | theorem | 191 |
| `ATNP/Physics/GlobalScattering.lean :: tendsto_cayley_offDiag` | theorem | 199 |
| `ATNP/Physics/GlobalScattering.lean :: tendsto_cayley_phase` | theorem | 203 |
| `ATNP/Physics/GlobalScattering.lean :: tendsto_localS_criticalLine` | theorem | 222 |
| `ATNP/Physics/GlobalScattering.lean :: not_tendsto_localSchemeA` | theorem | 242 |
| `ATNP/Physics/GlobalScattering.lean :: norm_localS_criticalLine_zero_one` | theorem | 266 |
| `ATNP/Physics/GlobalScattering.lean :: cayleyDen_log_le` | theorem | 271 |
| `ATNP/Physics/GlobalScattering.lean :: not_summable_localS_zero_one` | theorem | 287 |
| `ATNP/Physics/GlobalScattering.lean :: not_summable_diagonal_mul_localS` | theorem | 316 |
| `ATNP/Physics/GlobalScattering.lean :: not_summable_norm_diagonal_mul_localS_sub_one` | theorem | 332 |

### `ATNP/Physics/LocalScattering.lean`（冻结：Month07）

顶层声明 36（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/LocalScattering.lean :: criticalLine` | def | 45 |
| `ATNP/Physics/LocalScattering.lean :: one_sub_criticalLine` | theorem | 47 |
| `ATNP/Physics/LocalScattering.lean :: criticalLine_sub_half` | theorem | 50 |
| `ATNP/Physics/LocalScattering.lean :: criticalLine_re` | theorem | 53 |
| `ATNP/Physics/LocalScattering.lean :: localEulerFactorInv` | def | 58 |
| `ATNP/Physics/LocalScattering.lean :: eulerRatio` | def | 61 |
| `ATNP/Physics/LocalScattering.lean :: localEulerFactorInv_conj` | theorem | 64 |
| `ATNP/Physics/LocalScattering.lean :: localEulerFactorInv_ne_zero` | theorem | 71 |
| `ATNP/Physics/LocalScattering.lean :: norm_eulerRatio_criticalLine` | theorem | 82 |
| `ATNP/Physics/LocalScattering.lean :: cayleyS` | def | 96 |
| `ATNP/Physics/LocalScattering.lean :: pair_mul` | theorem | 99 |
| `ATNP/Physics/LocalScattering.lean :: cayleyS_cayley` | theorem | 105 |
| `ATNP/Physics/LocalScattering.lean :: cayleyS_neg_mul` | theorem | 112 |
| `ATNP/Physics/LocalScattering.lean :: cayleyS_conjTranspose` | theorem | 123 |
| `ATNP/Physics/LocalScattering.lean :: cayleyS_zero` | theorem | 128 |
| `ATNP/Physics/LocalScattering.lean :: cayleyS_mem_unitary` | theorem | 131 |
| `ATNP/Physics/LocalScattering.lean :: genOf` | def | 147 |
| `ATNP/Physics/LocalScattering.lean :: genOf_conjTranspose` | theorem | 149 |
| `ATNP/Physics/LocalScattering.lean :: genOf_mul_self` | theorem | 152 |
| `ATNP/Physics/LocalScattering.lean :: localGen` | def | 157 |
| `ATNP/Physics/LocalScattering.lean :: localGen_apply_zero_zero` | theorem | 160 |
| `ATNP/Physics/LocalScattering.lean :: localGenSq` | def | 164 |
| `ATNP/Physics/LocalScattering.lean :: localGen_conjTranspose` | theorem | 166 |
| `ATNP/Physics/LocalScattering.lean :: localGen_mul_self` | theorem | 168 |
| `ATNP/Physics/LocalScattering.lean :: localGenSq_pos` | theorem | 171 |
| `ATNP/Physics/LocalScattering.lean :: localS` | def | 174 |
| `ATNP/Physics/LocalScattering.lean :: localS_mem_unitary` | theorem | 177 |
| `ATNP/Physics/LocalScattering.lean :: localS_one_sub_mul` | theorem | 182 |
| `ATNP/Physics/LocalScattering.lean :: localS_conjTranspose` | theorem | 187 |
| `ATNP/Physics/LocalScattering.lean :: localS_half` | theorem | 191 |
| `ATNP/Physics/LocalScattering.lean :: localS_apply` | theorem | 194 |
| `ATNP/Physics/LocalScattering.lean :: det_localS` | theorem | 203 |
| `ATNP/Physics/LocalScattering.lean :: commutator_pair` | theorem | 214 |
| `ATNP/Physics/LocalScattering.lean :: genOf_commutator_apply` | theorem | 221 |
| `ATNP/Physics/LocalScattering.lean :: localS_eq_pair` | theorem | 225 |
| `ATNP/Physics/LocalScattering.lean :: localS_mul_ne` | theorem | 232 |

### `ATNP/Physics/PrimeScattering.lean`（冻结：Month07）

顶层声明 28（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/PrimeScattering.lean :: primesUpTo` | def | 38 |
| `ATNP/Physics/PrimeScattering.lean :: mem_primesUpTo` | theorem | 40 |
| `ATNP/Physics/PrimeScattering.lean :: primesUpTo_pairwise_lt` | theorem | 43 |
| `ATNP/Physics/PrimeScattering.lean :: primesUpTo_nodup` | theorem | 46 |
| `ATNP/Physics/PrimeScattering.lean :: primesUpTo_five` | theorem | 50 |
| `ATNP/Physics/PrimeScattering.lean :: schemeA` | def | 57 |
| `ATNP/Physics/PrimeScattering.lean :: schemeA_mem_unitary` | theorem | 60 |
| `ATNP/Physics/PrimeScattering.lean :: det_schemeA` | theorem | 68 |
| `ATNP/Physics/PrimeScattering.lean :: schemeA_perm` | theorem | 74 |
| `ATNP/Physics/PrimeScattering.lean :: piTensor` | def | 92 |
| `ATNP/Physics/PrimeScattering.lean :: piTensor_mul` | theorem | 96 |
| `ATNP/Physics/PrimeScattering.lean :: piTensor_one` | theorem | 104 |
| `ATNP/Physics/PrimeScattering.lean :: piTensor_conjTranspose` | theorem | 114 |
| `ATNP/Physics/PrimeScattering.lean :: piTensor_mem_unitary` | theorem | 119 |
| `ATNP/Physics/PrimeScattering.lean :: schemeB` | def | 127 |
| `ATNP/Physics/PrimeScattering.lean :: schemeB_mem_unitary` | theorem | 131 |
| `ATNP/Physics/PrimeScattering.lean :: localS_denom_ne_zero` | theorem | 140 |
| `ATNP/Physics/PrimeScattering.lean :: criticalLine_ne_half` | theorem | 149 |
| `ATNP/Physics/PrimeScattering.lean :: localSchemeA` | def | 156 |
| `ATNP/Physics/PrimeScattering.lean :: localSchemeA_mem_unitary` | theorem | 159 |
| `ATNP/Physics/PrimeScattering.lean :: det_localSchemeA` | theorem | 163 |
| `ATNP/Physics/PrimeScattering.lean :: localSchemeA_three` | theorem | 170 |
| `ATNP/Physics/PrimeScattering.lean :: localSchemeA_three_ne_reverse` | theorem | 175 |
| `ATNP/Physics/PrimeScattering.lean :: localSchemeB` | def | 182 |
| `ATNP/Physics/PrimeScattering.lean :: localSchemeB_mem_unitary` | theorem | 186 |
| `ATNP/Physics/PrimeScattering.lean :: det_localS_kronecker` | theorem | 190 |
| `ATNP/Physics/PrimeScattering.lean :: eulerRatioProduct` | def | 198 |
| `ATNP/Physics/PrimeScattering.lean :: norm_eulerRatioProduct_criticalLine` | theorem | 201 |

### `ATNP/Physics/ScatteringRouteAudit.lean`（冻结：Month07）

顶层声明 5（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Physics/ScatteringRouteAudit.lean :: card_subtype_ne_fun` | theorem | 38 |
| `ATNP/Physics/ScatteringRouteAudit.lean :: reindex_piTensor_update` | theorem | 44 |
| `ATNP/Physics/ScatteringRouteAudit.lean :: det_piTensor_update` | theorem | 57 |
| `ATNP/Physics/ScatteringRouteAudit.lean :: det_piTensor` | theorem | 64 |
| `ATNP/Physics/ScatteringRouteAudit.lean :: det_localSchemeB` | theorem | 88 |

## R4. 熵型张量模型

### `ATNP/Tensor/ArithmeticDivisibility.lean`（冻结：Month07）

顶层声明 38（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMatrix` | def | 65 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMap` | def | 69 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMap_apply` | theorem | 72 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMap_single` | theorem | 80 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: castHom_comp` | theorem | 90 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMap_comp` | theorem | 97 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMap_surjective` | theorem | 125 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMap_self` | theorem | 142 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: onesContract` | def | 160 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: fst_chineseRemainder` | theorem | 164 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMatrix_eq_onesContract` | theorem | 171 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMap_eq_sum_crt` | theorem | 180 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: vecContract` | def | 205 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: onesContract_eq_vecContract` | theorem | 208 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: vecContract_mul_apply` | theorem | 212 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: mul_vecContract_conjTranspose_apply` | theorem | 220 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: vecContract_conj_apply` | theorem | 230 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: ptrace_eq_sum_vecContract` | theorem | 239 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: conjReduce` | def | 256 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: conjReduce_apply` | theorem | 259 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMatrix_conj` | theorem | 265 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: conjReduce_apply_eq_ptrace_add` | theorem | 277 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: conjReduce_eq_ptrace_iff` | theorem | 292 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: conjReduce_eq_ptrace_of_diag` | theorem | 306 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: tensorVec` | def | 316 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: dotProduct_tensorVec` | theorem | 318 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: conjReduce_pureState_tensorVec` | theorem | 326 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: ptrace_pureState_tensorVec` | theorem | 339 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: univ_zmod_two` | theorem | 356 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: minusVec` | def | 359 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: sum_minusVec` | theorem | 361 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: dotProduct_minusVec` | theorem | 365 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: conjReduce_pureState_minusVec` | theorem | 372 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: ptrace_pureState_minusVec` | theorem | 379 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: exists_conjReduce_trace_zero` | theorem | 385 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: not_nonempty_ringEquiv_zmod_sq` | theorem | 406 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: finrank_siteIdx` | theorem | 429 |
| `ATNP/Tensor/ArithmeticDivisibility.lean :: entropy_reducedStateDep_ghzVec_of_density` | theorem | 436 |

### `ATNP/Tensor/ArithmeticTensorModel.lean`（冻结：Month07）

顶层声明 57（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/ArithmeticTensorModel.lean :: prodVec` | 谓词定义（`Prop` 值） | 68 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: IsProductVec` | 谓词定义（`Prop` 值） | 71 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: dotProduct_prodVec` | theorem | 73 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: dotProduct_prodVec_self` | theorem | 80 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: prodVec_mul_swap` | theorem | 88 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: IsProductVec.mul_swap` | theorem | 99 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: reducedStateDep` | def | 107 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: reducedStateDep_apply` | theorem | 112 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: reducedStateDep_const` | theorem | 119 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: IsDensityMatrix.reducedStateDep` | theorem | 123 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: prodVecOn` | def | 132 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: dotProduct_prodVecOn_self` | theorem | 135 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: reducedStateDep_pureState_prodVec` | theorem | 140 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: entropy_reducedStateDep_prodVec` | theorem | 170 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: SiteIdx` | abbrev | 187 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtEquiv` | def | 190 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtEquiv_apply` | theorem | 194 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: neZero_prod` | instance | 199 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtEquiv_apply_val` | theorem | 204 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: card_siteIdx` | theorem | 210 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtVec` | def | 214 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtVec_single` | theorem | 219 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: dotProduct_crtVec` | theorem | 227 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtVec_indicator_conj` | theorem | 235 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtVec_unitIndicator` | theorem | 247 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: isProductVec_unitIndicator` | theorem | 259 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: invSqrtTwo` | def | 264 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: star_invSqrtTwo_mul_self` | theorem | 266 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: ghzVec` | def | 274 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtVec_zeroOne` | theorem | 279 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: dotProduct_ghzVec` | theorem | 288 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: not_isProductVec_ghzVec` | theorem | 302 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: ghzVec_join` | theorem | 324 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: reducedStateDep_pureState_ghzVec` | theorem | 337 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: halfHalf` | def | 354 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: entropy_reducedStateDep_ghzVec` | theorem | 359 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: pi_zero_ne_one` | theorem | 395 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: zmod_zero_ne_one` | theorem | 399 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: PrimeSites` | abbrev | 408 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: primeMod` | abbrev | 411 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: primeMod_one_lt` | theorem | 416 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: pairwise_coprime_primeMod` | theorem | 420 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: prod_primeMod` | theorem | 427 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: card_siteIdx_primeMod` | theorem | 431 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: primeCrtEquiv` | def | 435 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: two_mem_primesLE` | theorem | 438 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: three_mem_primesLE` | theorem | 441 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: not_isProductVec_ghzVec_primeMod` | theorem | 446 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtVec_coprimeIndicator_primeMod` | theorem | 453 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: entropy_reducedStateDep_ghzVec_primeMod` | theorem | 468 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: sixMod` | def | 485 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: pairwise_coprime_sixMod` | theorem | 489 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: prod_sixMod` | theorem | 497 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: crtEquiv_sixMod_table` | theorem | 501 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: qubitMod` | abbrev | 517 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: card_siteIdx_qubitMod` | theorem | 520 |
| `ATNP/Tensor/ArithmeticTensorModel.lean :: reducedStateDep_qubitMod` | theorem | 525 |

### `ATNP/Tensor/DensityMatrix.lean`（冻结：Month07）

顶层声明 27（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix` | 谓词定义（`Prop` 值） | 54 |
| `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix.posSemidef` | theorem | 56 |
| `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix.isHermitian` | theorem | 58 |
| `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix.trace_eq` | theorem | 61 |
| `ATNP/Tensor/DensityMatrix.lean :: ptrace` | def | 65 |
| `ATNP/Tensor/DensityMatrix.lean :: ptrace_apply` | theorem | 69 |
| `ATNP/Tensor/DensityMatrix.lean :: trace_ptrace` | theorem | 73 |
| `ATNP/Tensor/DensityMatrix.lean :: posSemidef_ptrace` | theorem | 77 |
| `ATNP/Tensor/DensityMatrix.lean :: ptrace_kronecker` | theorem | 82 |
| `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix.ptrace` | theorem | 87 |
| `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix.kronecker` | theorem | 91 |
| `ATNP/Tensor/DensityMatrix.lean :: pureState` | def | 96 |
| `ATNP/Tensor/DensityMatrix.lean :: isDensityMatrix_pureState` | theorem | 98 |
| `ATNP/Tensor/DensityMatrix.lean :: pureState_mul_self` | theorem | 104 |
| `ATNP/Tensor/DensityMatrix.lean :: reducedState` | def | 114 |
| `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix.reducedState` | theorem | 119 |
| `ATNP/Tensor/DensityMatrix.lean :: entropy` | def | 132 |
| `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix.eigenvalues_le_one` | theorem | 134 |
| `ATNP/Tensor/DensityMatrix.lean :: entropy_nonneg` | theorem | 144 |
| `ATNP/Tensor/DensityMatrix.lean :: eigenvalues_sq_of_idempotent` | theorem | 148 |
| `ATNP/Tensor/DensityMatrix.lean :: entropy_eq_zero_of_idempotent` | theorem | 162 |
| `ATNP/Tensor/DensityMatrix.lean :: entropy_pureState` | theorem | 176 |
| `ATNP/Tensor/DensityMatrix.lean :: map_eigenvalues_diagonal` | theorem | 181 |
| `ATNP/Tensor/DensityMatrix.lean :: entropy_diagonal` | theorem | 194 |
| `ATNP/Tensor/DensityMatrix.lean :: maxMixed` | def | 201 |
| `ATNP/Tensor/DensityMatrix.lean :: isHermitian_maxMixed` | theorem | 203 |
| `ATNP/Tensor/DensityMatrix.lean :: entropy_maxMixed` | theorem | 207 |

### `ATNP/Tensor/InformationGain.lean`（冻结：Month07）

顶层声明 34（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/InformationGain.lean :: sum_negMulLog_le_of_gibbs` | theorem | 45 |
| `ATNP/Tensor/InformationGain.lean :: sum_negMulLog_le_doublyStochastic` | theorem | 69 |
| `ATNP/Tensor/InformationGain.lean :: IsDensityMatrix.sum_eigenvalues` | theorem | 86 |
| `ATNP/Tensor/InformationGain.lean :: sum_normSq_row` | theorem | 95 |
| `ATNP/Tensor/InformationGain.lean :: sum_normSq_col` | theorem | 103 |
| `ATNP/Tensor/InformationGain.lean :: diag_conj_hermitian` | theorem | 111 |
| `ATNP/Tensor/InformationGain.lean :: entropy_le_sum_negMulLog_diag` | theorem | 131 |
| `ATNP/Tensor/InformationGain.lean :: conj_apply'` | theorem | 158 |
| `ATNP/Tensor/InformationGain.lean :: ptrace_conj_kronecker` | theorem | 164 |
| `ATNP/Tensor/InformationGain.lean :: siteSplit` | abbrev | 217 |
| `ATNP/Tensor/InformationGain.lean :: siteSplit_symm_self` | theorem | 221 |
| `ATNP/Tensor/InformationGain.lean :: siteSplit_symm_ne` | theorem | 227 |
| `ATNP/Tensor/InformationGain.lean :: siteMarg` | def | 232 |
| `ATNP/Tensor/InformationGain.lean :: siteMarg_apply` | theorem | 237 |
| `ATNP/Tensor/InformationGain.lean :: IsDensityMatrix.siteMarg` | theorem | 243 |
| `ATNP/Tensor/InformationGain.lean :: prodUnitary` | def | 251 |
| `ATNP/Tensor/InformationGain.lean :: prodUnitary_mem` | theorem | 255 |
| `ATNP/Tensor/InformationGain.lean :: reindex_prodUnitary` | theorem | 279 |
| `ATNP/Tensor/InformationGain.lean :: siteMarg_conj_prodUnitary` | theorem | 290 |
| `ATNP/Tensor/InformationGain.lean :: star_eigenvectorUnitary_conj` | theorem | 313 |
| `ATNP/Tensor/InformationGain.lean :: re_diag_conj` | theorem | 325 |
| `ATNP/Tensor/InformationGain.lean :: sum_re_diag_conj` | theorem | 332 |
| `ATNP/Tensor/InformationGain.lean :: multiInfo` | def | 341 |
| `ATNP/Tensor/InformationGain.lean :: multiInfo_nonneg` | theorem | 345 |
| `ATNP/Tensor/InformationGain.lean :: entropy_congr` | theorem | 407 |
| `ATNP/Tensor/InformationGain.lean :: siteMarg_pureState_prodVec` | theorem | 413 |
| `ATNP/Tensor/InformationGain.lean :: multiInfo_pureState_prodVec` | theorem | 433 |
| `ATNP/Tensor/InformationGain.lean :: gainRate` | def | 441 |
| `ATNP/Tensor/InformationGain.lean :: ghzVec_split` | theorem | 452 |
| `ATNP/Tensor/InformationGain.lean :: siteMarg_pureState_ghzVec` | theorem | 463 |
| `ATNP/Tensor/InformationGain.lean :: entropy_siteMarg_ghzVec` | theorem | 497 |
| `ATNP/Tensor/InformationGain.lean :: multiInfo_ghzVec` | theorem | 513 |
| `ATNP/Tensor/InformationGain.lean :: gainRate_ghzVec` | theorem | 528 |
| `ATNP/Tensor/InformationGain.lean :: gainRate_ghzVec_primeMod` | theorem | 539 |

### `ATNP/Tensor/InformationLowerBound.lean`（冻结：Month07）

顶层声明 7（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/InformationLowerBound.lean :: entropy_le_log_card` | theorem | 40 |
| `ATNP/Tensor/InformationLowerBound.lean :: multiInfo_le_sum_log_card` | theorem | 61 |
| `ATNP/Tensor/InformationLowerBound.lean :: gainRate_le_log` | theorem | 69 |
| `ATNP/Tensor/InformationLowerBound.lean :: gainRate_le_log_max` | theorem | 88 |
| `ATNP/Tensor/InformationLowerBound.lean :: not_sqrt_log_lower_bound` | theorem | 96 |
| `ATNP/Tensor/InformationLowerBound.lean :: not_sqrt_log_lower_bound_gainRate` | theorem | 115 |
| `ATNP/Tensor/InformationLowerBound.lean :: frobenius_comp_eq` | theorem | 124 |

### `ATNP/Tensor/MainModelObstruction.lean`（冻结：Month07）

顶层声明 4（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/MainModelObstruction.lean :: eventually_log_le_mul_sqrt` | theorem | 33 |
| `ATNP/Tensor/MainModelObstruction.lean :: eventually_theta_ge` | theorem | 44 |
| `ATNP/Tensor/MainModelObstruction.lean :: gainRate_le_log_primeMod` | theorem | 63 |
| `ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod` | theorem | 72 |

### `ATNP/Tensor/SharedIndexNetwork.lean`（冻结：Month07）

顶层声明 17（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/SharedIndexNetwork.lean :: coverEdge` | 谓词定义（`Prop` 值） | 41 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: dvd_of_reflTransGen` | theorem | 47 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: reflTransGen_mul` | theorem | 52 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: dvd_iff_reflTransGen` | theorem | 75 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: coverEdges_twelve` | theorem | 87 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: card_coverEdges_twelve` | theorem | 93 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: quotMap_twelve_chains` | theorem | 99 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: quotMap_twelve_four_two_eq_six_two` | theorem | 111 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: fiber_twelve_four_one` | theorem | 117 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: quotMap_twelve_four_one` | theorem | 123 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: neZero_gcd` | instance | 130 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: quotMap_gcd_comm` | theorem | 139 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: quotMap_factor_gcd` | theorem | 147 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: factor_gcd_unique` | theorem | 154 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: gcd_four_six` | theorem | 161 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: gcd_four_nine` | theorem | 164 |
| `ATNP/Tensor/SharedIndexNetwork.lean :: quotMap_one_apply` | theorem | 167 |

## R5. 外部路线的有限模型

### `ATNP/NumberTheory/PrimeExcess.lean`（冻结：Month08）

顶层声明 15（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/NumberTheory/PrimeExcess.lean :: mertensWeight` | def | 41 |
| `ATNP/NumberTheory/PrimeExcess.lean :: mertensWeight_nonneg` | theorem | 43 |
| `ATNP/NumberTheory/PrimeExcess.lean :: mertensWeight_le` | theorem | 48 |
| `ATNP/NumberTheory/PrimeExcess.lean :: PsiExcess` | 谓词定义（`Prop` 值） | 61 |
| `ATNP/NumberTheory/PrimeExcess.lean :: PsiDeficit` | 谓词定义（`Prop` 值） | 64 |
| `ATNP/NumberTheory/PrimeExcess.lean :: ThetaExcess` | 谓词定义（`Prop` 值） | 67 |
| `ATNP/NumberTheory/PrimeExcess.lean :: ThetaDeficit` | 谓词定义（`Prop` 值） | 70 |
| `ATNP/NumberTheory/PrimeExcess.lean :: eventually_two_sqrt_mul_log_le` | theorem | 73 |
| `ATNP/NumberTheory/PrimeExcess.lean :: thetaExcess_of_psiExcess` | theorem | 90 |
| `ATNP/NumberTheory/PrimeExcess.lean :: thetaDeficit_of_psiDeficit` | theorem | 99 |
| `ATNP/NumberTheory/PrimeExcess.lean :: not_isBigO_of_frequently` | theorem | 103 |
| `ATNP/NumberTheory/PrimeExcess.lean :: not_isBigO_of_psiExcess` | theorem | 124 |
| `ATNP/NumberTheory/PrimeExcess.lean :: not_isBigO_of_thetaExcess` | theorem | 128 |
| `ATNP/NumberTheory/PrimeExcess.lean :: LandauOscillationStatement` | **封闭 `Prop` 陈述（未证）** | 135 |
| `ATNP/NumberTheory/PrimeExcess.lean :: thetaOscillation_of_landau` | theorem | 142 |

### `ATNP/Tensor/ArithmeticGain.lean`（冻结：Month08）

顶层声明 9（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain` | def | 36 |
| `ATNP/Tensor/ArithmeticGain.lean :: configGain` | def | 39 |
| `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain_zero_outputs` | theorem | 43 |
| `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain_le_iff` | theorem | 46 |
| `ATNP/Tensor/ArithmeticGain.lean :: le_normalizedGain_iff` | theorem | 51 |
| `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain_neg_iff` | theorem | 56 |
| `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain_anti_charge` | theorem | 62 |
| `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain_shift` | theorem | 67 |
| `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain_smul` | theorem | 72 |

### `ATNP/Tensor/ArithmeticTensorSpectrum.lean`（冻结：Month08）

顶层声明 71（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Tensor3` | abbrev | 47 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₁` | def | 54 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₂` | def | 58 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₃` | def | 62 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₁_mode₁` | theorem | 65 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₂_mode₂` | theorem | 71 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₃_mode₃` | theorem | 77 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₂_mode₁` | theorem | 83 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₃_mode₁` | theorem | 89 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₃_mode₂` | theorem | 95 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₁_one` | theorem | 101 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₂_one` | theorem | 106 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode₃_one` | theorem | 111 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Restricts` | 谓词定义（`Prop` 值） | 117 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Restricts.refl` | theorem | 122 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Restricts.mode₁` | theorem | 127 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Restricts.mode₂` | theorem | 133 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Restricts.mode₃` | theorem | 139 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Restricts.trans` | theorem | 146 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: rotate` | def | 155 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: rotate_mode₁` | theorem | 157 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: rotate_mode₂` | theorem | 160 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: rotate_mode₃` | theorem | 163 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Restricts.rotate` | theorem | 166 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flat₁` | def | 176 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: liftMode₂` | def | 179 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: liftMode₃` | def | 183 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flat₁_mode₁` | theorem | 186 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flat₁_mode₂` | theorem | 191 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flat₁_mode₃` | theorem | 196 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₁` | def | 202 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₂` | def | 206 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₃` | def | 210 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₁_zero` | theorem | 213 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₂_zero` | theorem | 217 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₃_zero` | theorem | 220 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₁_le_of_restricts` | theorem | 224 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₂_le_of_restricts` | theorem | 236 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₃_le_of_restricts` | theorem | 243 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: unitTensor` | def | 252 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: mode_unitTensor` | theorem | 257 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: rotate_unitTensor` | theorem | 265 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₁_unitTensor` | theorem | 271 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₂_unitTensor` | theorem | 284 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₃_unitTensor` | theorem | 288 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: restricts_unitTensor_of_injective` | theorem | 293 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: restricts_unitTensor_prod` | theorem | 306 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: exists_restricts_unitTensor` | theorem | 318 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: tensorRank` | def | 329 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: restricts_unitTensor_tensorRank` | theorem | 332 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: tensorRank_le` | theorem | 337 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₁_le_tensorRank` | theorem | 342 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₂_le_tensorRank` | theorem | 346 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₃_le_tensorRank` | theorem | 350 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: tensorRank_le_of_restricts` | theorem | 355 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: tensorRank_zero` | theorem | 361 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: restricts_unitTensor_iff` | theorem | 368 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: tensorRank_unitTensor` | theorem | 377 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: simpleTensor` | def | 384 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: restricts_simpleTensor` | theorem | 388 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: tensorRank_simpleTensor_le` | theorem | 395 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₁_simpleTensor_le` | theorem | 400 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: not_restricts_unitTensor_two_simpleTensor` | theorem | 410 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: wTensor` | def | 422 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: rotate_wTensor` | theorem | 425 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₁_wTensor` | theorem | 432 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₂_wTensor` | theorem | 444 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: flatRank₃_wTensor` | theorem | 447 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: restricts_wTensor_unitTensor_three` | theorem | 451 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: two_le_tensorRank_wTensor` | theorem | 463 |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: tensorRank_wTensor_le_three` | theorem | 466 |

### `ATNP/Tensor/GainContradiction.lean`（冻结：Month08）

顶层声明 16（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/GainContradiction.lean :: UpperBound` | 谓词定义（`Prop` 值） | 49 |
| `ATNP/Tensor/GainContradiction.lean :: LowerBound` | 谓词定义（`Prop` 值） | 55 |
| `ATNP/Tensor/GainContradiction.lean :: SwappedLowerBound` | 谓词定义（`Prop` 值） | 59 |
| `ATNP/Tensor/GainContradiction.lean :: FrequentLowerBound` | 谓词定义（`Prop` 值） | 63 |
| `ATNP/Tensor/GainContradiction.lean :: UnconditionalUpperBound` | 谓词定义（`Prop` 值） | 67 |
| `ATNP/Tensor/GainContradiction.lean :: gain_contradiction_pointwise` | theorem | 71 |
| `ATNP/Tensor/GainContradiction.lean :: eventually_not_excess` | theorem | 76 |
| `ATNP/Tensor/GainContradiction.lean :: gain_contradiction` | theorem | 87 |
| `ATNP/Tensor/GainContradiction.lean :: UpperBound.of_forall` | theorem | 93 |
| `ATNP/Tensor/GainContradiction.lean :: not_unconditionalUpper_and_lower` | theorem | 100 |
| `ATNP/Tensor/GainContradiction.lean :: gain_contradiction_configGain` | theorem | 116 |
| `ATNP/Tensor/GainContradiction.lean :: reviewGain` | def | 130 |
| `ATNP/Tensor/GainContradiction.lean :: swappedLower_consistent` | theorem | 133 |
| `ATNP/Tensor/GainContradiction.lean :: frequentLower_consistent` | theorem | 146 |
| `ATNP/Tensor/GainContradiction.lean :: separateAdmissible_consistent` | theorem | 160 |
| `ATNP/Tensor/GainContradiction.lean :: upper_lower_consistent_without_excess` | theorem | 171 |

## R6. Frobenius–Dwork 与子式整除

### `ATNP/NumberTheory/DworkDivisibility.lean`（冻结：Month09）

顶层声明 40（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff` | def | 57 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_zero` | theorem | 63 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_rec` | theorem | 66 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_rec_lt_sq` | theorem | 81 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_eq_inv_factorial` | theorem | 100 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_eq_coeff_exp` | theorem | 118 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_self` | theorem | 124 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_self_sub_coeff_exp` | theorem | 139 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: IsPIntegral` | 谓词定义（`Prop` 值） | 152 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: natCast` | theorem | 158 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: intCast` | theorem | 161 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: add` | theorem | 164 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: mul` | theorem | 168 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: neg` | theorem | 172 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: sub` | theorem | 175 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: sum` | theorem | 179 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: inv_natCast` | theorem | 189 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: div_natCast` | theorem | 194 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: not_isPIntegral_inv_self` | theorem | 201 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: not_isPIntegral_coeff_exp` | theorem | 205 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_self_isPIntegral` | theorem | 211 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_isPIntegral_of_not_dvd` | theorem | 237 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_isPIntegral_of_lt` | theorem | 252 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: isPIntegral_iff_padicValRat` | theorem | 267 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: isPIntegral_natCast_div` | theorem | 290 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_two_isPIntegral` | theorem | 296 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff_three_isPIntegral` | theorem | 329 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: isPIntegral_pow_pred_div_factorial` | theorem | 365 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: DivWeightGE` | 谓词定义（`Prop` 值） | 392 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: divWeightGE_zero` | theorem | 394 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: DivWeightGE.mono` | theorem | 396 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: DivWeightGE.mulVec` | theorem | 402 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: DivWeightGE.mulVec_of_int` | theorem | 409 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: outerInt` | def | 414 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: DivWeightGE.outerInt` | theorem | 416 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: not_divWeightGE_outerInt` | theorem | 423 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: pow_dvd_pow_pow_sub_pow_pow` | theorem | 447 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: DivWeightGE.pow_pow_sub` | theorem | 458 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: not_pow_dvd_pow_pow_sub_pow_pow` | theorem | 465 |
| `ATNP/NumberTheory/DworkDivisibility.lean :: two_counterexample` | theorem | 476 |

### `ATNP/NumberTheory/FrobeniusStructure.lean`（冻结：Month09）

顶层声明 33（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/NumberTheory/FrobeniusStructure.lean :: isPeriodicPt_pow_iff` | theorem | 50 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: card_fixed_pow_le` | theorem | 55 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: pow_card_eq_self_of_card` | theorem | 68 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: pow_pow_eq_self_iff_gcd` | theorem | 73 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: minimalPeriod_pow_dvd` | theorem | 85 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: card_fixed_pow_pow_le` | theorem | 90 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: exists_pow_ne_self` | theorem | 98 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: galoisField_two_two_exists_pow_ne_self` | theorem | 108 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: galoisField_two_two_minimalPeriod` | theorem | 112 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_natCast_pow_pred_ne_zero` | theorem | 132 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_pow_eq_zero_of_dvd` | theorem | 141 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_dvd_of_not_isUnit` | theorem | 149 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: le_prime_pow_pred` | theorem | 158 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_pow_not_injective` | theorem | 165 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_not_ringHom_pow` | theorem | 180 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_pow_pow_eq` | theorem | 192 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_pow_iterate_succ` | theorem | 213 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_teichmuller_fixed` | theorem | 220 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_teichmuller_of_fixed` | theorem | 226 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_eq_zero_of_pow_eq_self` | theorem | 232 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_pow_pred_eq_one` | theorem | 238 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod9_fixed_pow_three` | theorem | 243 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod9_image_pow_three` | theorem | 247 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod27_card_image_pow_three` | theorem | 250 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod27_image_pow_nine` | theorem | 253 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: zmod27_fixed_pow_three` | theorem | 256 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: isArithFrobAt_id_iff` | theorem | 268 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: frobClass` | def | 297 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: frobClass_eq` | theorem | 304 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: AuxPrimeCond` | 谓词定义（`Prop` 值） | 315 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: AuxPrimeCond.coprime` | theorem | 318 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: AuxPrimeCond.not_dvd` | theorem | 322 |
| `ATNP/NumberTheory/FrobeniusStructure.lean :: exists_auxPrimes` | theorem | 330 |

### `ATNP/Tensor/KroneckerRank.lean`（冻结：Month09）

顶层声明 35（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/KroneckerRank.lean :: exists_rank_factorization` | theorem | 48 |
| `ATNP/Tensor/KroneckerRank.lean :: rank_kronecker` | theorem | 68 |
| `ATNP/Tensor/KroneckerRank.lean :: rank_fromBlocks_zero` | theorem | 93 |
| `ATNP/Tensor/KroneckerRank.lean :: det_kronecker_submatrix` | theorem | 124 |
| `ATNP/Tensor/KroneckerRank.lean :: map_kronecker` | theorem | 133 |
| `ATNP/Tensor/KroneckerRank.lean :: MinorDvd.dvd_of_kronecker` | theorem | 140 |
| `ATNP/Tensor/KroneckerRank.lean :: dvd_det_kronecker_submatrix` | theorem | 147 |
| `ATNP/Tensor/KroneckerRank.lean :: MinorDvd.kronecker_one` | theorem | 154 |
| `ATNP/Tensor/KroneckerRank.lean :: MinorDvd.kronecker_left` | theorem | 164 |
| `ATNP/Tensor/KroneckerRank.lean :: minorDvd_mul_mul_iff` | theorem | 175 |
| `ATNP/Tensor/KroneckerRank.lean :: minorDvd_two_diag` | theorem | 187 |
| `ATNP/Tensor/KroneckerRank.lean :: not_minorDvd_two_diag_kronecker_one` | theorem | 194 |
| `ATNP/Tensor/KroneckerRank.lean :: iTensorProd` | def | 207 |
| `ATNP/Tensor/KroneckerRank.lean :: iflat₁_iTensorProd` | theorem | 211 |
| `ATNP/Tensor/KroneckerRank.lean :: iflat₂_iTensorProd` | theorem | 215 |
| `ATNP/Tensor/KroneckerRank.lean :: iflat₃_iTensorProd` | theorem | 219 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₁_castT_iTensorProd` | theorem | 228 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₂_castT_iTensorProd` | theorem | 233 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₃_castT_iTensorProd` | theorem | 238 |
| `ATNP/Tensor/KroneckerRank.lean :: nat_mul_lt_mul_iff` | theorem | 245 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₁_iTensorProd_drop_iff` | theorem | 270 |
| `ATNP/Tensor/KroneckerRank.lean :: minorDvd_iflat₁_iTensorProd_iff` | theorem | 279 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₁_iTensorProd_deficiency` | theorem | 289 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₁_iTensorProd_not_drop_of_rank_zero` | theorem | 307 |
| `ATNP/Tensor/KroneckerRank.lean :: iTensorProd_zero_right` | theorem | 315 |
| `ATNP/Tensor/KroneckerRank.lean :: rank_eq_rank_submatrix_of_zero` | theorem | 321 |
| `ATNP/Tensor/KroneckerRank.lean :: iTensorSum` | def | 346 |
| `ATNP/Tensor/KroneckerRank.lean :: sumEmb` | def | 353 |
| `ATNP/Tensor/KroneckerRank.lean :: sumEmb_injective` | theorem | 356 |
| `ATNP/Tensor/KroneckerRank.lean :: mem_range_sumEmb_of` | theorem | 359 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₁_castT_iTensorSum` | theorem | 370 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₂_castT_iTensorSum` | theorem | 381 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₃_castT_iTensorSum` | theorem | 392 |
| `ATNP/Tensor/KroneckerRank.lean :: flatRank₁_iTensorSum_drop_iff` | theorem | 411 |
| `ATNP/Tensor/KroneckerRank.lean :: minorDvd_iflat₁_iTensorSum_iff` | theorem | 420 |

### `ATNP/Tensor/LocalGlobalGain.lean`（冻结：Month09）

顶层声明 15（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/LocalGlobalGain.lean :: minorDvd_natCast_iff` | theorem | 51 |
| `ATNP/Tensor/LocalGlobalGain.lean :: minorDvd_two_of_rows` | theorem | 62 |
| `ATNP/Tensor/LocalGlobalGain.lean :: frobTensor` | def | 83 |
| `ATNP/Tensor/LocalGlobalGain.lean :: minorDvd_iflat₁_frobTensor` | theorem | 87 |
| `ATNP/Tensor/LocalGlobalGain.lean :: frobPair` | def | 94 |
| `ATNP/Tensor/LocalGlobalGain.lean :: det_frobPair_minor` | theorem | 97 |
| `ATNP/Tensor/LocalGlobalGain.lean :: not_minorDvd_iflat₁_frobPair` | theorem | 109 |
| `ATNP/Tensor/LocalGlobalGain.lean :: frobPair_rows` | theorem | 116 |
| `ATNP/Tensor/LocalGlobalGain.lean :: minorDvd_iflat₁_frobPair_iff` | theorem | 121 |
| `ATNP/Tensor/LocalGlobalGain.lean :: frobPair_precision_iff` | theorem | 133 |
| `ATNP/Tensor/LocalGlobalGain.lean :: flatRank₁_castT_rat_frobPair` | theorem | 141 |
| `ATNP/Tensor/LocalGlobalGain.lean :: flatRank₁_castT_zmod_frobPair` | theorem | 153 |
| `ATNP/Tensor/LocalGlobalGain.lean :: minorDvd_iflat₁_iTensorProd_frobPair` | theorem | 168 |
| `ATNP/Tensor/LocalGlobalGain.lean :: prod_pow_le_natAbs_of_minorDvd` | theorem | 188 |
| `ATNP/Tensor/LocalGlobalGain.lean :: prod_le_natAbs_of_rank_drop` | theorem | 202 |

### `ATNP/Tensor/TensorMultiplicity.lean`（冻结：Month09）

顶层声明 61（其中 private 0）；`sorry` 0；`axiom` 0。

| 声明 | 类别 | 行 |
|---|---|---|
| `ATNP/Tensor/TensorMultiplicity.lean :: det_mul_eq_sum_fun` | theorem | 52 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd` | 谓词定义（`Prop` 值） | 75 |
| `ATNP/Tensor/TensorMultiplicity.lean :: minorDvd_zero_iff` | theorem | 78 |
| `ATNP/Tensor/TensorMultiplicity.lean :: minorDvd_size_zero_iff` | theorem | 82 |
| `ATNP/Tensor/TensorMultiplicity.lean :: minorDvd_of_card_lt` | theorem | 85 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd.dvd` | theorem | 97 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd.submatrix` | theorem | 101 |
| `ATNP/Tensor/TensorMultiplicity.lean :: minorDvd_submatrix_equiv_iff` | theorem | 106 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd.succ` | theorem | 113 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd.mono` | theorem | 120 |
| `ATNP/Tensor/TensorMultiplicity.lean :: minorDvd_zero_iff_forall_pow` | theorem | 127 |
| `ATNP/Tensor/TensorMultiplicity.lean :: submatrix_mul_submatrix` | theorem | 137 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd.mul_right` | theorem | 143 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd.transpose` | theorem | 149 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd.mul_left` | theorem | 156 |
| `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd.mul_mul` | theorem | 161 |
| `ATNP/Tensor/TensorMultiplicity.lean :: minorDvd_pow_of_dvd_entries` | theorem | 167 |
| `ATNP/Tensor/TensorMultiplicity.lean :: exists_linearIndependent_rows` | theorem | 180 |
| `ATNP/Tensor/TensorMultiplicity.lean :: le_rank_iff_exists_det_ne_zero` | theorem | 195 |
| `ATNP/Tensor/TensorMultiplicity.lean :: rank_lt_iff_det_eq_zero` | theorem | 216 |
| `ATNP/Tensor/TensorMultiplicity.lean :: rank_map_zmod_lt_iff` | theorem | 225 |
| `ATNP/Tensor/TensorMultiplicity.lean :: rank_map_rat_lt_iff` | theorem | 233 |
| `ATNP/Tensor/TensorMultiplicity.lean :: rank_map_zmod_le_rank_map_rat` | theorem | 243 |
| `ATNP/Tensor/TensorMultiplicity.lean :: rank_map_zmod_lt_rank_map_rat_iff` | theorem | 252 |
| `ATNP/Tensor/TensorMultiplicity.lean :: iflat₁` | def | 263 |
| `ATNP/Tensor/TensorMultiplicity.lean :: iflat₂` | def | 266 |
| `ATNP/Tensor/TensorMultiplicity.lean :: iflat₃` | def | 269 |
| `ATNP/Tensor/TensorMultiplicity.lean :: castT` | def | 272 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT` | theorem | 275 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₂_castT` | theorem | 279 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₃_castT` | theorem | 283 |
| `ATNP/Tensor/TensorMultiplicity.lean :: iRestrict` | def | 288 |
| `ATNP/Tensor/TensorMultiplicity.lean :: IntRestricts` | 谓词定义（`Prop` 值） | 293 |
| `ATNP/Tensor/TensorMultiplicity.lean :: iflat₁_iRestrict` | theorem | 297 |
| `ATNP/Tensor/TensorMultiplicity.lean :: iflat₂_iRestrict` | theorem | 310 |
| `ATNP/Tensor/TensorMultiplicity.lean :: iflat₃_iRestrict` | theorem | 324 |
| `ATNP/Tensor/TensorMultiplicity.lean :: IntRestricts.minorDvd₁` | theorem | 334 |
| `ATNP/Tensor/TensorMultiplicity.lean :: IntRestricts.minorDvd₂` | theorem | 342 |
| `ATNP/Tensor/TensorMultiplicity.lean :: IntRestricts.minorDvd₃` | theorem | 350 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_zmod_lt_iff` | theorem | 364 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₂_castT_zmod_lt_iff` | theorem | 369 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₃_castT_zmod_lt_iff` | theorem | 374 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_zmod_le` | theorem | 379 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₂_castT_zmod_le` | theorem | 383 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₃_castT_zmod_le` | theorem | 387 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_zmod_lt_iff_minorDvd` | theorem | 392 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₂_castT_zmod_lt_iff_minorDvd` | theorem | 397 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₃_castT_zmod_lt_iff_minorDvd` | theorem | 402 |
| `ATNP/Tensor/TensorMultiplicity.lean :: castT_zmod_pow` | theorem | 412 |
| `ATNP/Tensor/TensorMultiplicity.lean :: castT_zmod_natCast_mul` | theorem | 418 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_rat_mul` | theorem | 424 |
| `ATNP/Tensor/TensorMultiplicity.lean :: minorDvd_zero_ones` | theorem | 440 |
| `ATNP/Tensor/TensorMultiplicity.lean :: not_natCast_dvd_one` | theorem | 448 |
| `ATNP/Tensor/TensorMultiplicity.lean :: localDvdTensor` | def | 454 |
| `ATNP/Tensor/TensorMultiplicity.lean :: localDvdTensor_dvd` | theorem | 456 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_localDvdTensor` | theorem | 459 |
| `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_localDvdTensor_eq` | theorem | 469 |
| `ATNP/Tensor/TensorMultiplicity.lean :: digitEncode` | def | 476 |
| `ATNP/Tensor/TensorMultiplicity.lean :: digitEncode_val` | theorem | 478 |
| `ATNP/Tensor/TensorMultiplicity.lean :: digitEncode_injective` | theorem | 482 |
| `ATNP/Tensor/TensorMultiplicity.lean :: digit_collision` | theorem | 486 |

## 生成元数据

- 生成时的 Git commit：`47b9ce1a0fe3e3dbe76d84044825fc25c182a37e`（工作区中以下路径有未提交改动：Experiments/Month11/stage_audit_decls.py）
- 脚本 `Experiments/Month11/stage_audit_decls.py` SHA-256：`70e32a7836bc8ba82b6179c37b7df7485937ea9dff4cc367d0b68a8cb78bec17`
- `ATNP/` 下 `.lean` 文件总数：58

| 文件 | SHA-256 |
|---|---|
| `ATNP/Analysis/CompletedZeta.lean` | `036ee62caf90439f68626abc92480fa13476580c55ab19969226c07f544a1866` |
| `ATNP/Analysis/ZetaBasics.lean` | `b1c6eb196a5b7011018c7da439f95cfa8a88b31d8f2a6044336b8c3203782cd1` |
| `ATNP/Basic/Definitions.lean` | `24baa42af660604ee949186783b58e489f8f9b5f291817aee88759dad8337e7e` |
| `ATNP/Basic/LeanBasics.lean` | `4785e1b6303a7d8e8dae3f7693d7bc58724e58256bf0e5c3dbf74ddc893b4051` |
| `ATNP/Basic/RHStatement.lean` | `41f038c64beb041db92b5f00cca6501c3157319d96f16d9b0eacb592b905ab6d` |
| `ATNP/NumberTheory/DworkDivisibility.lean` | `0809d17bb0cc14f98368fc03c81f80c59d7818b6a75aa88e5ac8ce2443cd08dd` |
| `ATNP/NumberTheory/FrobeniusStructure.lean` | `43ed3296b4f19cf93bd04dab7f76445398a3be23032f4d7bb11cd1dfbf3ac56a` |
| `ATNP/NumberTheory/PrimeExcess.lean` | `0fb24d399cbfad0d928a95dd59b40c5f06ee9cebaa780c83d8d8dd8cfc95d56b` |
| `ATNP/Physics/Adeles.lean` | `79080aa17a2df5c4897407fe80e2eed812f3d1c852fd0fd689f09c80a0f069a5` |
| `ATNP/Physics/AdelicMeasure.lean` | `4f18f23ac6c34faad9ac7d1774107b35180654ec0ec283a2ff4d33286926b63b` |
| `ATNP/Physics/AdelicScaling.lean` | `17cd8e791661d385306703c224edde300cc62cf444d5ba37d2e1e2cfa8f2b763` |
| `ATNP/Physics/ArchimedeanChannel.lean` | `c41b06981a7f0ba6847faf79ef967253fb86422687a064094b752df023bf0b10` |
| `ATNP/Physics/ArithmeticHamiltonian.lean` | `98800a36ac218d9ce5ca4573029d9b7a86500af302662eb732d7a4612a4c2b4b` |
| `ATNP/Physics/ArithmeticResolvent.lean` | `7ca0dd01d952c7b5fa56af4d195618bd96588f6f456457ebaf1fe34086cd36ee` |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean` | `8389484d2bd0138a393e569e4ec74b59867bedd2404551bf790f2717700cda59` |
| `ATNP/Physics/BostConnes.lean` | `9a1705926353f5aee313dcabfb38ba0db18ee6ef29a3306675e013cd7d5a0191` |
| `ATNP/Physics/BostConnesAlgebra.lean` | `56dce03e6ad6f52bd5fc03e003adada0aa0573aa0d34f796e8474f740ab27729` |
| `ATNP/Physics/BostConnesDynamics.lean` | `5ba2ccdb8cbeb07c6395f3267b322ac70ca4015edce78ace17194dc3608a82b4` |
| `ATNP/Physics/BostConnesKMS.lean` | `506a1736e7e34383b9f96dd79af699844c61ad7ea3bb60f5d6e39e6bc7164c97` |
| `ATNP/Physics/BostConnesTruncation.lean` | `ffd708bd37e85da38dc85c62aa7be4633e589406e20552b1348a663c31ceda2c` |
| `ATNP/Physics/BostConnesZeta.lean` | `1a5699958fbaee7c94538b620b4bd866b2b045ce0e090ddf75b012e419118d18` |
| `ATNP/Physics/GlobalScattering.lean` | `83d5fd6b385c54d798c934582e28f8e94af78bf0113eae6a306779916ab7b8b9` |
| `ATNP/Physics/HilbertSpace.lean` | `30f6421b8d4ca49686aeb881a1212e193ed59be31679ab41859e55574b4d5385` |
| `ATNP/Physics/LocalScattering.lean` | `6af4c7d155a0bbfc204f0df7afdd57579e87e553ae29b6d3f3d689eb341ec3b8` |
| `ATNP/Physics/MellinDynamics.lean` | `3f7e642e4e0e0d5fbd4eaed43a7e0678e595aacbc20d30f976d9bede6e2e1126` |
| `ATNP/Physics/Padic.lean` | `515781cf443b38d212d353ad9af306c6dca215453bc3923487fdb5f7c50abfe7` |
| `ATNP/Physics/PrimeScattering.lean` | `ff2cd81607522ab4cd6f295c68ad0d992661d69fb97752d96a1fa813119f9565` |
| `ATNP/Physics/ScatteringRouteAudit.lean` | `1b2aba9ee53574b90fb9f83da6a804984f843b13b21fcf1046d74124d2e9b16d` |
| `ATNP/Physics/StoneGenerator.lean` | `3b3323486b857e2e58f53c11069751330eb845a4bea410694da832d09093a34c` |
| `ATNP/Physics/StrongContinuity.lean` | `1fae649d97eb3905d19ff661596ad841ea5507d63f41ca1862199ab0addb4b39` |
| `ATNP/Physics/UnitaryDilation.lean` | `66ecd92701f531507699843a47abef1aa06c23d55a8add7e4c37ee9aa235d5e3` |
| `ATNP/Physics/UnitaryFlow.lean` | `10404e0b8e35d2bdadd6018cd102fdfef85663f7ec3f2856ae9a708d0fda352c` |
| `ATNP/Tensor/ArithmeticDivisibility.lean` | `2593ea1c7ebb7f24ec58039f1d89dcfc9ecf587e72bf9a66a3eb1456cf129e0b` |
| `ATNP/Tensor/ArithmeticGain.lean` | `b3ea206f58023779278cc1934652fa47ca1d89184a039705081d52a8c2dd7bc0` |
| `ATNP/Tensor/ArithmeticTensorModel.lean` | `9bc367702d07ccd694ded0e72b05c28a7031a701498bb5044010c1e451ac0bef` |
| `ATNP/Tensor/ArithmeticTensorSpectrum.lean` | `4e4c3395f9815d1370c2d38d2f5f31e38bef16cc1055c9bb9196d8bd5fd849a8` |
| `ATNP/Tensor/DensityMatrix.lean` | `64e9a2cc1df00b576648928190a283e64f0db9fcc56c54314cf7bf3291d75ea7` |
| `ATNP/Tensor/GainContradiction.lean` | `a4eb2d6f8e3e8b11cabd2a87eeafb10a0dbe4352e351471a2813e51889d9a6af` |
| `ATNP/Tensor/InformationGain.lean` | `0991f1ac440f97efade9915ac7b9d91ed8176e5a979eccc20e2f4681ad3b43e8` |
| `ATNP/Tensor/InformationLowerBound.lean` | `9bfc75234a124f711ced198938d81664a57229ddcb8dcedb7385871717515684` |
| `ATNP/Tensor/KroneckerRank.lean` | `0ef554b1933be60dfba0219f4a23386e7791fb24cca1140070c6854bb508ada0` |
| `ATNP/Tensor/LocalGlobalGain.lean` | `2d80151740fb7ead5101efc05a43195d3ec2de5c97736575353ee765d003a9a6` |
| `ATNP/Tensor/MainModelObstruction.lean` | `31bca636078a16d44215e2e2fe749260d126947f4f739391b1e356c3db55e600` |
| `ATNP/Tensor/SharedIndexNetwork.lean` | `f490ab9a61948b352615e1e95e7619e76ee943b3352644234ecff0c727c96f8c` |
| `ATNP/Tensor/TensorMultiplicity.lean` | `1106d820fbdaf71356493d3755f96bf695225883643e1c19fdb8589ed92a8bf6` |
| `ATNP/Weil/ExplicitFormula.lean` | `3d1c8a27576428d28abc2dba43bbdeb577adca46ef9dbcbc156727b70da43839` |
| `ATNP/Weil/GramExpansion.lean` | `a3a1e03c748f916609ec52eb052daa6e293e0b7bc099bfd8b56b35c4b7f1e15d` |
| `ATNP/Weil/HilbertRepresentation.lean` | `663fac04e418d7d839bd8577e446d018a63b52a9813b030a12197fdf0f61fe58` |
| `ATNP/Weil/MellinTransform.lean` | `5e50a320e06b982749fddaeceaa8cd95a3a2b3541c0aa6d64e8baa27010a244c` |
| `ATNP/Weil/MulConvolution.lean` | `e1e9026a962f2e16c332b273ba8a8c85a8a096444eee3947ef1b6148fdd2295b` |
| `ATNP/Weil/Positivity.lean` | `9e0ac3e1f22a377a3cfce7792dfd8dc87c479e7e8d664859aa47e2ff7d34ada4` |
| `ATNP/Weil/QuadraticForm.lean` | `33264be25a434f51eb055f938d528c00568a2e3ac68a61e93d1550d62296c5ba` |
| `ATNP/Weil/RestrictedGram.lean` | `fd4a24e2071266132e009febd3705ae2be37f0a21edd28df7fe003b138cf13d8` |
| `ATNP/Weil/TestFunctions.lean` | `cdb3bcd8683a94d2778922564944eafcc2c74dfdaefe95f1f2a085da41d82889` |
| `ATNP/Weil/WeilQuadraticForm.lean` | `9f3cba100e42cd92d91c08232a159c1ff6727ac64f8bac47c0e56cd52af3b83c` |
| `ATNP/Weil/ZeroSum.lean` | `0e37c1df6873a728450a5b37cde06d3fa254bce695d797fba826c3da6ed2d4b0` |
| `ATNP/Weil/ZeroSumConvergence.lean` | `27fb97b44602e547447fe61d130342cab3747cd5f6000fa2e73c67eb424a94a4` |
| `ATNP/Weil/ZeroSymmetry.lean` | `133e845a5761c91f97a5d9e79fd1309c06d90a403afe175523468ec8745092c5` |
