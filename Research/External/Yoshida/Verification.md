# Yoshida (1992) 原文核查（第十一个月第一周，Y1–Y4）

| 项 | 内容 |
|---|---|
| 文献 | H. Yoshida, *On Hermitian Forms attached to Zeta Functions*, Adv. Stud. Pure Math. 21 (Zeta Functions in Geometry), 1992, pp. 281–325；收稿 1990-09-03 |
| 原文来源 | 用户提供的 PDF（2026-12-21，45 页），放在本目录，被 `.gitignore` 排除，**不提交**。计划 `Month11.md` 〇 S4 写的是 `Research/External/Yoshida1992/`，实际按用户放置的 `Research/External/Yoshida/` 执行 |
| 读法 | PDF 的文字层是 OCR，公式大量缺失或错乱，**不作依据**。全部核对在逐页渲染的页面图像上进行（PyMuPDF，150 dpi，输出在 `/tmp`，不进仓库）。下文页码为期刊页码 |
| 依据计划 | [`Research/MonthlyPlans/Month11.md`](../../MonthlyPlans/Month11.md) §二 任务 1–2 |
| 执行 | 2026-12-21（第一周第 1 天），在一周时限内完成 |

**证据等级**（三级）：外部声明已读 / 本项目机械核对 / 独立数学验证。本文另把「手写核对」（本项目手算，依赖原文中的某个恒等式）和「数值抽查」（有限精度，不是证明）分开标出。

**边界.** Theorem 1 是固定支撑上的正性；P62 族的素数项为零。这里的任何结论都不含素数或零点信息，**不是 RH 的证明或证据**。固定窗口正性不能去掉 Weil 准则对一切支撑的全称量词。RH 未由本项目证明。

---

## 0. 结论

| 编号 | 核查内容 | 结果 | 等级 |
|---|---|---|---|
| Y1 | Mellin 约定与泛函归一化 | **通过**：取 \(\varphi(t)=e^{t/2}g(e^t)\)，本项目的 \(W(g)\) 恰为 Yoshida 的 \(\langle\varphi,\varphi\rangle=T_{\mathbf Q}(\varphi*\tilde\varphi)\)，四项（极点、常数、素数、阿基米德）逐项一致 | 手写核对；用到原文式 (1.4)（经典恒等式，本项目未重证） |
| Y2 | \(K(a)\) 的定义 | **通过**：与本项目此前的转述一致；另有一点简化：原文 \(C(a)\) 用**闭**区间 \([-a,a]\)，P62 族平移后直接落在 \(C(a)\subseteq K(a)\) 中 | 本项目机械核对（原文逐字） |
| Y3 | Theorem 1 的准确陈述 | **通过**：\(k=\mathbf Q\)，\(a=(\log 2)/2\)，对一切 \(\varphi\in K(a)\) 有 \(\langle\varphi,\varphi\rangle\ge0\)，等号当且仅当 \(\varphi=0\)（严格正定）；无附加条件。与 Theorem 2 不同，已分开 | 本项目机械核对（原文逐字） |
| Y4 | 有限计算的证明地位 | **地位已核清**：证明是**计算机辅助**的。解析约化部分写出；最后一步（奇函数 10×10、偶函数 200×200 矩阵的正定性）原文只给出方法，**没有给出矩阵数值、计算精度与舍入误差控制**，本项目未复现。原文印出的标量常数数值抽查一致，发现一处笔误（\(t_1=700\) 应为 \(800\)，不影响结论）和一处下标笔误 | 外部声称（矩阵检验）；数值抽查（标量常数） |

**对 P62 的结论**：Y1–Y4 的核查都已完成（第一周审核：Y1–Y3 通过，Y4 有条件通过，`Audit/Month11_Week01.md`）。按审核收紧后的措辞，P62 记为：

> 外部文献已给出回答（Yoshida 1992，Theorem 1 陈述及适用范围已核对；证明最后的有限维矩阵检验缺乏原文数值及误差控制，本项目未复现，因此未完成独立验证）；本项目独立完成的定量结果为 \(\ell\le0.085\)，其中 \(\ell\le0.08\) 时 \(W(g)\ge0.068\|g\|^2\)（与 Yoshida Lemma 2 机制相同，独立部分是显式常数）。

