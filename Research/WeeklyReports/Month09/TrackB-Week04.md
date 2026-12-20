# 主线 B 第 4 周：Gram 展开等式（P59）与受限正性的距离

第九个月主线 B（Weil 正性与显式公式，25%）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §7.1 第 4 周。日期 2026-12-20。

按第 3 周审核第六节第 3 项：**先证明 Gram 展开等式，再讨论正定性；不引入未证的显式公式等价假设。** 本周的 Lean 内容只有展开等式及其矩阵改写；**没有任何正性定理**。

---

## 1. P59：展开等式（Lean，`ATNP/Weil/GramExpansion.lean`）

记 \(W(g,h)=\)`weilGram g h`\(=\)`explicitFormulaRHS (mulConv g (invol h))`，即显式公式**右侧**在 \(g*\tilde h\) 上的值（第 3 周 `RestrictedGram.lean` 的定义，未改动）。

| 步骤 | 内容 | 声明 |
|---|---|---|
| 右侧线性：极点项 | Mellin 变换线性 | `poleCorrection_add`、`poleCorrection_smul`（经第三个月 `testMellin_add`、`testMellin_smul`） |
| 右侧线性：素数项 | 逐项线性；求和是有限和（`summable_primePowerTerm`），`tsum` 可拆 | `primePowerTerm_add/_smul`、`primePowerContribution_add/_smul` |
| 右侧线性：阿基米德项 | 被积函数对每个测试函数可积（第三个月 `archimedeanIntegrable`），积分可拆 | `archimedeanContribution_add/_smul` |
| 右侧线性 | \(\mathrm{RHS}(f+f')=\mathrm{RHS}f+\mathrm{RHS}f'\)，\(\mathrm{RHS}(cf)=c\,\mathrm{RHS}f\) | `explicitFormulaRHS_add`、`explicitFormulaRHS_smul` |
| 卷积双线性 | 对数坐标下的卷积积分可拆（被积函数可积） | `integrable_logConv_integrand`、`logConv_add_left/right`、`logConv_smul_left/right`、`mulConv_add_left/right`、`mulConv_smul_left/right` |
| 对合共轭线性 | \(\widetilde{g+h}=\tilde g+\tilde h\)，\(\widetilde{cg}=\bar c\,\tilde g\) | `invol_add`、`invol_smul` |
| 半双线性 | \(W\) 对第一变元线性、对第二变元共轭线性 | `weilGram_add_left/right`、`weilGram_smul_left/right`；打包为 `weilGramₛₗ : WeilTestFunction →ₗ[ℂ] WeilTestFunction →ₗ⋆[ℂ] ℂ` |
| **P59** | \(W\bigl(\sum_ic_ig_i,\sum_jc_jg_j\bigr)=\sum_i\sum_jc_i\overline{c_j}\,W(g_i,g_j)\)（任意有限族） | `weilGram_sum_sum` |

**没有使用的东西.** `ExplicitFormulaStatement`（右侧 = 零点和）未证、未假设；没有 RH；没有零点。所需的可和性与可积性都是第三个月已证的引理（依赖审计正对照 `ATNP.archimedeanIntegrable`、`ATNP.summable_primePowerTerm`、`ATNP.testMellin_add`、`ATNP.weilGram_swap`、`LinearMap.mk₂'ₛₗ`）。

## 2. Gram 矩阵：矩阵元与二次型的等式（计划验收第 4 条）

**约定.** `weilGramMatrix g` 的 \((i,j)\) 元为 \(W(g_j,g_i)\)。与第 3 周文档的 \(W(g_i,g_j)\) 相差转置；选这个约定是为了与 Mathlib `Matrix.PosSemidef` 的二次型 \(\sum\overline{x_i}M_{ij}x_j\) 一致。二者互为共轭（Hermitian），正半定性相同。

| 结论 | 声明 |
|---|---|
| \(M\) Hermitian | `isHermitian_weilGramMatrix`（由 `weilGram_swap`） |
| \(\sum_{i,j}\overline{x_i}M_{ij}x_j=W\bigl(\sum_ix_ig_i,\sum_ix_ig_i\bigr)\)，\(x\) 有限支撑 | `weilGramMatrix_quadForm` |
| \(M\) 正半定 \(\iff\) \(W(h,h)\ge0\) 对 \(\mathrm{span}\{g_i\}\) 中一切 \(h\) | `posSemidef_weilGramMatrix_iff` |

最后一条是**改写**，不是任何一侧的证明：它把「跨度上的 Weil 正性」与「有限矩阵正半定」等同起来，两边都没有被证明。计划验收第 4 条（「若用 Gram 矩阵，须给出矩阵元素与 Weil 二次型之间的等式，不只验证数值矩阵正定」）**本周达到**。

## 3. 受限正性：本月的结果

**受限正性定理：没有。** 本月证明了 \(W\) 在受限空间上的结构性质，但对任何非零的测试函数族都没有证明 \(W\ge0\)。已有的符号信息全部是单项的：

| 项（在 \(g*\tilde g\) 上） | 符号信息 | 状态 |
|---|---|---|
| 极点项 \(2\,\mathrm{Re}(\widehat g(0)\overline{\widehat g(1)})\) | 可正可负 | 手写（`TrackB-Week02.md` §4） |
| 素数项 | 小支撑族（\(\mathrm{supp}\,g\subset[a,b]\)，\(b<2a\)）上为 0 | Lean（`primePowerContribution_mulConv_invol`） |
| 阿基米德常数项 \(-(\log4\pi+\gamma)\|g\|_2^2\) | \(\le0\) | Lean（`archimedeanConstTerm_self_nonpos`） |
| 阿基米德积分项 | \(\ge-(\pi/2+\log2)\|g\|_2^2\)，上方无界 | 手写（`TrackB-Week03.md` §1） |

**小支撑族的开放条件.** 在这一族上 \(W(g)=\)极点项 + 阿基米德项（Lean `weilGram_self_of_small_support`），素数完全不出现。第 3 周已说明单项下界推不出正性（极点项 \(<2\|g\|_2^2\)，而下界需要约 \(5.372\|g\|_2^2\)）。要在这一族上得到正性，需要把极点项与阿基米德项合写成 \(g\) 的一个 Hermitian 形式 \(\langle g,\mathcal Kg\rangle\)（\(\mathcal K\) 是由 \(f=g*\tilde g\) 在 \((1/2,2)\) 上的值决定的积分算子加常数倍恒等），并证明 \(\mathcal K\) 在支撑于 \([a,b]\)（\(b<2a\)）的函数上半正定。本周没有写出 \(\mathcal K\) 的显式核，也没有尝试证明。文献中有小支撑情形的正性结果（据记忆：Yoshida 1992；Connes–Consani 2021 关于阿基米德位置的论文），**确切的支撑条件、规范与证明本项目未核对原文**，属于「外部声称，本项目未复核」一类，不作为前提使用。即使这一族上的正性成立，它也**不含素数信息**（素数项为 0），所以不是 RH 的证据。

## 4. 与完整 Weil 正性的逻辑距离

完整的 Weil 判据（文献，未形式化）：RH \(\iff\) 对一切 \(g\in C_c^\infty(0,\infty)\)，零点侧的 \(\sum_\rho\widehat{g*\tilde g}(\rho)\ge0\)。从本项目现状到它，至少缺以下各步，每一步都独立于本周的结果：

1. **两侧的等同.** 本项目的 \(W\) 是显式公式**右侧**；Weil 判据在**零点侧**。二者相等是 `ExplicitFormulaStatement`，本项目未证、未假设（第三个月起一直如此）。
2. **从有限族到全空间.** `posSemidef_weilGramMatrix_iff` 只对一个有限族的跨度；完整正性需要对一切有限族（或一个稠密子空间加连续性）。本项目没有 \(W\) 在任何拓扑下的连续性结论。
3. **测试函数类.** `WeilTestFunction` 是第三个月定义的类；它与 Weil 判据所用的 \(C_c^\infty(0,\infty)\) 的关系（包含、稠密）未核对。
4. **Weil 判据本身.** 未形式化。
5. **有素数参与的部分.** 小支撑族上素数项为 0；一旦 \(b\ge2a\)，素数项进入，本项目对它的符号没有任何信息。完整正性等价于 RH（V2.0 §10.3），本项目**不尝试**。

对计划验收第 5 条（是否依赖 RH）：本周全部 Lean 结论只关于右侧泛函的线性结构，**不依赖 RH，也不依赖显式公式**；它们对 RH 没有任何证据作用。

## 5. 依赖

`scripts/Month09DependencyAudit.lean`「Weil Gram expansion」：声明调用层与证明依赖层的 `ATNP` 模块只有 `TestFunctions`、`MellinTransform`、`ExplicitFormula`、`MulConvolution`、`RestrictedGram` 与本模块，均在白名单内；\(\zeta\) 类常量 0。文件导入层的 \(\zeta\) 模块来自 `ExplicitFormula`（allowed，同第 2、3 周）。

## 6. 主线 B 月末小结（计划 §7.1 验收五项）

| 验收项 | 结果 |
|---|---|
| (1) 非平凡的受限测试函数空间，不是任意有限维矩阵 | 达到：小支撑族 \(\mathrm{supp}\,g\subset[a,b]\)，\(b<2a\)（素数项为 0，Lean）；以及任意有限族的跨度（Gram 形式） |
| (2) Weil 二次型在该空间上的严格定义 | 达到：`weilGram`（第 3 周）、半双线性 `weilGramₛₗ`（本周） |
| (3) 有实际数学内容的受限正性结果，或明确反例及其适用范围 | **未达到**：没有正性定理，没有反例。只有单项符号（常数项 \(\le0\)，Lean）与一个手写的否定观察（单项下界推不出小支撑族的正性） |
| (4) 若用 Gram 矩阵，须给出矩阵元与二次型的等式 | 达到：`weilGram_sum_sum`、`weilGramMatrix_quadForm`、`posSemidef_weilGramMatrix_iff` |
| (5) 是否依赖 RH | 不依赖 RH，不依赖显式公式；不构成 RH 的证据 |

按计划 §7.3「未达标处理」：保留已验证结果，缩小测试函数范围——下一步若继续，应只在小支撑族上研究阿基米德核的正定性（\(1/2<x<2\)），并先核对文献的规范。

不声称：Weil 正性；显式公式；RH。RH 未由本项目证明。
