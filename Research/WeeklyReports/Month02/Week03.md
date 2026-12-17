# Month 02 · Week 03

状态：第 3 周按审计 <https://chatgpt.com/s/t_6b239fcab96c8191b39734b50337e043> 修订后验收为 **B+（有条件通过）**。  
实际执行日期：2026-12-17（相对计划窗口 2027-01-04–01-10 为提前启动）。  
主题修订依据：审核 <https://chatgpt.com/s/t_6b2391c6f218819196f9c8d86a981b47>；本轮定位/一致衰减依据上列审计。  
第一月验收仍冻结为 **B**。Week02 验收冻结为 **A**。黎曼猜想没有被证明。Weil 正性没有被证明。

## 源码定位证据（审计 P0）

全部下列定理均在 **`ATNP/Weil/MellinTransform.lean`**，并由 `ATNP.lean` → `import ATNP.Weil.MellinTransform` 导入。  
候选接口在 **`ATNP/Weil/QuadraticForm.lean`**（经 `ATNP.Weil.Positivity` 间接依赖 Mellin）。

| 定理 | 文件 | 约行号 | 验收 |
|---|---|---|---|
| `WeilTestFunction.differentiable_testMellin` | `ATNP/Weil/MellinTransform.lean` | 205 | A |
| `WeilTestFunction.hasDerivAt_testMellin` | 同上 | 217 | A |
| `entire_testMellin` | 同上 | 227 | A |
| `mellinLogPullback` / `_contDiff` / `_hasCompactSupport` | 同上 | 237–245 | A |
| `testMellin_eq_logIntegral` | 同上 | 269 | A |
| `testMellin_vertical_eq_fourier` | 同上 | 364 | A |
| `exists_vertical_decay_bound`（固定 σ） | 同上 | 372 | A |
| `exists_uniform_vertical_decay_bound`（`Icc σ_lo σ_hi`） | 同上 | 591 | A |
| `ZeroSumCandidate` / `ZeroSumAbsConv.of_finite` | `ATNP/Weil/QuadraticForm.lean` | ~100+ | A（接口） |

模块头注释现含 Week02–03 定理对照表；不再出现「整性尚未证明」的过期表述。

## Mathlib 检索

| 名称 | 结果 | 用途 |
|---|---|---|
| `mellin_differentiableAt_of_isBigO_rpow` | 找到 | 紧支 ⇒ 任意 Big-O 指数 ⇒ 全域复可微 |
| `mellin_hasDerivAt_of_isBigO_rpow` | 找到 | \(G'(s)=\mathrm{mellin}(\log\cdot g)(s)\) |
| `mellin_eq_fourier` | 找到 | 接到 Fourier，用于垂直衰减 |
| `Real.one_add_pow_mul_norm_fourier_le` | 找到 | \(\|\mathcal F f\|(1+\|u\|^n)\le\cdots\) |
| `integral_image_eq_integral_abs_deriv_smul` | 找到 | \(t=e^u\) 换元 |
| `iteratedDeriv_mul` / `iteratedDeriv_exp_const_mul` | 找到 | 一致衰减的 Leibniz 控制 |
| `riemannZetaZeros` | 找到 | 仅集合；无重数、无 \(N(T)\) |

## P0-1：整函数 — A

| 定理 | 结论 |
|---|---|
| `differentiable_testMellin` / `entire_testMellin` | \(s\mapsto\mathrm{testMellin}\,g\,s\) 在全平面复可微 |
| `hasDerivAt_testMellin` | 导数为 \(\mathrm{mellin}(\log\cdot g)\) |
| `mellinLogPullback` | \(h(u)=g(e^u)\)，`ContDiff` + 紧支 |
| `testMellin_eq_logIntegral` | \(G(s)=\int e^{su}\,h(u)\,du\) |

## P0-2：垂直快速衰减 — 固定 σ：A；区间一致：A（本轮补齐）

| 定理 | 结论 | 等级 |
|---|---|---|
| `mellinFourierKernel` | Mathlib Fourier 核 | A（定义） |
| `testMellin_vertical_eq_fourier` | \(G(\sigma+it)=\mathcal F\phi_\sigma(t/(2\pi))\) | A |
| `exists_vertical_decay_bound` | 固定 \(\sigma\)、任意 \(n\) | A |
| `exists_uniform_vertical_decay_bound` | \(\sigma\in[\sigma_{\mathrm{lo}},\sigma_{\mathrm{hi}}]\) 共用常数 \(C\) | A |

配对项 \(G(\rho)\overline{G(1-\overline\rho)}\) 的两因子实部一般不同；一致估计是把固定实部衰减用于零点和论证的必要一步。仍不蕴含无限零点和的绝对收敛（缺带重数的 \(N(T)\)）。

## P0-3：零点和收敛审计 — B（审计完成；证明未完成）

见 `Research/WeilExplicitFormula.md`「零点和收敛审计」专节。要点：

1. 配对项形状 \(G(\rho)\overline{G(1-\overline\rho)}\)。
2. Mathlib 零点集无重数；计数 \(N(T)=O(T\log T)\) **未**形式化；集合基数不能代替带重数计数。
3. 垂直快速衰减（含一致版）+ 经典计数 ⇒ 绝对收敛的**分析路线**已写明；**不**写成无条件 Lean 定理。
4. 不依赖 RH；不得把条件收敛写成绝对收敛。

Lean：`ZeroSumAbsConv` / `ZeroSumCandidate` 把绝对收敛写成显式字段；`ZeroSumAbsConv.of_finite` 覆盖有限零点集。

## P1：候选分层 — A（接口）

| 对象 | 含义 | 状态 |
|---|---|---|
| `ZeroSumCandidate` | 测试函数 + \(G\) + 零点集 + `absConv` | 接口 A；非经典 Weil 型 |
| `ExplicitFormulaCandidate` | 标记素数项 / Archimedean / 极点项仍缺 | 占位 |
| 正式 Weil 二次型名 | 本周不命名已建立对象 | — |

## 构建与公理

`lake build`：成功（见本轮月末记录）。`#print axioms` 对关键定理均为 `propext`、`Classical.choice`、`Quot.sound`。无 `sorry`。无新增 axiom。

## 等级与边界（审计对齐）

| 项目 | 等级 |
|---|---|
| Mellin 整性 / 导数公式 | A（源码已定位） |
| 固定实部快速衰减 | A |
| 实部区间一致衰减 | A（本轮补齐；原审计为 D） |
| 零点计数形式化 | D |
| 无限零点和绝对收敛 | D |
| 候选接口分层 | A |
| 显式公式完整形式化 | D |
| **第三周总评** | **B+** |

不据此声称第二个月整体为 A，也不声称 Weil 正性或 RH。
