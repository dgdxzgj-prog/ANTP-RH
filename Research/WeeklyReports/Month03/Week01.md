# Month 03 · Week 01

状态：初审 <https://chatgpt.com/s/t_6b2487b5fd0481919238c94db53283f3> 评 **B**；复审 <https://chatgpt.com/s/t_6b248db21b5c8191ad92e442ca3996c1> 确认根导入 P0 已关闭，调整为 **B+（有条件通过）**。剩余意见只有行号，见下方说明。  
实际执行日期：2026-12-17（计划窗口 2027-01-20–01-26，提前启动）；审核修订 2026-12-18。  
计划依据：[`第三个月开发计划.md`](../../../第三个月开发计划.md)、[`Research/MonthlyPlans/Month03.md`](../../MonthlyPlans/Month03.md)。  
第二月验收仍冻结为 **B+**。黎曼猜想没有被证明。Weil 正性没有被证明。本周未证明无限零点和绝对收敛；\(N(T)=O(T\log T)\) 尚未形式化。

## 审核修订记录

| 审核项 | 处理 | 证据 |
|---|---|---|
| P0 根模块未导入 `ZeroSum` | 核对后确认：修订前提交 `8ba4ac8` 的 `ATNP.lean` 第 13 行已是 `import ATNP.Weil.ZeroSum`（`git show 8ba4ac8:ATNP.lean`）。审核读到的是旧快照，与第二月冻结时的情况相同。本次仍补做独立根模块编译 | `lake env lean ATNP.lean` 成功；`import ATNP` 后 `#check ATNP.zeroMultiplicity` 成功 |
| P1 有限加权绝对收敛 | 新增 `ZeroSumWeightedAbsConv`、`.of_finite`、`ZeroSumFinite.absConv_weighted`、`sum_eq_tsum` | 见下表 |
| P1 `toZeroSumCandidate` 丢弃重数 | 保留并注明丢弃；另建保留权重的 `MultiplicityZeroSum` 与 `ZeroSumFinite.toMultiplicityZeroSum` | 见下表 |
| P2 行号 | 行号按本节所列代码提交重排；审核列的 158/179/218 与 `8ba4ac8` 不符（当时是 172/197/241），同样来自旧快照 | 本表行号对应代码提交 `81562bb` |

| 提交 | 内容 |
|---|---|
| `8ba4ac8` | 修订前：Week 01 初版（已含根导入） |
| `81562bb` | 修订后的 Lean 源码（Week 01 P1 + Week 02 模块） |
| 其后的文档提交 | 本周报与台账；不改 Lean |

复核命令（任何 tip 上均可执行）：

```bash
git grep -n "import ATNP.Weil.ZeroSum" -- ATNP.lean
git grep -n "ZeroSumWeightedAbsConv.of_finite\|absConv_weighted\|structure MultiplicityZeroSum" -- ATNP/Weil/ZeroSum.lean
lake build && lake env lean ATNP.lean
```

### 复审行号说明

复审称 `zeroCountingFunction` 在第 158 行、`ZeroSumFinite` 在第 179 行。`ATNP/Weil/ZeroSum.lean` 只有两个版本（`8ba4ac8`、`81562bb`），两者中这两个声明都在第 172 行和第 197 行（`git show <sha>:ATNP/Weil/ZeroSum.lean | grep -n "^structure ZeroSumFinite"`）。本周报行号与仓库一致，所以不改数字。后续以**声明名 + commit SHA** 为主要定位方式，行号只作辅助；`scripts/verify_month03.sh` 会打印实际行号。

## 主题

零点结构、代数重数与有限高度截断。红线：**不得**把集合求和写成带重数求和；**不得**把有限截断写成无限收敛。

## Mathlib 审计（`riemannZetaZeros`）— A

| 事实 | Mathlib `v4.37.0` |
|---|---|
| `riemannZetaZeros = riemannZeta ⁻¹' {0}` | 仅零点**集合** |
| 闭 / 离散 / 紧集交有限 | 已证 |
| 代数重数 | **无** |
| \(N(T)\) / 渐近 | **无** |

