# Month 03 · Week 04

状态：审核 <https://chatgpt.com/s/t_6b24ac0b7ab48191b1f780fcd4d5ce0f> 评 **数学成果 A−，整体暂定 B+（有条件通过）**。本次修订逐条完成复审意见（同步过期注释、修正非零性表述、区分二次齐次性与完整二次型结构、绑定最终 CI 证据），待复审冻结。  
实际执行日期：2026-12-18（计划窗口 2027-02-10–02-18，提前启动）。  
依据：[`第三个月开发计划.md`](../../../第三个月开发计划.md) §4 第 4 周；Week03 审核 <https://chatgpt.com/s/t_6b249b543efc819189c88c1b6447d8cd>（Week03 评级 **A−**，通过）第八节与第六节 6.4。  
黎曼猜想没有被证明。Weil 正性没有被证明。经典 Weil 显式公式**没有**被证明。Hilbert 表示 \(V\) 的存在性没有被证明。

> **引用规范（按 Week03 审核 6.4 调整）**：本周起不再依赖易变的行号，统一采用 `文件路径 :: 声明名` 定位源码。

## 本周结论

| 审核 / 计划项 | 本周结果 | 状态 |
|---|---|---|
| P0 Archimedean 积分可积性 | **无条件已证**：`ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrable`（对所有 `WeilTestFunction` 成立） | A |
| P1 Mellin 对偶恒等式 | **无条件已证**：`ATNP/Weil/ExplicitFormula.lean :: mellin_mellinDual`、`poleCorrection_mellinDual` | A |
| P1 显式公式文献归一化冻结 | 已在 `Research/WeilExplicitFormula.md` 冻结 Bombieri (2000) 版本与符号约定 | A |
| Week 4 正式 Weil 二次型候选 | `ATNP/Weil/WeilQuadraticForm.lean`：截断二次型、极限二次型、二次齐次性、共轭对称、截断收敛、Hilbert 接口依赖连接 | A（候选与接口）；正性 D |
| 探索线（20%）阿代尔预备 | `Research/AdelicPrep/Month03.md`（阿代尔/类空间、\(L^2(\mathbb{R}_{>0}, dx/x)\)、Stone 前置） | B |
| 月末验收报告 | `Audit/Month03.md` | 待审核 |

## 一、P0：Archimedean 积分可积性（无条件已证）

文件：`ATNP/Weil/ExplicitFormula.lean`。

| 声明 | 含义 |
|---|---|
| `ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrable` | \(\forall g : \texttt{WeilTestFunction},\ \texttt{ArchimedeanIntegrable}\ g\) |
| `ATNP/Weil/ExplicitFormula.lean :: tendsto_archimedeanTruncation_unconditional` | 无条件推出 \(\lim_{R\to\infty}\texttt{archimedeanTruncation}\ g\ R = \texttt{ArchimedeanContribution}\ g\) |

证明分两段（设 \(g\) 的支集落在 \([\varepsilon, M]\subset(0,\infty)\)，取 \(M_0 = \max(\max(M, \varepsilon^{-1}), 2)\)）：

1. **近端 \((1, M_0]\)**：分子 `archimedeanNumerator g x = g x + x⁻¹ g(x⁻¹) - 2 x⁻¹ g(1)` 在 \((0,\infty)\) 上 \(C^1\) 且在 \(x=1\) 处为 0。由紧区间 \([1, M_0]\) 上导数连续有界（记界为 \(K\)）和中值定理（`Convex.norm_image_sub_le_of_norm_deriv_le`），\(\lVert h(x)\rVert \le K(x-1)\)。分母 \(x-x^{-1}\ge x-1>0\)，故被积函数在 \((1, M_0]\) 上一致有界 \(\le K\)，从而可积。
2. **远端 \((M_0, \infty)\)**：当 \(x > M_0\) 时 \(g(x)=0\) 且 \(g(x^{-1})=0\)，被积函数化简为 \(-2 g(1)/(x^2-1)\)。因 \(x>2\) 有 \(x^2-1\ge x^2/2\)，故模长 \(\le 4\lVert g(1)\rVert x^{-2}\)，由 Mathlib `integrableOn_Ioi_rpow_of_lt`（\(p=-2<-1\)）可积。
3. 由 \((1,\infty) = (1, M_0] \cup (M_0, \infty)\) 合并得 `IntegrableOn`。

至此，Bombieri 显式公式**右侧所有分项**（极点、素数幂、Archimedean）都已无条件良定义且截断收敛。完整显式公式恒等式 `ExplicitFormulaStatement` 仍未证明。

## 二、P1：Mellin 对偶恒等式与极点项对称

