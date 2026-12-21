# H1(\(\mathbb Q\)) 手写证明的逐项审核（第十一个月第三周 T1）

| 项 | 内容 |
|---|---|
| 审核对象 | [`Month11_MechanismAudit.md`](Month11_MechanismAudit.md) §4.2（提交 `47b9ce1` 版本，正文未改） |
| 检查清单 | [`Week03_Tasks.md`](../../MonthlyPlans/Month11/Week03_Tasks.md) T1：H1-a 至 H1-e（开工前写定） |
| 外部陈述 | `ERH/Primes/Gaussian/Spec.lean :: Explicit`（外部声明已读，本周重读原文核对量词） |
| Mathlib | Lean `v4.37.0`，mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`（`lake-manifest.json`）；下文声明名均在该版本源码中逐一检索到 |
| 性质 | 手写审核，作者与第二周证明的作者相同；没有第二位独立读者。**是否关闭 P42 由审核决定** |

**边界.** 本文是对 \(K=\mathbb Q\)、单个权重 \(w(p)=(1-\frac1p)\frac{\log p}p\) 的 Gaussian 显式公式下界的审核，不是 RH 的证明，也不是 RH 的证据。外部路线的比较端（GB-3、GB-4）外部声称，本项目未复核。**RH 未由本项目证明。**

## 0. 结论

| 编号 | 检查项 | 结论 | 修订内容（均不改变陈述） |
|---|---|---|---|
| H1-a | 同一组参数下的边界估计 | **修订后通过** | 参数条件集中为一张表（§1），补出原文未定的 \(x_0\) 与门槛 \(T_0\) 的显式选择，三条边与右线尾部在这同一组条件下重推（§2）；原文各步的不等式全部成立 |
| H1-b | 留数集合完整性 | **修订后通过** | 原文的 C5（零点孤立、单极点留数 = 重数）改为 Mathlib 声明加初等论证（§3），并补上 \(z=1\) 处留数的推导 |
| H1-c | 素数截断一致性 | **通过** | §4：对一切 \(|t-T|\le2\delta T\)、一切 \(R\ge\delta T/10000\)、一切 \(T\ge T_0\) 逐素数成立，不依赖窗口位置 |
| H1-d | 误差吸收与量词顺序 | **通过** | §5：\(3\delta\to5\delta\) 的余量 \(e^{2\delta T}\) 吸收依赖 \(b_E\) 的常数 \(b_EC_2\)；\(T_0\) 依赖 \(b_E\) 与 `Explicit` 的「\(\forall b\ \exists A\ \forall^\infty T\)」一致 |
| H1-e | 文献 | **修订后通过** | 原文的 C6（矩形留数定理）改为 Mathlib 的矩形 Cauchy–Goursat 定理 + 主部相减 + 一个初等引理（§6），证明不再依赖教材；教材出处只作参考，并注明未核对页码 |

**审核意见（本项目）.** 五项全部「通过」或「修订后通过」，修订都不改变陈述。按任务单的通过标准，**建议关闭 P42 的数学部分**，证据等级为「独立数学验证（手写，经一次逐项审核）」，非 Lean。最终由审核决定。

**审核状态（第三周审核 `Audit/Month11_Week03.md`，2026-12-21）：通过，P42 数学部分关闭.** 记录口径：在 \(K=\mathbb Q\)、指定单一素数权重及 Gaussian 测试函数的范围内，已完成非临界零点对应显式公式下界的手写证明，并经一次独立 AI 逐项审核；尚未 Lean 形式化，尚无第二位独立人类读者。「独立」指相对外部证明的独立手写重建；这不是对一般数域外部 `Explicit` 的复核，也不是 RH 的证明。**已审核、未形式化。**

---

## 1. 参数表（全文只用这一组条件）

| 记号 | 条件 | 依赖 |
|---|---|---|
| \(\delta\) | \(0<\delta<\frac1{1000}\) | 给定 |
| \(\rho\) | \(\zeta(\rho)=0\)，\(\frac12+10\delta<\Re\rho<1\) | 给定（\(r(\rho)\ne0\) 即 \(\rho\) 是该带中的零点） |
| \(c\) | \(0<c\le\delta^2/10^{12}\)；于是 \(c\le\delta<1\) | 给定（证明对这个区间内**一切** \(c\) 成立，强于 `Explicit` 要求的 \(\forall^{\to0^+}c\)） |
| \(x_0\) | \(x_0:=\frac12+\frac\delta2\) | \(\delta\) |
| \(L\) | \(L:=\max(|\Im\rho|,\sqrt{32/c})\) | \(\rho,c\) |
| \(Q\)，\(Z_Q\) | \(Q:=[x_0,1]\times[-L-1,L+1]\)，\(Z_Q:=\{z\in Q:\zeta(z)=0\}\)，有限（§3 (b3)） | \(\delta,\rho,c\) |
| \(a\) | \(a\in(x_0,\frac12+\delta)\)，\(a\notin\{\Re z:z\in Z_Q\}\)（有限集之外，可取） | 同上 |
| \(H\) | \(H\in(L,L+1)\)，\(H\notin\{|\Im z|:z\in Z_Q\}\)；于是 \(cH^2\ge cL^2\ge32\) | 同上 |
| \(S\) | \(S:=\{z:\zeta(z)=0,\ a\le\Re z<1,\ |\Im z|\le H\}\subseteq Z_Q\) | 同上 |
| 矩形 | \(B:=[a,2]\times[-H,H]\)，逆时针边界 \(\partial B\) | 同上 |
| \(b_E\) | \(b_E>0\) | 给定 |
| 窗口 | \(v=cT\)，\(|t-T|\le2\delta T\)；于是 \(t\in[(1-2\delta)T,(1+2\delta)T]\subset[\frac T2,\frac{3T}2]\) | \(T\) |
| 常数 | \(M_{\rm left}:=\max_{|y|\le H}|D(a+iy)|\)，\(M_{\rm hor}:=\max_{x\in[a,2]}|D(x\pm iH)|\)，\(\mu_2:=\sum_pw(p)/p\)；\(C_1:=\frac1{2\pi}\big(2HM_{\rm left}+2(2-a)M_{\rm hor}+\sqrt{2\pi}\,\mu_2\big)\)，\(C_2:=C_1+\mu_2\) | \(\delta,\rho,c\)（经 \(a,H\)）；**不依赖** \(t,T,b_E\) |
| 门槛 | \(T_0:=\max\big(\frac2c,\ \frac{20000\,b_E}\delta,\ \frac{\log^+(b_EC_2)}{2\delta}\big)\)，\(T\ge T_0\) | \(\delta,\rho,c,b_E\) |

由 \(T\ge T_0\)：\(cT\ge2\)（故 \(v\ge2\)，\(2\pi v\ge1\)）；\(b_E\le\delta T/20000\)（故 \(b_E\le\delta T\)）；\(b_EC_2\le e^{2\delta T}\)。

误差率 \(\mathrm{err}(T):=e^{(-\frac12+3\delta)T}\)。核 \(K_{v,t}(z)=\exp\big((z-1)t+\frac v2(z-1)^2\big)\)，\(z=x+iy\) 时 \(|K_{v,t}(z)|=\exp\big((x-1)t+\frac v2((x-1)^2-y^2)\big)\)。

**与原文的差别.** 原文 §4.2 第 4 步只写「取 \(x_0\in(\frac12,\frac12+\delta)\)」，第 8 步把 \(T\) 的门槛分散在三处（\(T\ge b_E/\delta\)、\(T\ge20000b_E/\delta\)、「\(T\) 大」），第 6 步用到 \(c\le1\) 但没有写出。上表把它们收拢，数学内容不变。

## 2. H1-a：边界估计（同一组参数）

**恒等式.** 记 \(f=D\cdot K_{v,t}\)。设 \(P:=S\cup\{1\}\)。由 §3、§6，
\[
\oint_{\partial B}f=2\pi i\sum_{z\in P}r(z)K_{v,t}(z).
\]
按 Mathlib 矩形边界的写法（§6），\(\oint_{\partial B}f=\int_{\rm bottom}-\int_{\rm top}+i\int_{-H}^{H}f(2+iy)dy-i\int_{-H}^{H}f(a+iy)dy\)，其中 \(\int_{\rm bottom}=\int_a^2f(x-iH)dx\)、\(\int_{\rm top}=\int_a^2f(x+iH)dx\)。除以 \(2\pi i\) 并移项：
\[
\frac1{2\pi}\int_{-H}^{H}f(2+iy)\,dy=\sum_{z\in P}r(z)K_{v,t}(z)+\frac1{2\pi i}\Big(\int_{\rm top}-\int_{\rm bottom}\Big)+\frac1{2\pi}\int_{-H}^{H}f(a+iy)\,dy .
\]
又由原文第 2、3 步（Gaussian 反演与 Fubini，审核已独立核对指数化简），\(\sum_pw(p)\varphi_v(\log p-t)=\frac1{2\pi}\int_{\mathbb R}f(2+iy)dy\)。所以
\[
\Big|\sum_pw(p)\varphi_v(\log p-t)-\sum_{z\in P}r(z)K_{v,t}(z)\Big|\le\frac{2H M_{\rm left}}{2\pi}\max_{\rm left}|K|+\frac{2(2-a)M_{\rm hor}}{2\pi}\max_{\rm hor}|K|+\frac1{2\pi}\int_{|y|>H}|f(2+iy)|dy .
\]
\(M_{\rm left},M_{\rm hor}<\infty\)：\(D\) 在两条紧线段上连续（线段上无极点，§3 (b5)）。

下面三条估计**只用**参数表中的条件。

**(a) 左边 \(x=a\)，\(|y|\le H\).** \(a-1\in(-\frac12,-\frac12+\delta)\) 为负，\(t\ge(1-2\delta)T\)，故
\((a-1)t\le(a-1)(1-2\delta)T\le(-\tfrac12+\delta)(1-2\delta)T=(-\tfrac12+2\delta-2\delta^2)T\)。
\(\frac v2\big((a-1)^2-y^2\big)\le\frac{cT}2\cdot\frac14\le\frac{\delta T}8\)（\(c\le\delta\)）。合计 \(\le(-\frac12+2\delta+\frac\delta8)T\le(-\frac12+3\delta)T\)，即 \(\max_{\rm left}|K|\le\mathrm{err}(T)\)。

**(b) 上下边 \(y=\pm H\)，\(x\in[a,2]\).** \((x-1)t\le\max(0,t)\le\frac32T\)；\(\frac v2\big((x-1)^2-H^2\big)\le\frac{cT}2-\frac{cH^2}2T\le\frac T2-16T\)（\(c\le1\)，\(cH^2\ge32\)）。合计 \(\le-14T\le(-\frac12+3\delta)T\)，即 \(\max_{\rm hor}|K|\le\mathrm{err}(T)\)。

**(c) 右线尾部 \(x=2\)，\(|y|>H\).** \(|D(2+iy)|\le\sum_pw(p)/p=\mu_2\)。\(|K_{v,t}(2+iy)|=\exp(t+\frac{cT}2-\frac{cT}2y^2)\)。由 \(cy^2\ge cH^2\ge32\) 与 \(cT\ge2\)：
\(\frac{cT}2y^2=\frac{cy^2}4T+\frac{cT}4y^2\ge8T+\frac{y^2}2\)。于是 \(|K|\le\exp\big((\frac32+\frac12-8)T\big)e^{-y^2/2}\le\mathrm{err}(T)\,e^{-y^2/2}\)，尾部积分 \(\le\frac{\mu_2\sqrt{2\pi}}{2\pi}\mathrm{err}(T)\)。

**合计.** 对参数表中的一切 \(t\) 与 \(T\ge T_0\)：
\[
\Big|\sum_pw(p)\varphi_v(\log p-t)-\sum_{z\in P}r(z)K_{v,t}(z)\Big|\le C_1\,\mathrm{err}(T).\tag{E1}
\]
左端第一项是实数，所以 \(\sum_{z\in P}r(z)K_{v,t}(z)\) 的虚部 \(\le C_1\mathrm{err}(T)\)，(E1) 对实部同样成立。三条估计用的是同一个 \(a\)、同一个 \(H\)、同一个窗口，常数 \(C_1\) 不依赖 \(t,T,b_E\)。**H1-a 通过**（表述修订见 §1）。

## 3. H1-b：留数集合完整性与极点结构

(b1) **\(D\) 在 \(\Re z>\frac12\) 上的延拓.** \(\Re z>1\) 时 \(D(z)=\sum_pw(p)p^{1-z}=G(z)-G(z+1)\)，\(G(z)=\sum_p\log p\,p^{-z}\)；\(-\frac{\zeta'}\zeta=G+H_2\)，\(H_2(z)=\sum_p\sum_{k\ge2}\log p\,p^{-kz}\)（Mathlib `LSeries_vonMangoldt_eq_deriv_riemannZeta_div`，`Mathlib/NumberTheory/LSeries/Dirichlet.lean`，给出 \(\Re s>1\) 时 \(L(\Lambda,s)=-\zeta'(s)/\zeta(s)\)；按素数幂重排是绝对收敛级数的重排）。\(H_2\) 在每个 \(\Re z\ge\sigma>\frac12\) 上一致绝对收敛，故在 \(\Re z>\frac12\) 全纯；\(G(\cdot+1)\) 在 \(\Re z>0\) 全纯。于是
\[
D:=-\frac{\zeta'}\zeta-H_2-G(\cdot+1)\quad\text{在 }\{\Re z>\tfrac12\}\setminus(\{1\}\cup\{\zeta=0\})\text{ 上全纯},
\]
并在 \(\Re z>1\) 上与级数一致（\(\zeta\) 在 \(\mathbb C\setminus\{1\}\) 上解析：Mathlib `analyticOn_riemannZeta`，`Mathlib/NumberTheory/LSeries/RiemannZeta.lean`）。

(b2) **零点处的局部结构（替代原 C5）.** 设 \(\zeta(z_0)=0\)，\(z_0\ne1\)。\(\zeta\) 在 \(z_0\) 解析，且在 \(z_0\) 的任何邻域内不恒为零（否则 \(z_0\) 不是零点集的孤立点，与 Mathlib `isDiscrete_riemannZetaZeros`（`Mathlib/NumberTheory/LSeries/ZetaZeros.lean`）矛盾）。所以 \(\zeta\) 在 \(z_0\) 的解析阶是某个自然数 \(m\ge1\)，由 Mathlib `AnalyticAt.analyticOrderAt_eq_natCast`（`Mathlib/Analysis/Analytic/Order.lean`）：在 \(z_0\) 附近 \(\zeta(z)=(z-z_0)^mg(z)\)，\(g\) 解析、\(g(z_0)\ne0\)。于是在 \(z_0\) 的去心邻域内
\[
\frac{\zeta'}\zeta(z)=\frac m{z-z_0}+\frac{g'}g(z),\qquad \frac{g'}g\ \text{在 }z_0\text{ 解析（初等计算）},
\]
\(D\) 在 \(z_0\) 是单极点，\(D(z)-\frac{-m}{z-z_0}\) 在 \(z_0\) 附近有界且延拓为解析，\(r(z_0)=-m\ne0\)。

(b3) **紧集中零点有限.** Mathlib `IsCompact.inter_riemannZetaZeros_finite`（同上文件）：任何紧集只含 \(\zeta\) 的有限个零点。用于 \(Z_Q\)。

(b4) **\(\Re z\ge1\) 无零点.** Mathlib `riemannZeta_ne_zero_of_one_le_re`（`Mathlib/NumberTheory/LSeries/Nonvanishing.lean`）。

(b5) **\(z=1\) 处（原文只写了结论）.** 令 \(h(s)=(s-1)\zeta(s)\)（\(s\ne1\)），\(h(1):=1\)。\(h\) 在 \(1\) 的去心邻域可微；Mathlib `riemannZeta_residue_one`（`Mathlib/NumberTheory/LSeries/RiemannZeta.lean`：\((s-1)\zeta(s)\to1\)，\(s\to1\)，\(s\ne1\)）给出 \(h\) 在 \(1\) 连续；可去奇点定理 Mathlib `Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt`（`Mathlib/Analysis/Complex/RemovableSingularity.lean`）给出 \(h\) 在 \(1\) 解析，\(h(1)=1\ne0\)。于是在 \(1\) 附近 \(\zeta=h/(s-1)\)，\(-\frac{\zeta'}\zeta=\frac1{s-1}-\frac{h'}h\)，\(r(1)=+1\)。

(b6) **完整性.** 闭矩形 \(\bar B=[a,2]\times[-H,H]\) 中 \(D\) 的奇点：
- \(\Re z\ge1\) 的部分：由 (b4) 无零点，唯一奇点是 \(z=1\)（(b5)），它在开矩形内（\(a<1<2\)，\(0<H\)）。
- \(a\le\Re z<1\) 的部分：奇点是 \(\zeta\) 的零点，\(|\Im z|\le H<L+1\)、\(\Re z\ge a>x_0\)，所以落在 \(Q\) 内，属于有限集 \(Z_Q\)。按 \(a,H\) 的选取，\(Z_Q\) 中没有点在 \(\Re z=a\) 或 \(|\Im z|=H\) 上；所以这些零点都在开矩形内，恰为 \(S\)。
- 右边 \(\Re z=2\)：无奇点。

所以**开矩形内的奇点恰为 \(P=S\cup\{1\}\)，边界上没有奇点**，且全是单极点（(b2)、(b5)）。另外：\(\rho\in S\)（\(\Re\rho>\frac12+10\delta>a\)，\(|\Im\rho|\le L<H\)）；\(S\) 共轭封闭（Mathlib `riemannZeta_conj`，`Mathlib/NumberTheory/Harmonic/ZetaAsymp.lean`，与矩形关于实轴对称）；\(S\subset\{\frac12<\Re z<1\}\)；\(S\) 上 \(r=-m_z\ne0\)。

**H1-b 修订后通过**：结论与原文第 1、4 步相同；原文依赖教材的 C5 改为 (b2)、(b3)、(b5) 的 Mathlib 声明与初等计算，并补出 \(r(1)=1\) 的推导。

## 4. H1-c：素数截断的一致性

**逐素数界.** 设参数表中的任意 \(t\)、任意 \(T\ge T_0\)，\(D_0:=\delta T/20000\)，素数 \(p\) 满足 \(|d|\ge D_0\)，\(d:=\log p-t\)，记 \(\varrho:=|d|/D_0\ge1\)。

1. \(\varphi_v(d)=(2\pi v)^{-1/2}e^{-d^2/(2cT)}\le e^{-d^2/(2cT)}\)（\(2\pi v\ge1\)）。
2. \(\frac{D_0^2}{2cT}=\frac{\delta^2T}{8\cdot10^8c}\ge\frac{10^{12}}{8\cdot10^8}T=1250\,T\)（\(c\le\delta^2/10^{12}\)），故 \(\frac{d^2}{2cT}\ge1250\,T\varrho^2\)。
3. \(\log p=t+d\le\frac32T+\varrho D_0\le\frac32T+\varrho T\)，故 \(\log p+(\frac12-3\delta)T\le2T+\varrho T\le3T\varrho^2\le1250\,T\varrho^2\)。
4. 合起来 \(\varphi_v(d)\le\exp\big(-\log p-(\frac12-3\delta)T\big)=p^{-1}\mathrm{err}(T)\)。

所以 \(\sum_{p:\ |\log p-t|\ge D_0}w(p)\varphi_v(\log p-t)\le\mu_2\,\mathrm{err}(T)\)。用到的只有 \(|t-T|\le2\delta T\)、\(cT\ge2\)、\(c\le\delta^2/10^{12}\)，**与 \(t\) 在窗口中的位置、与 \(R\)、与 \(u\) 无关**。

**与 (E1) 合并.** 对任何有限素数集 \(\mathcal P\supseteq\{p:|\log p-t|<D_0\}\)（\(w\varphi\ge0\)，丢掉 \(\mathcal P\) 外的项只会变小）：
\[
\sum_{z\in P}\Re\big(r(z)K_{v,t}(z)\big)\le\sum_{p\in\mathcal P}w(p)\varphi_v(\log p-t)+C_2\,\mathrm{err}(T).\tag{E2}
\]

**用于 \(\mathcal P=\{|\log p-t_0|\le R\}\).** 对 \(|u|\le\delta T\)、\(R\ge\delta T/10000\)、\(t_0:=T-u\)、\(y\in[0,b_E]\)、\(t:=t_0+y\)：\(|t-T|\le\delta T+b_E\le2\delta T\)（\(b_E\le\delta T\)），\(t\) 在窗口内；若 \(|\log p-t|<D_0\) 则 \(|\log p-t_0|<D_0+b_E\le\frac{\delta T}{20000}+\frac{\delta T}{20000}=\frac{\delta T}{10000}\le R\)（\(b_E\le\delta T/20000\)）。所以同一个 \(\mathcal P\) 对**一切** \(y\in[0,b_E]\) 满足 (E2) 的前提，且对一切 \(u,R\) 成立。**H1-c 通过。**

## 5. H1-d：误差吸收与量词顺序

**误差链.**
1. (E1)：边界与尾部，\(\le C_1\,\mathrm{err}(T)\)。
2. (E2)：再加截断，\(\le C_2\,\mathrm{err}(T)\)，\(C_2=C_1+\mu_2\)。
3. 对 \(y\in[0,b_E]\) 积分 (E2)（各项对 \(y\) 连续，\(\mathcal P\) 有限且不依赖 \(y\)）：\(K_{v,t_0+y}(z)=K_{v,t_0}(z)e^{(z-1)y}\)，故 \(\int_0^{b_E}K_{v,t_0+y}(z)dy=K_{v,t_0}(z)A(z)\)；\(z=1\) 项为 \(r(1)b_E=b_E\)；\(\int_0^{b_E}\varphi_v(\log p-t_0-y)dy=W(\log p-t_0)\)。得
\[
b_E+\sum_{z\in S}\Re\big(r(z)A(z)K_{v,t_0}(z)\big)\le\sum_{p\in\mathcal P}w(p)W(\log p-t_0)+b_EC_2\,\mathrm{err}(T).\tag{E3}
\]
4. \(b_EC_2\,\mathrm{err}(T)=b_EC_2e^{-2\delta T}\cdot e^{(-\frac12+5\delta)T}\le e^{(-\frac12+5\delta)T}\)，因为 \(T\ge\frac{\log^+(b_EC_2)}{2\delta}\)。

所以中间误差的指数 \(-\frac12+3\delta\) 与目标指数 \(-\frac12+5\delta\) 之间的余量 \(e^{2\delta T}\) 用来吸收常数 \(b_EC_2\)；这个常数依赖 \(b_E\)，所以门槛 \(T_0\) 必须在 \(b_E\) 之后选取。

**量词逐层对照**（外部 `Explicit` 原文次序，本周重读）：

| `Explicit` 的层 | 本证明的选取 | 依赖是否只用到前面的量 |
|---|---|---|
| \(\forall\delta\in(0,\frac1{1000})\) | — | — |
| \(\forall\rho\)（\(\frac12+10\delta<\Re\rho<1\)，\(r(\rho)\ne0\)） | — | — |
| \(\forall^{\to0^+}c\) | 证明对一切 \(c\in(0,\delta^2/10^{12}]\) 成立 | 是 |
| \(\exists S\)（含 \(\rho\)、共轭封闭、在带内、\(r\ne0\)） | §1 的 \(S\)，经 \(x_0,L,a,H\) | 是：只依赖 \(\delta,\rho,c\) |
| \(\forall b\,(>0)\) | \(b=b_E\) | — |
| \(\exists A\)（\(S\) 上非零、共轭相容、实点处正） | \(A(z)=\int_0^{b_E}e^{(z-1)y}dy\)（原文第 9 步） | 是：只依赖 \(b_E\) |
| \(\forall^\infty T\) | \(T\ge T_0(\delta,\rho,c,b_E)\) | 是 |
| \(\exists W\)（非负、1-Lipschitz、沿 \(b\) 周期化和 \(\le1\)） | \(W(x)=\int_0^{b_E}\varphi_{cT}(x-y)dy\)（原文第 9 步） | 是：只依赖 \(b_E,cT\)，不依赖 \(u,R\) |
| \(\forall g,u,R\)（\(|u|\le\delta T\)，\(R\ge\delta T/10000\)） | 单元素族；§4 对一切 \(u,R\) 成立 | — |
| 结论 | (E3) + 第 4 步，右端的 \(\sum'\) 只有 \(\mathcal P\) 中有限项非零 | — |

`Explicit` 的结论左端是 \(b\cdot\Re r(1)+\sum_{z\in S}\Re(r A e^{\cdots})-e^{(-\frac12+5\delta)T}\)，与 (E3) 完全对应（\(\Re r(1)=1\)，指数 \((z-1)(T-u)+\frac{cT}2(z-1)^2\) 即 \(K_{cT,t_0}\)）。**H1-d 通过。**

## 6. H1-e：矩形留数公式的替代证明与文献

**原文 C6** 引用教材的矩形留数定理。本节改为 Mathlib 已有定理加初等论证，使证明不依赖教材。

**Mathlib 输入.** `Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`（`Mathlib/Analysis/Complex/CauchyIntegral.lean`）：若 \(g\) 在闭矩形 \([z.\mathrm{re},w.\mathrm{re}]\times[z.\mathrm{im},w.\mathrm{im}]\) 上连续，在开矩形中除可数集外复可微，则
\(\int_{z.\mathrm{re}}^{w.\mathrm{re}}g(x+iz.\mathrm{im})dx-\int_{z.\mathrm{re}}^{w.\mathrm{re}}g(x+iw.\mathrm{im})dx+i\int_{z.\mathrm{im}}^{w.\mathrm{im}}g(w.\mathrm{re}+iy)dy-i\int_{z.\mathrm{im}}^{w.\mathrm{im}}g(z.\mathrm{re}+iy)dy=0\)。下文把这个四项组合记为 \(\oint_{\partial B}g\)，取 \(z=a-iH\)，\(w=2+iH\)。

**主部相减.** 令 \(g(\xi):=f(\xi)-\sum_{z\in P}\frac{r(z)K_{v,t}(z)}{\xi-z}\)，\(\xi\in\bar B\setminus P\)。在 \(z\in P\) 附近，
\[
f(\xi)-\frac{r(z)K(z)}{\xi-z}=K(\xi)\Big(D(\xi)-\frac{r(z)}{\xi-z}\Big)+r(z)\frac{K(\xi)-K(z)}{\xi-z},
\]
第一项由 §3 (b2)/(b5) 延拓为解析，第二项是整函数 \(K\) 的差商，延拓为解析；其余主部项在 \(z\) 处解析。所以 \(g\) 在每个 \(z\in P\) 有极限，按极限定义 \(g(z)\) 后 \(g\) 在 \(\bar B\) 上连续，在开矩形中除有限集 \(P\) 外复可微（\(\bar B\) 上 \(f\) 只在 \(P\) 有奇点，§3 (b6)）。由上面的 Mathlib 定理，\(\oint_{\partial B}g=0\)，即
\[
\oint_{\partial B}f=\sum_{z\in P}r(z)K_{v,t}(z)\oint_{\partial B}\frac{d\xi}{\xi-z}.
\]

**初等引理.** 若 \(z_0\) 在开矩形 \((x_1,x_2)\times(y_1,y_2)\) 内，则 \(\oint_{\partial B}\frac{d\xi}{\xi-z_0}=2\pi i\)（按上面的四项组合，即逆时针边界）。

*证明.* 逆时针依次记四个角为 \(c_1=x_1+iy_1\)，\(c_2=x_2+iy_1\)，\(c_3=x_2+iy_2\)，\(c_4=x_1+iy_2\)，\(c_5=c_1\)；四项组合恰是沿 \(c_1\to c_2\to c_3\to c_4\to c_1\) 的有向线段积分之和。对一条有向线段 \(\xi(s)=c_k+s(c_{k+1}-c_k)\)，\(s\in[0,1]\)，\(z_0\) 严格在它的左侧（\(z_0\) 是凸多边形的内点），所以 \(\xi(s)-z_0\) 不经过 0，且其辐角沿 \(s\) 严格单调增加、总增量 \(\theta_k\in(0,\pi)\)（\(c_k-z_0\) 到 \(c_{k+1}-z_0\) 的逆时针夹角；严格在左侧等价于叉积 \(\Im\big(\overline{(c_k-z_0)}(c_{k+1}-z_0)\big)>0\)）。在这条线段上 \(\log(\xi-z_0)\) 有连续分支（线段落在以 \(z_0\) 为顶点、张角 \(<\pi\) 的锥内），故
\[
\int_{c_k\to c_{k+1}}\frac{d\xi}{\xi-z_0}=\log\frac{|c_{k+1}-z_0|}{|c_k-z_0|}+i\theta_k .
\]
四段相加：实部望远镜求和为 0；虚部 \(\sum\theta_k\)。四次逆时针旋转把方向 \(c_1-z_0\) 带回自身，所以 \(\sum\theta_k\in2\pi\mathbb Z\)；又每个 \(\theta_k\in(0,\pi)\)，\(\sum\theta_k\in(0,4\pi)\)。故 \(\sum\theta_k=2\pi\)。∎

（右边一段的直接计算作为核对：\(\xi=x_2+i\eta\)，\(\alpha=x_2-x_0>0\)，\(\int\frac{i\,d\eta}{\alpha+i(\eta-y_0)}=\big[\tfrac12\log(\alpha^2+(\eta-y_0)^2)\big]+i\big[\arctan\tfrac{\eta-y_0}\alpha\big]\)，虚部正是该段对 \(z_0\) 的张角。）

合起来 \(\oint_{\partial B}f=2\pi i\sum_{z\in P}r(z)K_{v,t}(z)\)，即 §2 用到的恒等式。

**文献（参考，证明不依赖）.** 原文 C5、C6 对应的经典结果见 L. V. Ahlfors, *Complex Analysis*, 3rd ed., McGraw-Hill, 1979，第 4 章「零点与极点」与「留数定理」两节。**版本与章节按通行版本的目录给出，本项目没有在原书上核对页码与节号**；修订后的证明（§3、§6）只用 Mathlib 声明与初等论证，不依赖这一出处。

**Gaussian 积分.** 原文第 2 步引用的 Mathlib `integral_cexp_quadratic`（`Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean`）陈述为：\(\Re b<0\) 时 \(\int_{\mathbb R}e^{bx^2+cx+d}dx=(\pi/(-b))^{1/2}e^{d-c^2/(4b)}\)。取 \(b=-\frac v2\)、\(c=i(v+t-x)\)、\(d=\frac v2+t-x\) 即得原文的式子（审核已独立核对指数化简）。

**H1-e 修订后通过。**

## 7. 本审核没有做的事

- 没有给出 \(C_1\) 的数值（依赖 \(D\) 在 \(\Re z=a\)、\(|\Im z|=H\) 上的上界）；它只影响门槛 \(T_0\)，不影响任何量词。
- 没有形式化（Lean 延后，须用户批准）。§3、§6 所列 Mathlib 声明说明这条证明在当前 Mathlib 中有现成的入口，但这不是形式化。
- 没有第二位独立读者；这是作者本人的隔日式逐项复查。建议审核重点看 §6 的初等引理与 §4 第 3 步。

## 8. 不声称

- 不声称外部 `Explicit` 的一般情形（任意数域、任意有限族）已由本项目复核；本文只处理 \(K=\mathbb Q\)、单个权重。
- 「非临界零点 ⇒ Gaussian 光滑下界」不是 RH 的证明，也不是 RH 的证据。外部 gain 是几何张量价格之差，不是 von Neumann 熵。
- 不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
