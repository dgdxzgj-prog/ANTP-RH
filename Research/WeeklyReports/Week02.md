# Week 02

状态：第 2 周计划中的数学与 Lean 任务已完成。  
任务：zeta、完成函数 \(\xi\)、\(\Xi\)，以及 Weil 显式公式的依赖。  
日期：2026-12-17。  
第一周验收仍是 **B**。本周没有改写已编译的第一周证明，没有改 `lean-toolchain` 或 Mathlib 版本。黎曼猜想没有被证明。

## 五个问题

1. **Mathlib 是否已有对应的 zeta 定义？** 有。`riemannZeta`，定义在 `Mathlib/NumberTheory/LSeries/RiemannZeta.lean`，是 `hurwitzZetaEven 0`。Dirichlet 级数 `zeta_eq_tsum_one_div_nat_cpow` 只在 `1 < Re s` 时成立。`differentiableAt_riemannZeta` 给出 `s ≠ 1` 时的可微性。`s = 1` 在数学上是极点；Mathlib 在该点赋了一个非零值（`riemannZeta_one_ne_zero`）。
2. **函数方程是否已有形式化结果？** 有三条，都在同一文件。`completedRiemannZeta₀_one_sub` 与 `completedRiemannZeta_one_sub` 对所有 `s` 成立。`riemannZeta_one_sub` 要求 `∀ n, s ≠ -n` 且 `s ≠ 1`。\(\xi(s)=\xi(1-s)\) 不是 Mathlib 的定理名。本仓库在 `xi_one_sub` 中证明它，假设是 `s ≠ 0`、`s ≠ 1`、`Gammaℝ s ≠ 0`、`Gammaℝ (1-s) ≠ 0`。开临界带里这些假设由 `xi_one_sub_of_strip` 自动满足。
3. **若没有，要先证明哪些前置定理？** \(\Lambda\) 与 \(\zeta\) 的函数方程不用再证。写成 \(\xi\) 之前需要的等式是 `completedRiemannZeta_eq_Gammaℝ_mul_zeta`，它来自 `riemannZeta_def_of_ne_zero`，并且要求 `Gammaℝ` 非零。还没有证明的前置只有两条，而且本周的零点对称不依赖它们：余弦因子 `2 * (2π)^(-s) * Gamma s * cos(π s / 2)` 在开临界带非零；逐点 `xi` 在极点处等于经典整函数。
4. **完成函数的零点与 zeta 的非平凡零点如何对应？** 在 `0 < Re s < 1` 中，`xi s = 0 ↔ riemannZeta s = 0`（`xi_eq_zero_iff_riemannZeta_eq_zero_of_strip`）。因此 `NontrivialZero s` 推出 `xi s = 0`，反过来在开临界带中 `xi s = 0` 就是 `NontrivialZero s`。临界线上 `Xi t = 0 ↔ ζ(1/2+it) = 0`。对称性是 `nontrivialZero_one_sub` 与 `Xi_neg`。
5. **这种对应要排除哪些平凡零点和极点？** 开临界带已经排除 `s = 0` 和 `s = 1`（`not_nontrivialZero_zero`、`not_nontrivialZero_one`）。平凡零点 `-2(n+1)` 在带外（`trivialZero_outside_strip`），并且那里 `Gammaℝ` 为 0（`Gammaℝ_eq_zero_at_trivialZero`），所以不能使用 \(\xi=\frac12 s(s-1)\Lambda\)。`Gammaℝ s = 0` 的点是 `s = -2n`，实部非正，不是 `NontrivialZero`。

## 按日

| 日 | 计划 | 结果 |
|---|---|---|
| 8 | zeta 的定义域，以及它在形式化证明中的层次 | 写入 `Research/Definitions.md`。A 轨结构笔记在 `Research/ResearchRoadmap.md` |
| 9 | 解析延拓在 RH 陈述里依赖什么 | `ATNP/Analysis/ZetaBasics.lean` 增加 Dirichlet 级数与带外可微性接口。临界带表述与 Mathlib 表述的等价仍是本周早些时候的三条定理 |
| 10 | Gamma 因子 | 引用 `Gammaℝ`。证明 `Λ = Gammaℝ * ζ` 的条件 |
| 11 | 完成函数的定义 | 新建 `ATNP/Analysis/CompletedZeta.lean`，定义 `xi` 与 `Xi`。没有另造 zeta |
| 12 | 函数方程 | 引用 Mathlib 的三条，并证明 `xi_one_sub`。缺口记在 `Research/ProofDependencies.md` |
| 13 | 临界线、对称性、排除平凡零点与极点 | `nontrivialZero_one_sub`、`Xi_neg`，以及上表第 5 问的排除引理 |
| 14 | 五个问题与 `lake build` | 本文件。`lake build` 成功，7497 个作业 |

