# R8 入口审查（第十二个月第一周）

| 项 | 内容 |
|---|---|
| 依据 | [`Month12.md`](../Month12.md) V1.0 §二（E1–E7、X1–X6、§2.3）、§三；任务单 [`Week01_Tasks.md`](Week01_Tasks.md)（开工前写定，未改动） |
| 问题 | 在 \(K=\mathbb Q\) 上，能否由 `BandExcess` 构造非零整数 \(N\)，使其阿基米德高度的可证上界小于 core 素数上局部整除量的可证下界（`Month11_Conclusion.md` §3） |
| 性质 | 手写证明（待审核）；数值核对 `Experiments/Month12/r8_intake_check.py` 不是证明 |
| 日期 | 2026-12-21 |
| 审核 | 第一周 B+，有条件通过（[`Audit/Month12_Week01.md`](../../../Audit/Month12_Week01.md)）。Gate M12-E 批准无候选通过。审核后修订（2026-12-21）：命题 7(a) 表述、命题 7(b) 局部赋值的限定、注 6 的渐近量词、S-2 的记录口径、经典输入出处；修订处标「审核后」。完整证明与出处见 [`R8_Reductions.md`](R8_Reductions.md) |

**边界.** 本文是入口审查，不是证明路线。不声称 RH、Weil 正性或「谱 = 零点」；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。外部 gain 是几何张量价格之差，不是 von Neumann 熵。第 2.5 节的推论**以 RH 为假设**，不是 RH 的证明或证据。**RH 未由本项目证明。**

## 0. 结论

**搜索结果.** S-1、S-2、S-3 三类来源都没有给出满足 E1–E7 的对象。

| 来源 | 结论 | 卡点或归约 |
|---|---|---|
| S-1 插值行列式 | 本周内未能写出满足 E1 的完整定义；两个子类给出归约 | 多项式行、整数节点：阿基米德下限与 X1 相同（命题 7(a)）；素数节点的广义 Vandermonde：行因子保证的统一局部贡献 \(v_{p_i}\ge k_1\) 由构造付费，落入 X6（命题 7(b)；\(V\) 中其他差的偶然整除未分析，审核后限定）。没有找到能把 \(H\) 的长度带进局部下界的函数族 |
| S-2 Siegel 引理 | 局部一侧归约到 X6；**未解决的数学障碍**：超额进入非零性的机制没有找到（审核后口径） | 命题 8：同余条件给出的整除对格中一切向量成立；「\(A<\log Q\)」本身只迫使 \(N=0\)。约束个数与超额无关。不声称所有 Siegel 引理路线已被排除 |
| S-3 显式 Padé | 本周内未能写出满足 E1 的完整定义 | 命题 9：经典构造的算术因子中 \(v_p\) 只由 \((n,p)\) 决定，与 core、\(s\)、\(H\) 无关；只在单个 \(s\) 上使用假设即被命题 2 排除，只经固定区间的 \(\theta\) 线性统计使用素数即为 X2 的输入形状 |

**数学成果（手写，待审核）.** E4 的公共检验（§2）对假设本身给出以下结论，三类来源共用：
1. **命题 2（短 \(H\) 无条件成立）**：\(H\) 的对数直径 \(\le\varepsilon_0=\frac1{16U}\)（\(U=Xb^2\)）时，满足 `RegularL` 与 `BandExcess` 的 \((L,\mathrm{core})\) 无条件存在。因此**只在单个 \(s\) 上使用 `BandExcess` 的论证都不可能导出矛盾**；第十一个月 F1 正属此类。
2. **命题 3（\(d\ne1\)）**：\(d=0\) 或 \(d\ge2\) 时，对一切 \(H\)，`BandExcess` 无条件可满足（权重 \(w_0\)）。只有 \(d=1\) 有意义。
3. **命题 4（对伸缩参数平均）**：在长度为 \(\ell\) 的伸缩区间上平均后，`BandExcess` 只剩下一个 \(\psi\) 型窗口超额：某个对数长度 \(\ell\) 的窗口上 \(\sum w(p)\ge\ell\big(1+\frac b{mB}\big)\)。
4. **推论 5（以 RH 为假设）**：RH 成立时，若 \(H\) 含对数长度 \(\ell>C\,B\,b^{-50}\log^2U\) 的区间，则不存在满足 `RegularL` 与 `BandExcess`（\(d=1\)，\(0\le w\le\log p/p\)）的 core。这在 \(d=1\) 与这类 \(H\) 上回答了 `Month11_MechanismAudit.md` §1.2 问题 3 中「RH 是否排除 `BandExcess`，本文未判定」：碎片化 core 的障碍可由对伸缩参数平均绕开。
5. **注 6（强度定位，审核后改正量词）**：在 H1(\(\mathbb Q\))、命题 S、`RoundStatement` 三份已审核手写证明的前提下，若 R8 目标定义为 \(T(J)\) 对所有充分大的 \(J\) 成立，则该渐近 R8 目标与 RH 等价。固定某个 \(J\) 的 \(T(J)\) 与 RH 是否等价，本文不断言。R8 不是比 RH 更弱的中间目标。

**Gate M12-E**：建议无候选通过，**审核批准**（`Audit/Month12_Week01.md` §三）。R8 记为「数学入口仍然缺失（第十二个月入口审查，三类经典小性来源均未给出满足判据的对象）」。

