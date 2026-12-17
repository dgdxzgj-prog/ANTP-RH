# 第 1 周证明审计

审计对象是 Day 5 的定义和两条已编译定理。审计不假设这些陈述已经表达了黎曼猜想的每一种等价形式。

分类沿用开发计划：A 数学正确且 Lean 通过；B 思路合理但未证明；C Lean 通过但定义有问题；D 有缺口；E 有反例。

## `RHStatement`

陈述：若 `riemannZeta s = 0` 且 `0 < s.re < 1`，则 `s.re = 1/2`。

| 检查 | 结果 |
|---|---|
| 假设是否完整 | 命题本身把 zeta 零点和开临界带写进前提。它没有把临界线写进前提 |
| 循环论证 | 没有证明，因此没有循环 |
| 是否把结论当前提 | 没有 |
| 是否偷换对象 | zeta 是 Mathlib 的 `riemannZeta`，不是另造的函数。它比 Mathlib 的 `RiemannHypothesis` 更窄：后者还约束临界带外、除去平凡零点之后的零点 |
| 无限维推广 | 不涉及 |

结论：定义与临界带表述一致，标为已核对的定义，不标成定理。黎曼猜想本身是 **B**。它不是 **C**，因为文件和 `Research/Definitions.md` 写明了它与 Mathlib 表述的差别。

## `one_half_on_criticalLine`

`CriticalLine ((1 : ℂ) / 2)`。只展开临界线定义。

| 检查 | 结果 |
|---|---|
| 假设 | 无额外假设 |
| 循环、偷换、无限维 | 均不涉及 |

结论：**A**。它不提供任何零点信息。

## `mathlib_RH_implies_RHStatement`

假设是 Mathlib 的 `RiemannHypothesis`。结论是 `RHStatement`。

| 检查 | 结果 |
|---|---|
| 假设是否完整 | 证明里单独确认了 `s ≠ 1`，以及开上半带中的点不是 `-2(n+1)`。平凡零点的实部计算使用了复数乘法和实部引理 |
| 循环论证 | 没有用 `RHStatement` 来证明 `RHStatement` |
| 是否把结论当前提 | Mathlib 表述强于临界带表述。用强表述推出弱表述，前提不是待证结论 |
| 是否偷换对象 | 两边都用 `riemannZeta`。平凡零点的排除条件与 Mathlib 定义中的 `-2 * (n + 1)` 相同 |
| 无限维推广 | 不涉及算子或函数空间 |

结论：**A**。这条定理证明的是两个命题之间的蕴含。它不证明 `RiemannHypothesis`，也不证明 `RHStatement`。

反向蕴含 `RHStatement → RiemannHypothesis` 没有证明，记在 `Research/OpenProblems.md` 的 P1，不标成 **D** 的失败证明，因为本周没有声称证明它。

## 练习文件

`ATNP/Basic/LeanBasics.lean` 的定理是语言练习。它们通过了 `lake build`，不进入黎曼猜想依赖图。
