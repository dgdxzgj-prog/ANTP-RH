# Month 03 · Week 01

状态：第 1 周按计划启动并完成 Lean 交付（提前于计划窗口 2027-01-20–01-26）。  
实际执行日期：2026-12-17。  
计划依据：[`第三个月开发计划.md`](../../../第三个月开发计划.md)、[`Research/MonthlyPlans/Month03.md`](../../MonthlyPlans/Month03.md)；简报 <https://chatgpt.com/s/t_6b23b1c448708191b530f175ed8ab906>。  
第二月验收仍冻结为 **B+**。黎曼猜想没有被证明。Weil 正性没有被证明。无限零点和绝对收敛没有被证明。

## 主题

零点结构、代数重数与有限高度截断。验收红线：**不得**把集合求和写成带重数求和；**不得**把有限截断存在写成无限和收敛。

## Mathlib 审计（`riemannZetaZeros`）

来源：`Mathlib/NumberTheory/LSeries/ZetaZeros.lean`（`v4.37.0`）。

| 事实 | 状态 |
|---|---|
| `riemannZetaZeros = riemannZeta ⁻¹' {0}` | 仅零点**集合** |
| 闭 / 离散 / 紧集交有限 | 已证 |
| 代数重数 | **无** |
| 计数函数 \(N(T)\) / 渐近 | **无** |

额外阻塞（本周 Lean 记录）：仅按虚部截断**全体** `riemannZetaZeros` **不必有限**——平凡零点 `-2(n+1)` 均在实轴上（`infinite_trivialZeros_in_height_zero_slice`）。有限性需要临界带（非平凡）约束。

## 源码定位

全部下列对象在 **`ATNP/Weil/ZeroSum.lean`**，并由 `ATNP.lean` → `import ATNP.Weil.ZeroSum` 导入。

| 对象 | 约行号 | 验收 |
|---|---|---|
| `zeroMultiplicity` / `one_le_zeroMultiplicity_of_nontrivialZero` | 53–91 | A |
| `nontrivialZerosImBounded` / `_finite` | 108–143 | A |
| `infinite_trivialZeros_in_height_zero_slice` | 147–164 | A（阻塞记录） |
| `zeroCountingFunction` / `_Unweighted` / 比较不等式 | 172–184 | A（定义 + 集合计数 ≤ 带重数） |
| `ZeroSumFinite` / `.sum` / `.absConv_unweighted` | 197–214 | A（接口） |
| `zeroSumFinite_nontrivialImBounded` / 非正高度和为零 | 218–237 | A |
| `ZeroSumFinite.toZeroSumCandidate` | 241–245 | A（桥接；丢弃重数） |

## 计数约定

\[
N(T)=\sum_{\substack{\rho\\ 0<\operatorname{Im}\rho\le T}} m_\rho
\]

其中 \(m_\rho=\) `zeroMultiplicity ρ`（`analyticOrderNatAt riemannZeta`）。负虚部配对本周未计入；需要时由函数方程对称补回。`zeroCountingFunction` 是**定义**，不是 \(O(T\log T)\) 渐近定理。

## 分层边界

| 层次 | 含义 | 本周状态 |
|---|---|---|
| 零点集合 | `riemannZetaZeros` / `NontrivialZero` | Mathlib + 既有定义 |
| 代数重数 | `zeroMultiplicity` | 接口 A；非平凡零点 \(m_\rho\ge 1\) |
| 有限高度截断 | `nontrivialZerosImBounded T` | 有限性 A |
| 有限加权和 | `ZeroSumFinite` | 接口 A |
| 无限绝对收敛 | `ZeroSumAbsConv` 对无限集 | **未证**（第 2 周） |
| \(N(T)\) 渐近 | 经典 \(O(T\log T)\) | **未形式化**（可标假设） |

`ZeroSumCandidate`（Month 02）仍是**无重数**集合和 + 显式 `absConv`。`toZeroSumCandidate` 明确丢弃权重。

## 构建与公理

`lake build`：成功（7527 个作业）。  
`#print axioms`（本周关键定理）：`propext`、`Classical.choice`、`Quot.sound`。无 `sorry`。无新增 axiom。

证据绑定当前工作树；提交后以同一 tip 的 `git grep` / 源码行号为准（Month-02 冻结教训）。

## 下周预告

Week 02：抽象绝对收敛（计数增长 + 垂直快速衰减，不依赖 RH）；条件桥接 \(N(T)\)；禁止把条件定理包装成无条件定理。
