# 主线 B 第 3 周：阿基米德项与受限 Gram 形式

第九个月主线 B（Weil 正性，25%）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §7.1。日期 2026-12-20。按第 2 周审核意见：**先**算阿基米德项，写出 \(W(g)=\texttt{explicitFormulaRHS}(g*\tilde g)\) 的全部组成部分，**再**讨论有限 Gram 矩阵。

新模块 `ATNP/Weil/RestrictedGram.lean`（171 行，16 个命名声明）。它只导入 `ATNP.Weil.MulConvolution`，不修改任何 `ATNP/Weil/*` 文件。**不含正性陈述**；`ExplicitFormulaStatement` 未证、未假设。下文 Lean 声明一律写 `RestrictedGram.lean :: 声明名`。

---

## 1. \(W(g)\) 的全部组成部分

记 \(f=g*\tilde g\)（`mulConv g (invol g)`），\(G(t)=g(e^t)\)。按 `ATNP/Weil/ExplicitFormula.lean :: explicitFormulaRHS`：
\[
W(g)=\underbrace{\widehat f(0)+\widehat f(1)}_{\text{极点项}}\;-\;\underbrace{\sum_{n}\Lambda(n)\bigl(f(n)+n^{-1}f(n^{-1})\bigr)}_{\text{素数项}}\;+\;\underbrace{\Bigl(-(\log4\pi+\gamma)\,f(1)-\int_1^\infty\frac{f(x)+x^{-1}f(x^{-1})-2x^{-1}f(1)}{x-x^{-1}}\,dx\Bigr)}_{\text{阿基米德项}}.
\]

**对称性 \(\tilde f=f\)（Lean）.** 对 \(x>0\)：\(f(x)=x^{-1}\overline{f(x^{-1})}\)（`mulConv_invol_swap` 取 \(h=g\)；一般 \(g,h\) 时 \((h*\tilde g)(x)=x^{-1}\overline{(g*\tilde h)(x^{-1})}\)）。由此各项化简：

| 项 | 在 \(f=g*\tilde g\) 上 | 依据 |
|---|---|---|
| 极点项 | \(2\,\mathrm{Re}\bigl(\widehat g(0)\overline{\widehat g(1)}\bigr)\)，实数 | Lean：`poleCorrection_mulConv_invol_self` |
| 素数项 | \(\sum_n\Lambda(n)\,2\,\mathrm{Re}\,f(n)\)，实数 | 实性：Lean（`primePowerContribution_swap`，取 \(h=g\) 得 \(P=\overline P\)）；逐项形式由 \(n^{-1}f(n^{-1})=\overline{f(n)}\) 手写，实性不依赖它 |
| 阿基米德常数项 | \(-(\log4\pi+\gamma)\,f(1)\)，\(f(1)=\int_{\mathbb R}e^t|G(t)|^2dt=\int_0^\infty|g(y)|^2dy=\|g\|_{L^2(dy)}^2\) | Lean：`mulConv_invol_self_one`（\(f(1)\) 的积分式）、`archimedeanConstant_pos`（\(\log4\pi+\gamma>0\)）、`archimedeanConstTerm_self_nonpos`（该项为实数且 \(\le0\)）。换元 \(y=e^t\) 手写 |
| 阿基米德积分项 | \(-\int_1^\infty\frac{2\,\mathrm{Re}\,f(x)-2x^{-1}f(1)}{x-x^{-1}}\,dx\)，实数 | 被积函数共轭对称：Lean（`archimedeanIntegrand_swap`）；整项实性含于 `archimedeanContribution_swap`；分子化简手写。可积性无条件（第三个月 `ExplicitFormula.lean :: archimedeanIntegrable`） |
| 零点项 | `ZeroContribution`（左侧） | 两侧相等是 `ExplicitFormulaStatement`，**未证、未假设** |