## 1. 记号

沿用 `Month11_RoundStatement.md` §1：
- \(q\ge2\) 为整数，\(B=\log q\)；\(J\ge10^5\)；\(m=b^J\)，\(X=m^2b^{100}\)，\(U=Xb^2\)；
- \(x_p=\log p-\log X\)；对 \(s\in[1/b,b]\)，\(\tau=\log s\)，\(y_p(\tau)=x_p+\tau\)；
- \(P(s)=\{p:(s/X)p\in\mathrm{core}\}=\{p:y_p(\tau)\in\log\mathrm{core}\}\)。

`RegularL`、`BandExcess`、band 的定义按该文 §1。权重 \(0\le w(p)\le\frac{\log p}p\)；\(w_0(p):=(1-\frac1p)\frac{\log p}p\)。

记
\[
F(\tau):=\sum_pw(p)\,\mathbf 1\big[y_p(\tau)\in\log\mathrm{core}\big],
\]
则 `BandExcess` 即：对一切 \(\tau\in\log H\)，\(F(\tau)\ge\frac Bd+\frac bm\)。

## 2. E4 的公共检验：假设本身在什么情形下有内容

E4 要求超额进入的那一侧「不能无条件证明」。比较规则（任务单 T1）：若某类满足 `RegularL` 与 `BandExcess` 的配置**真实存在**，则只用到这类配置所满足信息的论证不能导出矛盾。

### 2.1 引理 1（素数位置模 \(B\) 的分离）

对一切素数 \(p\ne p'\le N\) 与一切 \(k\in\mathbb Z\)：\(|\log p'-\log p-kB|>\frac1{4N}\)。