审核原则上同意关闭 P62 支线，保留全部历史成果与本核查记录；正式关闭在月末审核中确认。

---

## 1. Y1：归一化

### 1.1 原文（p. 281、283–284）

- Mellin 变换：\(M(\alpha)(s)=\int_{-\infty}^{\infty}\alpha(x)e^{(s-1/2)x}\,dx\)；\(\hat\alpha(t)=M(\alpha)(\tfrac12+it)=\int\alpha(x)e^{itx}dx\)。
- 卷积与对合：\(\tilde\alpha(x)=\overline{\alpha(-x)}\)；\((\varphi*\tilde\varphi)(x)=\int\varphi(y)\overline{\varphi(y-x)}\,dy\)（p. 287）。
- 显式公式（\(k=\mathbf Q\)，p. 281；一般数域为式 (1.6)，p. 284，\(A_{\mathbf Q}=\pi^{-1}\)）：
\[
T(F)=\int F(x)(e^{x/2}+e^{-x/2})\,dx-(\log\pi)F(0)-\sum_p\sum_{m\ge1}\frac{\log p}{p^{m/2}}\big(F(m\log p)+F(-m\log p)\big)+V_1(F).
\]
- 式 (1.4)（p. 284）：
\[
V_1=-\tfrac12\,\mathrm{Pf}\big(\tfrac1{|x|}\big)-(\gamma+\log2)\,\delta_0-\Big(\frac{e^{|x|/2}}{|e^x-e^{-x}|}-\frac1{2|x|}\Big),\qquad
\mathrm{Pf}\big(\tfrac1{|x|}\big)(F)=\lim_{\epsilon\to+0}\Big(\int_{|x|\ge\epsilon}\frac{F(x)}{|x|}dx+2F(0)\log\epsilon\Big).
\]
- Hermitian 形式：\(\langle\varphi_1,\varphi_2\rangle=T(\varphi_1*\tilde\varphi_2)\)。

### 1.2 本项目（`Research/WeeklyReports/Month10/TrackB-Week01.md` §1–2）

`ATNP/Weil/ExplicitFormula.lean :: explicitFormulaRHS g = PoleCorrection g - PrimePowerContribution g + ArchimedeanContribution g`；`ATNP/Weil/RestrictedGram.lean :: weilGram_self_of_small_support`：小支撑时 \(W(g)=\)`PoleCorrection f + ArchimedeanContribution f`，\(f=g*\tilde g\)。在加法坐标 \(\Phi(u)=e^{u/2}f(e^u)=\int\tilde G(t)\overline{\tilde G(t-u)}\,dt\)，\(\tilde G(t)=e^{t/2}g(e^t)\) 下：

| 项 | 本项目 | Yoshida（\(F=\Phi\)，\(\varphi=\tilde G\)） | 核对 |
|---|---|---|---|
| 极点 | \(\hat f(0)+\hat f(1)\)，\(\hat f(s)=\int_0^\infty x^{s-1}f(x)dx=\int e^{(s-1/2)u}\Phi(u)du\) | \(M(\Phi)(0)+M(\Phi)(1)=\int\Phi(u)(e^{-u/2}+e^{u/2})du\) | 一致 |
| 素数 | \(-\sum_n\Lambda(n)\big(f(n)+n^{-1}f(n^{-1})\big)=-\sum_n\Lambda(n)n^{-1/2}\big(\Phi(\log n)+\Phi(-\log n)\big)\) | \(-\sum_{p,m}\log p\,p^{-m/2}(F(m\log p)+F(-m\log p))\) | 一致 |
| 常数 + 阿基米德 | \(-(\log4\pi+\gamma)\Phi(0)-\int_0^\infty\frac{e^{u/2}(\Phi(u)+\Phi(-u))-2\Phi(0)}{e^u-e^{-u}}du\) | \(-(\log\pi)F(0)+V_1(F)\) | 一致，见 1.3 |
| 卷积 | \(\Phi=\tilde G*\tilde G^\sim\)（`MulConvolution.lean`） | \(F=\varphi*\tilde\varphi\) | 一致 |
| 范数 | \(\|g\|^2=\int_0^\infty|g|^2dy=\int|\tilde G|^2dt\) | \(\|\varphi\|_{L^2}^2=F(0)\) | 一致 |