仅按虚部截断**全体**零点集合不必有限：平凡零点 `-2(n+1)` 都在实轴上（`infinite_trivialZeros_in_height_zero_slice`）。

## 源码定位（`ATNP/Weil/ZeroSum.lean` @ `81562bb`）

| 对象 | 行 | 验收 |
|---|---|---|
| `zeroMultiplicity` / `one_le_zeroMultiplicity_of_nontrivialZero` | 53 / 85 | A |
| `nontrivialZerosImBounded` / `_finite` | 108 / 137 | A |
| `infinite_trivialZeros_in_height_zero_slice` | 147 | A |
| `zeroCountingFunction` / `_Unweighted` / 比较 | 172 / 176 / 179 | A（定义层面） |
| `ZeroSumFinite` / `.sum` / `.absConv_unweighted` | 197 / 207 / 212 | A |
| `ZeroSumWeightedAbsConv` / `.of_finite` | 220 / 225 | A（**修订新增**） |
| `ZeroSumFinite.absConv_weighted` / `.sum_eq_tsum` | 238 / 243 | A（**修订新增**） |
| `zeroSumFinite_nontrivialImBounded` / 非正高度为零 | 252 / 267 | A |
| `MultiplicityZeroSum` / `.sum` / `.summable` | 281 / 289 / 293 | A（**修订新增**，保留权重） |
| `ZeroSumFinite.toMultiplicityZeroSum` / `_sum` | 300 / 308 | A（**修订新增**，值不变） |
| `ZeroSumFinite.toZeroSumCandidate` | 315 | A（桥接；**丢弃**重数，不作最终 Weil 接口） |

## 计数约定

\[
N(T)=\sum_{\substack{\rho\\ 0<\operatorname{Im}\rho\le T}} m_\rho,\qquad m_\rho=\texttt{zeroMultiplicity}\,\rho .
\]

`zeroCountingFunction` 只是**定义**。没有证明 \(N(T)=O(T\log T)\)，也没有证明全部零点都是单零点。

## 分层边界

| 层次 | 对象 | 状态 |
|---|---|---|
| 零点集合 | `riemannZetaZeros` / `NontrivialZero` | Mathlib + 既有 |
| 代数重数 | `zeroMultiplicity` | A |
| 有限截断与有限加权和 | `nontrivialZerosImBounded`、`ZeroSumFinite` | A |
| 有限加权绝对可和 | `ZeroSumWeightedAbsConv.of_finite` | A（仅有限集） |
| 无限带重数零点和 | `MultiplicityZeroSum`（字段 `weightedAbsConv` 为前提） | 接口 A；无条件实例未建立 |
| \(N(T)\) 渐近 | — | **未形式化** |

## 评分（审核表 + 修订状态）

| 项目 | 审核评级 | 修订后 |
|---|---|---|
| Mathlib 审计 / 重数 / 有限截断 / 平凡零点反例 / 计数定义 / 有限加权和 | A | A |
| 有限加权绝对收敛接口 | B | 已补（待复审） |
| 根模块导入 | D | 源码早已导入；本次补独立编译证据（待复审） |
| 无限零点和绝对收敛 | D（本周不要求） | 交第 2 周（条件形式） |

**周综合：B+（复审，有条件通过）**。不自行升级为 A。

## 构建与公理（同一工作区，代码提交 `81562bb`）

- `lake build`：成功，7529 个作业。
- `lake env lean ATNP.lean`：成功。
- `#print axioms`（`one_le_zeroMultiplicity_of_nontrivialZero`、`nontrivialZerosImBounded_finite`、`ZeroSumWeightedAbsConv.of_finite`、`ZeroSumFinite.absConv_weighted`、`ZeroSumFinite.sum_eq_tsum`、`MultiplicityZeroSum.summable`、`ZeroSumFinite.toMultiplicityZeroSum_sum` 等）：只有 `propext`、`Classical.choice`、`Quot.sound`。无 `sorry`，无新增 axiom。

日志：`Audit/logs/month03_week01_build_axioms.md`。