| 声明 | 含义 |
|---|---|
| `ATNP/Weil/ExplicitFormula.lean :: mellin_mellinDual` | \(\forall f, s,\ \texttt{mellin}\ (\texttt{mellinDual}\ f)\ s = \texttt{mellin}\ f\ (1 - s)\) |
| `ATNP/Weil/ExplicitFormula.lean :: mellin_mellinDual_testFunction` | 对 `WeilTestFunction` 写成 `testMellin g (1 - s)` |
| `ATNP/Weil/ExplicitFormula.lean :: poleCorrection_mellinDual` | 极点修正 \(\hat g(0)+\hat g(1)\) 在 \(g\mapsto g^\sharp\) 下不变 |

证明利用 Mathlib 的 `mellin_comp_inv` 与 `Complex.cpow_sub`，将 \(t^{s-1}\cdot t^{-1}f(t^{-1}) = t^{(s-1)-1}f(t^{-1})\) 的 Mellin 变换化归为 \(\texttt{mellin}\ f\ (-(s-1)) = \texttt{mellin}\ f\ (1-s)\)。

## 三、正式 Weil 二次型候选（`ATNP/Weil/WeilQuadraticForm.lean`）

| 声明 | 含义与状态 |
|---|---|
| `weilPairingSumTruncated T g` | \(\sum_{\lvert\operatorname{Im}\rho\rvert\le T} m_\rho\, G(\rho)\overline{G(1-\overline\rho)}\)（无条件有限和） |
| `weilQuadraticFormTruncated T` | 取实部，类型为 `RealFunctional` |
| `weilPairingSum g` / `weilQuadraticForm` | 全体非平凡零点上的 `tsum` 及其 `RealFunctional` 实部 |
| `zeroPairTerm_conj_eq` | \(\overline{\texttt{zeroPairTerm}\ G\ \rho} = \texttt{zeroPairTerm}\ G\ (1-\overline\rho)\) |
| `weilQuadraticFormTruncated_smul` / `weilQuadraticForm_smul` | 二次齐次性 \(Q(c\cdot g) = \lVert c\rVert^2 Q(g)\) |
| `MultiplicityOneSubConjInvariant` | **开放假设（`Prop`，未证）**：\(m_{1-\overline\rho}=m_\rho\) |
| `weilPairingSumTruncated_im_eq_zero` | 在 `MultiplicityOneSubConjInvariant` 下，截断配对和的虚部为 0 |
| `weilQuadraticFormTruncated_nonneg_of_RH` | **条件于 `RHStatement`（未证）**：若 RH 成立，则每个截断二次型非负 |
| `tendsto_weilQuadraticFormTruncated` / `_of_riemannVonMangoldt` | **条件于计数界 / RvM**：\(T\to\infty\) 时截断二次型逐点收敛到 `weilQuadraticForm` |
| `weilQuadraticForm_isPositive_of_hilbertRep` | **依赖分析**：`WeilNormSquareRepresentationExists weilQuadraticForm` ⇒ `IsPositive weilQuadraticForm`（前提与结论均未证） |

明确边界：

- `weilQuadraticForm` 是**已定义不同于 Month 02 零泛函定义的 Weil 二次型候选泛函；其非零性（`∃ g, weilQuadraticForm g ≠ 0`）尚未证明**。`IsPositive weilQuadraticForm` **没有**证明，也不作为公理。
- 本周已证的是**二次齐次性**（`weilQuadraticForm_smul` / `weilQuadraticFormTruncated_smul`）；完整二次型结构所需的**加法展开、极化恒等式、对应的半双线性形式与完整共轭对称性**尚未建立，列为后续工作（见 `Research/ProofDependencies/Month03.md`）。
- `WeilNormSquareRepresentationExists weilQuadraticForm` **没有**证明，只做了与 Month 02 接口的依赖连接。
- `weilQuadraticForm` 与显式公式右侧（素数幂 + Archimedean + 极点）的等价关系尚未建立（依赖未证的 `ExplicitFormulaStatement`）。

## 四、探索线（20%）：阿代尔预备

见 [`Research/AdelicPrep/Month03.md`](../../AdelicPrep/Month03.md)：梳理了阿代尔 / 类空间与 Mathlib 现状、\(L^2(\mathbb{R}_{>0}, dx/x)\) 缩放群与对数拉回的关系，以及 Stone 定理的四项前置缺口。未宣称有限维酉群推出无穷维 Stone 定理，也未宣称生成元谱等于黎曼零点。

## 五、构建与公理

- 前一提交 `c97d0f7` 的 GitHub Actions `lean_action_ci.yml` 运行 [50211579596](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50211579596) 已通过（Success，2026-12-18）。
- 本次修订提交后，`scripts/verify_month03.sh`（显式检查 `import ATNP.Weil.WeilQuadraticForm`、5 个模块独立 `lake env lean`、`lake build` 7535 个作业、57 个声明三项标准公理、数值核对 OK）将在新的 master tip 上由 GitHub Actions 再次独立运行。

日志：`Audit/logs/month03_week04_build_axioms.md`。月末总验收：`Audit/Month03.md`。