*证明.* 必要时交换 \(p,p'\)，可设 \(k\ge0\)。令 \(A=p'\)，\(C=q^kp\)，并设 \(\delta:=|\log A-\log C|\le\frac1{4N}\)。则
\[
|A-C|\le\max(A,C)\big(1-e^{-\delta}\big)\le Ae^{\delta}\delta\le N\cdot e^{1/8}\cdot\frac1{4N}<1 .
\]
\(A,C\) 是整数，故 \(A=C\)，即 \(p'=q^kp\)。\(k=0\) 给出 \(p'=p\)，矛盾；\(k\ge1\) 时 \(p\) 是 \(p'\) 的真因子（\(1<p<p'\)），与 \(p'\) 为素数矛盾。∎

（数值：\(N\le10^6\)、\(q\in\{2,3,5,10,1009\}\) 时实际最小间距约为 \(\frac1N\) 或 \(\frac2N\)，脚本 (a)。）

### 2.2 命题 2（短 \(H\) 上 `BandExcess` 无条件成立）

**陈述.** 设 \(q\ge2\)，\(J\ge10^5\)，\(d\in\mathbb N\) 任意，\(\kappa\in(0,1]\)。设权重满足 \(\kappa\frac{\log p}p\le w(p)\le\frac{\log p}p\)（对 \(p\in[X/b^2,U]\)；例如 \(w_0\)，\(\kappa=\frac12\)）。则存在 \(b_2=b_2(q,J,\kappa)\)，使对一切 \(b\ge b_2\) 与一切非空 band \(H\subseteq[1/b,b]\)，只要 \(H\) 的对数直径 \(\le\varepsilon_0:=\frac1{16U}\)，就存在 \(L\)、core 满足 `RegularL b m q L core` 与 `BandExcess b m q H core d w`。

*证明.* 取 \(s_0\in H\)，\(\tau_0=\log s_0\in[-\log b,\log b]\)。令 \(g_0:=\frac1{4U}\)，\(\beta_0:=3b\,m^{-100}\)。

1. **选素数.** \(P^*:=\{p:\ y_p:=x_p+\tau_0\in[-\log b+g_0,\ \log b-g_0]\}\)。\(p\in P^*\) 蕴含 \(p\le Xe^{\log b-\tau_0}\le Xb^2=U\)。
2. **槽.** 对 \(p\in P^*\) 令 \(A_p:=[y_p-\frac{g_0}2,\ y_p+\frac{g_0}2]\subseteq[-\log b,\log b]\)。由引理 1（\(N=U\)），不同 \(p\) 的 \(y_p\) 模 \(B\) 的距离 \(>g_0\)，所以各 \(A_p\) 在 \(\mathbb R/B\mathbb Z\) 中的像两两不交。
3. **填充.** \(\Phi:=[0,B)\setminus\bigcup_p(A_p\bmod B)\)，作为 \([0,B)\subseteq[-\log b,\log b]\) 的子集（\(b\ge q\) 时 \(B\le\log b\)），是至多 \(|P^*|+1\) 个区间之并；取闭包。
4. **\(L\).** \(\log L:=\bigcup_{p\in P^*}A_p\cup\overline\Phi\)。逐条核对 `RegularL`：
   - **band**：各段非退化。两段在 \(\mathbb R\) 中若内部相交，则在同一点有相同的模 \(B\) 余数；但各段的余数集合除端点外两两不交，所以至多端点接触。
   - **范围**：\(L\subseteq[1/b,b]\)。
   - **区间数**：\(\le2|P^*|+1\le2U+1\le m^{100}\)。
   - **基本 band**：每个余数恰被一段覆盖（端点除外），故对任意 \(x>0\) 有 \(n\in\mathbb Z\) 使 \(xq^n\in L\)；对数长度 \(=\sum_p|A_p|+|\Phi|=B\)。
5. **core.** 每段 \([\alpha,\beta]\) 两端各去掉 \(\beta_0\)；长度 \(\le2\beta_0\) 的段整段不计入 core。
   - **buffer**：\(x\in\mathrm{core}\)、\(|y-x|\le m^{-100}\) 时，\(|\log y-\log x|\le2bm^{-100}<\beta_0\)（同 `Month11_RoundStatement.md` §4 第 4 步，用 \(m^{-100}\le\frac1{2b}\)），故 \(y\in\operatorname{int}L\)。
   - **core 长度**：\(\ge B-4\beta_0(2U+1)\ge\log q-m^{-3}\)（\(b\) 大）。
6. **对一切 \(s\in H\) 捕获 \(P^*\).** \(s\in H\) 时 \(|\tau-\tau_0|\le\varepsilon_0=\frac{g_0}4\)。对 \(p\in P^*\)，\(y_p(\tau)\in[y_p-\frac{g_0}4,y_p+\frac{g_0}4]\subseteq[y_p-\frac{g_0}2+\beta_0,\ y_p+\frac{g_0}2-\beta_0]\subseteq\log\mathrm{core}\)（\(b\) 大时 \(\beta_0\le\frac{g_0}4\)）。所以 \(P^*\subseteq P(s)\)。
7. **求和.** 令 \(Y_1=Xe^{-\tau_0}e^{g_0}/b\ge X/b^2\ge2\)，\(Y_2=Xe^{-\tau_0}be^{-g_0}\)，则 \(P^*\) 恰为 \([Y_1,Y_2]\) 中的素数。由 \(\big|\sum_{p\le x}\frac{\log p}p-\log x\big|\le2\)（\(x\ge2\)；审核后改为自包含证明，见 `R8_Reductions.md` 引理 M，只用 Mathlib 已证的 Chebyshev 界；脚本 (b) 抽查窗口形式）：
\[
F(\tau)\ \ge\ \sum_{p\in P^*}w(p)\ \ge\ \kappa\big(\log\tfrac{Y_2}{Y_1}-4\big)\ \ge\ \kappa(2\log b-5).
\]
   \(b\ge\exp\big(\frac{B+1}{2\kappa}+\frac52\big)\) 时右端 \(\ge B+1\ge\frac Bd+\frac bm\)。这里用到：\(d\ge1\) 时 \(\frac Bd\le B\)；\(d=0\) 时按 Lean 约定 \(\frac B0=0\)；且 \(\frac bm\le1\)。∎

\(b_2\) 汇集的条件：\(b\ge q\)；\(2U+1\le m^{100}\)；\(m^{-100}\le\frac1{2b}\)；\(\beta_0\le\frac{g_0}4\)；\(4\beta_0(2U+1)\le m^{-3}\)；\(X/b^2\ge2\)；以及第 7 步的条件。每条都是「\(b\) 充分大」，只依赖 \((q,J,\kappa)\)。

**推论 2′（单点使用不够）.** 设某论证从「\(L\)、core 满足 `RegularL`，且对某一个 \(s_0\) 有 \(\sum_{p\in P(s_0)}w(p)\ge\frac Bd+\frac bm\)」推出矛盾（允许 \(N\) 依赖 \(s_0\)、\(L\)、core）。命题 2 给出的配置满足这些前提且真实存在，所以这样的论证不成立。更一般地，从 `RegularL` 与 `BandExcess` 导出矛盾的论证，必须用到 \(H\) 的对数直径 \(>\varepsilon_0\)。

**对 §2.3 要求 2 的回答.** 「矛盾只需一个 \(s\in H\)」不可能成立。候选必须说明为何需要 \(H\) 中对数距离 \(>\varepsilon_0\) 的多个 \(s\) 同时成立，并说明用到了哪一个关于 \(H\) 长度的下界（外部 `RegularH` 给出每段对数长度 \(\ge c_H\)，\(c_H\) 不依赖 \(b\)，`PrimeExcess.md` §3.5 第 4 步）。

**与第十一个月 F1 的关系.** F1 的比较在单个 \(s\) 上进行（`R8A_MainTerm.md` §1），由推论 2′，它在 E4 上本来就不能通过。这是 F1 停止的第二个独立理由；第十一个月的停止结论与限定段不变。

### 2.3 命题 3（\(d\ne1\) 时无条件成立）

**陈述.** 设 \(w=w_0\)（或 \(w=\frac{\log p}p\)），\(d=0\) 或 \(d\ge2\)。则对一切充分大的 \(b\) 与一切 \(H\subseteq[1/b,b]\)，存在 \(L\)、core 使 `RegularL` 与 `BandExcess` 成立。

*证明.* 取 \(L=[1,q]\)，core 为 \([1,q]\) 两端各去掉对数长度 \(\beta_0\) 后的区间；`RegularL` 各条同命题 2 第 4、5 步（单个区间）。对 \(s\in[1/b,b]\)，\(P(s)\) 是 \(\big[\frac Xse^{\beta_0},\ \frac{qX}se^{-\beta_0}\big]\) 中的素数。由素数定理，\(x\to\infty\) 时 \(\sum_{x<p\le qx}\frac{\log p}p=B+o(1)\)（审核后补：所用形式 \(\theta(x)/x\to1\) 是 Mathlib 定理 `Chebyshev.tendsto_theta_div_atTop`；一致性来自 \(x\ge X/b\to\infty\)，显式余项 \(r(b)\) 见 `R8_Reductions.md` 命题 3）。去掉的两端窗口宽度 \(\le\frac{qX}s\cdot2\beta_0<1\)，各至多含一个素数，权重 \(\le\frac{\log x}x\)。所以 \(F(\tau)\ge B-o(1)\)，对 \(x=X/s\ge X/b\) 一致成立。\(d\ge2\) 时 \(B-o(1)\ge\frac B2+\frac bm\)；\(d=0\) 时只需 \(\ge\frac bm\)。∎

因此在 \(\mathbb Q\) 上只有 \(d=1\) 使 `BandExcess` 有内容。外部 `RoundStatement` 允许任意 \(d\)（`Month11_RoundStatement.md` §4 第 8 步说明 1），与此不矛盾：那里 \(d\) 只是被搬运的常数。候选必须取 \(d=1\)，并在依赖表第 1 层登记。

### 2.4 命题 4（对伸缩参数平均）

**陈述.** 设 \(I=[\tau_1,\tau_1+\ell]\subseteq[-\log b,\log b]\)，\(\ell>0\)；\(C:=\log\mathrm{core}\) 为有限个区间之并，\(C\subseteq[-\log b,\log b]\)；\(w\ge0\)。则
\[
\int_IF(\tau)\,d\tau=\int_C\rho_I(c)\,dc,\qquad \rho_I(c):=\sum_{p:\ c-\tau_1-\ell\le x_p\le c-\tau_1}w(p).
\]
若 \(\exp(I)\subseteq H\) 且 `BandExcess` 成立，\(|C|\le B\)（`RegularL` 下 \(C\subseteq\log L\)，\(|\log L|=B\)），则
\[
\sup_{c\in C}\rho_I(c)\ \ge\ \frac{\ell}{|C|}\Big(\frac Bd+\frac bm\Big)\ \ge\ \ell\Big(\frac1d+\frac b{mB}\Big)\qquad(d\ge1).
\]

*证明.* 对 \(\tau\in I\)，只有 \(x_p\in[-2\log b-\ell,2\log b]\) 的有限个素数可能有 \(y_p(\tau)\in C\)，求和有限，可与积分交换。
\[
\int_I\mathbf 1[x_p+\tau\in C]\,d\tau=|C\cap(x_p+I)|=\int_C\mathbf 1[c-\tau_1-\ell\le x_p\le c-\tau_1]\,dc .
\]
乘以 \(w(p)\) 求和即得恒等式。若 \(F\ge\frac Bd+\frac bm\) 在 \(I\) 上成立，则 \(\ell\big(\frac Bd+\frac bm\big)\le\int_C\rho_I\le|C|\sup_C\rho_I\)。∎

\(\rho_I(c)\) 是 \([Y,Ye^\ell]\)（\(Y=Xe^{c-\tau_1-\ell}\)）上的素数加权和，满足 \(\rho_I(c)\le\sum_{Y\le n\le Ye^\ell}\frac{\Lambda(n)}n\)。所以 **`BandExcess` 对伸缩参数平均后的内容是一个 \(\psi\) 型窗口超额**，相对超额为 \(\frac b{mB}\)。

**对 X2 的意义.** 候选若只经由这个平均使用 `BandExcess`，其素数输入就是 \(\psi\) 的窗口增量。此时须对照 X2（`Month10_DirectionC_Gate.md` :: 命题 4.1、推论 4.2）判断是否落入「只经 \(\psi\)、边际线性」的框架。`BandExcess` 本身是对一切 \(\tau\) 的逐点陈述，比平均强；命题 4 不说明逐点信息可以去掉。

### 2.5 推论 5（以 RH 为假设：长 \(H\) 上 `BandExcess` 不成立）

**陈述.** 假设 RH。存在绝对常数 \(C_1\)，使对一切 \(q,J\)、充分大的 \(b\)、\(d=1\)、\(0\le w\le\frac{\log p}p\)：若 \(H\) 含区间 \(\exp(I)\)，\(|I|=\ell>C_1\,B\,b^{-50}\log^2U\)，则不存在满足 `RegularL` 与 `BandExcess` 的 \(L\)、core。

*证明.* RH 下，von Koch 估计 \(|\psi(x)-x|\le C\sqrt x\log^2x\)（\(x\ge2\)；经典结果，von Koch 1901，Schoenfeld 1976 给出显式常数；外部文献，本项目未复核。审核后补：出处与常数依赖见 `R8_Reductions.md` §2 K3，显式 \(C_1\) 见该文推论 5）。分部求和：
\[
\sum_{Y<n\le Y'}\frac{\Lambda(n)}n=\log\frac{Y'}Y+\frac{E(Y')}{Y'}-\frac{E(Y)}Y+\int_Y^{Y'}\frac{E(t)}{t^2}dt,\qquad E=\psi-t,
\]
故 \(\Big|\sum_{Y\le n\le Y'}\frac{\Lambda(n)}n-\log\frac{Y'}Y\Big|\le C_1'Y^{-1/2}\log^2Y'\)（端点项 \(\frac{\log Y}Y\) 并入）。

在命题 4 中，\(c\in C\subseteq[-\log b,\log b]\)，\(\tau_1+\ell\le\log b\)，所以 \(Y\ge Xb^{-2}\)，\(Ye^\ell\le Xb^2=U\)。于是 \(\sup_C\rho_I\le\ell+C_1'\,b\,X^{-1/2}\log^2U\)。与命题 4 的下界 \(\ell\big(1+\frac b{mB}\big)\) 比较，得 \(\ell\le C_1'\,B\,m\,X^{-1/2}\log^2U=C_1'\,B\,b^{-50}\log^2U\)（\(mX^{-1/2}=b^{-50}\)）。取 \(C_1=C_1'\) 即与假设矛盾。∎

**适用范围.**
- 外部 `RegularH b m c_H H` 要求每段对数长度 \(\ge c_H\)，\(c_H\) 不依赖 \(b\)（`PrimeExcess.md` §3.5），\(b\) 大时 \(c_H>C_1Bb^{-50}\log^2U\)。所以 RH 下，对 `RegularH` 型 \(H\)，`BandExcess` 对充分大的 \(b\) 不成立。
- 证明只用到 \(F\) 在一个区间上的平均。这说明 `Month11_MechanismAudit.md` §1.2 问题 3 所说「碎片化 core 使逐点误差无法累加控制」的障碍，在 \(d=1\) 与含长度 \(>C_1Bb^{-50}\log^2U\) 区间的 \(H\) 上可以绕开。对更短的 \(H\)，该问题仍未判定。

### 2.6 注 6（R8 目标陈述的强度定位）

记 \(T(J)\)：对一切 \(q\ge2\)、\(c_H>0\)，对充分大的 \(b\)，对一切满足 `RegularH b m c_H H` 的 \(H\)，不存在满足 `RegularL` 与 `BandExcess`（\(d=1\)，权重满足 \(0\le w\le\frac{\log p}p\)）的 \(L\)、core。
- **RH ⇒ 对一切 \(J\ge10^5\)，\(T(J)\)**：推论 5。
- **¬RH ⇒ 存在 \(J_0\)，对一切 \(J\ge J_0\)，¬\(T(J)\)**：命题 S（`PrimeExcess.md` §3.5，条件化于 H1(\(\mathbb Q\))）给出 `RegularH` 型 \(H\) 与 `Smoothed`；`RoundStatement`（`Month11_RoundStatement.md`）给出 `RegularL` 与 `BandExcess`。

三份手写证明均已审核、未形式化；H1(\(\mathbb Q\)) 尚无第二位独立人类读者。

**审核后改正（量词）.** 两条合起来只给出：RH ⟺ \(\exists J_0\ \forall J\ge J_0\ T(J)\)。¬RH 时只保证充分大的 \(J\) 上 \(T(J)\) 不成立，没有排除较小的 \(J\) 上 \(T(J)\) 成立，所以**不能**说某个固定 \(J\) 的 \(T(J)\) 与 RH 等价。正式口径：在 H1(\(\mathbb Q\))、命题 S、`RoundStatement` 三份已审核手写证明的前提下，若 R8 目标定义为 \(T(J)\) 对所有充分大的 \(J\) 成立，则该渐近 R8 目标与 RH 等价。（初稿写作「R8 的目标陈述与 RH 等价」，未区分量词。）这一注记不是 RH 的证明，也不是证据；它只说明，任何声称通过 R8 的候选都必须含有 RH 强度的输入，审查时应按这一强度要求证据。

### 2.7 公共检验的结论（三类来源共用）

| 编号 | 必要条件 | 依据 |
|---|---|---|
| R-1 | 不能只在单个 \(s\) 上使用 `BandExcess` | 推论 2′ |
| R-2 | 必须用到 \(H\) 的长度下界：某区间的对数长度 \(>\varepsilon_0=\frac1{16U}\)。实际可用的是 `RegularH` 的 \(c_H\) | 命题 2；推论 5 |
| R-3 | \(d=1\) | 命题 3 |
| R-4 | 若只经对 \(\tau\) 的平均使用假设，素数输入是 \(\psi\) 窗口超额，须对照 X2 | 命题 4 |
| R-5 | 成功即 RH 强度（在三份已审核手写证明的前提下） | 注 6 |

**未解决.** 对数长度在 \(\varepsilon_0\approx b^{-2J-102}\) 与 \(C_1Bb^{-50}\log^2U\) 之间的 \(H\)，`BandExcess` 能否无条件满足，本文未判定。

## 3. S-1：插值行列式（Schwarz 引理型小性）

**本周尝试的对象.**
- (a) 多项式行、整数节点：\(\Delta=\det\big(\varphi_j(x_i)\big)\)，\(\varphi_j\in\mathbb Z[x]\)，\(x_i\) 为互不相同的整数。
- (b) 素数节点的指数行（Laurent 型函数 \(z\mapsto p^{kz}\) 在整数点的值）：\(\Delta=\det\big(p_i^{k_j}\big)\)，\(p_1<\dots<p_D\) 取自 \(P(s)\)，\(0\le k_1<\dots<k_D\)。

**命题 7.**
- **(a)** 设 \(\Delta\ne0\)。则 \(\Delta=V\cdot S(x)\)，其中 \(V=\prod_{i<j}(x_j-x_i)\)，\(S\in\mathbb Z[x_1,\dots,x_D]\) 对称，\(S(x)\in\mathbb Z\setminus\{0\}\)。所以 \(\log|\Delta|\ge\log|V|\ge\sum_{k<D}\log k!\)。
- **(b)** \(\Delta=\prod_ip_i^{k_1}\cdot V(p)\cdot s(p)\)，其中 \(s\) 是 Schur 多项式（非负整数系数），\(s(p)\ge1\)。对每个节点 \(p_i\)，\(V\) 中含 \(p_i\) 的因子 \(p_j-p_i\equiv p_j\not\equiv0\pmod{p_i}\)（\(V\) 中其他因子可以被 \(p_i\) 整除，例如节点 3、5、103：\(5\mid103-3\)）。

*证明.*
- (a) \(\Delta\) 作为 \(x_1,\dots,x_D\) 的多项式在 \(\mathbb Z[x]\) 中是交错的，所以被每个 \(x_j-x_i\) 整除。这些因子是 UFD \(\mathbb Z[x]\) 中互不相伴的素元，故 \(V\mid\Delta\)，商 \(S\) 对称且系数为整数。\(\Delta\ne0\) 时 \(S(x)\) 是非零整数，\(|S(x)|\ge1\)；再用 `R8A_MainTerm.md` :: 引理 1。
- (b) 第 \(i\) 行提出 \(p_i^{k_1}\) 后，余下的是指数为 \(k_j-k_1\) 的广义 Vandermonde 行列式，等于 \(V\cdot s_\lambda\)（经典恒等式：\(\lambda_j=k_{D+1-j}-k_1-(D-j)\)，Schur 多项式是半标准 Young 表的生成函数，系数为非负整数；外部文献，本项目未复核）。\(\lambda\) 非空时 \(s_\lambda\) 至少有一个单项式，节点 \(\ge2\) 给出 \(s_\lambda(p)\ge1\)；\(\lambda=\varnothing\) 时 \(s_\lambda=1\)。同余式是直接计算。∎

（数值：40 组随机素数节点与指数，脚本 (e)，0 失败。初稿曾写「\(v_{p_i}(V)=0\)」，被脚本 (e) 的反例否定，已改为上面的说法。）

| 表项 | (a) 多项式行、整数节点 | (b) 素数节点、指数行 |
|---|---|---|
| 具体候选对象 | \(\det(\varphi_j(x_i))\) | \(\det(p_i^{k_j})\)，\(p_i\in P(s)\) |
| 非零性 | 不自动：\(S(x)\) 可为 0。次数**恰为** \(0,1,\dots,D-1\) 时 \(S\) 为首项系数之积，回到 X1 的情形；一般互异次数时 \(S\) 通常是非常数对称多项式（例：\(\varphi_1=1,\varphi_2=x^2\) 给出 \(S=x_1+x_2\)），但 \(\Delta\ne0\) 时整数节点处 \(|S(x)|\ge1\)。（审核后改正：初稿写成「次数互不相同时 \(S\) 为首项系数之积」，不对） | 无条件（\(s(p)\ge1\)） |
| 阿基米德上界 | 任何上界 \(\ge\log|V|\ge\sum_{k<D}\log k!\)。整数节点间距 \(\ge1\)，Schwarz 型小性只相对于 Hadamard 界，不能低于这个下限 | \(\log|\Delta|\ge k_1\sum\log p_i+\log|V(p)|\)；没有低于平凡界的来源 |
| core 局部下界 | \(V\) 部分：统一抽屉下界即 X1；\(S\) 部分：本周没有可证的下界 | 节点素数上：\(v_{p_i}(\Delta)\ge k_1\)，来自行因子 |
| 超额进入的位置 | 无 | 只经「节点取自 \(P(s)\)」，即单个 \(s\) |
| 量词依赖（§2.3） | 节点、\(D\) 在第 2–4 层均可；未找到用 \(H\) 长度的构造 | \(N(s)\) 在第 4 层，只用一个 \(s\) |
| 归约 | 阿基米德一侧与 X1 相同；局部一侧若取统一下界即为 X1（特殊节点与 \(S\) 因子未处理） | 行因子保证的统一局部贡献 \(v_{p_i}\ge k_1\) 由构造付费，落入 X6；\(V\) 中其他节点之差对 \(p_i\) 的偶然整除不算作行因子付费，本文未分析（审核后限定）；单个 \(s\) 违反 R-1 |

**结论：本周内未能写出满足 E1 的完整定义.** 卡点：R-1、R-2 要求对象依赖 \(H\) 中对数距离 \(>\varepsilon_0\) 的多个伸缩，并让 `BandExcess` 的逐点内容进入局部下界。整数节点的插值行列式只能看到节点所在的剩余类，看不到伸缩参数；本周没有找到满足这一点的函数族与节点。

## 4. S-2：Siegel 引理辅助多项式

**本周尝试的对象.** \(F\in\mathbb Z[x]\)，\(\deg F<M\)，系数向量取自格 \(\Lambda_Q=\{F:\ F(n_0)\equiv0\bmod Q\}\)，\(Q=\prod_{p\in P'}p^{k_p}\)，\(P'\subseteq P(s)\)。由 Minkowski（Siegel 引理），存在非零 \(F\in\Lambda_Q\)，\(\|F\|_\infty\le[\mathbb Z^M:\Lambda_Q]^{1/M}\le Q^{1/M}\)。取 \(N=\ell(F)\)，例如 \(N=F(n_0)\)。

**命题 8.** 设 \(\Lambda\subseteq\mathbb Z^M\) 为子格，\(\ell:\mathbb Z^M\to\mathbb Z\) 为线性函数，\(\ell(\Lambda)\subseteq Q\mathbb Z\)。则对一切 \(F\in\Lambda\)：要么 \(\ell(F)=0\)，要么 \(\log|\ell(F)|\ge\log Q\)。所以若某论证给出 \(\log|\ell(F)|\le A<\log Q\)，它只证明了 \(\ell(F)=0\)；整除 \(Q\mid\ell(F)\) 对格中一切向量成立，与 `BandExcess` 无关。

*证明.* \(\ell(F)\in Q\mathbb Z\)，非零时绝对值 \(\ge Q\)。∎

例：\(n_0\) 很小时 \(\log|F(n_0)|\le\log M+\frac{\log Q}M+(M-1)\log|n_0|<\log Q\)，于是 \(F(n_0)=0\)。格中确有这样的向量，例如 \((x-n_0)G(x)\)。

| 表项 | 内容 |
|---|---|
| 具体候选对象 | Minkowski 向量 \(F\) 与 \(N=\ell(F)\) |
| 非零性 | 全部困难所在：须由零点估计证明 \(N\ne0\)；本周没有途径让 `BandExcess` 进入零点估计 |
| 阿基米德上界 | \(\le\log\|\ell\|+\frac{\log[\mathbb Z^M:\Lambda]}M\)，只依赖指数与维数，无条件 |
| core 局部下界 | \(\ge\log Q\)，由同余条件构造付费 |
| 超额进入的位置 | 只能经 \(P'\subseteq P(s)\) 的选取或约束个数；二者都不是超额。按 \(k_p\approx M/p\) 加权时两侧同乘 \(\sum_{P'}\frac{\log p}p\)，比为 \(1/M\)，与超额无关 |
| 量词依赖 | \(Q\)、\(N\) 依赖 \(P(s)\)（第 4 层），单个 \(s\) |
| 归约 | 局部一侧落入 X6；三侧（格、高度、整除）都无条件时即 X3 情形；单个 \(s\) 违反 R-1 |

**结论：归约到 X6（局部一侧），附命题 8.** 超额唯一可能的入口是非零性，须是用到 \(H\) 长度（R-2）的零点估计。本周没有写出这样的估计。

**审核后口径.** S-2 的失败不是因为 Siegel 引理本身无效，而是尚未找到让超额进入非零性证明的机制。记为一个明确的**未解决数学障碍**；不声称所有 Siegel 引理路线已被排除。

## 5. S-3：显式 Padé / Hermite–Padé

**本周考察的形状.** 用 Apéry–Beukers 型积分表示得到小线性型 \(R_n=A_n\alpha-B_n\)。要得到 R8 意义下的**整数**对象，须取 \(\alpha\) 为有理数（否则 \(R_n\) 不是有理数）；此时 \(N_n=\mathrm{den}_n\cdot R_n\in\mathbb Z\)，非零性由积分的符号保证。

**命题 9.** 设 \(N_n\) 的素因子分解在 \([X/b^2,U]\) 上满足 \(v_p(N_n)=G_n(p)\)，\(G_n\) 只依赖 \((n,p)\)；阿基米德上界 \(A_n\) 也只依赖 \(n\)。那么：
1. 只在单个 \(s\) 上使用 `BandExcess` 的比较不能导出矛盾（推论 2′）；
2. 若局部一侧取固定区间 \([y,z]\) 内的全部素数（不按 core 选取），局部量 \(\sum_{y\le p\le z}G_n(p)\log p\) 是 \(\theta\) 的线性统计 \(\int G_n\,d\theta\)，属于 X2 的输入形状。

*证明.* 1：\(N_n\)、\(G_n\)、\(A_n\) 都不依赖 core，命题 2 的配置真实存在，推论 2′ 直接适用。2：按定义改写。∎

经典构造（二项式系数之积、\(\operatorname{lcm}(1,\dots,n)\)、阶乘比）满足命题 9 的前提：由 Kummer 定理，\(v_p\) 是 \(p\) 进进位数，只由 \((n,p)\) 决定；\(p>cn\) 时 \(v_p=0\)。要让 core 素数（\(p\ge X/b^2\)）整除，须 \(n\gg X/b^2\)。

| 表项 | 内容 |
|---|---|
| 具体候选对象 | 未写出：没有找到有理目标值 \(\alpha\) 使 \(N_n\) 的局部结构依赖 core |
| 非零性 | 积分表示保证（对经典构造） |
| 阿基米德上界 | 积分的鞍点估计，只依赖 \(n\) |
| core 局部下界 | Kummer 进位数，只依赖 \((n,p)\) |
| 超额进入的位置 | 只能经「哪些素数属于 \(P(s)\)」，即命题 9 的情形 1，或固定区间的线性统计，即情形 2 |
| 量词依赖 | \(n\) 在第 2 层；没有对象用到 \(H\) |
| 归约 | 情形 1 违反 R-1；情形 2 是 X2 的输入形状。是否落入 X2 的「边际线性」框架，须看具体论证；本周没有可检查的具体论证 |

**结论：本周内未能写出满足 E1 的完整定义.** 卡点：经典 Padé 构造的算术结构由组合（进位）决定，看不到 core 与伸缩参数。要满足 R-2，需要一个其分母或算术因子依赖 \(H\) 上一族伸缩的构造，本周没有找到。

## 6. 参数依赖表（§2.3 格式）

| 层 | 已选定 | 本周各对象中在此层选定的量 |
|---|---|---|
| 0 | 绝对常数 | Mertens 常数 2（命题 2）；von Koch 常数 \(C\)、\(C_1\)（推论 5，RH 下） |
| 1 | \(q,J\) | \(d=1\)（命题 3）；\(\kappa\)；\(b_2(q,J,\kappa)\) |
| 2 | \(b\)，\(m,X,U\) | \(g_0=\frac1{4U}\)，\(\varepsilon_0=\frac1{16U}\)，\(\beta_0=3bm^{-100}\)；S-1 的 \(D\)、\(k_j\)；S-2 的 \(M\)；S-3 的 \(n\) |
| 3 | \(H,d,w\) 与 \(L\)、core | 命题 2 的 \(L\)、core 依赖 \(H\) 中的一点 \(s_0\)（\(H\) 对数直径 \(\le\varepsilon_0\)） |
| 4 | \(s\in H\) | S-1(b)、S-2 的 \(N(s)\)（只用一个 \(s\)，违反 R-1） |

**说明.**
- 命题 2 中，core 在 \(\forall s\in H\) 之前选定，只依赖 \(s_0\in H\)，没有使用后层参数。
- 推论 5 中，\(\ell\) 由 \(H\) 给出，\(C_1\) 是绝对常数，\(b\) 的门槛只依赖 \((q,J,c_H)\)。

## 7. Gate M12-E 结论建议（由审核决定）

| 条件 | S-1 | S-2 | S-3 |
|---|---|---|---|
| E1 完整定义 | 否 | 是（对象写出） | 否 |
| E2 非零性 | (a) 否 / (b) 是 | 否（卡点） | 是（经典构造） |
| E3 非平凡阿基米德小性 | 否（命题 7(a) 下限） | 只相对于指数，不是低于整除量 | 是（对线性型），但整数化后无 core 结构 |
| E4 超额进入且不能无条件证明 | 否（R-1） | 否（R-1；局部为 X6） | 否（R-1 或 X2 形状） |
| E5 显式 \(c_0\) | 未到达 | 未到达 | 未到达 |
| §2.3 依赖表 | 已填 | 已填 | 已填 |

**建议**：无候选通过。R8 记为「数学入口仍然缺失（第十二个月入口审查，三类经典小性来源均未给出满足判据的对象）」。不扩大来源池；第二、三周按 `Month12.md` §一 改配。

**审核裁定（`Audit/Month12_Week01.md` §三）**：批准无候选通过，R8 按上述措辞记录；同时保留三条限定——S-1 两个已检查子类未通过，不代表所有插值行列式被排除；S-2 超额进入非零性的机制没有找到（未解决障碍）；S-3 经典组合型 Padé 结构未通过，不代表所有 Padé 构造被排除。

**两类结果分开记录**（`Month12.md` §四 第 5 条）：
- **搜索结果**：三类来源本周均未找到满足 E1–E7 的对象。这不是定理。
- **数学成果**（完整手写证明，待审核）：引理 1；命题 2、推论 2′（短 \(H\) 无条件成立；单点使用不够）；命题 3（\(d\ne1\)）；命题 4（平均恒等式）；推论 5（RH 下长 \(H\) 不成立）；注 6（强度定位）；命题 7–9（三类来源的子类归约，较初等）。

## 8. 数值核对（不是证明）

`Experiments/Month12/r8_intake_check.py`，0 失败：
- (a) 引理 1：\(q\in\{2,3,5,10,1009\}\)，\(N\in\{10^4,10^5,10^6\}\)；
- (b) Mertens 窗口下界 \(\sum_{Y<p\le Yb^2}\frac{\log p}p\ge2\log b-4\)，29 组 \((Y,b)\)；
- (c) 命题 4 的恒等式，两个随机碎片化 band（数值积分与精确交长度相差 \(<10^{-4}\)）；
- (d) 命题 2 的构造在玩具尺度（\(X\le2000\)）上：槽两两不交、落在范围内、填充非空、位移 \(|\tau-\tau_0|\le\varepsilon_0\) 时 \(P^*\) 全部捕获；
- (e) 命题 7(b)：40 组素数节点。

有限样本不是证明。

## 9. 不声称

- 不声称三类来源已被排除。「本周没有找到」不等于「不存在」；命题 7–9 只覆盖写明的子类。
- 命题 2 只说明短 \(H\) 上 `BandExcess` 没有内容，不说明外部路线有误：外部使用 `RegularH` 型 \(H\)（外部声称，本项目未复核 GB-3、GB-4）。
- 推论 5 与注 6 以 RH 或已审核手写证明为前提，是强度定位，不是 RH 的证明或证据。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵。不声称 RH、Weil 正性或「谱 = 零点」。**RH 未由本项目证明。**
