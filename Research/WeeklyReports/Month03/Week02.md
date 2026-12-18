# Month 03 · Week 02

状态：已启动，并完成第一层（抽象定理）和第二层（Mellin 接入 + 条件 zeta 桥接）的 Lean 交付。待审核。  
实际执行日期：2026-12-18（计划窗口 2027-01-27–02-02，提前启动）。  
依据：[`第三个月开发计划.md`](../../../第三个月开发计划.md) §4 第 2 周；Week01 审核 <https://chatgpt.com/s/t_6b2487b5fd0481919238c94db53283f3> 第五节。  
黎曼猜想没有被证明。Weil 正性没有被证明。**无条件**的无限零点和绝对收敛没有被证明：它依赖一个尚未形式化的计数假设。

## 主题

计数增长 + Mellin 垂直快速衰减，推出带重数零点和绝对收敛。审核要求分两层做：

1. 抽象定理（不涉及 zeta，不依赖 RH）。
2. 把第二月的 Mellin 一致衰减接进来；**两个**配对因子都要受控。

## 第一层：抽象定理 — A

文件 `ATNP/Weil/ZeroSumConvergence.lean`（代码提交 `81562bb`）。

| 对象 | 行 | 含义 |
|---|---|---|
| `WeightedCountingBound Z w C d` | 45 | 任意落在 \(\lvert\operatorname{Im}\rho\rvert\le n\) 内的有限片，总权重 \(\le C(n+1)^d\) |
| `RapidDecayOn Z F K m` | 50 | \(\lVert F\rho\rVert\,(1+\lvert\operatorname{Im}\rho\rvert)^m\le K\) |
| `weightedSummable_of_countingBound_of_decay` | 89 | 取 \(m=d+2\) 时，\(\sum_{\rho\in Z} w(\rho)\lVert F\rho\rVert<\infty\) |
| `ZeroSumWeightedAbsConv.of_countingBound_of_decay` | 149 | 同一结论，用零点和的术语表述 |
| `WeightedCountingBound.of_finite` | 158 | 有限集满足 0 次计数界（健全性检查） |

证明按单位壳层 \(n\le\lvert\operatorname{Im}\rho\rvert<n+1\) 分组。每层权重 \(\le C(n+2)^d\le 2^dC(n+1)^d\)，每项 \(\le K(n+1)^{-(d+2)}\)，所以每层贡献 \(\le 2^dCK/(n+1)^2\)。对任意有限子集的部分和一致有界，再由 `summable_of_sum_le` 得到可和。

计数界写在**有限片**上，所以不需要先证明高度切片有限。整个论证不涉及零点实部，与 RH 无关。

## 第二层：Mellin 接入 — A

| 对象 | 行 | 含义 |
|---|---|---|
| `mellin_bound_rescale` | 180 | 把第二月的 \(C(1+\lvert t/2\pi\rvert^m)^{-1}\) 换成 \((1+\lvert t\rvert)^m\) 权：常数乘 \(2^m(2\pi)^m\) |
| `rapidDecayOn_zeroPairTerm_testMellin` | 209 | 若 \(Z\) 中各点实部都在 \([0,1]\)，配对项 \(G(\rho)\overline{G(1-\overline\rho)}\) 对任意阶 \(m\) 满足 `RapidDecayOn` |

审核提醒的细节在这里处理：\(\rho\) 与 \(1-\overline\rho\) 的虚部相同，实部分别是 \(\operatorname{Re}\rho\) 和 \(1-\operatorname{Re}\rho\)，都落在 \([0,1]\)。因此 `exists_uniform_vertical_decay_bound g 0 1 m` 对两个因子都适用：第一个因子给出 \(m\) 阶衰减，第二个因子由同一常数 \(C\) 一致有界。没有把单个因子的衰减当作整个配对项的收敛。

## 条件 zeta 桥接 — B（条件定理）

| 对象 | 行 | 状态 |
|---|---|---|
| `nontrivialZeroSet` | 245 | \(\{\rho \mid \texttt{NontrivialZero}\ \rho\}\) |
| `NontrivialZeroCountingBound C d` | 254 | **假设**：以 `zeroMultiplicity` 为权的多项式计数界。**未证明** |
| `nontrivialZeroSum_weightedAbsConv_of_countingBound` | 260 | 在该假设下，对任意 Weil 测试函数，带重数配对和绝对收敛 |
| `nontrivialMultiplicityZeroSum` | 269 | 在同一假设下构造的 `MultiplicityZeroSum`（全体非平凡零点，带重数） |

经典 Riemann–von Mangoldt 公式 \(N(T)=\frac{T}{2\pi}\log\frac{T}{2\pi}-\frac{T}{2\pi}+O(\log T)\) 不依赖 RH，可推出取 \(d=2\) 的计数界。这一推导**没有**在本仓库或 Mathlib `v4.37.0` 中形式化。所以条件定理不能当作无条件定理引用。

## 未完成与下一步

| 项目 | 状态 |
|---|---|
| \(N(T)=O(T\log T)\) 或任意多项式计数界的形式化 | 未做（M3-3：B/D） |
| 用截断极限表达无限和（`tendsto` 接口） | 未做；Week 03/04 视需要补 |
| 共轭 / 函数方程配对下和的重排 | 绝对收敛已保证可重排；具体对称恒等式未写 |

## 构建与公理（同一工作区）

- `lake build`：成功，7529 个作业。`lake env lean ATNP.lean`：成功。
- `#print axioms`：`weightedSummable_of_countingBound_of_decay`、`ZeroSumWeightedAbsConv.of_countingBound_of_decay`、`WeightedCountingBound.of_finite`、`rapidDecayOn_zeroPairTerm_testMellin`、`nontrivialZeroSum_weightedAbsConv_of_countingBound` 只依赖 `propext`、`Classical.choice`、`Quot.sound`。无 `sorry`，无新增 axiom。计数假设以定理**参数**形式出现，不是 axiom。

日志：`Audit/logs/month03_week02_build_axioms.md`。
