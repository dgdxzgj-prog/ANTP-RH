# H1(\(\mathbb Q\)) 手写证明：第二读者阅读指南

| 项 | 内容 |
|---|---|
| 用途 | 供第二位独立人类读者审阅 H1(\(\mathbb Q\)) 的手写证明（`Month12.md` §三 任务 3；D4：读者由用户安排） |
| 被审对象 | [`Month11_MechanismAudit.md`](Month11_MechanismAudit.md) §4.2（证明正文，第 0–9 步）与 [`Month11_H1Review.md`](Month11_H1Review.md)（逐项审核与修订，§1–§6） |
| 当前状态 | 已审核、未形式化：手写，经一次独立 AI 逐项审核（第十一个月第三周审核通过，P42 数学部分关闭）；**尚无第二位独立人类读者** |
| 日期 | 2026-12-21 |

**边界.** H1(\(\mathbb Q\)) 是 \(K=\mathbb Q\)、单个权重 \(w(p)=(1-\frac1p)\frac{\log p}p\) 的 Gaussian 显式公式下界。它是外部 `ERH/Primes/Gaussian/Spec.lean :: Explicit` 对 \(\mathbb Q\) 的实例（外部声明已读）。它不是 RH 的证明，也不是 RH 的证据。本指南不改变 H1 的状态。**RH 未由本项目证明。**

## 1. 需要的背景

