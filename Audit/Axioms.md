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
