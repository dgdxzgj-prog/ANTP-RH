# 主线 B 第 2 周：乘法卷积、测试函数封闭性与 Mellin 公式（P55）

第九个月主线 B（Weil 正性，25%）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §7.1。日期 2026-12-20。按第 1 周审核意见的顺序：**先**解决乘法卷积、测试函数封闭性与 Mellin 变换公式，**再**尝试正性。本周完成了前者；正性没有尝试证明（§5）。

新模块 `ATNP/Weil/MulConvolution.lean`（283 行，29 个命名声明）。它只导入 `ATNP/Weil/*` 中的 `MellinTransform`、`ExplicitFormula` 与两个 Mathlib 卷积模块，不修改任何 `ATNP/Weil/*` 文件。

**与计划的偏差。** 计划 §7.1 第 2 周的交付只有 `TrackB-Week02.md`，Lean 模块 `RestrictedGram.lean` 排在第 3 周且「只在有可形式化内容时创建」。本周发现 P55（乘法卷积与 \(\widehat{g*\tilde g}\) 公式）本身可以完整形式化，且是第 3 周任何 Gram 矩阵等式（验收第 4 条）的前置，因此提前新建 `MulConvolution.lean`。它不是 `RestrictedGram.lean`，不含正性或 Gram 矩阵。

---

## 1. 定义（对数坐标）

`WeilTestFunction` 是 \((0,\infty)\) 上紧支撑的 \(C^\infty\) 函数（第二个月）。在 \((0,\infty)\) 上直接做乘法卷积需要 Haar 测度 \(dx/x\) 与变量替换；本模块改在对数坐标 \(u=\log x\) 上做加法卷积，再推回 \((0,\infty)\)。

| 对象 | 声明 | 数学含义 |
|---|---|---|
| 对数拉回 | `ATNP/Weil/MellinTransform.lean :: mellinLogPullback`（第二个月） | \(G(u)=g(e^u)\)；光滑、紧支撑 |
| 推前 | `ATNP/Weil/MulConvolution.lean :: expPush` | \(F\mapsto(x\mapsto F(\log x)\) 若 \(x>0\)，否则 \(0)\) |
| 由对数坐标构造测试函数 | `MulConvolution.lean :: WeilTestFunction.ofLog` | \(F\) 光滑且紧支撑 ⇒ `expPush F` 是 `WeilTestFunction` |
| 对数卷积 | `MulConvolution.lean :: logConv` | \((G*H)(u)=\int G(t)H(u-t)\,dt\)（Mathlib `convolution`，双线性映射为复数乘法） |
| 乘法卷积 | `MulConvolution.lean :: mulConv` | \(g*h=\) `ofLog (logConv g h)`，即 \((g*h)(x)=\int_0^\infty g(y)h(x/y)\,dy/y\) |
| 对合 | `MulConvolution.lean :: involLog`、`invol` | 对数坐标中 \(u\mapsto e^{-u}\,\overline{G(-u)}\)；即 \(\tilde g(x)=x^{-1}\overline{g(x^{-1})}\)（`invol_apply`，\(x>0\)） |

规范：\(\widehat g(s)=\)`testMellin g s`\(=\int_0^\infty x^{s-1}g(x)\,dx\)（第二个月），与 `ExplicitFormula.lean` 的 Bombieri 规范一致。

## 2. 本周证明的内容

