# 非临界零点与素数超额（\(K=\mathbb Q\)）

第八个月第 3 周（W08-09、W08-10、W08-11）。日期：2026-12-19（实际执行）。任务单：[`Month08_Week03.md`](../../MonthlyPlans/Month08_Week03.md)。Lean：`ATNP/NumberTheory/PrimeExcess.lean`。

**状态标注。**

| 标注 | 含义 |
|---|---|
| **Lean 已证** | 本项目 Lean 定理，只依赖标准三公理 |
| **手写证明** | 本文给出完整论证，未形式化 |
| **手写草图** | 本文给出论证思路，有未写出的细节，列在旁边 |
| **文献，未核对** | 引自文献，本项目未核对原文证明 |
| **外部声称** | `openai/math @ d8a83e95` 中的声明；本项目只读了陈述（「外部声明已读」）或核对了声明与证明文本的存在（「本项目机械核对」），均未做独立数学验证 |
| **条件化** | 在列出的未证假设下成立 |

**第 4 周复审（2026-12-20，A−，修改后通过；[`Audit/Month08_Week04.md`](../../../Audit/Month08_Week04.md) §八）。** 块引理 3.3（四步）、命题 E′、命题 S 的手写证明通过复审；E′、S 仍条件化于 H1(\(\mathbb Q\))，S ⇒ `BandExcess` 仍条件化于外部 `RoundStatement`。复审指出：外部 `primeWeight` 在 \(K=\mathbb Q\) 时是否恰为 `dLog` 仍需核实（P42）；本项目的权重界不能自动说明两个权重对象相同。

**第 4 周审核后修订（2026-12-20，依据第 4 周审核 B+ 有条件通过）。** 引理 3.3 第 4 步改为 \(\ell=\min(\tau/\Lambda,L_1/2)\)，补端点分情形论证与逐步自查；命题 E′、S 按修订复查（结论不变）；补单项情形的有效常数与非有效性的影响；新增 §3.8 外部输入 H1(\(\mathbb Q\)) 与 `RoundStatement` 的核对。

**第 4 周修订（2026-12-19，依据第 3 周审核 B+ 有条件通过）。** §2.4、§3 重写：原命题 E 的证明量词方向错误，已撤回（§3.7）；以固定尺度、对伸缩参数的块引理（§3.3）给出命题 E′（§3.4）与命题 S（§3.5，\(\mathbb Q\) 的 `Selects` 结论，条件化于 H1(\(\mathbb Q\))）；新增 §2.5 区分 Landau 与 Gaussian 两条路线。下方结论表已按修订更新。

记号：\(\rho=\beta+i\gamma\) 为 \(\zeta\) 的非平凡零点，\(m_\rho\) 为其重数；\(T=\log X\)。

---

## 结论

