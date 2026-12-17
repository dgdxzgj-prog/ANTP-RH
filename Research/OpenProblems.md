# 未解决问题

| 编号 | 问题 | 计划 |
|---|---|---|
| P1 | `RHStatement` 与 Mathlib `RiemannHypothesis` 是否等价 | 已由 `RHStatement_iff_RiemannHypothesis` 证明。依据是 `riemannZeta_ne_zero_of_one_le_re` 与 `riemannZeta_eq_zero_iff_of_re_nonpos`，不是直觉。两个命题本身仍未证明 |
| P2 | 研发方案中的 \(\xi\) 与 Mathlib 的 `completedRiemannZeta`、`completedRiemannZeta₀` 如何对应 | 已回答。`s ≠ 0` 且 `Gammaℝ s ≠ 0` 时，`xi_eq_half_mul_completedRiemannZeta` 与 `xi_eq_half_mul_completedRiemannZeta₀` 给出等式。极点处的整函数值仍见 P5 |
| P3 | `riemannZeta_one_sub` 的侧条件与非平凡零点对称 | 已回答。侧条件在开临界带成立（`riemannZeta_one_sub_applicable_of_strip`）。对称性由 `nontrivialZero_one_sub` 从 `Λ(1-s)=Λ(s)` 推出。余弦因子的非零性没有单独证明 |
| P4 | 现有 AI + Lean 证明的模块结构 | 结构笔记已写入 `Research/ResearchRoadmap.md`。该仓库没有在本项目中编译，证明没有逐行审计 |
| P5 | 逐点 `xi` 与经典整函数 | 已分开。`classicalXi` 由 `Λ₀` 定义，`differentiable_classicalXi` 与 `classicalXi_one_sub` 已证明。二者在开临界带相等，在 `s=0` 和 `s=1` 不相等 |
| P6 | Weil 显式公式 | 未证明。测试函数与 `mellin` 约定已写在 `Research/WeilExplicitFormula.md`。素数项、Archimedean 项和零点求和仍缺条件。没有写成 Lean 等式 |
| P10 | 非零 `WeilTestFunction` 与 `testMellinConvergent` | 非零构造、绝对收敛、整性、固定/一致垂直衰减均已证明。反演与像空间仍开放。无限零点配对和缺形式化 \(N(T)\) |
| P11 | 零点计数 \(N(T)=O(T\log T)\) 的 Mathlib 形式化 | 未开始。需要后才能把配对零点和写成无条件绝对收敛定理 |
| P12 | 经典 Weil 二次型 \(Q_W\) 与 Hilbert 表示存在性 | **经典 \(Q_W\) 尚未立为 Lean 对象**（研究状态，非 Lean 恒假命题）。分层接口已有（`LinearInnerRepresentation` / `HilbertInnerRepresentation`）；`WeilNormSquareRepresentationExists` 未对任何 Weil 候选实例化；表示连续性与完备化未证 |
| P7 | \(t\mapsto\operatorname{classicalXi}(1/2+it)\) 是否取实值 | 未证明。偶对称 `Xi_neg` 不推出实值，也不推出 RH |
| P8 | Stone 定理 | Mathlib `v4.37.0` 未找到强连续酉群生成元的形式化。不作为公理 |
| P9 | Berry–Keating 算子的定义域、本质自伴性和谱 | 未证明。见 `Research/Definitions.md`。实谱不会自动等于黎曼零点虚部 |