| 内容 | 声明（均在 `ATNP/Weil/MulConvolution.lean`） |
|---|---|
| **封闭性**：\(g*h\)、\(\tilde g\) 仍是 `WeilTestFunction` | `contDiff_expPush`、`tsupport_expPush_subset`、`logConv_contDiff`、`logConv_hasCompactSupport`、`involLog_contDiff`、`involLog_hasCompactSupport`（构造 `mulConv`、`invol` 时使用） |
| 拉回与推前互逆 | `expPush_exp`、`ofLog_apply`、`mellinLogPullback_ofLog`、`mellinLogPullback_mulConv` |
| **Mellin 乘法公式** \(\widehat{g*h}(s)=\widehat g(s)\,\widehat h(s)\)（对一切 \(s\in\mathbb C\)） | `testMellin_mulConv` |
| **对合的 Mellin 公式** \(\widehat{\tilde g}(s)=\overline{\widehat g(1-\bar s)}\) | `testMellin_invol` |
| 组合 \(\widehat{g*\tilde h}(s)=\widehat g(s)\,\overline{\widehat h(1-\bar s)}\) | `testMellin_mulConv_invol` |
| **支撑**：\(\mathrm{supp}\,g\subset[a,b]\)、\(\mathrm{supp}\,h\subset[c,d]\)（\(a,c>0\)）⇒ \(\mathrm{supp}(g*\tilde h)\subset[a/d,\,b/c]\) | `mulConv_invol_support` |
| **小支撑族上素数项为 0**：\(0<a\)、\(b<2a\)、\(\mathrm{supp}\,g\subset[a,b]\) ⇒ `PrimePowerContribution (mulConv g (invol g)) = 0` | `primePowerContribution_mulConv_invol` |
| **极点项**：`PoleCorrection (g*g̃)` \(=\widehat g(0)\overline{\widehat g(1)}+\widehat g(1)\overline{\widehat g(0)}=2\,\mathrm{Re}\bigl(\widehat g(0)\overline{\widehat g(1)}\bigr)\) | `poleCorrection_mulConv_invol` |

证明要点（Mellin 乘法公式）：\(\widehat g(s)=\int e^{su}G(u)\,du\)（第二个月 `testMellin_eq_logIntegral`）；\(e^{su}(G*H)(u)=((e^{s\cdot}G)*(e^{s\cdot}H))(u)\)（`mellinWeighted_logConv`）；紧支撑函数卷积的积分等于积分之积（Mathlib `MeasureTheory.integral_convolution`）。对合公式用 \(\int f(-u)\,du=\int f(u)\,du\) 与积分与共轭交换。

素数项为 0 的论证：\(g*\tilde g\) 支撑在 \([a/b,b/a]\)，\(b<2a\) 给出 \(b/a<2\)、\(a/b>1/2\)；素数项 \(\sum_{n\ge2}\Lambda(n)\bigl(f(n)+n^{-1}f(n^{-1})\bigr)\) 中 \(n\ge2>b/a\)、\(n^{-1}\le1/2<a/b\)，每项为 0。

**依赖（`scripts/Month09DependencyAudit.lean`，"Weil convolution" 段）。** 声明调用层与证明依赖层只含 `ATNP` 模块 `TestFunctions`、`MellinTransform`、`ExplicitFormula` 与本模块，\(\zeta\) 类常量为 0。文件导入层含 9 个 `ATNP` 模块（`ExplicitFormula` 导入 `ZeroSymmetry`，进而导入 `CompletedZeta` 等）；这一层的 \(\zeta\) 模块是**文件导入**，审计脚本把它们列为「allowed」，不出现在声明调用层与证明依赖层。

## 3. Weil 二次型的右侧定义

第 1 周观察 1：不依赖 RH 的候选路线只能在显式公式右侧证明。现在 \(g*\tilde g\) 是合法的 `WeilTestFunction`，于是右侧二次型有严格定义：
\[
W(g)\;:=\;\texttt{explicitFormulaRHS}\,(g*\tilde g),
\]
即 `ATNP/Weil/ExplicitFormula.lean :: explicitFormulaRHS` 作用在 `mulConv g (invol g)` 上。本周**没有**把 \(W\) 写成新的 Lean 定义（第 3 周 `RestrictedGram.lean` 若创建再定义），只是说明它现在类型正确、各项有限：

