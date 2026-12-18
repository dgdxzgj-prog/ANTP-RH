# Weil 显式公式

这是单独的研究笔记。公式不放进 `CompletedZeta.lean`，也不写成 Lean 等式。Mathlib `v4.37.0` 没有 Weil 显式公式定理。具体等式取决于测试函数的规范化和 Mellin 变换的约定。

第 4 周固定的工作约定：

| 项目 | 约定 |
|---|---|
| 函数空间 | `ATNP.WeilTestFunction`，即 Mathlib `TestFunction` 在 `(0, ∞)` 上、取值 \(\mathbb C\)、阶为 `(⊤ : ℕ∞)` |
| 变换 | `testMellin` = Mathlib `mellin`，积分核为 \(t^{s-1}\) |
| 实值泛函 | `RealFunctional`，旧名 `TestQuadraticForm`。类型是 `WeilTestFunction → ℝ`，本身不包含二次性 |
| 半双线性数据 | `HermitianSesquilinearForm`。已构造零形式。Weil 公式没有装进这个结构 |
| 正性 | `IsPositive Q := ∀ g, 0 ≤ Q g`。零泛函已证明。类型非空与显式非零测试函数均已证明，故非空真。Weil 型正性仍未证明 |
| 范数平方表示 | `NormSquareRepresentation` 要求同一个 `V` 对每一个 `g` 满足 `Q g = ‖V g‖²`。右边是一次范数平方，没有减项，也没有无穷级数。零泛函有零表示。Weil 型的表示没有被断言 |

`AbstractFuncEq` 的弱 FE 对和强 FE 对给出 Mellin 变换的函数方程。它们是函数方程的基础设施。

## 简化式省略了什么

研发方案写出

\[
Q_W(g)=\sum_{\rho} G(\rho)\overline{G(1-\overline{\rho})}.
\]

下表说明这一形状相对完整显式公式还缺什么。省略项没有被补写成 Lean 等式。简化式因此也不记成「显式公式已经形式化」。

| 项 | 状态 | 说明 |
|---|---|---|
| 测试函数空间 | 已核对 | 采用 Mathlib 的紧支 \(C^\infty\) 测试函数，支集在 `(0, ∞)` |
| Mellin 约定 | 积分核已核对；整性与垂直衰减已证 | 与 `mellin` 的积分核 \(t^{s-1}\) 一致。绝对收敛、整函数、固定实部垂直快速衰减已在 `MellinTransform.lean` 证明。反演与像空间仍缺。符号和 \(2\pi\) 归一化若与某本参考书不同，尚未逐条对照 |
| 零点项的形状 | 仍缺条件 | 简化式写出了配对 \(G(\rho)\overline{G(1-\overline\rho)}\)。`riemannZetaZeros` 只是闭的离散集合，没有重数、没有求和次序。候选接口见 `ZeroSumCandidate` |
| 素数幂项 | Month 03 Week 3 已选定并定义 | Bombieri 归一化：\(-\sum_n\Lambda(n)(g(n)+n^{-1}g(n^{-1}))\)，直接用 \(g\)（不是 \(G\)）。`PrimePowerContribution`，有限支撑，无条件可和 |
| Archimedean 项 | Week 4 **无条件已证可积** | `ExplicitFormula.lean :: archimedeanIntegrable` 对所有 `WeilTestFunction` 成立；`tendsto_archimedeanTruncation_unconditional` 已证 |
| \(s=0\) 与 \(s=1\) 的贡献 | Week 3 已定义 | \(+\hat g(0)+\hat g(1)\)，`PoleCorrection` |
| 零点求和的收敛 | 审计完成；无限和未证 | 见下节。有限零点集：`ZeroSumAbsConv.of_finite`。无限和需要形式化的 \(N(T)\) 估计 |

## 零点和收敛审计（Month 02 · Week 03）

### 求和项

候选配对项（Lean：`zeroPairTerm`）：