### 1.3 阿基米德项的换算（手写）

对 \(\epsilon>0\) 截断。式 (1.4) 中 \(\frac{e^{|x|/2}}{|e^x-e^{-x}|}-\frac1{2|x|}\) 在 0 附近有界，\(\pm\tfrac12\int_{|x|\ge\epsilon}F/|x|\) 两项抵消，故
\[
-\tfrac12\mathrm{Pf}(\tfrac1{|x|})(F)-\int\Big(\frac{e^{|x|/2}}{|e^x-e^{-x}|}-\frac1{2|x|}\Big)F
=\lim_{\epsilon\to0}\Big[-\int_\epsilon^\infty\frac{e^{u/2}(F(u)+F(-u))}{e^u-e^{-u}}du-F(0)\log\epsilon\Big].
\]
另一方面 \(\int_\epsilon^\infty\frac{du}{e^u-e^{-u}}=-\tfrac12\log\frac{1-e^{-\epsilon}}{1+e^{-\epsilon}}=-\tfrac12\log\frac\epsilon2+o(1)\)（原函数 \(\tfrac12\log\frac{1-e^{-u}}{1+e^{-u}}\)），所以
\[
-\int_\epsilon^\infty\frac{e^{u/2}(F(u)+F(-u))-2F(0)}{e^u-e^{-u}}du
=-\int_\epsilon^\infty\frac{e^{u/2}(F(u)+F(-u))}{e^u-e^{-u}}du-F(0)\log\epsilon+F(0)\log2+o(1).
\]
两式相减：Yoshida 的 \(V_1(F)\) 等于本项目的阿基米德积分再加 \(-(\gamma+2\log2)F(0)\)；连同 \(-(\log\pi)F(0)\)，常数合计 \(-(\log\pi+\gamma+2\log2)=-(\log4\pi+\gamma)\)。∎

**等级与限制.** 这是手写核对。它用到原文式 (1.4)（\(V_1\) 的 Fourier 侧定义与 \(x\) 侧表达式相等），本项目未重证。另外，Yoshida 的 \(\langle\ ,\ \rangle\) 以零点和定义、经 (1.6) 等于右端；本项目的 \(W\) 直接以右端定义。Theorem 1 的证明（§6）在右端（经 (1.4) 的 Fourier 侧）上进行，所以对应关系不依赖零点和的收敛理论。

## 2. Y2：函数空间（p. 287）

原文逐字：
- \(C(a)=\{\varphi\in C_c^\infty(\mathbf R)\mid\mathrm{supp}(\varphi)\subseteq[-a,a]\}\)（**闭**区间）；
- \(K(a)=\{\varphi\mid\exists f\in C^\infty(\mathbf R)\text{ 以 }2a\text{ 为周期},\ \varphi=f\text{ 于 }|x|\le a,\ \varphi=0\text{ 于 }|x|>a\}\)；
- 复值（\(C_c^\infty(\mathbf R)\) 为复值函数，\(\langle\ ,\ \rangle\) 为 Hermitian 形式）；
- 原文使用 \(C(a)\subseteq K(a)\)（p. 320 Proposition 6 证明中「\(C(a_1)\subseteq K(a_1)\)」）。

**P62 的对应（手写）.** `ATNP/Weil/TestFunctions.lean :: WeilTestFunction` 的 \(g\)，\(\mathrm{supp}\,g\subset[a',b']\)，\(b'/a'\le2\)。\(\tilde G(t)=e^{t/2}g(e^t)\) 光滑、支撑在长度 \(\ell=\log(b'/a')\le\log2=2a\) 的闭区间内，平移后支撑 \(\subseteq[-a,a]\)，\(a=(\log 2)/2\)，所以 \(\varphi\in C(a)\subseteq K(a)\)。平移不改变 \(\varphi*\tilde\varphi\)，故 \(\langle\varphi,\varphi\rangle=W(g)\)。

- 支撑比恰为 2 的端点情形：因为 \(C(a)\) 用闭区间，\(\varphi\) 直接属于 \(C(a)\)，不需要另证周期延拓光滑。本项目第十个月第 3 周的论证（端点处全阶导数为零 ⇒ 周期延拓光滑，`TrackB-Week03.md` §2）结论正确，等价于 \(C(a)\subseteq K(a)\) 这一步。
- 此前转述「\(K(a)\)：\([-a,a]\) 上光滑 \(2a\) 周期函数的限制」与原文一致（还需加上「在 \([-a,a]\) 外为 0」）。