**\(W(g)\) 是实数（Lean）.** 三项各自共轭对称，故 `weilGram_swap`：\(W(h,g)=\overline{W(g,h)}\)；取 \(h=g\) 得 `weilGram_self_im`：\(\mathrm{Im}\,W(g)=0\)。

**常数项的符号.** \(-(\log4\pi+\gamma)\|g\|_2^2\le0\)，且 \(g\ne0\) 时严格为负（严格性手写：\(f(1)=\|g\|_2^2>0\) 需要 \(g\) 连续且非零；Lean 只证 \(\le0\)）。数值：\(\log4\pi+\gamma\approx2.531+0.577=3.108\)。所以阿基米德常数项对正性**不利**；正性若在某个族上成立，必须来自极点项或积分项。

**积分项的单侧界（手写数学论证，非形式化定理）.** 对数坐标中 \(f(e^u)=\int G(t)\,e^{t-u}\,\overline{G(t-u)}\,dt\)。把 \(e^{t-u}\) 写成 \(e^{t/2}\cdot e^{(t-u)/2}\cdot e^{-u/2}\)，Cauchy–Schwarz 给出
\[
|f(x)|\le x^{-1/2}f(1)\qquad(x>0).
\]
于是对 \(x>1\)，分子 \(2\,\mathrm{Re}\,f(x)-2f(1)/x\le2f(1)(x^{-1/2}-x^{-1})\)，分母 \(x-x^{-1}>0\)，积分项
\[
-\int_1^\infty\frac{2\,\mathrm{Re}\,f(x)-2x^{-1}f(1)}{x-x^{-1}}\,dx\;\ge\;-2c\,\|g\|_2^2,\qquad c=\int_1^\infty\frac{x^{-1/2}-x^{-1}}{x-x^{-1}}\,dx=\frac\pi4+\frac12\log2\approx1.132
\]
（换元 \(x=t^2\) 后被积函数为 \(\frac{2t}{(t+1)(t^2+1)}=-\frac1{t+1}+\frac{t+1}{t^2+1}\)）。反方向没有界：\(-2f(1)(x^{-1/2}+x^{-1})/(x-x^{-1})\) 在 \(x=1\) 处不可积，积分项可以很大地为正。所以阿基米德项整体满足
\[
\text{阿基米德项}\;\ge\;-\Bigl(\log4\pi+\gamma+\frac\pi2+\log2\Bigr)\|g\|_2^2\approx-5.372\,\|g\|_2^2 .
\]
这是一个**下界**，不是正性；它说明阿基米德项不会比 \(\|g\|_2^2\) 的固定倍数更负。本周只作手写记录，未进 Lean。

## 2. 小支撑族的分解（Lean）

若 \(\mathrm{supp}\,g\subset[a,b]\)、\(0<a\)、\(b<2a\)，则素数项为 0（第 2 周 `MulConvolution.lean :: primePowerContribution_mulConv_invol`），于是
\[
W(g)=2\,\mathrm{Re}\bigl(\widehat g(0)\overline{\widehat g(1)}\bigr)-(\log4\pi+\gamma)\|g\|_2^2-\int_1^\infty\frac{2\,\mathrm{Re}\,f(x)-2x^{-1}f(1)}{x-x^{-1}}\,dx
\]
（`weilGram_self_of_small_support` 给出「极点项 + 阿基米德项」的分解；前两项的显式形式见 §1）。三项中第一项可正可负（第 2 周 `TrackB-Week02.md` §4），第二项 \(\le0\)（Lean），第三项 \(\ge-2c\|g\|_2^2\) 而上方无界（§1，手写）。

**§1 的下界在这一族上给不出正性（手写）.** Cauchy–Schwarz：\(|\widehat g(1)|=|\int_a^bg|\le\sqrt{b-a}\,\|g\|_2\)，\(|\widehat g(0)|=|\int_a^bg/x|\le\sqrt{1/a-1/b}\,\|g\|_2\)，所以极点项 \(\le2\frac{b-a}{\sqrt{ab}}\|g\|_2^2<2\|g\|_2^2\)（用 \(b<2a\)）。而 §1 的下界要求极点项超过约 \(5.372\|g\|_2^2\) 才能推出 \(W(g)>0\)，这在小支撑族上永不成立。所以若这一族上有正性，必须来自积分项的正部分，而不是来自下界估计。**本周无法判断小支撑族上 \(W\) 的符号**，也没有陈述任何正性。