- 复分析：亚纯函数、单极点留数、矩形围道积分。
- \(\zeta\) 的基本性质：\(s=1\) 处单极点；\(\Re s\ge1\) 无零点；\(\Re s>1\) 时 \(-\zeta'/\zeta=\sum\Lambda(n)n^{-s}\)；零点集离散。
- Gaussian 积分。

**不需要**：零点计数、\(\zeta'/\zeta\) 在水平线上的增长估计、零点密度估计。矩形高度固定，水平边由 Gaussian 因子 \(e^{-\frac{cT}2y^2}\) 压制（\(cH^2\ge32\)）。

## 2. 阅读顺序（约 15 页）

1. **陈述**：`Month11_MechanismAudit.md` §4.2 开头的「陈述」与「记号」两段。先确认量词次序：
\[
\delta\to\rho\to\forall^{\to0^+}c\to\exists S\to\forall b_E\to\exists A\to\forall^\infty T\to\exists W\to\forall u,R .
\]
2. **参数表**：`Month11_H1Review.md` §1。全文只用这一组条件，§2–§5 的每一步都应能回到这张表。
3. **证明主线**：`Month11_MechanismAudit.md` §4.2 第 0–9 步的表格。读每一步时对照 `Month11_H1Review.md` 中对应的修订：

| 证明步 | 内容 | 修订版位置 |
|---|---|---|
| 1 | \(D\) 在 \(\Re z>\frac12\) 的延拓与极点 | `H1Review` §3 (b1)、(b2)、(b5) |
| 2–3 | Gaussian 反演；右线上交换求和与积分 | `MechanismAudit` 原文；Gaussian 积分的参数代入见 `H1Review` §6 末 |
| 4 | 选矩形与 \(S\) | `H1Review` §1、§3 (b3)、(b6) |
| 5 | 留数公式 | `H1Review` §6（取代原 C6） |
| 6 | 三条边与右线尾部的估计 | `H1Review` §2 |
| 7 | 素数端截断 | `H1Review` §4 |
| 8–9 | 对周期光滑；\(A\)、\(W\) 的性质 | `H1Review` §5 |

4. **量词与误差链**：`Month11_H1Review.md` §5 的逐层对照表。

## 3. 建议重点核对的位置

按出错风险从高到低：

1. **`H1Review` §6 的初等引理**（矩形边界上 \(\oint\frac{d\xi}{\xi-z_0}=2\pi i\)）：四段张角之和为 \(2\pi\) 的论证。另核对主部相减后 \(g\) 在 \(P\) 处连续延拓的两项分解。
2. **`H1Review` §4 第 3 步**：\(\log p+(\frac12-3\delta)T\le3T\varrho^2\le1250\,T\varrho^2\) 用到 \(t\le\frac32T\)、\(D_0\le T\)、\(\varrho\ge1\)。
3. **`H1Review` §2 水平边估计**：\(\frac v2\big((x-1)^2-H^2\big)\) 一项由 \(cH^2\ge32\) 压过 \((x-1)t\le\frac32T\)。核对 \(x\in[a,2]\) 时 \((x-1)^2\le1\)，以及最终指数 \(\le(-\frac12+3\delta)T\)。
4. **`H1Review` §5 第 4 步与门槛 \(T_0\)**：\(T_0\) 依赖 \(b_E\)，与 `Explicit` 中「\(\forall b\ \exists A\ \forall^\infty T\)」的次序一致；\(S\) 不依赖 \(b_E,T\)。
5. **`H1Review` §3 (b6) 留数集合完整性**：边界上没有奇点，依赖 \(a\)、\(H\) 避开有限集 \(Z_Q\) 的实部与虚部绝对值。
6. **第 9 步**：\(A\) 在 \(S\) 上非零（\(A(z)=0\Rightarrow\Re z=1\)）；\(W\) 1-Lipschitz（\(|W'|\le(2\pi v)^{-1/2}\le1\)）；沿 \(b_E\) 的周期化和 \(\le1\)。

## 4. 可以独立查验的 Mathlib 声明

mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`（`lake-manifest.json`）。证明引用的声明都在该版本源码中逐一检索到（本项目机械核对）：

| 用途 | 声明 | 文件 |
|---|---|---|
| \(-\zeta'/\zeta\) 的级数 | `LSeries_vonMangoldt_eq_deriv_riemannZeta_div` | `Mathlib/NumberTheory/LSeries/Dirichlet.lean` |
| \(\zeta\) 解析 | `analyticOn_riemannZeta` | `Mathlib/NumberTheory/LSeries/RiemannZeta.lean` |
| \(s=1\) 留数 | `riemannZeta_residue_one` | 同上 |
| 零点离散；紧集中有限 | `isDiscrete_riemannZetaZeros`，`IsCompact.inter_riemannZetaZeros_finite` | `Mathlib/NumberTheory/LSeries/ZetaZeros.lean` |
| \(\Re s\ge1\) 无零点 | `riemannZeta_ne_zero_of_one_le_re` | `Mathlib/NumberTheory/LSeries/Nonvanishing.lean` |
| 共轭对称 | `riemannZeta_conj` | `Mathlib/NumberTheory/Harmonic/ZetaAsymp.lean` |
| 解析阶 | `AnalyticAt.analyticOrderAt_eq_natCast` | `Mathlib/Analysis/Analytic/Order.lean` |
| 可去奇点 | `Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt` | `Mathlib/Analysis/Complex/RemovableSingularity.lean` |
| 矩形 Cauchy–Goursat | `Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable` | `Mathlib/Analysis/Complex/CauchyIntegral.lean` |
| Gaussian 积分 | `integral_cexp_quadratic` | `Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean` |

读者如需确认声明的确切形式，可在该版本源码中检索声明名；这不要求运行 Lean。

## 5. 已知修订记录

| 时间 | 修订 | 影响 |
|---|---|---|
| 第十一个月第二周 | 初稿（`MechanismAudit` §4.2），经典输入记为 C1–C6 | — |
| 第十一个月第三周 | 参数收拢为一张表，补 \(x_0\) 与 \(T_0\) 的显式选择（H1-a） | 陈述不变 |
| 同上 | C5（零点局部结构）改为 Mathlib 声明加初等计算；补 \(r(1)=1\) 的推导（H1-b） | 陈述不变 |
| 同上 | C6（矩形留数定理）改为 Cauchy–Goursat + 主部相减 + 初等引理（H1-e） | 证明不再依赖教材 |
| 第十一个月第三周审核 | 通过；P42 数学部分关闭 | 记录口径见 `H1Review` §0 审核状态行 |

## 6. 不在审阅范围内

- 外部 `Explicit` 的一般数域情形、外部 Lean 证明（外部声称，本项目未复核）。
- 外部路线的比较端 GB-3、GB-4（外部声称，本项目未复核）。
- 形式化：H1 在取得第二位读者意见之前不进入 Lean（第十一个月月末审核）。

## 7. 反馈的记录格式

请按下表逐项给出意见，每项注明「同意 / 有疑问 / 发现错误」，并给出位置（文件、节、步）：

| 编号 | 位置 | 意见 | 类别 |
|---|---|---|---|
| R-1 | 例：`H1Review` §6 初等引理 | … | 同意 / 有疑问 / 发现错误 |

收到意见后，本项目按「发现错误 → 登记、修订、报审核」处理，并在 `PROJECT_STATUS.md` 中把 H1 的状态改为「第二位人类读者已审阅（日期、范围）」或保持不变。未取得读者意见时，状态写「未取得」。

RH 未由本项目证明。