\[
T(\rho)=G(\rho)\,\overline{G(1-\overline{\rho})},\qquad G=\mathrm{testMellin}\,g.
\]

### 重数

Mathlib `riemannZetaZeros` 是零点**集合**，不含代数重数。Month 03 Week 01 在 `ATNP/Weil/ZeroSum.lean` 引入 `zeroMultiplicity`（`analyticOrderNatAt riemannZeta`）与有限加权和 `ZeroSumFinite`。集合和（`ZeroSumCandidate`）与带重数和仍严格分开；`toZeroSumCandidate` 丢弃权重。仅按虚部截断全体零点集因平凡零点而无限（`infinite_trivialZeros_in_height_zero_slice`）；非平凡高度截断 `nontrivialZerosImBounded` 已证有限。

### 计数估计

草稿计数函数 `zeroCountingFunction`（约定 \(N(T)=\sum_{0<\operatorname{Im}\rho\le T}m_\rho\)）已定义。经典无条件估计 \(N(T)=O(T\log T)\)（不依赖 RH）在 Mathlib `v4.37.0` **仍未**形式化。因此不能在 Lean 中无假设地写出

\[
\sum_{\rho}|T(\rho)|<\infty.
\]

### 与垂直衰减的配合

已证：对固定 \(\sigma\) 与任意 \(N\)，

\[
|G(\sigma+it)|\le C_N\bigl(1+|t/(2\pi)|\bigr)^{-N}.
\]

若再假设零点虚部计数 \(O(T\log T)\)，取 \(N\ge 3\) 即可用比较判别法得到配对项绝对收敛。

**Month 03 Week 02 更新：** 这一合成步骤已写成 Lean 条件定理 `nontrivialZeroSum_weightedAbsConv_of_countingBound`（`ATNP/Weil/ZeroSumConvergence.lean`）。它带重数，并且两个配对因子都用一致衰减控制。唯一前提是多项式计数界 `NontrivialZeroCountingBound C d`，该前提未证明。抽象部分 `weightedSummable_of_countingBound_of_decay` 是无条件定理。

### 是否依赖 RH

上述经典计数与垂直衰减路线**不**依赖 RH。RH 会加强零点实部信息，但不是本审计的前提。

### 候选对象边界

`ZeroSumCandidate` / `ExplicitFormulaCandidate` 是带 `absConv` 字段的接口。它们**不是**已建立的经典 Weil 二次型，也不蕴含正性。

研发方案把适当测试函数上的 Weil 正性当作与黎曼猜想等价的经典准则。该等价的证明没有在本仓库核对。在上表的「仍缺条件」补上之前，简化式的非负也不记成这条准则。

## 定义域与 \(\mathcal V\)

研究目标仍是线性映射 \(\mathcal V\)，使完整的 \(Q_W(g)=\|\mathcal V g\|^2\)。本周能回答的只有定义域的工作约定：\(\mathcal D\) 取 `WeilTestFunction`。完整的 \(Q_W\)、\(\mathcal V\) 是否存在、是否连续、能否延拓到完备化，都还没有证明。这三项写在 `Conjectures.md` 的 C2。\(Q_W(g)\ge 0\)、RH 和「\(\mathcal V\) 存在」都不是任何已编译定理的前提。

`normSquareRepresentation_implies_positive` 对任意实值泛函成立：若同一个 `V` 对每一个测试函数满足 `Q g = ‖V g‖²`，则 `Q` 非负。证明是 `sq_nonneg`。它不构造 \(\mathcal V\)，也不推出黎曼猜想。零泛函满足这个条件，已由 `zeroRealFunctional_hasNormSquare` 和 `zeroRealFunctional_isPositive` 记录。零泛函不是 Weil 型。

## 测试函数的五层状态

