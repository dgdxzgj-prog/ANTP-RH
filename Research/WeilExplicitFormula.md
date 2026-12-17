# Weil 显式公式

这是单独的研究笔记。公式不放进 `CompletedZeta.lean`，也不写成 Lean 等式。Mathlib `v4.37.0` 没有 Weil 显式公式定理。具体等式取决于测试函数的规范化和 Mellin 变换的约定。

第 4 周固定的工作约定：

| 项目 | 约定 |
|---|---|
| 函数空间 | `ATNP.WeilTestFunction`，即 Mathlib `TestFunction` 在 `(0, ∞)` 上、取值 \(\mathbb C\)、阶为 `(⊤ : ℕ∞)` |
| 变换 | `testMellin` = Mathlib `mellin`，积分核为 \(t^{s-1}\) |
| 实值泛函 | `RealFunctional`，旧名 `TestQuadraticForm`。类型是 `WeilTestFunction → ℝ`，本身不包含二次性 |
| 半双线性数据 | `HermitianSesquilinearForm`。已构造零形式。Weil 公式没有装进这个结构 |
| 正性 | `IsPositive Q := ∀ g, 0 ≤ Q g`。零泛函已证明。Weil 型未证明。测试函数非空也未证明，因此不能把空真读成正性 |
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
| Mellin 约定 | 积分核已核对；解析性质仍缺 | 与 `mellin` 的积分核 \(t^{s-1}\) 一致。收敛、对 \(s\) 的连续性或全纯性、反演、像空间都没有证明。符号和 \(2\pi\) 归一化若与某本参考书不同，尚未逐条对照 |
| 零点项的形状 | 仍缺条件 | 简化式写出了配对 \(G(\rho)\overline{G(1-\overline\rho)}\)。`riemannZetaZeros` 只是闭的离散集合，没有重数、没有求和次序、没有可和性 |
| 素数幂项 | 仍缺条件 | 显式公式中的 \(\sum_{p,k}(\log p)\,p^{-k/2}(g(p^k)+g(p^{-k}))\) 一类项被简化式丢掉。系数的符号、\(p^{-k/2}\) 的位置和 \(g\) 与 \(G\) 哪一个进入求和，都还没有选定 |
| Archimedean 项 | 仍缺条件 | 有 `Gammaℝ`，没有 \(\Gamma'/\Gamma\) 或相应的积分项 |
| \(s=0\) 与 \(s=1\) 的贡献 | 仍缺条件 | 完整公式通常还有极点或边界项。简化式没有这一项 |
| 零点求和的收敛 | 仍缺条件 | 紧支光滑使支集内的素数幂有限，这只在系数写定之后才让素数项成为有限和。零点求和的衰减没有证明 |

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
| Mellin 绝对收敛 | A | `testMellinConvergent_nonzeroWeilTestFunction`；一般 `WeilTestFunction.testMellinConvergent`。全纯性未证 |
| 任意指定紧集上的一般非零构造 | D | 本仓库只给了一个显式例子；未证明对每个紧集 `K⊂(0,∞)` 都存在支集落在 `K` 中的非零测试函数 |
| 完备化与所需连续性 | D | 有拓扑实例 ≠ 已证明完备性或所需连续性 |

类型非空不等于存在非零测试函数。`IsPositive` 在有零元素后不再是空真，但仍不是 Weil 正性。

## 与有限张量网络的边界

实验 1–3 使用素数集合 \(\{2,3,5\}\) 和维数 8 的纯态。它们没有把测试函数、`testMellin`、素数局部因子、\(Q_W\) 和网络态连成一个保正性的映射。有限集合上的熵不能推出全体素数上的和或无穷张量积。实验记录保持在 `Experiments/FiniteNetworks/`。