| 项 | 在 \(g*\tilde g\) 上 | 状态 |
|---|---|---|
| 极点项 | \(2\,\mathrm{Re}\bigl(\widehat g(0)\overline{\widehat g(1)}\bigr)\) | Lean（`poleCorrection_mulConv_invol`） |
| 素数项 | 一般情形为 \(\sum_n\Lambda(n)\cdot2\,\mathrm{Re}\,f(n)\)，\(f=g*\tilde g\)；小支撑族上为 0 | 一般式为手写论证（由 \(\tilde f=f\) 得 \(n^{-1}f(n^{-1})=\overline{f(n)}\)），**未形式化**；小支撑族为 0 是 Lean |
| 阿基米德项 | 由 `ArchimedeanContribution` 给出，无条件可积（第三个月） | 在 \(g*\tilde g\) 上的显式形式本周未算 |
| 零点项 | `ZeroContribution`（左侧） | 两侧相等是 `ExplicitFormulaStatement`（P6），**未证、未假设** |

所以「\(W(g)\) 等于零点侧的 Weil 形式」须以 `ExplicitFormulaStatement` 为显式前提；本周所有结论都只关于右侧泛函。

## 4. 小支撑族：意义与限度

在 \(b<2a\) 的族上，\(W(g)=\)（极点项）\(+\)（阿基米德项），**不含素数信息**。这一族上的任何正性结果：

- 不依赖 RH（右侧定义与素数项为 0 都是无条件的）；
- 也不接近 RH：它恰好避开了素数，与完整 Weil 正性（等价于 RH）之间的逻辑距离在第 4 周写明；
- 文献中的小支撑正性结果（Yoshida 1992；Bombieri 2000 的讨论）**原文仍未核对**，确切的支撑界与附加条件（如是否要求 \(\widehat g(0)=\widehat g(1)=0\)）不引用。

注意极点项 \(2\,\mathrm{Re}(\widehat g(0)\overline{\widehat g(1)})\) 本身可正可负（手写论证，未形式化）：\(\widehat g(0)=\int g(x)x^{-1}dx\)、\(\widehat g(1)=\int g(x)\,dx\)。对非负实值 \(g\) 两者都为正，极点项为正；但在支撑于 \([a,b]\) 的函数上，泛函 \(\int g\,x^{-1}dx\) 与 \(\int g\,dx\) 线性无关（\(1/x\) 与 \(1\) 在 \([a,b]\) 上线性无关），用两个支撑在 \([a,b]\) 内的 bump 的实线性组合可取 \(\widehat g(0)=1\)、\(\widehat g(1)=-1\)，极点项为 \(-2\)。所以小支撑族上的正性若成立，不能只靠极点项，必须计入阿基米德项，而阿基米德项在 \(g*\tilde g\) 上的形式本周尚未计算。

## 5. 正性：本周没有尝试证明

按审核意见的顺序，本周只完成卷积层。没有陈述或证明任何正性；没有 Gram 矩阵；`RestrictedGram.lean` 未创建。第 3 周的候选工作：(1) 阿基米德项在 \(g*\tilde g\) 上的显式核；(2) 核对 Yoshida 原文；(3) 有限个 \(g_i\) 的 Gram 矩阵 \(M_{ij}=W(g_i*\tilde g_j)\) 的定义，其矩阵元素与 \(W\) 的等式由本周的 `testMellin_mulConv_invol` 与支撑引理支撑。

## 6. 结论

- P55 的**形式化部分已解决**：乘法卷积、对合、封闭性、Mellin 乘法公式、对合公式、支撑界、小支撑族上的素数项与极点项。P55 剩余：阿基米德项在 \(g*\tilde g\) 上的形式；一般 \(f=\tilde f\) 时素数项为实数的 Lean 陈述。
- Weil 二次型的右侧定义 \(W(g)=\texttt{explicitFormulaRHS}(g*\tilde g)\) 现在类型正确（计划验收第 2 条的前置）。
- 小支撑族不含素数信息。

不声称：Weil 正性；显式公式（`ExplicitFormulaStatement` 未证、未假设）；RH。RH 未由本项目证明。
