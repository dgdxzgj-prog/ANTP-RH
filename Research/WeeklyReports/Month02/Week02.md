# Month 02 · Week 02

状态：第 2 周 P0（具体非零测试函数的 Mellin 绝对收敛）与 P1（线性）已完成。  
实际执行日期：2026-12-17（相对计划窗口 2026-12-28–2027-01-03 为提前启动）。  
第一月验收仍冻结为 **B**。黎曼猜想没有被证明。Weil 正性没有被证明。Mellin 变换对 `s` 的全纯性未证明。

审核依据：本仓库 Lean 源码、`lake build` 与 `#print axioms` 记录。本报告不声称外部审核方已独立复现。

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

## 未做 / 边界

| 陈述 | 状态 |
|---|---|
| `s ↦ testMellin g s` 全纯 / 整性 | 未证明（拓展，非硬性目标） |
| Mellin 反演、像空间 | 未证明 |
| Weil 二次型 / 正性 | 未证明，仍为 D |
| RH | 未证明 |
| “任意测试函数的一切 Mellin 性质” | 本周只证明绝对收敛与线性 |

## 构建

`lake build`：`Build completed successfully (7515 jobs)`。

## 等级

- P0（`testMellinConvergent_nonzeroWeilTestFunction`）：**A**
- P1（线性）：**A**
- 一般 `WeilTestFunction.testMellinConvergent`：一并达到 A；不据此声称第二个月整体为 A，也不声称 Weil 正性或 RH。
