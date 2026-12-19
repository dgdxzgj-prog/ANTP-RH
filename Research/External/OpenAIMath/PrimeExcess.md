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

记号：\(\rho=\beta+i\gamma\) 为 \(\zeta\) 的非平凡零点，\(m_\rho\) 为其重数；\(T=\log X\)。

---

## 结论

| 问题（计划 §4.3 / 审核六） | 回答 |
|---|---|
| 非临界零点能否导出所需的素数超额？ | **频繁意义下能**：Landau–Ingham 定理给出 \(\psi(x)-x\ge c\,x^{\beta_0}\) 对无穷多个 \(x\) 成立（文献，未核对）。**外部所需形式（每个大尺度上、一族伸缩上同时成立、阈值约 \(X^{-1/2}\)）本项目未证明**：§3 给出机制（Gaussian 光滑 + 支配零点族 + 正密度引理），其中正密度引理为手写证明，其余依赖未证的 Gaussian 显式公式（条件化） |
| 显式公式中的零点贡献是否有稳定的正向下界？ | **逐点没有**。一对共轭零点贡献 \(2x^\beta|\rho|^{-1}\cos(\gamma\log x-\arg\rho)\)，在对数尺度上一半时间为负（§2.1）。稳定的只有「正密度集合上的正下界」（§3.3） |
| 其他零点是否会抵消？ | 在给定 \(x\) 上无法排除（§2.2）。Landau 型定理用解析论证绕开逐点抵消，但只给「无穷多个 \(x\)」。Gaussian 光滑把有效零点压到一个有限支配族，族内仍可能在给定尺度抵消，只能在正密度集合上排除 |
| 是否需要平滑权重与区间平均？ | **需要**。Landau 型结论不需要光滑，但不控制尺度。要在每个大尺度上得到超额，需要方差 \(\propto\log X\) 的 Gaussian 光滑（使支配族有限）和对伸缩参数的平均（正密度） |
| 误差项能否严格控制？ | 条件化地能：误差为 \(X^{-1/2+O(\delta)}\) 加支配族之外零点的贡献，后者需要零点计数的多项式界（本项目 P11 未证） |
| 超额是否与外部权重一致？ | 是。外部 \(K=\mathbb Q\) 时的权重 \(w(p)=\frac{p-1}{p^2}\log p\)，其 Dirichlet 级数 \(D(z)=\sum_pw(p)p^{1-z}\) 在 \(\Re z>\tfrac12\) 上的极点恰为 \(z=1\)（留数 1）与 \(\zeta\) 的零点（留数 \(-m_\rho\)）（§1.3，手写证明，依赖 \(\zeta'/\zeta\) 的亚纯延拓）。外部要求的「实极点留数和为 0」对 \(\mathbb Q\) 成立：\(\zeta\) 在 \((0,1)\) 中没有零点（§1.4，手写证明） |
| 参数能否与后续张量构造兼容？ | 指数层面兼容：超额尺度 \(X^{E^*}\)，\(E^*>-\tfrac12\)，高于外部阈值 \(b/m\approx X^{-1/2+O(1/J)}\)（\(J\) 充分大）。代价：\(E^*<\Theta-1\le0\)（\(\Theta=\sup_\rho\Re\rho\)），Gaussian 惩罚使指数严格小于 \(\Theta-1\)；\(E^*\) 可以来自 \(\rho_0\) 以外实部更大的零点 |
| 能否获得统一常数？ | **不能**。\(c,\delta,\kappa,E^*\) 依赖 \(\rho_0\) 与整个零点配置，不能事先给出；外部陈述也只断言存在（`∃ g c, 0 < c ∧ …`） |
| 是否存在振荡造成的障碍？ | 存在：任何**指定**尺度都可能是负超额；结论只能是「每个大尺度上，在正比例的伸缩参数上」。这是外部 `Selects` 中伸缩带 \(\mathcal H\) 随尺度选取的原因 |

**不得写成**：「存在非临界零点 ⇒ 已得到正素数超额」。本项目已证的只有 §5 列出的初等步骤。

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

### 2.4 Gaussian 光滑：支配零点族（条件化，手写草图）

外部 `Gaussian.Explicit`（外部声明已读）对 \(T=\log X\) 与偏移 \(|u|\le\delta T\)，给出窗口和的下界
\[
\text{窗口和}\ \ge\ b\,\Re r(1)+\sum_{z\in S}\Re\Big(r(z)A(z)\,e^{(z-1)(T-u)+\frac{cT}2(z-1)^2}\Big)-e^{(-\frac12+5\delta)T},
\]
其中 \(S\) 是有限的极点集，\(A(z)\ne0\)。光滑核的方差 \(cT\propto\log X\)。一个极点 \(z=\beta+i\gamma\) 的项的量级为 \(e^{E_c(z)T}\)，
\[
E_c(z)=(\beta-1)+\frac c2\big((1-\beta)^2-\gamma^2\big).
\]

本项目的分析（手写草图）：

1. 对固定 \(c>0\)，\(E_c(\rho)\le\frac c2-\frac c2\gamma^2\to-\infty\)（\(|\gamma|\to\infty\)），而 \(|\gamma|\) 有界的零点只有有限个（零点孤立）。故 \(E^*=\max_\rho E_c(\rho)\) 在有限集 \(S^*\) 上取到。
2. 取 \(c<(\beta_0-\tfrac12)/\gamma_0^2\)，则 \(E_c(\rho_0)>\beta_0-1-\tfrac12(\beta_0-\tfrac12)\ge-\tfrac12\)，故 \(E^*>-\tfrac12\)。\(\beta\le\tfrac12\) 的零点（\(|\gamma|\ge1\)，文献）有 \(E_c<-\tfrac12\)，不进入 \(S^*\)。另一方面，每个零点都有 \(\gamma^2>(1-\beta)^2\)（\(|\gamma|\ge1\)），故 \(E_c(\rho)<\beta-1\)；\(S^*\) 有限，所以 \(E^*<\Theta-1\le0\)，\(\Theta=\sup_\rho\Re\rho\)。\(E^*\) 不一定由 \(\rho_0\) 取到。
3. \(S^*\) 之外零点的贡献之和为 \(O(e^{(E^*-\eta)T})\)：需要对 \(\sum_\rho e^{-cT\gamma^2/2}\) 求和，用到零点计数的多项式界（**本项目 P11，未证**）。
4. 支配部分为 \(e^{E^*T}P(T)\)，\(P(T)=\sum_{z\in S^*}\Re\big(r(z)A(z)e^{i\omega_zT+i\phi_z}\big)\) 是实三角多项式，频率 \(\omega_z=\gamma(1-c(1-\beta))\)，相位含 \(u\)。由 §1.4，\(S^*\) 中没有实极点，故没有零频项。
5. **通用性条件（未完成）**：不同零点可能给出相同的 \(\omega\) 与 \(E\)，合并后系数可能抵消，使 \(P\equiv0\)。外部对 \(c\) 取「\(0\) 右侧的充分小值」（`∀ᶠ c in 𝓝[>] 0`），本项目没有核对这一步如何排除抵消。本文把「\(P\not\equiv0\)」列为条件（H2）。

## 3. 可利用形式（W08-11）

### 3.1 外部所需的形式（外部声明已读）

- `Smoothed b m q H d w`：存在非负、1-Lipschitz、沿 \(\log q\) 平移求和 \(\le1\) 的权 \(W\)，使对一切 \(s\in\mathcal H\)，窗口和 \(\ge\log q/d+2b/m\)。
- `Selects`：在 `Gaussian.Explicit`、\(r(1)=1/d\)、共轭对称、实极点留数和为 0、存在 \(\tfrac12<\Re z<1\) 的极点的前提下，\(\forall^\infty J\)、\(\forall q>1\)、\(\exists g,c>0\)、\(\forall^\infty b\)：存在正则伸缩带 \(\mathcal H\)（区间数在 \(c\log m\) 与 \(c^{-1}\log m\) 之间、每段对数长度 \(\ge c\)）满足 `Smoothed`。
- 注意量词：**对每个充分大的尺度 \(b\)**（不是「无穷多个」），伸缩带 \(\mathcal H\) 随尺度选取。这比 Landau 型结论强，也正是 §3.3 的正密度机制所给出的形状。

### 3.2 \(E\ge cF-R\) 形式的命题（条件化）

**命题 E**（\(K=\mathbb Q\)；条件化）。假设

- (H1) 外部形式的 Gaussian 光滑显式公式对 \(w(p)=\frac{p-1}{p^2}\log p\)、\(r\) 如 §1.3 成立，并且 §2.4 第 3 步的尾部估计成立；
- (H2) §2.4 第 5 步的通用性条件：支配三角多项式 \(P\not\equiv0\)。

若 \(\zeta\) 有零点 \(\rho_0\)，\(\tfrac12<\beta_0<1\)，则存在 \(c>0\)、\(E^*\in(-\tfrac12,\Theta-1)\)（\(\Theta=\sup_\rho\Re\rho\)）、\(\delta_1>0\)、\(\kappa>0\)、\(L_0\)，使对一切充分大的 \(T\) 与 \(L_0\le L\le\delta T\)：
\[
\big|\{u\in[0,L]:\ E(T,u)\ \ge\ \delta_1e^{E^*T}-R(T)\}\big|\ \ge\ \kappa L,
\]
其中 \(E(T,u)\) 为窗口和减主项 \(b\,r(1)\)，\(R(T)=e^{(-1/2+5\delta)T}+O(e^{(E^*-\eta)T})\)。即 \(F(X)=X^{E^*}\)，误差 \(R\) 明确，常数 \(\delta_1,\kappa\) 存在但依赖零点配置。

**证明**：§2.4（手写草图，依赖 H1、H2）加 §3.3（手写证明）。

### 3.3 正密度引理（手写证明）

**引理.** 设 \(P(t)=\sum_{j=1}^na_j\cos(\omega_jt+\phi_j)\)，\(\omega_j>0\) 两两不同，\(a=(a_j)\ne0\)。令 \(A=\sum_j|a_j|\)，\(Q=\tfrac12\sum_ja_j^2>0\)，\(\tau=Q/(16A)\)。则存在 \(L_0\)，使对一切 \(t_0\in\mathbb R\) 与 \(L\ge L_0\)：
\[
\big|\{t\in[t_0,t_0+L]:P(t)\ge\tau\}\big|\ \ge\ \frac{Q}{16A^2}\,L.
\]

**证明.** 记 \(\langle f\rangle=\frac1L\int_{t_0}^{t_0+L}f\)。对 \(\omega>0\) 有 \(|\langle\cos(\omega t+\phi)\rangle|\le\frac2{\omega L}\)。

1. \(|\langle P\rangle|\le\frac{2A}{\omega_{\min}L}\)。
2. 展开 \(P^2\)：\(\cos^2x=\tfrac12+\tfrac12\cos2x\)，\(\cos x\cos y=\tfrac12\cos(x-y)+\tfrac12\cos(x+y)\)。由于 \(\omega_j\) 两两不同，除常数项 \(\tfrac12\sum_ja_j^2=Q\) 外，所有项的频率都非零。故 \(|\langle P^2\rangle-Q|\le C_P/L\)，\(C_P\) 只依赖 \(a,\omega\)。
3. 两个估计都与 \(t_0\) 无关。取 \(L_0\) 使 \(L\ge L_0\) 时 \(|\langle P\rangle|\le\frac Q{4A}\)，\(\langle P^2\rangle\ge\frac Q2\)。
4. 由 \(|P|\le A\)：\(\langle|P|\rangle\ge\langle P^2\rangle/A\ge\frac Q{2A}\)。于是 \(\langle P_+\rangle=\tfrac12(\langle|P|\rangle+\langle P\rangle)\ge\frac Q{8A}\)。
5. 令 \(M=\{t\in[t_0,t_0+L]:P(t)\ge\tau\}\)。在 \(M\) 上 \(P_+\le A\)，在 \(M\) 外 \(P_+<\tau\)，故 \(\langle P_+\rangle\le\frac{|M|}LA+\tau\)。结合第 4 步：\(\frac{|M|}L\ge\frac{Q/(8A)-Q/(16A)}A=\frac Q{16A^2}\)。∎

**要点**：估计对窗口起点 \(t_0\) **一致**。所以在**每个**大尺度 \(T\) 附近、长度 \(L\) 的伸缩参数窗口中，都有正比例的 \(u\) 使支配项 \(\ge\tau e^{E^*T}\)。这是从「无穷多个 \(x\)」（Landau）到「每个大尺度、部分伸缩」（外部 `Selects`）的关键差别。\(P\) 是 Lipschitz 的，所以正值集合包含长度有下界的区间，对应外部正则带「每段对数长度 \(\ge c\)」的要求（手写草图，区间数的上下界未核对）。

### 3.4 与外部阈值的对照

- 外部阈值：\(2b/m\)，\(m=b^J\)，\(X=m^2b^{100}\)，故 \(b/m=X^{-(J-1)/(2J+100)}=X^{-1/2+O(1/J)}\)。
- 命题 E 的超额：\(\tau e^{E^*T}=\tau X^{E^*}\)，\(E^*>-\tfrac12\)。当 \(J\) 充分大使 \(-\tfrac12+O(1/J)<E^*\) 时，超额压过阈值。外部 `Selects` 的 `∀ᶠ J in atTop` 正对应这一点。
- 误差：\(e^{(-1/2+5\delta)T}\) 需 \(5\delta<E^*+\tfrac12\)，外部要求 \(\tfrac12+10\delta<\Re\rho\)（`Gaussian.Explicit` 的前提）。

## 4. 障碍与限度

1. **指定伸缩不可控**：命题 E 只保证每个大尺度上**正比例**的伸缩参数 \(u\) 有超额；任何指定的 \(u\)（例如 \(u=0\)，即指定的 \(X\)）都可能是负超额。若后续构造需要指定尺度或指定伸缩，本结论不够。
2. **指数损失**：\(E^*<\Theta-1\)，Gaussian 惩罚使其严格小于；\(\rho_0\) 自身只保证 \(E^*\ge E_c(\rho_0)>-\tfrac12\)。\(\beta_0\) 越接近 \(\tfrac12\)，可用的 \(c\) 越小，\(\kappa\) 与 \(L_0\) 越差。
3. **非有效常数**：\(c,E^*,\tau,\kappa,L_0\) 依赖整个零点配置中的有限支配族，事先不可知；与「统一常数」不兼容。
4. **未证的输入**：Gaussian 显式公式（H1）、零点计数（P11）、通用性（H2）、Landau 定理（Mathlib 无）。
5. **一般数域**：本文只处理 \(\mathbb Q\)。外部对一般数域需要 Chebotarev 与类域论（PE-6），不在本周范围。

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

Lean 中没有任何定理无条件地断言素数超额。命题 E、正密度引理、§1.3 的延拓、§1.4 都没有形式化。

## 6. 不声称

- 不声称本项目证明了素数超额；不声称外部 `Selects`、`Gaussian.Explicit`、`RoundStatement` 已由本项目复核：外部声称，本项目未复核。
- 「存在非临界零点产生振荡项」不等于「已得到正素数超额」。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵。
- 不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