## 3. 有限 Gram 矩阵

**定义（Lean）.** `weilGram g h := explicitFormulaRHS (mulConv g (invol h))`，即 \(W(g,h)\)。对有限族 \(g_1,\dots,g_N\)，Gram 矩阵 \(M_{ij}=W(g_i,g_j)\)。

| 性质 | 状态 |
|---|---|
| \(M\) 是 Hermitian：\(M_{ji}=\overline{M_{ij}}\) | Lean：`weilGram_swap` |
| 对角元为实数、等于 \(W(g_i)\) | Lean：`weilGram_self_im`；\(M_{ii}=W(g_i)\) 是定义 |
| **矩阵元与二次型的等式** \(W(\sum_ic_ig_i)=\sum_{i,j}c_i\overline{c_j}M_{ij}\) | **未证**。需要 \((g,h)\mapsto g*\tilde h\) 的半双线性与 `explicitFormulaRHS` 的线性；Mathlib 的 `TestFunction` 有模结构，但本项目没有证明 `mulConv`、`invol` 与之相容，也没有证明 `explicitFormulaRHS` 线性（素数项是 `tsum`，需要可和性） |
| 正半定 | **未陈述、未尝试** |

按计划验收第 4 条，「若用 Gram 矩阵，须给出矩阵元素与 Weil 二次型之间的等式」：本周只有对角等式（定义）与 Hermitian 性，非对角展开等式是下一步（第 4 周）的前置工作。

## 4. `RestrictedGram.lean` 与第十一个月 `GramPositivity.lean` 的关系

- V2.0 第十一个月计划的 `ATNP/Weil/GramPositivity.lean` 基于第三个月的 `weilQuadraticForm`（**零点侧**的 Weil 二次型）。
- 本周的 `weilGram` 是**显式公式右侧**的 Gram 形式。两者只在 `ExplicitFormulaStatement` 成立时相等；本项目未证、未假设该命题。
- 所以 `RestrictedGram.lean` 不是 `GramPositivity.lean` 的提前版本，也不提供其正性。第十一个月若使用本模块，只能作为右侧的计算工具，并须显式带上 `ExplicitFormulaStatement` 作为前提。
- 依赖 RH 与否（计划验收第 5 条）：本周的全部结论都只关于右侧泛函，不依赖 RH，也不依赖显式公式。

## 5. 依赖

`scripts/Month09DependencyAudit.lean`「Weil Gram」段：声明调用层与证明依赖层只含 `ATNP` 模块 `TestFunctions`、`MellinTransform`、`ExplicitFormula`、`MulConvolution` 与本模块，\(\zeta\) 类常量 0；文件导入层含 `ExplicitFormula` 带入的 \(\zeta\) 模块（与 `MulConvolution` 相同，标为 allowed）。

## 6. 结论

- \(W(g)\) 的四个组成部分全部写出；三项在 \(g*\tilde g\) 上是实数（Lean），零点项未涉及。
- 阿基米德常数项 \(-(\log4\pi+\gamma)\|g\|_2^2\le0\)（Lean）；阿基米德项整体 \(\ge-(\log4\pi+\gamma+\pi/2+\log2)\|g\|_2^2\)（手写）；这个下界在小支撑族上推不出正性（手写）。
- Gram 形式 Hermitian（Lean）；矩阵元与二次型的展开等式未证；正性未陈述。
- P55 剩余项（阿基米德项的显式形式、素数项的实性）本周完成。

不声称：Weil 正性；显式公式；RH。RH 未由本项目证明。
