# Month 03 · Weil / 零点定义审计

工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。  
本文件只登记已在源码核对的对象。不声称 RH、Weil 正性或无限零点和收敛。

## Week 01 · 零点与重数

来源：`ATNP/Weil/ZeroSum.lean`；Mathlib `LSeries/ZetaZeros.lean`、`Analysis/Analytic/Order.lean`。

| 名称 | 含义 | 状态 |
|---|---|---|
| `riemannZetaZeros` | \(\zeta^{-1}\{0\}\)，**集合** | Mathlib；无重数 |
| `NontrivialZero` | 开临界带中的零点 | 既有 `ATNP.Basic.Definitions` |
| `zeroMultiplicity ρ` | `analyticOrderNatAt riemannZeta ρ` | 本周；非平凡零点上 \(\ge 1\) |
| `nontrivialZerosImBounded T` | \(0<\operatorname{Im}\rho\le T\) 的非平凡零点 | 本周；已证有限 |
| `zeroCountingFunction T` | \(\sum m_\rho\) 同上截断 | **定义**；无渐近 |
| `zeroCountingFunctionUnweighted T` | 同一截断的集合基数 | 本周；\(\le\) 带重数计数 |
| `ZeroSumFinite` | 有限零点集上的加权配对和 | 接口；≠ 无限收敛 |
| `ZeroSumCandidate` | 无重数集合和 + `absConv` | Month 02；本周经 `toZeroSumCandidate` 桥接时丢弃权重 |

### 计数约定

\[
N(T)=\sum_{\substack{\rho\\ 0<\operatorname{Im}\rho\le T}} m_\rho.
\]

负虚部未计入。仅按 \(|\operatorname{Im}|\) 截断全体 `riemannZetaZeros` 因平凡零点而**无限**（`infinite_trivialZeros_in_height_zero_slice`）。

### 明确非声明

- 集合和 ≠ 带重数和。
- 有限截断存在 ≠ 无限绝对收敛。
- `zeroCountingFunction` ≠ 已证 \(N(T)=O(T\log T)\)。