## 已证明

| 定理 | 含义 |
|---|---|
| `zeta_dirichletSeries_of_one_lt_re` | Dirichlet 级数只表示 `1 < Re s` |
| `zeta_differentiableAt_off_one` | `s ≠ 1` 时可微 |
| `riemannZeta_one_sub_applicable_of_strip` | zeta 函数方程的侧条件在开临界带成立 |
| `riemannZeta_one_sub_of_strip` | 因而该方程在开临界带可用 |
| `completedRiemannZeta_eq_Gammaℝ_mul_zeta` | 条件化的 \(\Lambda=\Gamma_{\mathbb R}\zeta\) |
| `xi_eq_half_mul_completedRiemannZeta` | 条件化的 \(\xi=\frac12 s(s-1)\Lambda\) |
| `xi_eq_half_mul_completedRiemannZeta₀` | 再写成 \(\Lambda_0-1/s-1/(1-s)\) |
| `xi_one_sub`、`xi_one_sub_of_strip` | \(\xi(1-s)=\xi(s)\) |
| `xi_eq_zero_iff_riemannZeta_eq_zero_of_strip` | 开临界带中 \(\xi\) 与 \(\zeta\) 同时为零 |
| `nontrivialZero_one_sub` | 非平凡零点对称 |
| `Gammaℝ_eq_zero_at_trivialZero` | 平凡零点处不能使用 \(\Lambda\) 恒等式 |
| `Xi_neg`、`Xi_eq_zero_iff_riemannZeta_eq_zero` | \(\Xi(-t)=\Xi(t)\)，以及临界线上与 \(\zeta\) 的零点对应 |
| `trivialZero_outside_strip`、`RHStatement_iff_RiemannHypothesis` | 本周早些时候已编译，本周没有改证明 |

`#print axioms` 对上表新定理的结果都是 `propext`、`Classical.choice`、`Quot.sound`。没有 `sorry`，没有 `sorryAx`。

## 未完成，并且没有写成定理

- `xi` 在 `s = 0`、`s = 1`、`s = -2n` 等于经典整函数 \(\xi\)。
- `riemannZeta_one_sub` 的余弦因子非零。
- Weil 显式公式。Mathlib 没有这条定理。测试函数、素数项、零点和、Archimedean 项和围道积分都记为缺口。已有的 Mellin 与抽象函数方程基础设施不能代替它。
- `leanprover-community/riemann-hypothesis` 只读了结构和自述，没有编译。OpenAI 的扩展或拟黎曼猜想源码未能核对。
- Git 初始提交仍因缺少 `user.name` 与 `user.email` 而未做。GitHub Actions 仍是未验收。

## 审核补充

外部审核给出有条件通过，并要求把逐点 `xi` 与经典整函数分开。补充没有改已编译的旧证明，也没有把 `xi` 改名冒充整函数。

| 对象 | Lean 名称 | 状态 |
|---|---|---|
| 逐点乘积 | `xi` | 已有。在 `s=0`、`s=1` 和 `Gammaℝ s = 0` 处使用 Mathlib 的有限值 |
| 经典整函数 | `classicalXi s = (1/2) s (s-1) Λ₀(s) + 1/2` | `differentiable_classicalXi`。谓词与 Mathlib 对 `Λ₀` 使用的 `Differentiable ℂ` 相同 |
| 全局函数方程 | `classicalXi_one_sub` | 对所有 `s` 成立，没有临界带侧条件 |
| 二者相等 | `xi_eq_classicalXi` | 仅当 `s ≠ 0`、`s ≠ 1` 且 `Gammaℝ s ≠ 0` |
| 二者不等 | `xi_ne_classicalXi_zero`、`xi_ne_classicalXi_one` | `xi` 在这两点是 `0`，`classicalXi` 是 `1/2` |
| 临界线 | `classicalXi_eq_xi_on_critical_line` | 临界线在开临界带内，所以两条定义在线上一致 |

`Xi_neg` 仍只是偶对称。它不推出零点为实数，也不推出黎曼猜想。

实变量 \(\Xi(t)\) 的实值性还没有证明，记为 P7。Weil 显式公式改记在 `Research/WeilExplicitFormula.md`，没有放进 `CompletedZeta.lean`。

第一周等级不改。Git 与 CI 仍未完成。外部证明仍未编译。

## 构建

审核前：`Build completed successfully (7497 jobs)`。  
补上 `classicalXi` 与第 3 周模块后：`Build completed successfully (7503 jobs)`。
