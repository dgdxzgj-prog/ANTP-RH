# 公理

第 1 周没有向项目添加公理，也没有添加与黎曼猜想等价的假设。

`RHStatement` 的类型是 `Prop`。没有任何文件把它标成 `axiom` 或 `theorem`。

`mathlib_RH_implies_RHStatement` 把 Mathlib 的 `RiemannHypothesis` 放在假设里。使用这个假设推出临界带表述，并不提供 `RiemannHypothesis` 的证明项。

2026-12-17 的 `#print axioms` 结果：

```text
'ATNP.mathlib_RH_implies_RHStatement' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.one_half_on_criticalLine' depends on axioms: [propext, Classical.choice, Quot.sound]
```

没有 `sorryAx`。`propext`、`Classical.choice` 和 `Quot.sound` 是 Lean 内核的标准公理。

关键词搜索不能代替传递依赖。ATNP-RH-002 对新增定理以及它所引用的 `riemannZeta_eq_zero_iff_of_re_nonpos`、`riemannZeta_ne_zero_of_one_le_re` 执行了 `#print axioms`，结果同样只有上述三项标准公理。这仍不是把 Mathlib 证明树逐行展开后的审计。

第 2 周对 `completedRiemannZeta_eq_Gammaℝ_mul_zeta`、`xi_eq_half_mul_completedRiemannZeta`、`xi_eq_half_mul_completedRiemannZeta₀`、`xi_one_sub`、`xi_one_sub_of_strip`、`xi_eq_zero_iff_riemannZeta_eq_zero_of_strip`、`nontrivialZero_one_sub`、`Gammaℝ_eq_zero_at_trivialZero`、`Xi_neg`、`Xi_eq_zero_iff_riemannZeta_eq_zero`、`zeta_dirichletSeries_of_one_lt_re`、`riemannZeta_one_sub_of_strip`、`riemannZeta_one_sub_applicable_of_strip` 再次执行 `#print axioms`。结果仍是这三项，没有 `sorryAx`。

审核补充和第 3 周对 `differentiable_classicalXi`、`classicalXi_one_sub`、`xi_eq_classicalXi`、`xi_ne_classicalXi_zero`、`xi_ne_classicalXi_one`、`classicalXi_eq_xi_on_critical_line`、`hermitian_eigenvalue_conj_eq`、`unitaryFlow_mem_unitary`、`unitaryFlow_add`、`continuous_unitaryFlow`、`symmetric_on_complete_space_continuous` 的结果同样是这三项。

第 3 周补充和第 4 周对 `hermitian_spectral_theorem`、`WeilTestFunction.zero_of_nonpos`、`normSquareRepresentation_implies_positive` 的结果同样是这三项。没有新增公理。`IsPositive` 与 `HasNormSquareRepresentation` 是 `Prop`。后者对 Weil 型没有证明项；零泛函的证明项是 `zeroRealFunctional_hasNormSquare`。

第四周审核修订后又核对了 `tsupport_subset_positiveRay`、`diagonal_im_eq_zero`、`zeroRealFunctional_hasNormSquare`、`zeroRealFunctional_isPositive`。结果仍是这三项，没有 `sorryAx`。

月度第二轮修订后又核对了 `WeilTestFunction.nonempty`、`WeilTestFunction.coe_zero`。结果仍是这三项。

第二个月第 1 周对 `nonzeroWeilTestFunction_ne_zero`、`exists_nonzero_WeilTestFunction`、`exists_pos_ne_zero_nonzeroWeilTestFunction`、`nonzeroWeilTestFunction_tsupport_away_from_zero`、`standardComplexBump_contDiff` 的结果同样是这三项。没有 `sorryAx`。

第二个月第 2 周对 `WeilTestFunction.testMellinConvergent`、`testMellinConvergent_nonzeroWeilTestFunction`、`testMellin_add`、`testMellin_smul`、`testMellin_linear`、`continuous_mellinIntegrand_of_vanishes_below`、`WeilTestFunction.exists_pos_le_of_mem_tsupport` 的结果同样是这三项。没有 `sorryAx`。

第二个月第 3 周对 `WeilTestFunction.differentiable_testMellin`、`entire_testMellin`、`hasDerivAt_testMellin`、`testMellin_eq_logIntegral`、`mellinLogPullback_contDiff`、`mellinLogPullback_hasCompactSupport`、`exists_vertical_decay_bound`、`testMellin_vertical_eq_fourier`、`ZeroSumAbsConv.of_finite`、`trivialZeroSumCandidate_sum` 的结果同样是这三项。没有 `sorryAx`。

第二个月第 3 周修订与第 4 周对 `exists_uniform_vertical_decay_bound`、`LinearInnerRepresentation.normSquare_nonneg`、`LinearInnerRepresentation.normSquare_eq_re_inner`、`zero_represents_zeroFunctional`、`RepresentsByNormSquare.isPositive`、`zero_hilbert_represents_zeroFunctional` 的结果同样是这三项。没有 `sorryAx`。`WeilNormSquareRepresentationExists` 是未对 Weil 型实例化的 `Prop`。恒假标记 `ClassicalWeilQuadraticFormDefined` 已按冻结审计删除；经典 \(Q_W\) 尚未建立改记研究文档（P12）。