## 3. Y3：定理陈述

**Theorem 1（p. 310，原文逐字）.** *Let \(a=\log 2/2\). We have \(\langle\varphi,\varphi\rangle=T_{\mathbf Q}(\varphi*\tilde\varphi)\ge0\) for every \(\varphi\in K(a)\), where equality holds if and only if \(\varphi=0\).*

- 严格正定（不是只有半正定），但**没有一致下界** \(\mu\|\varphi\|^2\)。
- 只对 \(k=\mathbf Q\)、只对这一个 \(a\)。引言（p. 283）说「for \(a\le\log2/2\)」，但 Theorem 1 本身只陈述 \(a=\log2/2\)；由于 \(K(a')\not\subseteq K(a)\)，较小的 \(a'\) 不能直接由包含关系推出。P62 只需要 \(C(a')\subseteq C(a)\subseteq K(a)\)，不受影响。
- 无附加条件：不要求极点项消去，不要求奇偶性（证明中按奇偶分开，\(K_{\rm odd}\perp K_{\rm even}\)，p. 287）。

**Theorem 2（p. 321，原文逐字）.** *The Riemann hypothesis for \(\zeta_k(s)\) holds if and only if the hermitian form \(\langle\ ,\ \rangle\) on \(\widehat{K(a)}\) is non-degenerate for every \(a>0\).*

这里 \(\widehat{K(a)}=W\oplus\widehat{K_N(a)}\) 是关于 \(\langle\ ,\ \rangle\) 的完备化（§4）；结论关于**一切** \(a\) 的**非退化性**，等价于 RH。它与 Theorem 1（一个固定 \(a\) 上的正定性）是不同的命题，不得混用。

**其他相关结果（原文已读，未复核证明）.** Lemma 2（p. 289）：存在 \(a_0>0\) 使 \(a\le a_0\) 时 \(\langle\ ,\ \rangle|K(a)\) 正定，且有一致下界 \(\mu\)，\(a_0\) 不显式；Proposition 1（p. 284）：奇函数上的正定性 ⟺ RH；Proposition 2（p. 291）：\(C(a)\) 上非退化；Proposition 7（p. 322）：\(k=\mathbf Q\) 时 \(K(a)\) 上对一切 \(a\) 非退化。

**与本项目定理 3.2 的关系.** Yoshida 的 Lemma 2 与本项目 `TrackB-Week01.md` 定理 3.2 机制相同（窄支撑上阿基米德项的 \(\mathrm{Re}\,\psi\) 增长压过常数，见原文式 (2.4)）。本项目的贡献只是**显式常数**（\(\ell\le0.085\)，\(\ell\le0.08\) 时 \(0.068\)），不是新方法。

## 4. Y4：有限计算的证明地位（§6，pp. 302–310）

**结构**（原文）：
1. 按奇偶分开；式 (6.3) 给出 \(\langle\varphi,\varphi\rangle\) 的下界（由 (6.2)，\(\|\varphi\|=1\) 时奇函数的极点项 \(\ge-(e^a-e^{-a}-2a)=-(1/\sqrt2-\log2)\)，偶函数的极点项 \(\ge0\)）。
2. 式 (6.7)：在 Fourier 模 \(|n|>N\) 的子空间 \(K_N(a)\) 上的显式下界；取 \((t_1,N)=(50,10)\) 得 (6.8) \(\langle\varphi,\varphi\rangle\ge1.52\|\varphi\|^2\)，取 \(N=199\) 得 (6.9) \(\ge4.08\|\varphi\|^2\)。
3. 正交补约化：奇函数情形化为 10×10 矩阵 \((\langle\omega_i',\omega_j'\rangle)\)，用 \(\epsilon=1/40\) 的扰动界与 (6.16)；偶函数情形化为 200×200 矩阵，用 \(1/2000\) 的扰动界与 (6.24)。
4. 矩阵元由显式公式 (5.15)、(5.16)（含无穷级数与 \(\psi\) 值）数值计算。

**原文没有给出的东西**：
- 奇函数情形：只说 \(U\) 的顺序主子式为正可由「简单的三角化」验证，未列出 \(\langle\omega_i,\omega_j\rangle\) 的数值；
- 偶函数情形：200×200 矩阵的消元「在计算机上相当容易验证」（p. 310），未列出数值、计算精度、区间运算或舍入误差的控制；
- 因此最后一步本项目**无法从原文复核**，记为外部声称。若要复现，需要重算 \(\langle\omega_i,\omega_j\rangle\) 并做带误差控制的矩阵检验——这超出第一周范围（计划禁止新的 P62 数值工作），**本项目不提议**，除非用户另行批准。

**标量常数抽查**（数值，不是证明；`Experiments/Month11/yoshida_constants.py`，结果 `yoshida_constants.out`，mpmath 30 位）：

| 量 | 原文 | 本项目计算 | 结论 |
|---|---|---|---|
| \(t_0\)（\(\mathrm{Re}\,\psi(\tfrac14+\tfrac{it}2)=0\)） | 2.0320… | 2.0320584 | 一致 |
| \(\int_0^{t_0}\mathrm{Re}\,\psi(\tfrac14+\tfrac{it}2)dt\) | −2.7626… | −2.7626309 | 一致（(6.7) 中取 2.77，偏保守） |
| \(C\)（\(t_1=50\)） | 3.2188… | 3.2188592 | 一致 |
| (6.7) 右端（\(t_1=50,N=10\)） | ≥ 1.52 | 1.53873 | 一致 |
| \(C\)（原文 \(t_1=700\)） | 5.9914… | 5.8579331（\(t_1=700\)）；5.9914645（\(t_1=800\)） | **原文笔误**：印出的 \(C\) 对应 \(t_1=800\) |
| (6.7) 右端（\(N=199\)） | ≥ 4.08 | 4.11077（\(t_1=700\)）；4.10833（\(t_1=800\)） | 两种读法下 (6.9) 都成立 |
| \(C_1^2\)，\(C_1^2/10\) | 0.3508…，0.03508… < 0.038 | 0.35080976，0.03508 | 一致 |
| \(C_2^2\)，\(C_2^2/199\) | 0.3321…，0.001668… < 0.00204 | 0.33210309，0.0016689 | 一致 |

**另一处笔误.** p. 309 写「there exists a \(v_i\in\widehat{K_{10,\rm even}(a)}\)」，但偶函数情形用的是 \(N=199\)（\(\eta_n=\omega_{n+199}\)，(6.21) 用 (6.9) 的 4.08），应为 \(K_{199,\rm even}\)。上下文无歧义，不影响结论。

## 5. 对用户报告各项说法的核对

| 报告的说法 | 原文 | 结论 |
|---|---|---|
| Theorem 1 在 p. 310，\(a=(\log2)/2\) | p. 310 | 正确 |
| 本项目把阈值写成 \(2^{24}\) | — | 本项目没有这一表述（`Month11_Proposal.md` §9.1） |
| \(K(a)=W\oplus K_N(a)\) | p. 282、p. 292（§4） | 正确 |
| 200×200 矩阵 | p. 309（偶函数情形） | 正确；奇函数情形为 10×10 |
| Theorem 2 在 p. 321 | p. 321 | 正确；内容见 §3 |
| Project Euclid 开放获取 | 用户已提供 PDF | 不影响核查 |

## 6. 等级汇总

| 内容 | 等级 |
|---|---|
| Theorem 1、Theorem 2、\(C(a)\)、\(K(a)\) 的原文陈述 | 本项目机械核对（原文逐字） |
| 本项目 \(W\) 与 Yoshida \(\langle\ ,\ \rangle\) 的对应；P62 族 \(\subseteq C((\log2)/2)\) | 手写核对（依赖原文式 (1.4)） |
| Theorem 1 的解析约化（§6 的 (6.2)–(6.27)） | 外部声明已读；标量常数数值抽查一致 |
| Theorem 1 最后的 10×10、200×200 矩阵检验 | 外部声称，本项目未复现（原文未给出数值与误差控制） |
| Theorem 1 整体 | **不是**本项目独立数学验证；不得写成「本项目独立验证了 Yoshida Theorem 1」（第一周审核 §一） |

RH 未由本项目证明。
