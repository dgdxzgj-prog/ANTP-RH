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
| P13 | 阿代尔缩放动力学与 Stone 前置 | **Month 04 主线**。W1：阿代尔底层对象（`ATNP/Physics/Adeles.lean`）。W2：\(L^2(\mathbb R_{>0},dx/x)\) 上实际构造的幺正缩放群 `ATNP/Physics/UnitaryDilation.lean :: dilationHom`，以及对数坐标下与平移的酉等价 `logCoordEquiv`、`logCoord_dilation`。W3：强连续性对整个 \(L^2\) 已证（`ATNP/Physics/StrongContinuity.lean :: continuous_dilation_apply`）；生成元作为 `LinearPMap` 已定义且对称（`ATNP/Physics/StoneGenerator.lean :: generator_isFormalAdjoint`）。仍未做：定义域稠密、自伴性（P18）、与 \(-i\,d/du\) 的等同（P19）。Mathlib 无 Stone 定理，不作公理 |
| P14 | 阿代尔类空间 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 的商结构与测度 | 未解决，本仓库**不定义**该空间。Week 1：在 `Research/Definitions/Month04_AdelicDynamics.md` §1.5 写入三空间对照；「商拓扑非 Hausdorff」只记为**文献断言**（Connes 1999, Selecta Math. 5；Connes–Marcolli 2008, Ch. 2），未给出完整证明，不能默认存在不变 Haar 测度。须与伊代尔类群 \(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\)（`ATNP/Physics/Adeles.lean :: RatIdeleClassGroup`，即 Mathlib `NumberField.IdeleClassGroup ℤ ℚ`）区分。Mathlib v4.37.0 中 `ℚ_[p]` 无 `MeasurableSpace` 实例。Week 2/4（M4-03、M4-10）继续分层处理。Week01 审核 P1：在写清 (i) 采用的商拓扑、(ii) \(\mathbb Q^\times\) 作用的定义、(iii) 轨道空间的拓扑、(iv) 非 Hausdorff 依赖的具体假设之前，不进入 Lean 验收，也不作为本项目定理 |
| P15 | 阿代尔环 \(\mathbb A_{\mathbb Q}\) 上的 Haar 测度 | 未构造。W2 只有局部结论：\(\mathbb R_{>0}\) 上 \(dx/x\)（`ATNP/Physics/AdelicMeasure.lean :: multHaar`），以及单个 \(\mathbb Q_p\) 上以 \(\mathbb Z_p\) 归一化的加法 Haar 测度（`exists_padic_addHaar`）。受限直积上的乘积测度需要 `AdeleRing ℤ ℚ` 的可测结构与局部紧性接口，W4 再评估 |
| P16 | \(\mathbb Q_p\) 的可测结构 | Mathlib v4.37.0 无 `MeasurableSpace ℚ_[p]` 实例（全库检索确认）。W2 用实例参数 `[MeasurableSpace ℚ_[p]] [BorelSpace ℚ_[p]]` 处理；若要在 `FiniteAdeleRing ℤ ℚ` 上做测度，需要统一选取 Borel 结构 |
| P17 | 完整阿代尔缩放群 | 未开始。\(\mathbb R_{>0}\) 或伊代尔群在 \(\mathbb A_{\mathbb Q}\) 上的缩放作用、它与对角 \(\mathbb Q^\times\) 作用的相容性、是否保测或只保测度类，属于 W4（M4-10）。W2 的实数模型**不是**这个群 |
| P7 | \(t\mapsto\operatorname{classicalXi}(1/2+it)\) 是否取实值 | 未证明。偶对称 `Xi_neg` 不推出实值，也不推出 RH |
| P8 | Stone 定理 | Mathlib `v4.37.0` 未找到强连续酉群生成元的形式化。不作为公理。Month 04 Week 3 适用性审计完成（M4-07，`Research/AdelicPrep/Month04_MathlibSurvey.md` §5）：本仓库定义了 `StronglyContinuousUnitaryGroup` 与 `LinearPMap` 生成元并证明对称；Stone 结论写成**未证** `Prop` `StronglyContinuousUnitaryGroup.StoneGeneratorStatement`（稠定 ∧ `IsSelfAdjoint`），见 P18 |
| P18 | 缩放 / 平移群生成元的稠定性与自伴性 | 未证。`StoneGeneratorStatement dilationGroup` 与 `StoneGeneratorStatement translationGroup` 都是开放的 `Prop`，不是公理，没有任何定理无条件地依赖它们。候选路线：(a) 抽象：用 \(\frac1s\int_0^sU_rv\,dr\) 证稠密，再证 \(D(H^*)\subseteq D(H)\)；(b) 具体：Plancherel 把平移群化为乘 \(e^{-2\pi it\xi}\)，生成元化为乘 \(2\pi\xi\)。\(U_t=e^{-itH}\) 需要无界函数演算，Mathlib 没有，暂不陈述 |
| P19 | 生成元与形式表达式 \(-i\,d/du\) 的等同 | 未证。没有证明 \(C_c^\infty(\mathbb R)\subseteq D(H)\) 且在其上 \(H\varphi=-i\varphi'\)，也没有证明 \(D(H)=H^1(\mathbb R)\)。在此之前不得把 \(-i\,d/du\) 称为（自伴的）生成元 |
| P9 | Berry–Keating 算子的定义域、本质自伴性和谱 | 未证明。见 `Research/Definitions.md`。实谱不会自动等于黎曼零点虚部 |