| 问题（计划 §4.3 / 审核六） | 回答 |
|---|---|
| 非临界零点能否导出所需的素数超额？ | **频繁意义下能**：Landau–Ingham 定理给出 \(\psi(x)-x\ge c\,x^{\beta_0}\) 对无穷多个 \(x\) 成立（文献，未核对）。**外部所需形式（每个大尺度上、一族伸缩上同时成立、阈值约 \(X^{-1/2}\)）本项目没有无条件证明**。第 4 周修订：在 H1(\(\mathbb Q\))（外部 `Gaussian.Explicit` 对 \(\mathbb Q\) 的实例，未复核）下，命题 E′ 与命题 S 给出这一形式（手写证明，经第 4 周复审通过（2026-12-20，A−；审核者阅读复核，未形式化）；§3.4、§3.5）。第 3 周的命题 E 证明有误，已撤回（§3.7） |
| 显式公式中的零点贡献是否有稳定的正向下界？ | **逐点没有**。一对共轭零点贡献 \(2x^\beta|\rho|^{-1}\cos(\gamma\log x-\arg\rho)\)，在对数尺度上一半时间为负（§2.1）。稳定的只有「固定尺度下、伸缩参数的一族区间上的正下界」（§3.3–§3.4，条件化） |
| 其他零点是否会抵消？ | 在给定 \(x\) 上无法排除（§2.2）。Landau 型定理用解析论证绕开逐点抵消，但只给「无穷多个 \(x\)」。外部 Gaussian 公式只涉及一个有限极点集 \(S\)；在固定 \(T\) 的 \(u\) 变量中，\(S\) 中不同零点的项线性无关，抵消只可能发生在个别 \(u\) 上，块引理保证每块都有不被抵消的区间（§2.4、§3.3） |
| 是否需要平滑权重与区间平均？ | **需要**。Landau 型结论不需要光滑，但不控制尺度。要在每个大尺度上得到超额，需要方差 \(\propto\log X\) 的 Gaussian 光滑（使有关极点有限）和对伸缩参数 \(u\) 的逐块选取（§3.3–§3.5） |
| 误差项能否严格控制？ | 条件化地能：在 H1 下误差只有 \(X^{-1/2+5\delta}\)，对 \(|u|\le\delta T\) 一致；H1 的有限集 \(S\) 不需要尾部估计（外部声称；第 3 周「需要零点计数 P11」的说法已更正，§2.4） |
| 超额是否与外部权重一致？ | 是。外部 \(K=\mathbb Q\) 时的权重 \(w(p)=\frac{p-1}{p^2}\log p\)，其 Dirichlet 级数 \(D(z)=\sum_pw(p)p^{1-z}\) 在 \(\Re z>\tfrac12\) 上的极点恰为 \(z=1\)（留数 1）与 \(\zeta\) 的零点（留数 \(-m_\rho\)）（§1.3，手写证明，依赖 \(\zeta'/\zeta\) 的亚纯延拓）。外部要求的「实极点留数和为 0」对 \(\mathbb Q\) 成立：\(\zeta\) 在 \((0,1)\) 中没有零点（§1.4，手写证明） |
| 参数能否与后续张量构造兼容？ | 指数层面兼容：超额尺度 \(X^{E_0}\)，\(E_0=E_c(\rho_0)\in(-\tfrac12+51\kappa_J,\beta_0-1)\)，高于外部阈值 \(2b/m=2X^{-1/2+51\kappa_J}\)，\(\kappa_J=\frac1{2J+100}\)（\(J\) 充分大；§3.6）。正则带的区间个数 \(\asymp\log m\)、每段长度 \(\ge\ell\)（§3.5） |
| 能否获得统一常数？ | **不能**。\(c,S,L_1,\tau,\ell,c_H\) 依赖 \(\rho_0\)、\(J\) 与 H1 给出的极点集，且块引理是紧性论证，常数不有效；外部陈述也只断言存在（`∃ g c, 0 < c ∧ …`） |
| 是否存在振荡造成的障碍？ | 存在：任何**指定**尺度都可能是负超额；结论只能是「每个大尺度上，在一族（个数 \(\asymp\log m\)、长度有下界的）伸缩区间上」。这是外部 `Selects` 中伸缩带 \(\mathcal H\) 随尺度选取的原因 |

**不得写成**：「存在非临界零点 ⇒ 已得到正素数超额」。本项目 Lean 已证的只有 §5 列出的初等步骤；命题 E′、S 是条件化于 H1(\(\mathbb Q\)) 的手写证明，经第 4 周复审通过（2026-12-20，A−；审核者阅读复核，未形式化），不是 Lean 定理，也不是无条件定理。

---

## 1. 计数函数（W08-09）

### 1.1 定义

| 函数 | 定义 | 含素数幂 | 光滑 | Lean |
|---|---|---|---|---|
| \(\psi(x)\) | \(\sum_{n\le x}\Lambda(n)\) | 是 | 否 | Mathlib `Chebyshev.psi` |
| \(\theta(x)\) | \(\sum_{p\le x}\log p\) | 否 | 否 | Mathlib `Chebyshev.theta` |
| 权重 \(w(p)\) | \(\frac{p-1}{p^2}\log p\)（外部 `dLog`；\(K=\mathbb Q\)、Frobenius 类平凡、质量 1） | 否 | — | `ATNP.mertensWeight` |
| 窗口和 | \(\sum_{p:\ |\log p-T+u|\le R}w(p)\,W(\log p-T+u)\) | 否 | 是（\(W\) 非负、1-Lipschitz） | 不定义 |
| Gaussian 光滑和 | 外部 `Gaussian.Explicit` 中的右端 | 否 | 是 | 不定义 |

误差项：\(\psi(x)-x\)、\(\theta(x)-x\)；窗口和减去主项 \(b\cdot r(1)\)（外部记号，\(r(1)=1/d=1\)）。参数：\(X\to\infty\)，即 \(T\to\infty\)。

不同计数函数之间不直接交换结论。唯一在 Lean 中完成的交换是 \(\psi\to\theta\)（§1.2）。

### 1.2 素数幂：\(\psi\) 与 \(\theta\)

\(0\le\psi(x)-\theta(x)\le2\sqrt x\log x\)（\(x\ge1\)；Mathlib `Chebyshev.theta_le_psi`、`Chebyshev.psi_sub_theta_le`）。因此当 \(\beta>\tfrac12\) 时，素数幂对 \(x^\beta\) 尺度的超额可以忽略：

- \(\psi\) 的频繁超额 \(c\,x^\beta\) ⇒ \(\theta\) 的频繁超额 \(c'x^\beta\)，任意 \(c'<c\)（**Lean 已证**：`thetaExcess_of_psiExcess`）；
- \(\psi\) 的频繁亏损 ⇒ \(\theta\) 的频繁亏损，常数不变（**Lean 已证**：`thetaDeficit_of_psiDeficit`）。

但素数幂与外部阈值同阶：外部阈值约 \(X^{-1/2+O(1/J)}\)（相对窗口质量），而 \(\psi-\theta\) 的相对量级是 \(X^{-1/2}\log X\)。所以在外部阈值层面，「含不含素数幂」**不能**忽略；外部权重只取素数，素数平方的贡献进入 \(D(z)\) 的解析部分（§1.3），不在阈值上与超额竞争。

### 1.3 权重的 Dirichlet 级数（手写证明，依赖 \(\zeta'/\zeta\) 的延拓）

记 \(G(z)=\sum_p\log p\,p^{-z}\)，\(H(z)=\sum_p\sum_{k\ge2}\log p\,p^{-kz}\)。则 \(-\zeta'(z)/\zeta(z)=G(z)+H(z)\)（\(\Re z>1\)），且 \(H\) 在 \(\Re z>\tfrac12\) 上绝对收敛、解析（\(\sum_p\log p\,p^{-2\sigma}/(1-p^{-\sigma})<\infty\) 对 \(\sigma>\tfrac12\)）。于是
\[
D(z)=\sum_pw(p)\,p^{1-z}=\sum_p\Big(1-\frac1p\Big)\log p\;p^{-z}=G(z)-G(z+1),
\]
\(G(z+1)\) 在 \(\Re z>0\) 解析，故在 \(\Re z>\tfrac12\) 上
\[
D(z)=-\frac{\zeta'}{\zeta}(z)-H(z)-G(z+1)
\]
是亚纯延拓，只有单极点：\(z=1\) 处留数 \(+1\)，零点 \(\rho\) 处留数 \(-m_\rho\)。另：\(0\le w(p)\le\log p/p\)（**Lean 已证**：`mertensWeight_nonneg`、`mertensWeight_le`）。

这与外部 `PrimeAnalytic w r 1` 的字段逐条对应（外部声明已读）：`hasResidues`（上式）、`boundary`（\(\Re z=1\) 上只有 \(z=1\)，即 \(\zeta\) 在 \(\Re z=1\) 无零点——文献，经典；Mathlib 的对应陈述本周未检索）、`nonneg`、`le`。本项目**没有**在 Lean 中构造这个延拓。

### 1.4 \(\zeta\) 在 \((0,1)\) 中无实零点（手写证明）

对 \(0<\sigma<1\)，\((1-2^{1-\sigma})\zeta(\sigma)=\eta(\sigma)=\sum_{n\ge1}(-1)^{n-1}n^{-\sigma}\)。\(\eta(\sigma)\) 是项递减趋于 0 的交错级数，故 \(\eta(\sigma)\ge1-2^{-\sigma}>0\)；而 \(1-2^{1-\sigma}<0\)。所以 \(\zeta(\sigma)<0\)。

因此外部 `Selects` 的前提「\(\tfrac12<x<1\) 的实极点处留数和为 0」对 \(K=\mathbb Q\)（单个 \(g\)）成立：那里没有极点。这一前提的作用见 §3.3：它保证支配三角多项式没有零频项。

## 2. 零点贡献（W08-10）

### 2.1 单对零点的振荡

截断显式公式（von Mangoldt；文献；本项目 `ATNP/Weil/ExplicitFormula.lean :: ExplicitFormulaStatement` 仍为未证 `Prop`，P6）：
\[
\psi_0(x)=x-\sum_\rho\frac{x^\rho}\rho-\log2\pi-\tfrac12\log(1-x^{-2}).
\]
一对共轭零点的贡献为
\[
-\frac{x^\rho}{\rho}-\frac{x^{\bar\rho}}{\bar\rho}=-\frac{2x^\beta}{|\rho|}\cos(\gamma\log x-\arg\rho).
\]
它在 \(\log x\) 上以周期 \(2\pi/\gamma\) 变号，正负各占一半。**单个零点不给出任何尺度上的稳定正超额。**

### 2.2 其他零点

零点和条件收敛（按 \(|\gamma|\le T\) 截断取极限）。在给定 \(x\)，其余零点的贡献之和可以与 \(\rho_0\) 的贡献同阶且反号：若 \(\Theta=\sup_\rho\beta>\beta_0\)，其他零点甚至量级更大；若上确界不被取到，可能有无穷多个 \(\beta\) 趋于 \(\Theta\) 的零点，不存在有限的支配族。在不知道零点配置的前提下，逐点抵消无法排除。

### 2.3 Landau–Ingham 振荡定理（文献，未核对）

**定理**（Montgomery–Vaughan, *Multiplicative Number Theory I*, §15.1，定理编号未核对；Ingham 1932）。若 \(\zeta(\rho_0)=0\)，\(\rho_0=\beta_0+i\gamma_0\)，则
\[
\limsup_{x\to\infty}\frac{\psi(x)-x}{x^{\beta_0}}\ge\frac1{|\rho_0|},\qquad\liminf_{x\to\infty}\frac{\psi(x)-x}{x^{\beta_0}}\le-\frac1{|\rho_0|}.
\]

- **所需工具**：\(\zeta'/\zeta\) 的亚纯延拓；Mellin 变换与 Fejér 核（或 Landau 关于定号函数 Mellin 变换的奇点定理）。不需要零点计数，不需要显式公式。
- **Mathlib v4.37.0 现状**：无 Landau 定理（全库检索 `Landau`、`Pringsheim`：`NumberTheory` 与 `Analysis/Complex` 下无匹配）。本项目把它写成**未证 `Prop`** `ATNP.LandauOscillationStatement`。
- **结论的强度**：「对无穷多个 \(x\)」。不控制这些 \(x\) 的位置，不保证任何指定尺度、任何指定区间内有超额；也不给出超额集合的密度。

### 2.4 Gaussian 光滑：固定尺度下的两变量主导项（第 4 周修订）

> 第 3 周版本把主导项写成单变量三角多项式 \(P(T)\)，并对 \(T\) 使用正密度引理。第 3 周审核指出：命题 E 需要的是**固定 \(T\)、对伸缩参数 \(u\)** 的正密度，二者量词方向不同。本节改写为两变量形式；原命题 E 撤回（§3.7）。

**输入 H1（外部声明已读）。** 外部 `ERH/Primes/Gaussian/Spec.lean :: Gaussian.Explicit` 的陈述（`Primes/Gaussian/Proof.lean` 声称证明，本项目未复核）：对 \(0<\delta<\tfrac1{1000}\)、满足 \(\tfrac12+10\delta<\Re\rho<1\) 且 \(r(\rho)\ne0\) 的 \(\rho\)，对一切充分小的 \(c>0\)，存在有限集 \(S\ni\rho\)（共轭封闭，\(S\subset\{\tfrac12<\Re z<1\}\)，\(S\) 上 \(r\ne0\)），使对每个周期 \(b_E>0\) 存在 \(A\)（\(S\) 上 \(A\ne0\)，\(A(\bar z)=\overline{A(z)}\)），并且对一切充分大的 \(T\) 存在权 \(W\)（非负、1-Lipschitz、沿 \(b_E\) 平移求和 \(\le1\)），使对一切 \(|u|\le\delta T\)、\(R\ge\delta T/10000\)：
\[
\sum_pw(p)\,W(\log p-T+u)\,\mathbf 1_{|\log p-T+u|\le R}\ \ge\ b_E\,\Re r(1)+\underbrace{\sum_{z\in S}\Re\Big(r(z)A(z)\,e^{(z-1)(T-u)+\frac{cT}2(z-1)^2}\Big)}_{=:M_T(u)}-e^{(-\frac12+5\delta)T}.
\]
**H1(\(\mathbb Q\))** 指：上式对单元素族、\(w(p)=\frac{p-1}{p^2}\log p\)、\(r\) 为 §1.3 中 \(D\) 的留数函数（\(r(1)=1\)，\(r(\rho)=-m_\rho\)，其余为 0）成立。

**对第 3 周的更正。** 外部公式中的 \(S\) 是**一个固定的有限集**（外部文档：固定高度的矩形围道，「No zero-counting estimate … is needed」，外部声称）。所以在 H1 的形式下**没有尾部估计**；第 3 周 §2.4 第 3 步「尾部需要零点计数（P11）」是本项目自己的路线，不是外部路线的需要。H1 本身是否成立仍未证（P42）。

**两变量展开（手写证明，初等计算）。** 记 \(z=\beta+i\gamma\)，\(\lambda_z=1-\beta\in(0,\tfrac12)\)，\(a_z=r(z)A(z)\)。由 \(z-1=-\lambda_z+i\gamma\)：
\[
\Re\Big(a_z\,e^{(z-1)(T-u)+\frac{cT}2(z-1)^2}\Big)=|a_z|\,e^{E_c(z)T}\,e^{\lambda_zu}\cos\big(\gamma u-\theta_z(T)\big),\qquad \theta_z(T)=\omega_zT+\arg a_z,
\]
其中 \(E_c(z)=(\beta-1)+\frac c2\big((1-\beta)^2-\gamma^2\big)\)，\(\omega_z=\gamma(1-c(1-\beta))\)。

- \(S\) 中没有实点：\(S\) 上 \(r\ne0\)，而 \(r(x)=0\)（\(x\in(\tfrac12,1)\) 实数，§1.4）。
- \(r\)、\(A\) 共轭对称，\(z\) 与 \(\bar z\) 的项相等。记 \(S^+=\{z\in S:\gamma>0\}\)，则
\[
M_T(u)=2\sum_{z\in S^+}|a_z|\,e^{E_c(z)T+\lambda_zu}\cos\big(\gamma_zu-\theta_z(T)\big).
\]

审核指出的两点在此形式中都显式可见：

1. **固定 \(u\)、变化 \(T\)**：频率为 \(\omega_z\)，振幅指数为 \(E_c(z)\)。第 3 周的引理处理的是这一方向。
2. **固定 \(T\)、变化 \(u\)**：频率为 \(\gamma_z\)，振幅含 \(e^{\lambda_zu}\)，不同零点增长速度不同。命题 E 需要的是这一方向，由 §3.3 的块引理处理。

**不同零点不会合并（取代 H2）。** \(S^+\) 中不同的 \(z\) 给出不同的数对 \((\lambda_z,\gamma_z)\)。在 \(u\) 变量中，函数 \(e^{\lambda_zu}\cos\gamma_zu\)、\(e^{\lambda_zu}\sin\gamma_zu\) 线性无关（§3.3 第 1 步），所以系数不会合并抵消。第 3 周的通用性条件 H2 来自 \(T\) 变量中频率 \(\omega_z\) 可能重合；在固定 \(T\) 的 \(u\) 变量表述中**不再需要**。

### 2.5 两条路线分开（审核八.4）

| | Landau 路线（§2.3） | Gaussian 路线（§2.4、§3） |
|---|---|---|
| 输入 | \(\zeta'/\zeta\) 的延拓；Landau 型奇点定理（文献，未核对；Lean 中为未证 `Prop`） | H1（外部 `Gaussian.Explicit` 对 \(\mathbb Q\) 的实例；外部声称，本项目未复核） |
| 结论的量词 | \(\exists^\infty x\)：\(\psi(x)-x\ge c\,x^{\beta_0}\)（频繁） | \(\forall^\infty T\)：每个块内存在长度 \(\ge\ell\) 的 \(u\)-区间，在其上光滑窗口和有超额（逐尺度） |
| 控制尺度 | 否 | 是 |
| 光滑 | 否 | 方差 \(cT\) 的 Gaussian |
| Lean | `LandauOscillationStatement`、`thetaOscillation_of_landau` | 无（审核八.5：暂不接入） |

两条路线的结论互不推出，本文不混用：§3 的任何一步都不使用 Landau 定理；`PrimeExcess.lean` 中的 Landau 条件化推论也不被 §3 引用。

## 3. 可利用形式（W08-11；第 4 周修订）

### 3.1 外部所需的形式与参数对应（外部声明已读）

- `Smoothed b m q H d w`（`Round/Statement.lean`）：存在非负、1-Lipschitz、沿 \(\log q\) 平移求和 \(\le1\) 的 \(W\)，使对一切 \(s\in H\)：\(\frac{\log q}d+\frac{2b}m\le\sum_pw(p)\,W(\log p-\log X+\log s)\mathbf 1_{|\log p-\log X+\log s|\le\frac{\log b}2}\)，\(X=m^2b^{100}\)。
- `RegularH b m c H`（`Scale.lean`）：\(H\subset[1/b,b]\)；区间个数在 \(c\log m\) 与 \(c^{-1}\log m\) 之间；每段对数长度 \(\ge c\)。`Band`（`Band.lean`）：有限个非退化闭区间，允许端点相接。外部注释说明 Lean 版去掉了论文中「未使用的」正则条件（如间隙长度下界），本文只对 Lean 版陈述。
- `Selects`：在 H1 与若干留数条件下，\(\forall^\infty J\)、\(\forall q>1\)、\(\exists g,c>0\)、\(\forall^\infty b\)：\(\exists H\)，`RegularH b m c H ∧ Smoothed b m q H d (w g)`，\(m=b^J\)。

**参数对应。** \(T=\log X=(2J+100)\log b\)，\(u=\log s\)，\(\log m=J\log b\)。记 \(\kappa_J=\frac1{2J+100}\)，则 \(\log b=\kappa_JT\)；截断 \(R=\frac{\log b}2=\frac{\kappa_J}2T\)；阈值 \(\frac{2b}m=2e^{-(J-1)\log b}=2e^{(-\frac12+51\kappa_J)T}\)。H1 的周期取 \(b_E=\log q\)，主项 \(b_E\,r(1)=\log q\)，对应 \(d=1\)。

### 3.2 单变量正密度引理（手写证明；只作 §3.3 的工具）

**引理 3.2.** 设 \(P(t)=\sum_{j=1}^na_j\cos(\omega_jt+\phi_j)\)，\(\omega_j>0\) 两两不同，\(a=(a_j)\ne0\)。令 \(A=\sum_j|a_j|\)，\(Q=\tfrac12\sum_ja_j^2>0\)，\(\tau=Q/(16A)\)。则存在 \(L_0\)，使对一切 \(t_0\in\mathbb R\) 与 \(L\ge L_0\)：
\[
\big|\{t\in[t_0,t_0+L]:P(t)\ge\tau\}\big|\ \ge\ \frac{Q}{16A^2}\,L.
\]

**证明.** 记 \(\langle f\rangle=\frac1L\int_{t_0}^{t_0+L}f\)。对 \(\omega>0\) 有 \(|\langle\cos(\omega t+\phi)\rangle|\le\frac2{\omega L}\)。

1. \(|\langle P\rangle|\le\frac{2A}{\omega_{\min}L}\)。
2. 展开 \(P^2\)：除常数项 \(Q\) 外所有项频率非零（\(\omega_j\) 两两不同），故 \(|\langle P^2\rangle-Q|\le C_P/L\)。
3. 两个估计与 \(t_0\) 无关。取 \(L_0\) 使 \(L\ge L_0\) 时 \(|\langle P\rangle|\le\frac Q{4A}\)、\(\langle P^2\rangle\ge\frac Q2\)。
4. \(|P|\le A\) 给出 \(\langle|P|\rangle\ge\frac Q{2A}\)，于是 \(\langle P_+\rangle=\tfrac12(\langle|P|\rangle+\langle P\rangle)\ge\frac Q{8A}\)。
5. 令 \(M=\{P\ge\tau\}\cap[t_0,t_0+L]\)，则 \(\langle P_+\rangle\le\frac{|M|}LA+\tau\)，故 \(\frac{|M|}L\ge\frac Q{16A^2}\)。∎

**适用范围（审核四）。** 这是关于**单个变量**的平均。它不能直接用于「固定 \(T\)、对 \(u\)」的问题，因为 \(u\) 方向的振幅含 \(e^{\lambda_zu}\)。本文只在 §3.3 第 2 步中、对**同一个 \(\lambda\)** 的那组项使用它（那里振幅因子是公共的，可以提出）。

### 3.3 块引理（手写证明，第 4 周新增）

**引理 3.3（块引理）.** 设 \((\lambda_j,\gamma_j)_{j=1}^n\) 两两不同，\(\lambda_j\in\mathbb R\)，\(\gamma_j>0\)。则存在 \(L_1>0\)、\(\tau>0\)、\(\ell\in(0,L_1/2]\)，使对一切 \(b\in[0,1]^n\)（\(\max_jb_j=1\)）与一切 \(\theta\in\mathbb R^n\)，函数
\[
f_{b,\theta}(v)=\sum_{j=1}^nb_j\,e^{\lambda_jv}\cos(\gamma_jv-\theta_j)
\]
在 \([0,L_1]\) 的某个长度为 \(\ell\) 的闭区间上处处 \(\ge\tau\)。

**证明.**

1. **线性无关.** 令 \(V=\operatorname{span}_{\mathbb R}\{e^{\lambda_jv}\cos\gamma_jv,\ e^{\lambda_jv}\sin\gamma_jv\}_j\)。这 \(2n\) 个函数是 \(e^{(\lambda_j\pm i\gamma_j)v}\) 的实部与虚部；由于 \(\gamma_j>0\) 且数对两两不同，\(2n\) 个复指数 \(\lambda_j\pm i\gamma_j\) 两两不同，指数函数线性无关，故这 \(2n\) 个实函数线性无关。\(f_{b,\theta}\) 的坐标为 \((b_j\cos\theta_j,\,b_j\sin\theta_j)_j\)，因某个 \(b_j=1\) 而非零，所以 \(f_{b,\theta}\in V\setminus\{0\}\)。
2. **\(V\) 中非零元在长区间上必取负值.** 断言：存在 \(L_1\)，使每个 \(\varphi\in V\setminus\{0\}\) 满足 \(\min_{[0,L_1]}\varphi<0\)。反设对每个 \(L\) 有坐标单位化的 \(\varphi_L\ge0\) 于 \([0,L]\)。取 \(L\to\infty\) 的子列，坐标收敛到单位向量，对应 \(\varphi\ne0\) 且 \(\varphi\ge0\) 于 \([0,\infty)\)（逐点极限）。令 \(\lambda^*\) 为 \(\varphi\) 中系数非零的最大 \(\lambda\)。则 \(e^{-\lambda^*v}\varphi(v)=P(v)+\varepsilon(v)\)，其中 \(P\) 是 \(\lambda_j=\lambda^*\) 那组项（各 \(\gamma_j\) 两两不同、均 \(>0\)）组成的非零三角多项式，\(|\varepsilon(v)|\le Ce^{-\mu v}\)，\(\mu>0\)。对 \(-P\) 用引理 3.2：在任意足够长的窗口中有 \(v\) 使 \(-P(v)\ge\tau_P>0\)。取窗口起点使 \(Ce^{-\mu v}<\tau_P/2\)，得 \(\varphi(v)<0\)，矛盾。
3. **紧性.** \(K=\{b\in[0,1]^n:\max_jb_j=1\}\times(\mathbb R/2\pi\mathbb Z)^n\) 紧，\((b,\theta,v)\mapsto f_{b,\theta}(v)\) 连续，故 \(m(b,\theta)=\max_{[0,L_1]}f_{b,\theta}\) 在 \(K\) 上连续。对 \(\varphi=-f_{b,\theta}\in V\setminus\{0\}\) 用第 2 步：\(m(b,\theta)>0\)。所以 \(\min_Km=:2\tau>0\)。
4. **Lipschitz（第 4 周审核后修订）.** 对 \(v\in[0,L_1]\)，
   \[
   |f_{b,\theta}'(v)|=\Big|\sum_jb_je^{\lambda_jv}\big(\lambda_j\cos(\gamma_jv-\theta_j)-\gamma_j\sin(\gamma_jv-\theta_j)\big)\Big|\le\Lambda:=\sum_je^{|\lambda_j|L_1}(|\lambda_j|+\gamma_j),
   \]
   用到 \(0\le b_j\le1\) 与 \(e^{\lambda_jv}\le e^{|\lambda_j|L_1}\)。\(\Lambda\) 只依赖数对与 \(L_1\)。令
   \[
   \ell=\min\Big(\frac\tau\Lambda,\ \frac{L_1}2\Big).
   \]
   \(f_{b,\theta}\) 在紧区间 \([0,L_1]\) 上连续，取最大值点 \(v^*\in[0,L_1]\)，\(f_{b,\theta}(v^*)=m(b,\theta)\ge2\tau\)。分两种情形取闭区间 \(I\)：
   - \(v^*\le L_1/2\)：\(I=[v^*,v^*+\ell]\)。左端 \(\ge0\)，右端 \(\le L_1/2+L_1/2=L_1\)。
   - \(v^*>L_1/2\)：\(I=[v^*-\ell,v^*]\)。左端 \(>L_1/2-L_1/2=0\)，右端 \(\le L_1\)。

   两种情形都有 \(I\subset[0,L_1]\)、\(|I|=\ell\)、\(v^*\in I\)。对 \(v\in I\)（含端点），由中值定理 \(|f_{b,\theta}(v)-f_{b,\theta}(v^*)|\le\Lambda|v-v^*|\le\Lambda\ell\le\tau\)，故 \(f_{b,\theta}(v)\ge2\tau-\tau=\tau\)。∎

   *修订说明.* 原文取 \(\ell=\min(\tau/\Lambda,L_1)\)，并称两侧之一可容纳长度 \(\ell\) 的区间。这不总成立：例如 \(v^*=L_1/2\)、\(\ell=L_1\) 时两侧都只有 \(L_1/2\)。改为 \(\ell\le L_1/2\) 后，\(v^*\) 的两侧中较长的一侧长度 \(\ge L_1/2\ge\ell\)（第 4 周审核三）。

**要点.**

- 常数 \(L_1,\tau,\ell\) 只依赖数对 \((\lambda_j,\gamma_j)\)，对振幅比例 \(b\) 与相位 \(\theta\) **一致**。不同零点的增长速度 \(e^{\lambda_jv}\) 不同，这一点由「在每块内按最大振幅归一化、对一切比例 \(b\) 一致」吸收（§3.4）。
- 常数**不有效**：第 2、3 步是紧性论证，不给出 \(L_1,\tau\) 的数值。

**逐步自查（第 4 周审核后；本项目自查，不是独立审核）.**

| 步 | 用到的事实 | 检查结果 |
|---|---|---|
| 1 | \(e^{\mu_kv}\)（\(\mu_k\) 两两不同的复数）在任意区间上线性无关；\(\gamma_j>0\) 与数对两两不同保证 \(2n\) 个 \(\lambda_j\pm i\gamma_j\) 两两不同 | 成立。\(\gamma_j=0\) 时 \(\sin\) 项恒为 0，结论失败（`GainComparison.md` §4.1 的数值检查有显式反例） |
| 2 | 坐标单位球紧；逐点极限保持 \(\ge0\)（对固定 \(v\)，\(L\ge v\) 后 \(\varphi_L(v)\ge0\)）；最大 \(\lambda\) 组 \(P\not\equiv0\)（由 \(\lambda^*\) 的定义与第 1 步）；对 \(-P\) 用引理 3.2（同一 \(\lambda\)，振幅因子公共） | 成立。引理 3.2 对 \(-P\) 适用：\(-P\) 仍是频率两两不同、全为正的余弦和，只是相位平移 \(\pi\) |
| 3 | \((b,\theta,v)\mapsto f\) 连续；\(m(b,\theta)=\max_{[0,L_1]}f\) 在紧集 \(K\) 上连续，最小值可达；第 2 步给出 \(m>0\) | 成立。\(\max b=1\) 的约束使 \(K\) 不含 \(b=0\)，这是 \(m>0\) 一致的关键 |
| 4 | 导数界 \(\Lambda\)；最大值点存在；\(\ell\le L_1/2\) 时区间可放入 \([0,L_1]\)；闭区间端点 | 修订后成立（见上） |

**常数的有效性.** 第 2、3 步是紧性论证，\(L_1,\tau\) 不给出数值，\(\ell\) 随之不有效。

- 单项情形可以有效：\(n=1\)，\(f=e^{\lambda v}\cos(\gamma v-\theta)\)。取 \(L_1=2\pi/\gamma\)。在任一长度为一个周期的区间中，\(\{\cos(\gamma v-\theta)\ge\tfrac12\}\) 至少含一段长度 \(\ge\pi/(3\gamma)\) 的闭区间：该集合是长度 \(2\pi/(3\gamma)\) 的弧，被区间端点至多切成两段。在其上 \(f\ge\tfrac12e^{-|\lambda|L_1}\)。故可取 \(\tau=\tfrac12e^{-2\pi|\lambda|/\gamma}\)，\(\ell=\pi/(3\gamma)\le L_1/2\)。（手写证明。）
- \(n\ge2\) 的有效版本需要「指数多项式在区间上的正值下界」的定量形式（例如 Turán–Nazarov 型不等式；文献，未核对），本项目没有做（P51）。
- 对后续构造的影响：
  - 外部 `Selects` 只断言常数存在（`∃ g c`）。抽象比较定理也只用「有界 / 任意大」。所以非有效常数不影响逻辑链条。
  - 但非有效常数使任何数值核对都不可能，也使 \(J_0\)、\(c_H\) 无法显式给出。若后续需要显式的尺度门槛，这里是缺口。

### 3.4 命题 E′：固定尺度、对伸缩参数（条件化；取代命题 E）

**命题 E′**（\(K=\mathbb Q\)；条件化于 H1(\(\mathbb Q\))）。设 \(\zeta(\rho_0)=0\)，\(\rho_0=\beta_0+i\gamma_0\)，\(\tfrac12<\beta_0<1\)，\(\gamma_0>0\)（必要时取共轭）。参数依次选取：

1. \(\delta\)：任取 \(0<\delta<\min\big(\tfrac1{1000},\tfrac{\beta_0-1/2}{10}\big)\)。
2. \(c\)：取 \(c>0\) 足够小，使 H1 对 \((\delta,\rho_0,c)\) 适用，且 \(E_0:=E_c(\rho_0)>-\tfrac12+5\delta\)。（可行：\(c\to0^+\) 时 \(E_c(\rho_0)\to\beta_0-1>-\tfrac12+10\delta\)。）
3. \(S\)：由 H1 给出；\(S^+\)、\((\lambda_z,\gamma_z)_{z\in S^+}\) 随之确定。
4. \(L_1,\tau,\ell\)：对 \((\lambda_z,\gamma_z)_{z\in S^+}\) 用引理 3.3。只依赖 \(S\)，不依赖 \(b_E\)、\(A\)、\(T\)。
5. \(b_E>0\) 与 \(A\)：由 H1 给出；令 \(a_*=|r(\rho_0)A(\rho_0)|>0\)。

**结论.** 存在 \(T_0\)，使对一切 \(T\ge T_0\)（\(W\) 取 H1 在 \(T\) 处给出的权）与一切整数 \(k\ge0\)（\((k+1)L_1\le\delta T\)），存在闭区间 \(I_k\subset[kL_1,(k+1)L_1]\)，\(|I_k|=\ell\)，对一切 \(u\in I_k\)、\(R\ge\delta T/10000\)：
\[
\sum_pw(p)\,W(\log p-T+u)\,\mathbf 1_{|\log p-T+u|\le R}-b_E\ \ge\ 2\tau a_*\,e^{E_0T}-e^{(-\frac12+5\delta)T}\ \ge\ \tau a_*\,e^{E_0T}.
\]
特别地，对 \(L_1\le L\le\delta T\)，\([0,L]\) 中这样的 \(u\) 的测度 \(\ge\ell\lfloor L/L_1\rfloor\ge\frac{\ell}{2L_1}L\)。

**证明.** 取 \(T\) 大于 H1 的门槛。对块 \(k\) 写 \(u=kL_1+v\)，\(v\in[0,L_1]\)。由 §2.4，
\[
M_T(kL_1+v)=2N_k\,f_{b^{(k)},\theta^{(k)}}(v),\quad N_k=\max_{z\in S^+}|a_z|e^{E_c(z)T+\lambda_zkL_1},\quad b^{(k)}_z=\frac{|a_z|e^{E_c(z)T+\lambda_zkL_1}}{N_k},\quad \theta^{(k)}_z=\theta_z(T)-\gamma_zkL_1 .
\]
\(b^{(k)}\in[0,1]^{S^+}\) 且最大分量为 1。引理 3.3 给出 \(I\subset[0,L_1]\)，\(|I|=\ell\)，其上 \(f\ge\tau\)；令 \(I_k=kL_1+I\)。由于 \(\lambda_{\rho_0}>0\)、\(k\ge0\)，\(N_k\ge a_*e^{E_0T}\)，故 \(I_k\) 上 \(M_T\ge2\tau a_*e^{E_0T}\)。又 \(|u|\le(k+1)L_1\le\delta T\)，H1 适用，且其误差项对这些 \(u\) 一致。最后一个不等式在 \(E_0>-\tfrac12+5\delta\) 下对大 \(T\) 成立。∎

**第 4 周审核后复查.** 证明只用到引理 3.3 的结论「存在 \(I\subset[0,L_1]\)、\(|I|=\ell\)，其上 \(f\ge\tau\)」。修订只把 \(\ell\) 的上界从 \(L_1\) 收紧到 \(L_1/2\)，\(I\subset[0,L_1]\) 仍成立，故 \(I_k=kL_1+I\subset[kL_1,(k+1)L_1]\) 与 \(|u|\le(k+1)L_1\le\delta T\) 不变。测度估计 \(\ell\lfloor L/L_1\rfloor\ge\frac{\ell}{2L_1}L\)（\(L\ge L_1\) 时 \(\lfloor y\rfloor\ge y/2\)）不受影响。

**审核八.1–八.2 的对照.**

| 审核要求 | 处理 |
|---|---|
| 主导项写成 \(P_T(u)\) | \(M_T(u)\)，§2.4 |
| 分别展开 \(T\)、\(u\) 的振幅与相位 | §2.4：振幅 \(e^{E_c(z)T}\cdot e^{\lambda_zu}\)，相位 \(\omega_zT\) 与 \(\gamma_zu\) |
| 对固定 \(T\) 一致的正密度 | 引理 3.3 的常数与 \(T\)、\(k\) 无关 |
| 不同零点项随 \(u\) 变化的抵消 | 线性无关（引理 3.3 第 1 步）+ 对一切振幅比例一致（第 3 步） |
| 误差项对整个 \(u\) 区间一致 | H1 的误差项对 \(|u|\le\delta T\) 一致；\(S\) 有限，没有尾部 |
| \(\delta\)、\(E^*\)、\(\eta\) 的量词与约束 | \(\delta\) 是自由参数，先于 \(c\) 选取，约束 \(\delta<\min(\frac1{1000},\frac{\beta_0-1/2}{10})\) 来自 H1；\(c\) 依赖 \(\delta\)；指数用 \(E_0=E_c(\rho_0)\)，约束 \(E_0>-\frac12+5\delta\)。不再需要第 3 周的 \(E^*\) 与尾部参数 \(\eta\)（没有尾部） |

### 3.5 正则伸缩带与 \(\mathbb Q\) 的 `Selects` 结论（命题 S；条件化，手写证明）

**命题 S.** 假设 H1(\(\mathbb Q\))，且 \(\zeta\) 有零点 \(\rho_0\)，\(\tfrac12<\beta_0<1\)。则外部 `Selects` 的结论对 \(\mathbb Q\) 的单元素族成立：存在 \(J_0\)，使对一切 \(J\ge J_0\) 与一切整数 \(q>1\)，存在 \(c_H>0\)，使对一切充分大的整数 \(b\)（\(m=b^J\)）存在 \(H\) 满足 `RegularH b m c_H H` 与 `Smoothed b m q H 1 w`。

**证明.**

1. **选 \(J_0\).** 要求 \(\kappa_J<\frac1{1000}\) 且 \(\beta_0>\tfrac12+51\kappa_J\)。取 \(\delta=\kappa_J\)，则 \(\delta<\min(\frac1{1000},\frac{\beta_0-1/2}{10})\)。
2. **选 \(c\)、\(S\)、\(A\).** 按命题 E′ 的第 2–5 步，周期 \(b_E=\log q\)，并加强对 \(c\) 的要求为 \(E_0>-\tfrac12+51\kappa_J\)（同样可行）。
3. **构造 \(H\).** 对整数 \(b\)，\(T=(2J+100)\log b\)，\(u\)-范围取 \([0,\log b]=[0,\delta T]\)。块 \(k=0,\dots,K-1\)，\(K=\lfloor\log b/L_1\rfloor\)。命题 E′ 给出 \(I_k=[x_k,x_k+\ell]\subset[kL_1,(k+1)L_1]\)。令 \(H\) 的区间为 \([e^{x_k},e^{x_k+\ell}]\)。
4. **`Band` 与 `RegularH`.**
   - 区间端点为正，且左端点小于右端点。
   - 不同块的区间至多端点相接，满足 `separated`。
   - \(H\subset[1,b]\subset[1/b,b]\)。
   - 个数 \(K\le\frac{\log b}{L_1}=\frac{\log m}{JL_1}\)；\(b\ge e^{2L_1}\) 时 \(K\ge\frac{\log b}{2L_1}=\frac{\log m}{2JL_1}\)。
   - 每段对数长度为 \(\ell\)。

   取 \(c_H=\min\big(\ell,\frac1{2JL_1},JL_1\big)\)，`RegularH` 的四条全部满足。\(c_H\) 依赖 \(J\)，并经 \(S\) 依赖 \(\rho_0\)；不依赖 \(b\)。外部量词 `∀ q, ∃ g c` 允许这一点。
5. **`Smoothed`.** 取 H1 在该 \(T\) 给出的 \(W\)：非负、1-Lipschitz、沿 \(\log q\) 平移求和 \(\le1\)，正是 `Smoothed` 的要求。对 \(s\in H\)：
   - \(u=\log s\in I_k\)，满足 \(|u|\le\delta T\)；
   - 截断 \(R=\frac{\log b}2=\frac{\delta T}2\ge\frac{\delta T}{10000}\)；
   - `Smoothed` 中的和正是 H1 左端。

   由命题 E′，该和 \(\ge\log q+2\tau a_*e^{E_0T}-e^{(-\frac12+5\delta)T}\)。因为 \(E_0>-\tfrac12+51\kappa_J\ge-\tfrac12+5\delta\)，对充分大的 \(b\)，它 \(\ge\log q+2e^{(-\frac12+51\kappa_J)T}=\frac{\log q}1+\frac{2b}m\)。∎

**状态与限度.**

- 命题 S 是**手写证明、条件化于 H1(\(\mathbb Q\))**。H1(\(\mathbb Q\)) 是外部 `Gaussian.Explicit` 对 \(\mathbb Q\) 的实例，外部声称已证，本项目未复核（P42）。
- 命题 S 只给出外部 `Selects` 的**结论形状**。外部要求的另外几项前提，对 \(\mathbb Q\) 由 §1.3、§1.4（手写）给出：\(r(1)=1/d\)、共轭对称、实极点留数和为 0。
- 从 `Smoothed` 到带状超额 `BandExcess` 还需外部 `RoundStatement`（外部声称，本项目未复核）。之后再到频繁超额 `Excess`，本文都没有处理。
- 外部 `RegularH` 是 Lean 版（去掉了论文中的部分正则条件）；论文 Definition `a:regular` 的完整条件本文未核对。
- 引理 3.3 与命题 E′、S 的手写证明经第 4 周复审通过（2026-12-20，A−；审核者阅读复核，未形式化）；常数不有效（P51）。

**第 4 周审核后复查（命题 S 的区间数与正则性）.**

| 条件 | 推导 | 检查结果 |
|---|---|---|
| 区间在 \([1/b,b]\) 内 | \(x_k\ge kL_1\ge0\)，\(x_k+\ell\le(k+1)L_1\le KL_1\le\log b\) | 成立 |
| 非退化、端点为正 | \(\ell>0\)；\(e^{x_k}\ge1\) | 成立 |
| 互不重叠（至多端点相接） | \(x_k+\ell\le(k+1)L_1\le x_{k+1}\) | 成立；\(\ell\le L_1/2\) 时仍可能端点相接（\(x_k=(k+1)L_1-\ell\)、\(x_{k+1}=(k+1)L_1\)），外部 `Band` 允许 |
| 个数上界 \(K\le c_H^{-1}\log m\) | \(K\le\frac{\log b}{L_1}=\frac{\log m}{JL_1}\)；\(c_H\le JL_1\) | 成立 |
| 个数下界 \(K\ge c_H\log m\) | \(y=\frac{\log b}{L_1}\ge1\) 时 \(\lfloor y\rfloor\ge y/2\)，故 \(K\ge\frac{\log m}{2JL_1}\)；\(c_H\le\frac1{2JL_1}\)。条件 \(b\ge e^{L_1}\)（原文写 \(e^{2L_1}\)，更强，也成立） | 成立 |
| 每段对数长度 \(\ge c_H\) | 长度为 \(\ell\)；\(c_H\le\ell\) | 成立。修订后 \(\ell\) 变小，\(c_H\) 随之变小，四条不等式的方向不变 |
| \(u=\log s\) 落在 E′ 的适用范围 | \(u\in I_k\subset[0,\log b]=[0,\delta T]\)，\(\delta=\kappa_J\) | 成立 |
| 截断 | \(R=\frac{\log b}2=\frac{\delta T}2\ge\frac{\delta T}{10000}\) | 成立 |
| 同一个 \(W\) 对 \(H\) 中一切 \(s\) | H1 中 \(W\) 只依赖 \(T\)（即 \(b\)），结论对一切 \(|u|\le\delta T\) 成立 | 成立 |
| 接 `RoundStatement` 的额外前提 | 外部要求 \(J\ge100000\)、\(H\subset[1/b,b]\)、\(0\le w(p)\le\log p/p\)（§3.8）。取 \(J_0\ge10^5\)；权重条件就是本项目 Lean 已证的 `mertensWeight_nonneg`、`mertensWeight_le` | 成立（衔接条件；`RoundStatement` 本身未复核） |

只依赖外部 `RegularH`、`Band` 的 Lean 版陈述（外部声明已读）；论文 Definition `a:regular` 的完整条件仍未核对。

### 3.6 与外部阈值的对照

- 外部阈值：\(\frac{2b}m=2X^{-\frac12+51\kappa_J}\)，\(\kappa_J=\frac1{2J+100}\)。
- 超额：\(\tau a_*X^{E_0}\)，\(E_0=E_c(\rho_0)\in(-\tfrac12+51\kappa_J,\ \beta_0-1)\)。\(J\) 越大，阈值越接近 \(X^{-1/2}\)，对 \(\beta_0\) 的要求 \(\beta_0>\tfrac12+51\kappa_J\) 越弱。这对应外部 `Selects` 的 `∀ᶠ J in atTop`。
- 误差：\(e^{(-\frac12+5\delta)T}\)，\(\delta=\kappa_J\)。

### 3.7 撤回记录：第 3 周的命题 E

第 3 周 §3.2 原文：「在 (H1) Gaussian 显式公式及尾部估计、(H2) 支配三角多项式 \(P\not\equiv0\) 下，存在 \(c,E^*,\delta_1,\kappa,L_0\)，使对一切充分大的 \(T\) 与 \(L_0\le L\le\delta T\)，\(|\{u\in[0,L]:E(T,u)\ge\delta_1e^{E^*T}-R(T)\}|\ge\kappa L\)」；证明引用 §2.4（\(P(T)\)）与单变量正密度引理。

**撤回原因**（第 3 周审核四）：引理是对 \(T\) 的平均，结论却要对 \(u\) 的正密度；\(u\) 方向振幅含 \(e^{\lambda_zu}\)，不是固定系数三角多项式。该证明**不成立**。

**取代**：命题 E′（§3.4）。主要变化：

- 结论改为每个长度 \(L_1\) 的块中有一个长度 \(\ell\) 的区间，由此得到正密度 \(\ell/(2L_1)\)；
- 指数 \(E^*\) 改为 \(E_0=E_c(\rho_0)\)；
- 去掉 H2 与尾部估计；
- H1 改为外部 `Explicit` 的确切形式。

### 3.8 外部输入 H1(\(\mathbb Q\)) 与 `RoundStatement` 的核对（第 4 周审核后）

只读副本 `openai/math @ d8a83e95`，路径前缀 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Primes/`。三级状态分开：

| 输入 | 外部声明已读 | 本项目机械核对 | 独立数学验证 |
|---|---|---|---|
| H1：`Gaussian/Spec.lean :: Explicit` | 是。量词次序为 \(\delta\to\rho\to\forall^{\to0^+}c\to\exists S\to\forall b_E\to\exists A\to\forall^\infty T\to\exists W\to\forall u,R\)，与 §2.4 一致：\(S\) 在 \(T\) 之前选定，对 \(T\) 与 \(u\) 一致 | `Gaussian/Proof.lean :: explicit` 是定理（不是公理），前提为每个成员满足 `PrimeAnalytic`；证明中 \(c\) 取在 \((0,\delta^2/10^{12}]\)；目录 `Gaussian/` 文本扫描无 `sorry`、`axiom`、`native_decide` | 无 |
| H1(\(\mathbb Q\)) 的前提：`Dirichlet.lean :: PrimeAnalytic` | 是。四个字段：`hasResidues`（\(\Re z>\tfrac12\) 上的亚纯延拓与留数 \(r\)）、`boundary`（\(\Re z=1\) 上 \(r(1)=1/d\)、其余为 0）、`nonneg`、`le`（\(w(p)\le\log p/p\)） | 外部由 `FrobHecke.lean :: frobAnalytic`（对一切 Galois 数域）给出。对 \(K=\mathbb Q\) 时 `primeWeight` 是否恰为 `dLog`（即 `mass = 1`）**未核对** | `nonneg`、`le`：本项目 Lean 已证（`ATNP/NumberTheory/PrimeExcess.lean :: mertensWeight_nonneg`、`mertensWeight_le`；`dLog` 与 `mertensWeight` 是同一个式子）。`hasResidues`、`boundary`：§1.3、§1.4 手写证明，未形式化 |
| `Round/Statement.lean :: RoundStatement` | 是。对 \(q>1\)、\(J\ge10^5\)、最终的 \(b\)：任意 \(H\subset[1/b,b]\)、\(0\le w\le\log p/p\)、`Smoothed` ⇒ \(\exists\) `RegularL` 与 `BandExcess`。**不要求 `RegularH`** | `Round/Proof.lean :: round_statement` 是定理；目录 `Round/` 文本扫描无 `sorry`、`axiom`、`native_decide`；`Primes/Theorem.lean` 第 73 行使用它 | 无 |

结论：

- H1(\(\mathbb Q\)) 与 `RoundStatement` 在外部都有证明项。文本扫描干净，但这不是本项目的复核：没有构建外部仓库，也没有读证明。
- 「外部证明是否成立」与「本项目是否已复核」是两个问题，本文只回答了后者：**未复核**。
- 新发现的衔接事实：`RoundStatement` 对权重的两个前提正好是本项目已在 Lean 中证明的权重界。所以命题 S ⇒ `BandExcess`（\(\mathbb Q\)）这一步的**陈述层面**衔接是完整的，条件化于 `RoundStatement`。

### 3.9 P42：外部 `primeWeight` 与 `dLog`（第九个月第 1 周，2026-12-20）

只读副本 `d8a83e95`（与上游 `25d68c0` 在 ERH 目录逐字节相同），前缀同 §3.8。只读定义与 `primeTarget` 的证明结构，未构建外部仓库。

**(a) 外部路线不在 \(K=\mathbb Q\) 上实例化（本项目机械核对：读证明文本）。** `Primes/Theorem.lean :: primeTarget` 从 \(\neg\)`CriticalLine`（对**一切**数域的陈述）出发：`violating_field` 给出**某个**数域 \(k\) 与右半带零点；`exists_top_field` 取 \(K=\) `normalClosure ℚ k ℂ`（`IntermediateField ℚ ℂ`）；`excess_of_zero` 对这个 \(K\) 与某个 \(g\in\mathrm{Gal}(K/\mathbb Q)\) 产生超额。`Main.lean :: riemannHypothesis` 只在最后一步取 `CriticalLine` 的 \(\mathbb Q\) 实例。所以外部证明**从不需要**「\(K=\mathbb Q\) 时 `primeWeight` 等于 `dLog`」；本项目 §3.5 的 \(\mathbb Q\) 专用路线是自己的选择，与外部路线在这里分叉。

**(b) 若 \(K\) 是 \(\mathbb Q\) 的次数 1 的正规闭包（外部声明已读，按定义手写展开，未在 Lean 中核对）。**

| 层 | 外部定义 | \([K:\mathbb Q]=1\) 时 |
|---|---|---|
| `Primes/Dirichlet.lean :: dLog` | \(\frac{p-1}{p^2}\log p\) | 与本项目 `ATNP/NumberTheory/PrimeExcess.lean :: mertensWeight` 同一式子（定义域不同：`Nat.Primes` 对 `ℕ`） |
| `Primes/Frob.lean :: primeWeight g p` | `mass g p * dLog p` | \(\mathrm{Gal}(K/\mathbb Q)\) 平凡，只有 \(g=1\) |
| `mass g p` | \(\sum_{v\in\texttt{frobPlaces}\,g\,p}\) `v.place.weight` | 见下两行 |
| `frobPlaces g p` | \(p\) 上满足 `IsFrob v g` 的有限位 | \(\mathcal O_K\cong\mathbb Z\)，\(p\) 上恰一个有限位；`IsFrob v 1` 要求 `v.e = 1` 与 \(x-x^p\in v\)，后者即费马小定理 |
| `Transcendence/Arith/Place/Defs.lean :: weight` | `deg / finrank ℚ K`，`deg = e * f` | \(1/1=1\) |

所以手写展开给出 `primeWeight 1 p = dLog p`。这一步依赖的事实（\(\mathcal O_K\cong\mathbb Z\)、唯一位、\(e=f=1\)）都是标准的，但**本项目没有在 Lean 中核对**外部定义的展开，也没有构建外部仓库。

**(c) 附带发现。** `excess_of_zero` 的符号选取（`hsum`）调用 \(\mathbb Q\) 的连续延拓与 `riemannZeta_real_ne_zero`（\(\zeta\) 在 \((\tfrac12,1)\) 中无实零点），对应本项目 §1.4 的手写证明（P45，未形式化）。

**P42 状态**：问题本身部分改写，没有关闭。外部路线不需要 \(\mathbb Q\) 实例化，(a) 为本项目机械核对；\(\mathbb Q\) 情形的等式是外部声明已读加手写展开，不是独立数学验证。剩余部分是 H1(\(\mathbb Q\)) 本身，即对 \(\mathbb Q\) 的 Gaussian 显式公式，未复核。

**第 2 周补记（2026-12-20）.** 本周没有新的 P42 核验。原因：外部路线不在 \(\mathbb Q\) 上实例化（(a)），所以 P42 剩下的只是 H1(\(\mathbb Q\)) 本身，即 Gaussian 显式公式对 \(\mathbb Q\) 的证明；这属于 P42 的数学部分，本周排在主线 A、P46、P51 之后，没有时间开始。

### 3.10 P46：`RoundStatement` 的假设、量词与证明依赖（第九个月第 2 周，2026-12-20）

只读副本 `d8a83e95`，前缀 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Primes/`。读了 `Round/Statement.lean`、`Round/Proof.lean` 全文，`Scale.lean`、`Band.lean` 中用到的定义，`Round/Numerics.lean :: Fits`、`eventually_fits` 的陈述，以及 `Round/` 其余四个文件的文件头与声明列表。外部工具链是 Lean `v4.34.1`，与本项目 `v4.37.0` 不同，**没有构建**外部仓库，也没有运行 `#print axioms`。

**(a) 完整陈述（外部声明已读）.**

```text
RoundStatement : ∀ q J : ℕ, 1 < q → 100000 ≤ J →
  ∀ᶠ b : ℕ in atTop, let m := b ^ J;
    ∀ (H : Band) (d : ℕ) (w : Nat.Primes → ℝ),
      H.carrier ⊆ Icc (1/b) b → (∀ p, 0 ≤ w p) → (∀ p, w p ≤ log p / p) →
      Smoothed b m q H d w → ∃ L core, RegularL b m q L core ∧ BandExcess b m q H core d w
```

其中（`Xval b m = m² b¹⁰⁰`）：

| 对象 | 定义 |
|---|---|
| `Smoothed b m q H d w` | \(\exists W:\mathbb R\to\mathbb R\)：\(W\ge0\)；1-Lipschitz（\(W(x)\le W(y)+|x-y|\)）；沿 \(\log q\) 的平移和 \(\sum_{k\in s}W(x+k\log q)\le1\)（对一切有限 \(s\subset\mathbb Z\)）；且对一切 \(s\in H\)：\(\frac{\log q}d+\frac{2b}m\le\sum_pw(p)\,W(y_p)\,\mathbf 1_{|y_p|\le\frac{\log b}2}\)，\(y_p=\log p-\log X+\log s\) |
| `BandExcess b m q H core d w` | 对一切 \(s\in H\)：\(\frac{\log q}d+\frac bm\le\) `core.weight (s/X) w` \(=\sum_{p:\,(s/X)p\in\mathrm{core}}w(p)\) |
| `RegularL b m q L core` | \(L\subset[1/b,b]\)；区间数 \(\le m^{100}\)；`L.Fundamental q`（覆盖 \(\mathbb R_{>0}\) 模 \(q^{\mathbb Z}\)，且对数长度恰为 \(\log q\)）；\(\mathrm{core}\subset L\)；core 的 \(m^{-100}\) 邻域在 \(L\) 的内部；core 的对数长度 \(\ge\log q-m^{-3}\) |
| `Band` | 有限个闭区间 \([a_i,b_i]\)，\(0<a_i<b_i\)，至多端点相接 |

**(b) 量词与假设的审查（本项目机械核对：逐字读陈述）.**

| 项 | 观察 |
|---|---|
| 阈值的依赖 | `∀ᶠ b` 位于 `∀ q J` 之后、`∀ H d w` 之前：门槛 \(b_0\) 只依赖 \((q,J)\)，对一切 \(H,d,w\) **一致**。证明中门槛来自 `Round.eventually_fits (B := log q)`，确实只依赖 \(\log q\) 与 \(J\) |
| \(H\) | 只要求 \(H\subset[1/b,b]\)；**不要求** `RegularH`（区间数、区间长度都不限制）。空带也允许，此时结论只剩 `RegularL` 的存在 |
| \(d\) | 任意自然数，不要求 \(d\ge1\)。\(d=0\) 时 Lean 的 \(\log q/0=0\)，前提与结论中的 \(\log q/d\) 同时变为 0；陈述仍有意义（只比较 \(2b/m\) 与 \(b/m\)）。本项目的命题 S 取 \(d=1\)（§3.5），不受影响 |
| 权重 | \(0\le w(p)\le\log p/p\)：本项目 Lean 已证（`ATNP/NumberTheory/PrimeExcess.lean :: mertensWeight_nonneg`、`mertensWeight_le`，§3.8） |
| `Smoothed` 的 \(W\) | 只要求次概率（平移和 \(\le1\)），不要求支撑或归一化；外部注释说「缺失的概率可以任意分配」。截断窗口 \(|y_p|\le\frac{\log b}2\) 与 \(s\in[1/b,b]\) 合起来把相关素数限制在 \([X/b^2,Xb^2]\)（`Round/Proof.lean` 中的 private 引理 `smooth_support`） |
| 损失 | 前提的余量 \(2b/m\)，结论只剩 \(b/m\)：取整损失 \(b/(2m)\) 加 Lipschitz / 边界误差 \(b/(2m)\)（`Fits.errors` 与 `g.sample` 的误差项） |
| 结论的一致性 | \(L\)、core **不依赖** \(s\)：同一对 \((L,\mathrm{core})\) 对 \(H\) 中一切 \(s\) 给出超额（证明中 \(L\)、core 在 `intro s hs` 之前选定） |
| 与本项目命题 S 的衔接 | 命题 S 的量词是 \(\forall J\ge J_0\,\forall q\,\exists c_H\,\forall^\infty b\,\exists H\)；`RoundStatement` 是 \(\forall q\,J\,\forall^\infty b\,\forall H\)。两个「最终」滤子取交即可，外部 `Primes/Theorem.lean :: frequently_of_smoothed`（private）就是这样组合的。取 \(J_0\ge10^5\)；\(H\subset[1,b]\subset[1/b,b]\)（§3.5 第 4 步）。**陈述层面的衔接完整**（结论与 §3.8 相同，本周补齐了量词次序） |

**(c) 证明依赖（本项目机械核对：读 `import` 行与文本扫描）.**

| 层 | 结果 |
|---|---|
| 文件导入 | `Round/Statement` ← `Scale` ← `Band` ← `Mathlib.Analysis.SpecialFunctions.Log.Basic`；`Round/Proof` 另导入 `Round/BandLift`、`Round/Numerics`；其余 `Round/*` 只导入 `Mathlib.Analysis.Complex.Exponential`、`Mathlib.Algebra.Order.Archimedean.Real.Basic`、`Mathlib.Data.Finset.Prod`、`Mathlib.Order.Fin.Basic` 与彼此。**闭包中没有 \(\zeta\)、L 级数、Dirichlet、Chebotarev、Frobenius、`Gaussian`、`Select` 模块** |
| 声明调用 / 证明依赖 | 未机械核对（没有构建外部仓库，无法遍历常量闭包）。文本扫描：`Round/`、`Scale.lean`、`Band.lean` 中无 `sorry`、`axiom`、`admit`、`native_decide` |
| 证明结构（读 `Round/Proof.lean` 全文与其余文件头） | 1. 相关素数取 \([X/b^2,Xb^2]\) 中的素数，个数 \(\le U=Xb^2\)，对数间隔 \(\ge1/U\)（`primeWindow`、`log_separation`：只用到不同正整数的对数间隔，**不用素数定理**），单个权重 \(\le M=b^3/X\)（`weight_bound`）。2. 在周长 \(\log q\) 的对数圆上取 \(N=Xb^4\) 格的网格，切点去随机化，使任意平移下边界损失分散（`Round/Mesh.lean :: exists_dispersing_mesh`）。3. 每格选一个提升，使每个平移下的计分近似 \(W\) 给出的期望（`Round/Sampling.lean :: sample`）；集中性用指数矩方法加网上的并集界，以确定性贪心证明代替概率空间（`Round/Choice.lean :: choose_options`，「Hoeffding + union bound」）。4. 指数化网格得到 \(L\) 与 core，计分由 core 中素数权重控制（`Round/BandLift.lean :: realize`）。5. 参数 \(\delta=m^{-32}\)、倾斜 \(m\)、误差 \((b/m)/2\) 的数值相容性（`Round/Numerics.lean :: Fits`，16 个不等式） |

**(d) 结论与三级状态.**

| 级别 | 状态 |
|---|---|
| 外部声明已读 | 是（陈述、全部定义、证明主文件） |
| 本项目机械核对 | 量词次序、假设、与命题 S 的衔接、文件导入层的闭包（读 `import` 行）、文本扫描：**完成**。声明调用层与证明依赖层：未做（外部工具链不同，未构建） |
| 独立数学验证 | **未做**。本周读懂了证明的五步结构，但没有逐个核对 `Fits` 的 16 个不等式、`sample` 的期望估计与指数矩论证 |

**两个对后续有用的观察.**

1. `RoundStatement` 是**纯组合 / 实分析**的引理：素数在其中只作为一个对数间隔 \(\ge1/U\)、权重 \(\le M\) 的有限点集出现。因此它对任何满足这两个条件的加权点集都成立的可能性很大；若要独立验证，可以先把它抽象成「有限加权点集的取整引理」，与素数无关。这一抽象本周未写成陈述。
2. 它不依赖 \(\zeta\)，所以它不是 Gate A 的数学瓶颈；Gate A 的瓶颈仍是 H1(\(\mathbb Q\))（P42）。

**P46 状态**：从「条件化推导」推进到「`RoundStatement` 的陈述、量词、文件依赖已机械核对；证明未独立验证」。P46 中 `Selects ⇒ Smoothed` 的部分仍条件化于 H1(\(\mathbb Q\))（§3.5）。不关闭。

### 3.11 P51：有效常数的评估（第九个月第 2 周，2026-12-20）

台账 P51 是块引理 3.3 的有效常数（\(n\ge2\)）。另按审核意见单独记录第 1 周辅助素数构造中的有效界（§3.11.3）。两者不是同一问题。

**3.11.1 块引理 3.3 中哪些步骤不有效.**

| 步 | 有效性 | 原因 |
|---|---|---|
| 1 线性无关 | 定性，不需要常数 | — |
| 2 非零元在长区间上取负值 | **不有效** | 反证 + 子列极限；且「最大 \(\lambda\) 组」的系数在单位化后可以任意小，压制较低组所需的 \(v\) 不一致 |
| 3 紧性 | **不有效** | \(\min_Km\) 由紧性取得 |
| 4 Lipschitz | 有效（给定 \(\tau,L_1\)） | \(\Lambda\) 显式 |

**3.11.2 有效化的可能路线（手写评估，未证明）.**

- **单一 \(\lambda\)（所有 \(\lambda_j\) 相等）.** 这时 \(f=e^{\lambda v}P(v)\)，\(P\) 是频率两两不同、全为正的三角多项式。均方论证可以有效：在长度 \(L\) 的窗口上，\(\frac1L\int P=O\big(\frac{\sum|c_j|}{L\gamma_{\min}}\big)\)，\(\frac1L\int P^2=\frac12\sum|c_j|^2+O\big(\frac{(\sum|c_j|)^2}{L\delta}\big)\)，\(\delta\) 为频率最小间隔（含 \(\gamma_j\) 与 \(\gamma_i\pm\gamma_j\)）。配合 \(|P|\le\sum|c_j|\le\sqrt n\) 的 Paley–Zygmund 型论证，得到 \(\{P\ge\tau\}\) 的测度下界，\(L_1,\tau\) 显式依赖 \(n,\gamma_{\min},\delta\)。这只覆盖单一 \(\lambda\)，本项目没有写出完整证明。
- **多个 \(\lambda\).** 需要按 \(\lambda\) 分层归纳，每层给出「上层系数相对下层系数的大小」与「压制所需的 \(v\)」之间的显式关系。困难在第 2 步指出的不一致性：单位化坐标下上层系数可任意小。可能需要 Turán–Nazarov 型不等式（文献，未核对）。
- **与 \(\zeta\) 零点的关系.** 显式常数只依赖 \((\lambda_j,\gamma_j)\) 的间隔与范围，**不需要** \(\gamma_j\) 的线性无关性（那是 Kronecker 型论证才需要的，块引理没有用）。这一点使有效化原则上可行。

**评估结论.** 有效化不阻塞任何逻辑链条：外部 `Selects` 只要常数存在，抽象比较定理只用「有界 / 任意大」（§3.3）。成本：单一 \(\lambda\) 情形约一周手写；一般情形未知。本月不继续，P51 保持登记；若第十个月需要显式的尺度门槛 \(J_0\)、\(c_H\)，再重启。

**3.11.3 第 1 周辅助素数构造的有效界（单独记录）.** 第 1 周 `ATNP/NumberTheory/FrobeniusStructure.lean :: exists_auxPrimes` 经 Mathlib `Nat.exists_prime_gt_modEq_one`。读该定理的证明（`Mathlib/NumberTheory/PrimesCongruentOne.lean`，本项目机械核对）：它取 \(b=k\cdot n!\)，令 \(p\) 为 \(|\Phi_k(b)|\) 的最小素因子，所以证明是构造性的，并给出显式上界
\[
p\le|\Phi_k(k\cdot n!)|\le(k\cdot n!+1)^{\varphi(k)}
\]
（第二个不等式是 Mathlib `Polynomial.cyclotomic_eval_le_add_one_pow_totient`，实数版本，\(q>1\)）。这个界是显式的，但非常大（\(n!\) 的 \(\varphi(k)\) 次幂）。第 1 周取 \(t\) 个互不相同的辅助素数时逐个迭代，上界按 \(n\mapsto\) 上一个素数递推，是塔式增长。**本周没有把这个界写成 Lean 定理**；它说明辅助素数的选择是有效的，但没有可用的数值规模。

### 3.12 P46 与 H1(\(\mathbb Q\))：分开记录的状态（第九个月第 3 周，2026-12-20）

第 2 周审核要求：P46 不因机械核对而关闭；继续要求外部证明的依赖闭包、完整证明构造与独立验证；H1(\(\mathbb Q\)) 与 `RoundStatement` 分开核验。本周主线 A 占用了时间，**两项都没有新的核验工作**；下面只把状态拆开写清楚，供审核与后续工作对照。

| 项 | 外部声明已读 | 本项目机械核对 | 独立数学验证 | 尚缺 |
|---|---|---|---|---|
| H1(\(\mathbb Q\))：\(\mathbb Q\) 的 Gaussian 显式公式（P42） | 是（§3.8：外部 `explicit` 是定理，依赖 `PrimeAnalytic` / `frobAnalytic`） | 外部路线不在 \(\mathbb Q\) 上实例化（§3.9(a)）；\(\mathbb Q\) 情形 `primeWeight = dLog` 只有手写展开（§3.9(b)） | **未做** | 外部证明的声明调用层与证明依赖层闭包；\(\mathbb Q\) 情形的完整证明构造；独立验证 |
| `RoundStatement`（P46） | 是（§3.10(a)） | 陈述、量词次序、假设、与命题 S 的衔接、文件导入层闭包（§3.10(b)(c)） | **未做** | 声明调用层与证明依赖层闭包（需要外部工具链 v4.34.1 构建）；`Fits` 的 16 个不等式、`sample` 的期望估计与指数矩论证的逐步核对；独立验证 |

两项的关系：命题 S（§3.5）条件化于 H1(\(\mathbb Q\))；S ⇒ `BandExcess` 条件化于 `RoundStatement`。二者是链条上**不同的两环**，一环的核验不能代替另一环。P46 **保持开放**；P42 **保持开放**。任何链条中两者都不作为已证前提。

## 4. 障碍与限度

1. **指定伸缩不可控**：命题 E′ 只保证每个块中**某个**长度 \(\ell\) 的区间有超额；任何指定的 \(u\)（例如 \(u=0\)，即指定的 \(X\)）都可能是负超额。若后续构造需要指定尺度或指定伸缩，本结论不够。
2. **指数损失**：\(E_0=E_c(\rho_0)<\beta_0-1\)；\(\beta_0\) 越接近 \(\tfrac12\)，所需的 \(J\) 越大、可用的 \(c\) 越小。
3. **非有效常数**：\(L_1,\tau,\ell\) 来自紧性论证（引理 3.3），\(S\) 来自 H1；都事先不可知，与「统一常数」不兼容。
4. **未证的输入**：H1(\(\mathbb Q\))（外部 `Gaussian.Explicit` 对 \(\mathbb Q\) 的实例，P42）；从 `Smoothed` 到 `BandExcess` 的外部 `RoundStatement`；Landau 定理（Mathlib 无，P41，属另一条路线）。第 3 周列出的 H2 与尾部零点计数在修订后不再需要。
5. **一般数域**：本文只处理 \(\mathbb Q\)。外部对一般数域需要 Chebotarev 与类域论（PE-6），不在本月范围。

## 5. Lean 覆盖范围

`ATNP/NumberTheory/PrimeExcess.lean`，数论层，只导入 Mathlib（`Mathlib.NumberTheory.Chebyshev`、`Mathlib.NumberTheory.LSeries.RiemannZeta`、`Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics`）。

| 类别 | 声明 | 状态 |
|---|---|---|
| 权重 | `mertensWeight`、`mertensWeight_nonneg`、`mertensWeight_le` | Lean 已证 |
| 谓词 | `PsiExcess`、`PsiDeficit`、`ThetaExcess`、`ThetaDeficit`（频繁意义） | 定义 |
| 素数幂可忽略 | `eventually_two_sqrt_mul_log_le`、`thetaExcess_of_psiExcess`、`thetaDeficit_of_psiDeficit` | Lean 已证 |
| 超额排除 \(O(x^\alpha)\) | `not_isBigO_of_psiExcess`、`not_isBigO_of_thetaExcess` | Lean 已证 |
| Landau 型振荡 | `LandauOscillationStatement` | **未证 `Prop`**（文献，未核对） |
| 条件化推论 | `thetaOscillation_of_landau` | Lean 已证（**条件化**：假设 `LandauOscillationStatement`） |

Lean 中没有任何定理无条件地断言素数超额。命题 E′、命题 S、引理 3.2、引理 3.3、§1.3 的延拓、§1.4 都没有形式化；按第 3 周审核八.5，命题 E′ 暂不接入 Lean。

## 6. 不声称

- 不声称本项目证明了素数超额；不声称外部 `Selects`、`Gaussian.Explicit`、`RoundStatement` 已由本项目复核：外部声称，本项目未复核。
- 「存在非临界零点产生振荡项」不等于「已得到正素数超额」。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵。
- 不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
