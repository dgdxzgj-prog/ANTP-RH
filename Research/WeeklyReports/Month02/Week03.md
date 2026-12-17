# Month 02 · Week 03

状态：第 3 周 P0（Mellin 整性、垂直快速衰减）与 P1（候选分层）已按修订任务书交付。  
实际执行日期：2026-12-17（相对计划窗口 2027-01-04–01-10 为提前启动）。  
主题修订依据：审核 <https://chatgpt.com/s/t_6b2391c6f218819196f9c8d86a981b47>。  
第一月验收仍冻结为 **B**。Week02 验收冻结为 **A**。黎曼猜想没有被证明。Weil 正性没有被证明。

## Mathlib 检索

| 名称 | 结果 | 用途 |
|---|---|---|
| `mellin_differentiableAt_of_isBigO_rpow` | 找到 | 紧支 ⇒ 任意 Big-O 指数 ⇒ 全域复可微 |
| `mellin_hasDerivAt_of_isBigO_rpow` | 找到 | \(G'(s)=\mathrm{mellin}(\log\cdot g)(s)\) |
| `mellin_eq_fourier` | 找到 | 接到 Fourier，用于垂直衰减 |
| `Real.one_add_pow_mul_norm_fourier_le` | 找到 | \(\|\\mathcal F f\|(1+\|u\|^n)\le\cdots\) |
| `integral_image_eq_integral_abs_deriv_smul` | 找到 | \(t=e^u\) 换元 |
| `riemannZetaZeros` | 找到 | 仅集合；无重数、无 \(N(T)\) |

## P0-1：整函数

| 定理 | 结论 | 等级 |
|---|---|---|
| `WeilTestFunction.differentiable_testMellin` / `entire_testMellin` | \(s\mapsto\mathrm{testMellin}\,g\,s\) 在全平面复可微 | A |
| `WeilTestFunction.hasDerivAt_testMellin` | 导数为 \(\mathrm{mellin}(\log\cdot g)\) | A |
| `mellinLogPullback` | \(h(u)=g(e^u)\)，`ContDiff` + 紧支 | A |
| `testMellin_eq_logIntegral` | \(G(s)=\int e^{su}\,h(u)\,du\) | A |

## P0-2：垂直快速衰减

| 定理 | 结论 | 等级 |
|---|---|---|
| `mellinFourierKernel` | Mathlib Fourier 核 | A（定义） |
| `testMellin_vertical_eq_fourier` | \(G(\sigma+it)=\mathcal F\phi_\sigma(t/(2\pi))\) | A |
| `exists_vertical_decay_bound` | 固定 \(\sigma\)、任意 \(n\)：\(\|G(\sigma+it)\|\le C(1+\|t/(2\pi)\|^n)^{-1}\) | A |

注：一致有界实部区间上的常数 \(C\) 可对每个 \(\sigma\) 取；区间上一致化未单独写成定理（核支集与 \(\sigma\) 无关，指数因子在紧支上有界，可后续补）。

## P0-3：零点和收敛审计

见 `Research/WeilExplicitFormula.md`「零点和收敛审计」专节。要点：

1. 配对项形状 \(G(\rho)\overline{G(1-\overline\rho)}\)。
2. Mathlib 零点集无重数；计数 \(N(T)=O(T\log T)\) **未**形式化。
3. 垂直快速衰减 + 经典计数 ⇒ 绝对收敛的**分析路线**已写明；**不**写成无条件 Lean 定理。
4. 不依赖 RH；不得把条件收敛写成绝对收敛。

Lean：`ZeroSumAbsConv` / `ZeroSumCandidate` 把绝对收敛写成显式字段；`ZeroSumAbsConv.of_finite` 覆盖有限零点集。

## P1：候选分层

| 对象 | 含义 | 状态 |
|---|---|---|
| `ZeroSumCandidate` | 测试函数 + \(G\) + 零点集 + `absConv` | 接口 A；非经典 Weil 型 |
| `ExplicitFormulaCandidate` | 标记素数项 / Archimedean / 极点项仍缺 | 占位 |
| 正式 Weil 二次型名 | 本周不命名已建立对象 | — |

## 构建与公理

`lake build`：成功。`#print axioms` 对新增关键定理均为 `propext`、`Classical.choice`、`Quot.sound`。无 `sorry`。无新增 axiom。

## 等级与边界

- P0-1 整性：**A**
- P0-2 垂直衰减（固定实部）：**A**
- P0-3 审计：**A**（文档）；无限零点绝对收敛：**未证**（缺形式化计数）
- P1 候选接口：**A**（定义）；不等于经典 Weil 型或正性

不据此声称第二个月整体为 A，也不声称 Weil 正性或 RH。
