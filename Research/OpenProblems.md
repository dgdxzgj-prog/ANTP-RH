# 未解决问题

| 编号 | 问题 | 计划 |
|---|---|---|
| P1 | `RHStatement` 与 Mathlib `RiemannHypothesis` 是否等价 | 已由 `RHStatement_iff_RiemannHypothesis` 证明。依据是 `riemannZeta_ne_zero_of_one_le_re` 与 `riemannZeta_eq_zero_iff_of_re_nonpos`，不是直觉。两个命题本身仍未证明 |
| P2 | 研发方案中的 \(\xi\) 与 Mathlib 的 `completedRiemannZeta`、`completedRiemannZeta₀` 如何对应 | 已回答。`s ≠ 0` 且 `Gammaℝ s ≠ 0` 时，`xi_eq_half_mul_completedRiemannZeta` 与 `xi_eq_half_mul_completedRiemannZeta₀` 给出等式。极点处的整函数值仍见 P5 |
| P3 | `riemannZeta_one_sub` 的侧条件与非平凡零点对称 | 已回答。侧条件在开临界带成立（`riemannZeta_one_sub_applicable_of_strip`）。对称性由 `nontrivialZero_one_sub` 从 `Λ(1-s)=Λ(s)` 推出。余弦因子的非零性没有单独证明 |
| P4 | 现有 AI + Lean 证明的模块结构 | 结构笔记已写入 `Research/ResearchRoadmap.md`。该仓库没有在本项目中编译，证明没有逐行审计 |
| P5 | 逐点 `xi` 与经典整函数 | 已分开。`classicalXi` 由 `Λ₀` 定义，`differentiable_classicalXi` 与 `classicalXi_one_sub` 已证明。二者在开临界带相等，在 `s=0` 和 `s=1` 不相等 |
| P6 | Weil 显式公式 | 未证明。Month 03 Week 3 选定 Bombieri (2000) 归一化，四项已在 `ExplicitFormula.lean` 定义；素数幂项无条件有限，零点项在计数界下收敛，Month 03 Week 4 已无条件证明 `archimedeanIntegrable` 与 `mellin_mellinDual`；公式本身 `ExplicitFormulaStatement` 仍未证 |
| P10 | 非零 `WeilTestFunction` 与 `testMellinConvergent` | 非零构造、绝对收敛、整性、固定/一致垂直衰减均已证明。反演与像空间仍开放。无限零点配对和缺形式化 \(N(T)\) |
| P11 | 零点计数 \(N(T)=O(T\log T)\) 的 Mathlib 形式化 | Week 1：草稿 `zeroCountingFunction`。Week 2：抽象定理 `weightedSummable_of_countingBound_of_decay` 已证；带重数零点和绝对收敛已化归为**唯一**未证假设 `NontrivialZeroCountingBound C d`（多项式次数即可，RvM 给出 \(d=2\)）。该假设的形式化仍开放（B/D）。Week 3：正/绝对虚部计数等价已证（`nontrivialZeroCountingBound_of_positive`）；`RiemannVonMangoldtStatement`（未证 `Prop`）⇒ 2 次计数界 ⇒ 零点和绝对收敛已证。剩余开放项只有 RvM 本身 |
| P12 | 经典 Weil 二次型 \(Q_W\) 与 Hilbert 表示存在性 | Month 03 Week 4 已交付正式候选 `weilQuadraticForm` / `weilQuadraticFormTruncated` 及截断收敛与 Hilbert 接口依赖链；`IsPositive weilQuadraticForm` 与 `WeilNormSquareRepresentationExists weilQuadraticForm` 仍未证（D） |
| P13 | 阿代尔缩放动力学与 Stone 前置 | Month 03 探索线预备报告已写入 `Research/AdelicPrep/Month03.md`；无界自伴理论与 Stone 定理仍未形式化。**Month 04 主线**（`第四个月开发计划.md`）：Week 2 幺正缩放群，Week 3 强连续性与生成元（M4-05、M4-06、M4-08）。Week 1 已建立底层对象：`ATNP/Physics/Adeles.lean :: RatAdele`、`finiteAdeleComponent`、`eventually_norm_finiteAdeleComponent_le_one`、`ratAdele_norm_algebraMap_eq_one`、`ratInfiniteAdeleEquivReal`。缩放作用、测度与生成元仍未开始 |
| P14 | 阿代尔类空间 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 的商结构与测度 | 未解决，本仓库**不定义**该空间。Week 1：在 `Research/Definitions/Month04_AdelicDynamics.md` §1.5 写入三空间对照；「商拓扑非 Hausdorff」只记为**文献断言**（Connes 1999, Selecta Math. 5；Connes–Marcolli 2008, Ch. 2），未给出完整证明，不能默认存在不变 Haar 测度。须与伊代尔类群 \(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\)（`ATNP/Physics/Adeles.lean :: RatIdeleClassGroup`，即 Mathlib `NumberField.IdeleClassGroup ℤ ℚ`）区分。Mathlib v4.37.0 中 `ℚ_[p]` 无 `MeasurableSpace` 实例。Week 2/4（M4-03、M4-10）继续分层处理 |
| P7 | \(t\mapsto\operatorname{classicalXi}(1/2+it)\) 是否取实值 | 未证明。偶对称 `Xi_neg` 不推出实值，也不推出 RH |
| P8 | Stone 定理 | Mathlib `v4.37.0` 未找到强连续酉群生成元的形式化。不作为公理。Month 04 Week 3 做适用性审计（M4-07）；无界自伴可用 `IsSelfAdjoint`（作用于 `E →ₗ.[𝕜] E`，`LinearPMap.isSelfAdjoint_def`）陈述 |
| P9 | Berry–Keating 算子的定义域、本质自伴性和谱 | 未证明。见 `Research/Definitions.md`。实谱不会自动等于黎曼零点虚部 |