| 层次 | 等级 | 状态 |
|---|---|---|
| 类型非空 | A | `WeilTestFunction.nonempty`，由零元素构造 |
| Mathlib 典范 LF 拓扑 | A | `WeilTestFunction.instTopologicalSpace`，引用 Mathlib 实例 |
| 存在非零元素 | A | `nonzeroWeilTestFunction` / `exists_nonzero_WeilTestFunction`。支集 ⊆ `[1/4,7/4]` |
| Mellin 绝对收敛 | A | `testMellinConvergent_*` |
| Mellin 整性 | A | `entire_testMellin` / `differentiable_testMellin` |
| 垂直快速衰减 | A | `exists_vertical_decay_bound`（固定实部）；`exists_uniform_vertical_decay_bound`（区间一致） |
| Hilbert 表示接口 | A（接口） | `LinearInnerRepresentation`；Weil 表示存在仍为 D |
| 任意指定紧集上的一般非零构造 | D | 本仓库只给了一个显式例子；未证明对每个紧集 `K⊂(0,∞)` 都存在支集落在 `K` 中的非零测试函数 |
| 完备化与所需连续性 | D | 有拓扑实例 ≠ 已证明完备性或所需连续性 |

类型非空不等于存在非零测试函数。`IsPositive` 在有零元素后不再是空真，但仍不是 Weil 正性。

## 与有限张量网络的边界

实验 1–3 使用素数集合 \(\{2,3,5\}\) 和维数 8 的纯态。它们没有把测试函数、`testMellin`、素数局部因子、\(Q_W\) 和网络态连成一个保正性的映射。有限集合上的熵不能推出全体素数上的和或无穷张量积。实验记录保持在 `Experiments/FiniteNetworks/`。

## Month 03 Week 3：选定版本与分项（`ATNP/Weil/ExplicitFormula.lean`）

唯一采用的版本：E. Bombieri, *Problems of the Millennium: The Riemann Hypothesis*（Clay Mathematics Institute, 2000）。\(g\) 光滑、紧支于 \((0,\infty)\)，\(\hat g(s)=\int_0^\infty g(x)x^{s-1}dx\)：

\[
\sum_\rho \hat g(\rho)
 = \hat g(0)+\hat g(1)
 -\sum_{n\ge1}\Lambda(n)\bigl(g(n)+n^{-1}g(n^{-1})\bigr)
 -(\log 4\pi+\gamma)\,g(1)
 -\int_1^\infty\Bigl(g(x)+x^{-1}g(x^{-1})-\tfrac{2}{x}g(1)\Bigr)\frac{dx}{x-x^{-1}}.
\]

\(\sum_\rho\) 计重数，取 \(\lim_{T\to\infty}\sum_{\lvert\operatorname{Im}\rho\rvert\le T}\)。已对照 Bombieri 公开文本核对（符号、\(\log4\pi+\gamma\) 与积分核一致，见 Week 03 审核）；本次作为本仓库显式公式唯一归一化版本冻结。`scripts/explicit_formula_numeric_check.py` 用三个对数高斯测试函数核对，误差 \(\le5\times10^{-8}\)（数值，不是证明）。

函数方程对称：\(g^\sharp(x)=x^{-1}g(x^{-1})\) 对应 \(\hat g(s)\mapsto\hat g(1-s)\)，即 \(\rho\mapsto1-\rho\)。素数幂项和 Archimedean 被积函数在 \(g\mapsto g^\sharp\) 下不变已在 Lean 中证明。

`ExplicitFormulaStatement g` **未证明**。条件绝对收敛（`zeroContributionAbsConv_of_countingBound`）只说明零点侧有意义，不建立公式。Month 03 Week 4 已无条件证明 `archimedeanIntegrable`、`tendsto_archimedeanTruncation_unconditional` 与 `mellin_mellinDual` / `poleCorrection_mellinDual`；`ExplicitFormulaStatement g` 仍未证明。详见周报 `Research/WeeklyReports/Month03/Week04.md`。
