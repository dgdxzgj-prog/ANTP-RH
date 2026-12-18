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

### Week 01 审核修订新增

| 名称 | 含义 | 状态 |
|---|---|---|
| `ZeroSumWeightedAbsConv G Z w` | \(\sum_{\rho\in Z} w(\rho)\lVert G(\rho)\overline{G(1-\overline\rho)}\rVert<\infty\) | 命题；有限集已证 |
| `MultiplicityZeroSum` | 零点集 + 权重 + `G` + 加权绝对收敛字段；`sum` 为 `tsum` | 保留重数的无限和接口 |

## Week 02 · 收敛

来源：`ATNP/Weil/ZeroSumConvergence.lean`。

| 名称 | 含义 | 状态 |
|---|---|---|
| `WeightedCountingBound Z w C d` | 落在 \(\lvert\operatorname{Im}\rvert\le n\) 内的任意有限片，总权重 \(\le C(n+1)^d\) | 抽象假设 |
| `RapidDecayOn Z F K m` | \(\lVert F\rho\rVert(1+\lvert\operatorname{Im}\rho\rvert)^m\le K\) | 抽象假设 |
| `nontrivialZeroSet` | \(\{\rho\mid\texttt{NontrivialZero}\ \rho\}\) | 定义 |
| `NontrivialZeroCountingBound C d` | `WeightedCountingBound nontrivialZeroSet zeroMultiplicity C d` | **未证假设**；经典 RvM 蕴含 \(d=2\)，未形式化 |

计数按 \(\lvert\operatorname{Im}\rho\rvert\le n\) 取（正负虚部都计入），与 Week 01 只计正虚部的 `zeroCountingFunction` 不同。两者的关系已在 Week 03 写成定理：`nontrivialZeroCountingBound_of_positive`（常数 \(2C+C_0\)，同次数）与 `positiveZeroCountingBound_of_nontrivial`。

### 明确非声明

- 集合和 ≠ 带重数和。
- 有限截断存在 ≠ 无限绝对收敛。
- `zeroCountingFunction` ≠ 已证 \(N(T)=O(T\log T)\)。

## Week 03 · 对称、计数桥接与显式公式分项

来源：`ATNP/Weil/ZeroSymmetry.lean`、`ATNP/Weil/ExplicitFormula.lean`。

| 名称 | 含义 | 状态 |
|---|---|---|
| `nontrivialZerosAbsImBounded T` | \(\{\rho \text{ 非平凡}:\lvert\operatorname{Im}\rho\rvert\le T\}\) | 定义；有限已证 |
| `realAxisZeroWeight` | 实轴上非平凡零点的总重数 \(C_0\ge0\) | 定义（经典为 0，未形式化，不需要） |
| `PositiveZeroCountingBound C d` | \(N(n)\le C(n+1)^d\)，\(N\) 为 Week 01 正虚部计数 | 假设形状；与 `NontrivialZeroCountingBound` 在常数意义下等价（已证） |
| `RiemannVonMangoldtStatement` | \(\lvert N(T)-(\tfrac{T}{2\pi}\log\tfrac{T}{2\pi}-\tfrac{T}{2\pi})\rvert\le C\log T\)，\(T\ge2\) | **未证 `Prop`**；已证它推出 2 次计数界 |
| `mellinDual f x` | \(x^{-1}f(x^{-1})\) | 定义；FE 对称在素数幂项与 Archimedean 被积函数上已证 |
| `primePowerTerm f n` / `PrimePowerContribution g` | \(\Lambda(n)(f(n)+n^{-1}f(n^{-1}))\) / 其和 | 有限支撑、可和（无条件） |
| `PoleCorrection g` | \(\hat g(0)+\hat g(1)\) | 定义 |
| `archimedeanIntegrand` / `ArchimedeanContribution g` | \(-(\log4\pi+\gamma)g(1)-\int_1^\infty\cdots\frac{dx}{x-x^{-1}}\) | 定义；`ArchimedeanIntegrable g` **未证** |
| `zeroTerm` / `ZeroContribution g` / `zeroContributionTruncation g T` | \(m_\rho\hat g(\rho)\) / 无序和 / \(\lvert\operatorname{Im}\rho\rvert\le T\) 截断 | 计数界下绝对收敛与截断收敛已证 |
| `ExplicitFormulaStatement g` | Archimedean 可积 ∧ 零点截断 → 右边 | **未证 `Prop`**，不是 axiom |

规范化：Bombieri (2000)，\(\hat g(s)=\int_0^\infty g(x)x^{s-1}dx\) = `testMellin`。数值核对见 `scripts/explicit_formula_numeric_check.py`。