第二个月冻结修订（审计 <https://chatgpt.com/s/t_6b23a6aa150481918f6ba5a89576f467>）再次核对上述表示接口定理及 `WeilTestFunction.nonempty`、`nonzeroWeilTestFunction_ne_zero`、`normSquareRepresentation_implies_positive`、`zeroRealFunctional_isPositive`：仍是这三项标准公理。没有 `sorryAx`。

第三个月第 1 周对 `one_le_zeroMultiplicity_of_nontrivialZero`、`nontrivialZerosImBounded_finite`、`infinite_trivialZeros_in_height_zero_slice`、`zeroCountingFunctionUnweighted_le_zeroCountingFunction`、`ZeroSumFinite.absConv_unweighted`、`zeroSumFinite_nontrivialImBounded_sum_of_nonpos`、`ZeroSumFinite.sum_empty` 的结果同样是这三项。没有 `sorryAx`。

第三个月第 1 周审核修订与第 2 周（代码提交 `81562bb`）对 `ZeroSumWeightedAbsConv.of_finite`、`ZeroSumFinite.absConv_weighted`、`ZeroSumFinite.sum_eq_tsum`、`MultiplicityZeroSum.summable`、`ZeroSumFinite.toMultiplicityZeroSum_sum`、`weightedSummable_of_countingBound_of_decay`、`ZeroSumWeightedAbsConv.of_countingBound_of_decay`、`WeightedCountingBound.of_finite`、`rapidDecayOn_zeroPairTerm_testMellin`、`nontrivialZeroSum_weightedAbsConv_of_countingBound` 的结果同样是这三项。`NontrivialZeroCountingBound` 是作为定理参数出现的 `Prop`，不是 axiom。

第三个月第 3 周对 `ZeroSymmetry.lean` 的 11 个声明（`analyticOrderAt_riemannZeta_conj`、`zeroMultiplicity_conj`、`nontrivialZero_conj_iff`、`nontrivialZero_one_sub_conj`、`nontrivialZerosAbsImBounded_finite`、`zeroCountingFunction_mono`、`positiveZeroCountingBound_of_nontrivial`、`nontrivialZeroCountingBound_of_positive`、`positiveZeroCountingBound_of_riemannVonMangoldt`、`nontrivialZeroCountingBound_of_riemannVonMangoldt`、`nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt`）与 `ExplicitFormula.lean` 的 11 个声明（`primePowerTerm_mellinDual`、`summable_primePowerTerm`、`primePowerContribution_eq_truncation`、`tendsto_primePowerTruncation`、`archimedeanIntegrand_mellinDual`、`tendsto_archimedeanTruncation`、`rapidDecayOn_testMellin`、`zeroContributionAbsConv_of_countingBound`、`tendsto_zeroContributionTruncation`、`explicitFormulaStatement_iff_of_countingBound`、`zeroContributionAbsConv_of_riemannVonMangoldt`）的结果同样是这三项（`scripts/Month03Axioms.lean`，合计 39 个声明）。`RiemannVonMangoldtStatement`、`ArchimedeanIntegrable`、`ExplicitFormulaStatement` 是 `Prop` 定义，不是 axiom。

## 三种审计证据（月度冻结说明）

1. **定理级**：上表列出的定理已执行 `#print axioms`，结果为三项标准公理。
2. **项目级**：尚未对主分支全部项目定理及其依赖闭包做穷尽检查。`rg sorry` / 关键词搜 `axiom` 不能代替传递闭包。
3. **数学独立性**：尚未证明整个仓库不以 RH 或其等价命题作为隐藏前提。`RHStatement` 与 `RiemannHypothesis` 仍是未证明的 `Prop`；等价定理不是独立性证明。

因此：被检查定理没有额外公理，不等于项目级审计完成，也不等于数学独立性已证明。

第三个月第 4 周对 `ExplicitFormula.lean` 新增的 5 个声明（`mellin_mellinDual`、`mellin_mellinDual_testFunction`、`poleCorrection_mellinDual`、`archimedeanIntegrable`、`tendsto_archimedeanTruncation_unconditional`）与 `WeilQuadraticForm.lean` 的 13 个声明（`zeroPairTerm_conj_eq`、`zeroPairTerm_smul`、`weilPairingSumTruncated_smul`、`weilQuadraticFormTruncated_smul`、`weilPairingSumTruncated_conj_eq_self`、`weilPairingSumTruncated_im_eq_zero`、`weilQuadraticFormTruncated_nonneg_of_RH`、`weilPairingSum_smul`、`weilQuadraticForm_smul`、`tendsto_weilPairingSumTruncated`、`tendsto_weilQuadraticFormTruncated`、`tendsto_weilQuadraticFormTruncated_of_riemannVonMangoldt`、`weilQuadraticForm_isPositive_of_hilbertRep`）的结果同样是这三项（`scripts/Month03Axioms.lean`，合计 57 个声明）。
