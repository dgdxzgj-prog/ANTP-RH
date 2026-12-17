# Month 02 · Week 02

状态：**验收冻结 · A 通过**（对照审核 <https://chatgpt.com/s/t_6b2391c6f218819196f9c8d86a981b47>）。  
实际执行日期：2026-12-17（相对计划窗口 2026-12-28–2027-01-03 为提前启动）。  
第一月验收仍冻结为 **B**。黎曼猜想没有被证明。Weil 正性没有被证明。

验收边界：本等级仅代表第 2 周已设定的 P0、P1，**不代表**第二个月整体等级。  
证据分层：仓库报告与源码审查支持通过；审核方未在本地独立运行 `lake build`，7515 jobs 为报告记录的构建结果。

## Mathlib 检索

| 名称 | 结果 | 用途 |
|---|---|---|
| `mellin` / `MellinConvergent` | 找到 | `Analysis/MellinTransform.lean`；积分核 \(t^{s-1}\) |
| `continuousAt_ofReal_cpow_const` | 找到 | 在 \(t\neq 0\) 处复数幂连续 |
| `Continuous.integrable_of_hasCompactSupport` | 找到 | 连续紧支 ⇒ 可积 |
| `HasCompactSupport.mul_left` | 找到 | 乘子保持紧支 |
| `Integrable.integrableOn` | 找到 | 全空间可积 ⇒ 子集上可积 |
| `integral_add` / `mellin_const_smul` | 找到 | 线性 |

## 证明方案

1. 任意 `WeilTestFunction` 的拓扑支集是 `(0,∞)` 的紧子集，故存在 \(\varepsilon>0\) 使支集上 \(x\ge\varepsilon\)。
2. 因而 \(g\) 在 \((-\infty,\varepsilon/2]\) 上为零；Mellin 被积函数 `mellinIntegrand g s` 在零点附近与常数 0 一致，在远离零处由 `ofReal_cpow` 连续，故全实轴连续。
3. 被积函数紧支且连续 ⇒ `Integrable` ⇒ 在 `Ioi 0` 上 `IntegrableOn`，即 `MellinConvergent`。
4. P0 验收定理是对 `nonzeroWeilTestFunction` 的特例；一般 `WeilTestFunction` 用同一论证一并证明。
5. 线性：固定 `s`，用 `integral_add` 与 `mellin_const_smul`。

测度约定与 Mathlib `mellin` 一致：Lebesgue `volume` 限制在 `Ioi 0`。复数幂为 `(t : ℂ) ^ (s - 1)`。

## 已证明定理

| 定理 | 结论 | 等级 |
|---|---|---|
| `mellinIntegrand` | 被积函数定义为 \(t^{s-1}\cdot g(t)\) | A（定义） |
| `continuous_mellinIntegrand_of_vanishes_below` | 在零点下方消失时被积函数连续 | A |
| `hasCompactSupport_mellinIntegrand` | 被积函数紧支 | A |
| `WeilTestFunction.exists_pos_le_of_mem_tsupport` | 支集有正下界 | A |
| `WeilTestFunction.testMellinConvergent` | 任意 Weil 测试函数、任意 `s` 绝对收敛 | A |
| `testMellinConvergent_nonzeroWeilTestFunction` | P0：显式非零函数对任意 `s` 绝对收敛 | A |
| `testMellin_add` | 加法线性 | A |
| `testMellin_smul` | 数乘线性 | A |
| `testMellin_linear` | P1：仿射组合线性 | A |

`#print axioms` 均为 `propext`、`Classical.choice`、`Quot.sound`。无 `sorry`。无新增 axiom。

## 未做 / 边界（交第 3 周）

| 陈述 | 状态 |
|---|---|
| `s ↦ testMellin g s` 全纯 / 整性 | 留给第 3 周 P0 |
| 垂直方向快速衰减 | 留给第 3 周 P0 |
| Mellin 反演、像空间 | 未证明 |
| Weil 二次型 / 正性 | 未证明，仍为 D |
| RH | 未证明 |

## 构建

`lake build`：`Build completed successfully (7515 jobs)`（报告记录）。

## 等级（冻结）

- P0（`testMellinConvergent_nonzeroWeilTestFunction`）：**A**
- P1（线性）：**A**
- 一般 `WeilTestFunction.testMellinConvergent`：一并达到 A
- 公理审计（报告所列）：**A\***（未独立复现完整项目依赖闭包）

不据此声称第二个月整体为 A，也不声称 Weil 正性或 RH。
