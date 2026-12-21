# R8 归约命题（第十二个月第二周）

| 项 | 内容 |
|---|---|
| 依据 | 第一周审核 [`Audit/Month12_Week01.md`](../../../Audit/Month12_Week01.md) §四（批准整理本文，送审）；任务单 [`Week02_Tasks.md`](Week02_Tasks.md) T1（动笔前写定） |
| 来源 | [`R8_Intake.md`](R8_Intake.md) §2–§5 的结论。本文独立成文，每条重写全部假设、完整证明与参数门槛，并按审核要求改正与补出处 |
| 性质 | 手写证明（待审核）。数值核对 `Experiments/Month12/r8_reductions_check.py` 不是证明（§13） |
| 日期 | 2026-12-21 |
| 审核 | 第二周审核 B+，有条件通过（[`Audit/Month12_Week02.md`](../../../Audit/Month12_Week02.md)）：**数学审核基本通过、少数条件待补**。待补两项已于第三周补出（K1 第 5′ 步有理上界；命题 8 例的边界）。**第三周审核（[`Audit/Month12_Week03.md`](../../../Audit/Month12_Week03.md)）：两项通过，命题 2、命题 8 关闭**（手写证明，未形式化）；推论 5 仍为条件性 |

**边界.** 本文是关于假设 `BandExcess` 本身与三类小性来源若干子类的命题，不是 R8 的入口，也不是证明路线。推论 5 **以 RH 为假设**；注 6 以三份已审核手写证明为前提。二者都是强度定位，不是 RH 的证明或证据。不声称 RH、Weil 正性或「谱 = 零点」；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。外部 `openai/math` 的数学结论：外部声称，本项目未复核；外部 gain 是几何张量价格之差，不是 von Neumann 熵。**RH 未由本项目证明。**

## 0. 结论与范围

| 结论 | 性质 | 依赖的经典输入（§2） | 适用范围 |
|---|---|---|---|
| 引理 1（素数位置模 \(B\) 分离） | 严格手写证明 | 无 | 一切 \(q\ge2\)、\(N\ge2\) |
| 命题 2（短 \(H\) 无条件成立） | 严格手写证明 | K1（自包含） | \(\kappa\frac{\log p}p\le w\le\frac{\log p}p\)；\(b\ge b_2=\max\big(q,\ e^{(B+1)/(2\kappa)+2}\big)\)；\(J\ge2\)；\(d\) 任意 |
| 推论 2′（单点使用不够） | 严格手写证明 | 同命题 2 | 同上 |
| 命题 3（\(d\ne1\) 无条件成立） | 严格手写证明；门槛非显式 | K2（Mathlib 定理） | \(w\in\{w_0,\frac{\log p}p\}\)；\(d=0\) 或 \(d\ge2\)；\(b\ge b_3(q,J)\) |
| 命题 4（平均恒等式） | 严格手写证明 | 无 | 一切有限区间并 \(C\)、\(w\ge0\) |
| 推论 5（RH 下长 \(H\) 不成立） | **以 RH 为假设**；常数取自外部文献 | K3（外部文献） | \(d=1\)，\(0\le w\le\frac{\log p}p\)，\(b\ge2\)，\(C_1=1+\frac1{2\pi}\) |
| 注 6（渐近 R8 目标与 RH 等价） | 以三份已审核手写证明为前提 | 推论 5；命题 S；`RoundStatement` | 只对渐近目标 \(\exists J_0\,\forall J\ge J_0\,T(J)\) |
| 命题 7(a)（整数节点插值行列式） | 严格手写证明 | K5（自包含） | \(\varphi_j\in\mathbb Z[x]\)，整数节点 |
| 命题 7(b)（素数节点广义 Vandermonde） | 严格手写证明 | K4、K5（自包含） | 素数节点、非负整数指数；局部结论只到行因子保证的 \(k_1\) |
| 命题 8（同余格的整除） | 严格手写证明 | 无（对象存在性用 K6，自包含） | 一切子格与线性函数 |
| 命题 9（Padé 型算术因子） | 严格手写证明 | K7（自包含） | 只覆盖 \(v_p\) 只依赖 \((n,p)\) 的算术因子 |

**逐条审核状态（第二周审核，`Audit/Month12_Week02.md` §一）.** 通过：引理 1、推论 2′、命题 3（门槛 \(b_3\) 存在、不显式；不得当作已知数值，不宣称有可直接执行的有效参数界）、命题 4、注 6（前提须保留：依赖 H1(\(\mathbb Q\))、命题 S、`RoundStatement` 三份已审核手写证明，三者未形式化，H1 尚无第二位独立读者）、命题 7(a)(b)、命题 9（范围有限）。有条件通过后关闭（第三周审核）：命题 2（K1 严格数值界已补；关闭指手写证明与常数缺口补齐，不代表 Lean 形式化，原有假设与参数范围保留）；命题 8（例子边界已补；不意味着 Siegel 型路线解决 R8，非零性机制仍缺失）。条件性通过：推论 5（依赖 RH 下的 Schoenfeld 估计，外部文献输入，本项目未复核；不是无条件定理）。

**本文全部「严格手写证明」都不依赖外部未复核结论.** 唯一的外部文献输入是推论 5 中 RH 下的 von Koch 型估计（K3），它出现在以 RH 为假设的推论里。

**与 `R8_Intake.md` 的差异**（§14 逐条）：命题 7(a) 表述改正；命题 7(b) 局部结论收窄；注 6 量词改正；命题 2 的 Mertens 常数改为自包含证明；命题 3 的素数定理改为 Mathlib 定理并写出显式余项；推论 5 的常数显式化，\(b\) 的门槛从「充分大」改为 \(b\ge2\)；命题 7(b) 去掉了对 Schur 多项式恒等式的依赖。没有发现第一周结论本身的错误。

## 1. 记号与定义

- \(q\ge2\) 为整数，\(B:=\log q\ge\log2\)；\(J\ge2\) 为整数（引用 `RoundStatement` 时 \(J\ge10^5\)）；\(b\ge2\) 为整数；\(m:=b^J\)，\(X:=m^2b^{100}\)，\(U:=Xb^2\)。
- **band**：\((0,\infty)\) 中有限个非退化闭区间之并，两两至多在端点接触。对数长度 \(|\log L|:=\sum_i(\log\beta_i-\log\alpha_i)\)。
- **`RegularL b m q L core`**：(R1) \(L\subseteq[1/b,b]\)；(R2) \(L\) 的区间数 \(\le m^{100}\)；(R3) 对一切 \(x>0\) 存在 \(n\in\mathbb Z\) 使 \(xq^n\in L\)，且 \(|\log L|=B\)；(R4) core 是 band，\(\mathrm{core}\subseteq L\)；(R5) 对一切 \(x\in\mathrm{core}\) 与 \(|y-x|\le m^{-100}\)，\(y\in\operatorname{int}L\)；(R6) \(|\log\mathrm{core}|\ge B-m^{-3}\)。
- **权重**：\(w:\{\text{素数}\}\to\mathbb R\)，\(0\le w(p)\le\frac{\log p}p\)；\(w_0(p):=(1-\frac1p)\frac{\log p}p\)。
- \(x_p:=\log p-\log X\)；\(\tau=\log s\)；\(y_p(\tau):=x_p+\tau\)。\((s/X)p\in\mathrm{core}\iff y_p(\tau)\in\log\mathrm{core}\)。
- \(F(\tau):=\sum_pw(p)\,\mathbf 1[y_p(\tau)\in\log\mathrm{core}]\)。core \(\subseteq[1/b,b]\) 时只有 \(p\in[X/(bs),Xb/s]\) 可能计入，和有限。
- **`BandExcess b m q H core d w`**：对一切 \(s\in H\)，\(F(\log s)\ge\frac Bd+\frac bm\)（\(d=0\) 时按 Lean 实数除法约定 \(\frac B0=0\)）。
- 素数和：\(S(x):=\sum_{p\le x}\frac{\log p}p\)；\(\theta(x):=\sum_{p\le x}\log p\)；\(\psi(x):=\sum_{n\le x}\Lambda(n)\)。

定义与 `Month11_RoundStatement.md` §1、`RoundStatement_FormalizationPrep.md` §2 一致。

## 2. 经典输入

三档：(i) 本文给出自包含证明；(ii) Mathlib 已有定理（mathlib `b19a33db`，仓库外临时文件 `#check` 与 `#print axioms`，均只依赖 `propext`、`Classical.choice`、`Quot.sound`）；(iii) 外部文献，本项目未复核。文献的定理编号凡未逐页核对原书的，都注明。

| 编号 | 内容 | 档 | 用于 |
|---|---|---|---|
| K1 | Mertens 型估计 \(\lvert S(x)-\log x\rvert<2\)（\(x\ge2\)） | (i)，只用 (ii) 的 Chebyshev 界、Legendre 公式与 \(\log\frac{1+u}{1-u}\) 的级数；常数 \(c\) 的界为有理数计算（第 5′ 步，审核后补） | 命题 2 |
| K2 | 素数定理 \(\theta(x)/x\to1\) 及一致窗口估计 | (ii) + (i) | 命题 3 |
| K3 | RH 下 \(\lvert\psi(x)-x\rvert<\frac1{8\pi}\sqrt x\log^2x\)（\(x\ge73.2\)） | (iii) | 推论 5 |
| K4 | 广义多项式的 Descartes 型零点界；广义 Vandermonde 非零 | (i)，用 (ii) 的 Rolle 定理 | 命题 7(b) |
| K5 | 交错多项式被 Vandermonde 整除（\(\mathbb Z\) 系数） | (i) | 命题 7 |
| K6 | Siegel 型抽屉引理 | (i)，Mathlib 有抽屉原理 | 命题 8 前的对象定义 |
| K7 | Legendre 公式；\(\operatorname{lcm}(1,\dots,n)\) 的赋值 | (i) + (ii) | 命题 9 |

### K1. 引理 M（Mertens 型估计，自包含）

**引理 M.** 令 \(c:=\sum_p\frac{\log p}{p(p-1)}\)。则 \(c<0.9886\)，且对一切实数 \(x\ge2\)：
\[
\log x-1-c\ \le\ S(x)\ \le\ \log x+\log4 .
\]
特别地 \(\lvert S(x)-\log x\rvert<2\)；对 \(2\le Y_1\le Y_2\)，\(\Big|\sum_{Y_1<p\le Y_2}\frac{\log p}p-\log\frac{Y_2}{Y_1}\Big|\le1+c+\log4<3.38\)。

*证明.* 令 \(n=\lfloor x\rfloor\ge2\)，则 \(S(x)=S(n)\)。

1. **Legendre 公式.** \(v_p(n!)=\sum_{k\ge1}\lfloor n/p^k\rfloor\)（\(1,\dots,n\) 中被 \(p^k\) 整除的数有 \(\lfloor n/p^k\rfloor\) 个，每个 \(j\) 恰被计 \(v_p(j)\) 次；Mathlib `Nat.factorization_factorial`）。故 \(\log n!=\sum_{p\le n}\log p\sum_{k\ge1}\lfloor n/p^k\rfloor\)。
2. **上界.** 只保留 \(k=1\) 并用 \(\lfloor n/p\rfloor\ge n/p-1\)：\(\log n!\ge nS(n)-\theta(n)\)。又 \(\log n!\le n\log n\)，\(\theta(n)\le n\log4\)（Mathlib `Chebyshev.theta_le_log4_mul_x`，或 `primorial_le_four_pow` 与 `Chebyshev.theta_eq_log_primorial`）。故 \(S(n)\le\log n+\log4\le\log x+\log4\)。
3. **下界.** \(\sum_{k\ge1}\lfloor n/p^k\rfloor\le\sum_{k\ge1}n/p^k=\frac n{p-1}=\frac np+\frac n{p(p-1)}\)，故 \(\log n!\le nS(n)+nc\)。又 \(\log n!=\sum_{k=2}^n\log k\ge\sum_{k=2}^n\int_{k-1}^k\log t\,dt=n\log n-n+1\)。故 \(S(n)\ge\log n-1+\frac1n-c\)。
4. **从 \(n\) 到 \(x\).** \(\log x-\log n=\log\frac xn<\log(1+\frac1n)\le\frac1n\)，所以 \(S(x)=S(n)\ge\log x-\frac1n-1+\frac1n-c=\log x-1-c\)。
5. **\(c\) 的上界.** 对 \(p\ge17\)，\(\frac{\log p}{p(p-1)}\le g(p)\)，\(g(t):=\frac{\log t}{(t-1)^2}\)。\(g'(t)=\frac{(t-1)/t-2\log t}{(t-1)^3}<0\)（\(t\ge2\) 时 \((t-1)/t<1<2\log t\)），\(g\) 在 \([2,\infty)\) 递减，故
\[
\sum_{p\ge17}\frac{\log p}{p(p-1)}\le\sum_{n\ge14}g(n)\le\int_{13}^\infty g(t)\,dt=\int_{12}^\infty\frac{\log(u+1)}{u^2}du=\frac{\log13}{12}+\log\frac{13}{12}
\]
（分部积分：\(\big[-\frac{\log(u+1)}u\big]_{12}^\infty+\int_{12}^\infty\frac{du}{u(u+1)}\)）。于是
\[
c\le\sum_{p\le13}\frac{\log p}{p(p-1)}+\frac{\log13}{12}+\log\frac{13}{12}. \tag{M5}
\]
(M5) 右端各项系数都为正，所以只需各对数的**有理上界**（第 5′ 步）。
5′. **对数的有理上界（审核后补，严格）.** 对 \(0<u<1\)，
\[
A(u):=\log\frac{1+u}{1-u}=2\sum_{k\ge0}\frac{u^{2k+1}}{2k+1}\qquad(\text{Mathlib `Real.hasSum\_log\_sub\_log\_of\_abs\_lt\_one`}),
\]
各项为正，取前 \(K\) 项，余项 \(\le\frac{2u^{2K+1}}{2K+1}\sum_{i\ge0}u^{2i}=\frac{2u^{2K+1}}{(2K+1)(1-u^2)}\)。于是 \(A(u)\le\Sigma_K(u)+R_K(u)\)，两者都是有理数：

| 对数 | \(u\) | \(K\) | \(\Sigma_K(u)\) 的各项 | \(R_K(u)\) | 有理上界 |
|---|---|---|---|---|---|
| \(\log2=A(\frac13)\) | \(\frac13\) | 4 | \(\frac23+\frac2{81}+\frac2{1215}+\frac2{15309}\) | \(\frac1{78732}\) | \(0.693148\) |
| \(\log\frac32=A(\frac15)\) | \(\frac15\) | 2 | \(\frac25+\frac2{375}\) | \(\frac1{7500}\) | \(0.405469\) |
| \(\log\frac54=A(\frac19)\) | \(\frac19\) | 2 | \(\frac29+\frac2{2187}\) | \(\frac1{145800}\) | \(0.223144\) |
| \(\log\frac76=A(\frac1{13})\) | \(\frac1{13}\) | 2 | \(\frac2{13}+\frac2{6591}\) | \(\frac1{922740}\) | \(0.154151\) |
| \(\log\frac{11}{10}=A(\frac1{21})\) | \(\frac1{21}\) | 1 | \(\frac2{21}\) | \(\frac1{13860}\) | \(0.095311\) |
| \(\log\frac{13}{12}=A(\frac1{25})\) | \(\frac1{25}\) | 1 | \(\frac2{25}\) | \(\frac1{23400}\) | \(0.080043\) |

（每行 \(\Sigma_K+R_K\) 的精确值依次为 \(0.6931474\ldots\)、\(0.4054666\ldots\)、\(0.2231435\ldots\)、\(0.1541506\ldots\)、\(0.0953102\ldots\)、\(0.0800427\ldots\)，均 \(\le\) 末列的六位小数。）由 \(\log3=\log2+\log\frac32\)、\(\log5=2\log2+\log\frac54\)、\(\log7=\log2+\log3+\log\frac76\)、\(\log11=\log2+\log5+\log\frac{11}{10}\)、\(\log13=2\log2+\log3+\log\frac{13}{12}\)，得有理上界
\[
\ell_2=0.693148,\ \ell_3=1.098617,\ \ell_5=1.609440,\ \ell_7=1.945916,\ \ell_{11}=2.397899,\ \ell_{13}=2.564956 .
\]
代入 (M5)（各项系数为正，有理数运算，无舍入）：
\[
c^+:=\frac{\ell_2}2+\frac{\ell_3}6+\frac{\ell_5}{20}+\frac{\ell_7}{42}+\frac{\ell_{11}}{110}+\frac{\ell_{13}}{156}+\frac{\ell_{13}}{12}+0.080043=\frac{2120355253}{2145000000}=0.98851060\ldots,
\]
\(0.9886-c^+=\frac{191747}{2145000000}>0\)。故 \(c\le c^+<0.9886\)。窗口常数：\(1+c+\log4\le1+c^++2\ell_2=\frac{7238960173}{2145000000}=3.37480\ldots<3.38\)。
这一步只用有理数的加法、乘法与比较，可手工复核；脚本 (g) 用 `fractions.Fraction` 精确复算全部有理数（机械复核，不替代本段论证）。原 50 位十进制计算（脚本 (a)）保留为交叉检查，不再作为证明的一部分。
6. **窗口.** \(\sum_{Y_1<p\le Y_2}=S(Y_2)-S(Y_1)\)，用 2、4 两侧的界。∎

**出处.** 渐近式 \(S(x)=\log x+O(1)\) 与常数 2 的界通常归于 F. Mertens, *J. reine angew. Math.* 78 (1874) 46–62；显式精化见 J. B. Rosser, L. Schoenfeld, *Illinois J. Math.* 6 (1962) 64–94, Theorem 6（定理编号据二手引用，原文未逐页核对）。**本文不依赖这两处文献**：上面的证明只用 Legendre 公式、\(\theta(n)\le n\log4\)（Mathlib 已证）与初等积分比较。

### K2. 素数定理与一致窗口估计

**输入（Mathlib 定理）.** `Chebyshev.tendsto_theta_div_atTop : Filter.Tendsto (fun x => Chebyshev.theta x / x) Filter.atTop (nhds 1)`（文件 `Mathlib/NumberTheory/LSeries/WeakPNT.lean`，经 Wiener–Ikehara 定理证明；公理依赖为三项标准公理）。文献：J. Hadamard, *Bull. Soc. Math. France* 24 (1896) 199–220；C. de la Vallée Poussin, *Ann. Soc. Sci. Bruxelles* 20 (1896) 183–256。本文只用定性形式 \(\theta(x)/x\to1\)。

**引理 K2′（一致窗口估计）.** 令 \(\eta(y):=\sup_{t\ge y}\lvert\theta(t)/t-1\rvert\)（\(y\ge2\)）。则 \(\eta\) 不增、有限，且 \(\eta(y)\to0\)（\(y\to\infty\)）。对一切 \(2\le x<y\)：
\[
\Big|\sum_{x<p\le y}\frac{\log p}p-\log\frac yx\Big|\le\Big(2+\log\frac yx\Big)\,\eta(x).
\]

*证明.* \(\eta\) 有限：\(0\le\theta(t)/t\le\log4\)（K1 第 2 步），故 \(\lvert\theta(t)/t-1\rvert\le1\)。不增由定义；\(\eta(y)\to0\) 即上述 Mathlib 定理。部分求和：对 \(x<p\le y\)，\(\frac1p=\frac1y+\int_p^y\frac{dt}{t^2}\)，乘 \(\log p\) 求和并交换有限和与积分，
\[
\sum_{x<p\le y}\frac{\log p}p=\frac{\theta(y)-\theta(x)}y+\int_x^y\frac{\theta(t)-\theta(x)}{t^2}dt=\frac{\theta(y)}y-\frac{\theta(x)}x+\int_x^y\frac{\theta(t)}{t^2}dt .
\]
写 \(\theta(t)=t(1+\varepsilon(t))\)，\(\lvert\varepsilon(t)\rvert\le\eta(x)\)（\(t\ge x\)），右端 \(=\log\frac yx+\varepsilon(y)-\varepsilon(x)+\int_x^y\frac{\varepsilon(t)}tdt\)，误差 \(\le(2+\log\frac yx)\eta(x)\)。∎

**一致性的来源.** \(\eta\) 只依赖 \(x\) 的下界。命题 3 中 \(x\ge X/b=b^{2J+99}\)，所以误差 \(\le(2+B)\eta(X/b)\) 只依赖 \((q,J,b)\)，与 \(s\)、\(H\) 无关，且 \(b\to\infty\) 时趋于 0。\(\eta\) 的收敛速度来自素数定理的证明，本文不使用任何显式误差项，所以命题 3 的门槛 \(b_3\) 存在但不显式。

### K3. RH 下的 von Koch 型估计（外部文献，本项目未复核）

**所用形式.** 假设 RH，则对 \(x\ge73.2\)：\(\lvert\psi(x)-x\rvert<\frac1{8\pi}\sqrt x\log^2x\)。

**出处.** L. Schoenfeld, *Sharper bounds for the Chebyshev functions \(\theta(x)\) and \(\psi(x)\). II*, *Math. Comp.* 30 (1976) 337–360, Theorem 10（定理编号与常数据二手引用，原文未逐页核对）。定性形式 \(\psi(x)=x+O(\sqrt x\log^2x)\)：H. von Koch, *Acta Math.* 24 (1901) 159–182；教材：H. L. Montgomery, R. C. Vaughan, *Multiplicative Number Theory I* (2007), §13.1（节号据通行版本，未逐页核对）。Mathlib `b19a33db` 有 `RiemannHypothesis` 的定义，但没有这一估计。

**常数依赖.** 推论 5 的 \(C_1=1+4C_K\)，\(C_K\) 为所用估计的常数，门槛 \(X/b^2\ge x_0\)。用 Schoenfeld 的 \(C_K=\frac1{8\pi}\)、\(x_0=73.2\)，得 \(C_1=1+\frac1{2\pi}<1.16\)，对一切 \(b\ge2\) 有效。若只用 von Koch 的 \(O\) 形式，\(C_1\) 是不显式的绝对常数，\(b\) 的门槛只依赖 \(x_0\)（绝对），推论的形式不变。

**引理 K3′.** 假设 RH。对 \(74\le Y\le Y'\)：\(\displaystyle\sum_{Y\le n\le Y'}\frac{\Lambda(n)}n\le\log\frac{Y'}Y+C_1\,Y^{-1/2}\log^2Y'\)，\(C_1=1+\frac1{2\pi}\)。

*证明.* 与 K2′ 同样的部分求和（\(\theta\) 换为 \(\psi\)）：\(\sum_{Y<n\le Y'}\frac{\Lambda(n)}n=\log\frac{Y'}Y+\frac{E(Y')}{Y'}-\frac{E(Y)}Y+\int_Y^{Y'}\frac{E(t)}{t^2}dt\)，\(E=\psi-t\)。由 K3，\(\lvert E(t)\rvert/t\le C_Kt^{-1/2}\log^2t\le C_KY^{-1/2}\log^2Y'\)（\(Y\le t\le Y'\)），\(\int_Y^{\infty}C_K\log^2Y'\,t^{-3/2}dt=2C_KY^{-1/2}\log^2Y'\)。三项合计 \(\le4C_KY^{-1/2}\log^2Y'\)。左端点 \(n=Y\)（若为整数）多出 \(\frac{\Lambda(Y)}Y\le\frac{\log Y}Y\le Y^{-1/2}\log^2Y'\)（\(\log Y'\ge\log74>1\)）。∎

### K4. 广义多项式的零点（自包含）

**引理 K4.** 设 \(a_1<\dots<a_D\) 为实数，\((c_j)\in\mathbb R^D\) 不全为 0。则 \(f(x)=\sum_jc_jx^{a_j}\) 在 \((0,\infty)\) 上至多有 \(D-1\) 个不同零点。

**推论 K4′.** 对互不相同的 \(x_1,\dots,x_D>0\)，\(\det\big(x_i^{a_j}\big)_{i,j}\ne0\)。

*证明.* 对 \(D\) 归纳。\(D=1\)：\(c_1x^{a_1}\ne0\)。设 \(D\ge2\)，\(f\) 有 \(D\) 个零点 \(z_1<\dots<z_D\)。\(g(x):=x^{-a_1}f(x)=c_1+\sum_{j\ge2}c_jx^{a_j-a_1}\) 在 \((0,\infty)\) 上可微且零点相同。若 \(c_2=\dots=c_D=0\)，则 \(g\equiv c_1\ne0\)，矛盾。否则由 Rolle 定理（Mathlib `exists_deriv_eq_zero`），\(g'\) 在每个 \((z_i,z_{i+1})\) 中有零点，共 \(D-1\) 个不同零点；而 \(g'(x)=\sum_{j\ge2}c_j(a_j-a_1)x^{a_j-a_1-1}\) 有 \(D-1\) 个不同指数、系数不全为 0，由归纳假设至多 \(D-2\) 个零点，矛盾。推论：若行列式为 0，存在非零 \((c_j)\) 使 \(\sum_jc_jx_i^{a_j}=0\) 对一切 \(i\) 成立，\(f\) 有 \(D\) 个零点。∎

### K5. 交错多项式的整除（自包含）

**引理 K5.** 设 \(\Delta\in\mathbb Z[X_1,\dots,X_D]\) 交错（交换任意两个变量改变符号）。则 \(V(X):=\prod_{i<j}(X_j-X_i)\) 在 \(\mathbb Z[X]\) 中整除 \(\Delta\)，商 \(S\) 对称。

*证明.* 固定 \(i<j\)。交错性给出 \(\Delta|_{X_j=X_i}=-\Delta|_{X_j=X_i}\)，在无挠环 \(\mathbb Z[X]\) 中即 \(\Delta|_{X_j=X_i}=0\)。把 \(\Delta\) 看作 \(X_j\) 在 \(\mathbb Z[X_{\ne j}]\) 上的多项式，对首一多项式 \(X_j-X_i\) 作带余除法，余式为 \(\Delta|_{X_j=X_i}=0\)。各 \(X_j-X_i\) 是 UFD \(\mathbb Z[X]\) 中两两不相伴的素元，故乘积 \(V\) 整除 \(\Delta\)。交换 \(X_i,X_j\) 同时改变 \(\Delta\) 与 \(V\) 的符号，故 \(S=\Delta/V\) 对称。∎

### K6. Siegel 型抽屉引理（自包含）

**引理 K6.** 设 \(\Lambda\subseteq\mathbb Z^M\) 为指数 \(I<\infty\) 的子群。则存在 \(v\in\Lambda\setminus\{0\}\)，\(\|v\|_\infty\le\lfloor I^{1/M}\rfloor\)。

*证明.* 令 \(h=\lfloor I^{1/M}\rfloor\)。\(\{0,\dots,h\}^M\) 有 \((h+1)^M>I\) 个元素，映到 \(\mathbb Z^M/\Lambda\)（\(I\) 个元素）时有两个不同元素同像（抽屉原理，Mathlib `Fintype.exists_ne_map_eq_of_card_lt`），其差即所求。∎

背景文献：C. L. Siegel, *Abh. Preuss. Akad. Wiss.* (1929)；几何数论形式见 J. W. S. Cassels, *An Introduction to the Geometry of Numbers* (1959), Ch. III（未逐页核对）。本文不依赖它们。

### K7. Legendre 公式与 \(\operatorname{lcm}\)（自包含 + Mathlib）

\(v_p(n!)=\sum_{k\ge1}\lfloor n/p^k\rfloor\)（K1 第 1 步；Mathlib `Nat.factorization_factorial`）。\(v_p(\operatorname{lcm}(1,\dots,n))=\lfloor\log n/\log p\rfloor\)（最大的 \(p^k\le n\)；Mathlib `Nat.factorization_lcmUpto`）。二项式系数与阶乘比的 \(v_p\) 是 Legendre 公式的有限线性组合。Kummer 的进位数刻画（E. Kummer, *J. reine angew. Math.* 44 (1852)）与之等价，本文不需要。

## 3. 引理 1（素数位置模 \(B\) 的分离）

**陈述.** 对一切素数 \(p\ne p'\le N\)（\(N\ge2\)）与一切 \(k\in\mathbb Z\)：\(\lvert\log p'-\log p-kB\rvert>\frac1{4N}\)。

*证明.* 交换 \(p,p'\) 把 \(k\) 变为 \(-k\)，故可设 \(k\ge0\)。令 \(A=p'\)，\(C=q^kp\)，设 \(\delta:=\lvert\log A-\log C\rvert\le\frac1{4N}\)。若 \(A\ge C\)，\(A-C=A(1-e^{-\delta})\)；若 \(C>A\)，\(C-A=C(1-e^{-\delta})\) 且 \(C=Ae^\delta\)。总之 \(\lvert A-C\rvert\le Ae^\delta(1-e^{-\delta})\le Ae^\delta\delta\le N e^{1/8}\frac1{4N}<1\)。\(A,C\) 是整数，故 \(A=C\)，即 \(p'=q^kp\)。\(k=0\) 给出 \(p'=p\)，矛盾；\(k\ge1\) 时 \(1<p<p'\) 且 \(p\mid p'\)，与 \(p'\) 为素数矛盾。∎

## 4. 命题 2 与推论 2′（短 \(H\)）

**命题 2.** 设 \(q\ge2\)，\(J\ge2\)，\(d\in\mathbb N\)，\(\kappa\in(0,1]\)；权重满足 \(w\ge0\)，且对 \(p\in[X/b^2,U]\) 有 \(\kappa\frac{\log p}p\le w(p)\)（例如 \(w_0\)，\(\kappa=\frac12\)）。令
\[
b_2:=\max\big(q,\ e^{(B+1)/(2\kappa)+2}\big).
\]
则对一切整数 \(b\ge b_2\) 与一切 band \(H\subseteq[1/b,b]\)，只要 \(\log H\) 的直径 \(\le\varepsilon_0:=\frac1{16U}\)，就存在 \(L\)、core 满足 `RegularL b m q L core` 与 `BandExcess b m q H core d w`。

*证明.* \(H=\varnothing\) 时取 \(L=[1,q]\)、core 按命题 3 的方式，`BandExcess` 空真；以下设 \(H\ne\varnothing\)。取 \(s_0\in H\)，\(\tau_0=\log s_0\in[-\log b,\log b]\)。令 \(g_0:=\frac1{4U}\)，\(\beta_0:=3b\,m^{-100}\)。

**参数条件**（逐条在 \(b\ge b_2\) 下成立）：
- (C1) \(B\le\log b\)：\(b\ge q\)。
- (C2) \(2U+1\le m^{100}\)：\(2b^{2J+102}+1\le b^{2J+104}\le b^{100J}\)（\(b\ge2\)，\(J\ge2\)）。
- (C3) \(m^{-100}\le\frac1{2b}\)：\(2b\le b^{100J}\)。
- (C4) \(\beta_0\le\frac{g_0}4\)，即 \(48\,bU\le m^{100}\)：\(48b^{2J+103}\le b^{2J+109}\le b^{100J}\)。
- (C5) \(2\beta_0(2U+1)\le m^{-3}\)，即 \(6b(2U+1)\le m^{97}\)：左端 \(\le18b^{2J+103}\le b^{2J+108}\le b^{97J}\)。
- (C6) \(X/b^2\ge2\)。
- (C7) \(\kappa(2\log b-4)\ge B+1\)：\(\log b\ge\frac{B+1}{2\kappa}+2\)。

**第 1 步：选素数.** \(P^*:=\{p:\ y_p:=x_p+\tau_0\in[-\log b+g_0,\ \log b-g_0]\}\)。\(p\in P^*\) 时 \(\log p\le\log X+\log b-\tau_0\le\log X+2\log b\)，即 \(p\le U\)。

**第 2 步：槽.** 对 \(p\in P^*\) 令 \(A_p:=[y_p-\frac{g_0}2,\ y_p+\frac{g_0}2]\subseteq[-\log b,\log b]\)。对 \(p\ne p'\in P^*\)，\(y_{p'}-y_p=\log p'-\log p\)；由引理 1（\(N=U\)），它与 \(B\mathbb Z\) 的距离 \(>\frac1{4U}=g_0\)。两个长度 \(g_0\) 的闭弧的中心在 \(\mathbb R/B\mathbb Z\) 中距离 \(>g_0\) 时不交，所以各 \(A_p\) 在 \(\mathbb R/B\mathbb Z\) 中的像两两不交；在 \(\mathbb R\) 中更是两两不交。各像的测度为 \(g_0<B\)。

**第 3 步：填充.** \(\Phi:=[0,B)\setminus\bigcup_{p\in P^*}\pi^{-1}\pi(A_p)\)，\(\pi:\mathbb R\to\mathbb R/B\mathbb Z\)。\(\pi(A_p)\) 是两两不交的闭弧，\(\Phi\) 是 \([0,B)\) 去掉有限个两两有正间隔的闭集，为至多 \(|P^*|+1\) 个非退化区间之并（闭弧不交且闭，不会留下孤立点）。由 (C1)，\(\Phi\subseteq[0,B)\subseteq[-\log b,\log b]\)。

**第 4 步：\(L\) 与 `RegularL` 的 (R1)–(R3).** \(\log L:=\bigcup_{p\in P^*}A_p\cup\overline\Phi\)，各连通段为 \(L\) 的区间。
- **band**：各段非退化。\(A_p\) 与 \(A_{p'}\) 不交。若某 \(A_p\) 与 \(\overline\Phi\) 的某段内部相交，交集含开集，其中有 \(\Phi\) 的点，这些点的余数属于 \(\pi(A_p)\)，与 \(\Phi\) 的定义矛盾。所以两段至多在端点接触。
- (R1) \(L\subseteq[1/b,b]\)：各段在 \([-\log b,\log b]\) 内。
- (R2) 区间数 \(\le2|P^*|+1\le2U+1\le m^{100}\)（(C2)）。
- (R3) 覆盖：对 \(x>0\)，\(r:=\pi(\log x)\) 或属于某 \(\pi(A_p)\)（则 \(A_p\) 中有点 \(z\equiv\log x\)），或属于 \(\pi(\Phi)\)（则 \(\Phi\) 中有点 \(z\equiv\log x\)）；\(z=\log x+nB\) 给出 \(xq^n\in L\)。对数长度：\(|\log L|=\sum_p|A_p|+|\overline\Phi|=\sum_p|\pi(A_p)|+|\Phi|=B\)（\(\pi(A_p)\) 两两不交，\(\Phi\) 是其余部分在 \([0,B)\) 中的代表）。

**第 5 步：core 与 (R4)–(R6).** 对 \(L\) 的每段 \([\alpha,\beta]\)（对数坐标），若 \(\beta-\alpha>2\beta_0\)，core 取 \([\alpha+\beta_0,\beta-\beta_0]\)；否则整段不计入。
- (R4) core 是 band，\(\subseteq L\)。
- (R5) \(x\in\mathrm{core}\)，\(|y-x|\le m^{-100}\)。\(x\ge1/b\)，由 (C3) \(y\ge\frac1{2b}\)，\(\lvert\log y-\log x\rvert\le\frac{|y-x|}{\min(x,y)}\le2bm^{-100}<\beta_0\)。\(\log x\) 距所在段的端点 \(\ge\beta_0\)，故 \(\log y\) 在该段内部，\(y\in\operatorname{int}L\)。
- (R6) 每段至多损失 \(2\beta_0\)：\(|\log\mathrm{core}|\ge B-2\beta_0(2U+1)\ge B-m^{-3}\)（(C5)）。

**第 6 步：同一批素数对一切 \(s\in H\) 被捕获.** \(s\in H\) 时 \(\lvert\tau-\tau_0\rvert\le\varepsilon_0=\frac{g_0}4\)。对 \(p\in P^*\)，\(A_p\) 是 \(L\) 的一段，长度 \(g_0>2\beta_0\)，其 core 段为 \([y_p-\frac{g_0}2+\beta_0,\ y_p+\frac{g_0}2-\beta_0]\supseteq[y_p-\frac{g_0}4,\ y_p+\frac{g_0}4]\)（(C4)）。而 \(y_p(\tau)=y_p+(\tau-\tau_0)\) 落在后者中。所以 \(P^*\subseteq P(s)\)。

**第 7 步：求和.** \(P^*\) 恰为 \([Y_1,Y_2]\) 中的素数，\(Y_1=Xe^{-\tau_0}e^{g_0}/b\)，\(Y_2=Xe^{-\tau_0}be^{-g_0}\)。\(Y_1\ge X/b^2\ge2\)（(C6)），\(Y_2\le U\)，\(\log\frac{Y_2}{Y_1}=2\log b-2g_0\)。由 \(w\ge0\)、下界假设与引理 M 的窗口形式：
\[
F(\tau)\ge\sum_{p\in P^*}w(p)\ge\kappa\sum_{Y_1<p\le Y_2}\frac{\log p}p\ge\kappa\big(2\log b-2g_0-3.38\big)\ge\kappa(2\log b-4)\ge B+1
\]
（(C7)）。最后 \(B+1\ge\frac Bd+\frac bm\)：\(d\ge1\) 时 \(\frac Bd\le B\)，\(d=0\) 时 \(\frac B0=0\)；\(\frac bm\le1\)。∎

**说明.** `R8_Intake.md` 写的是 \(\kappa(2\log b-5)\)、门槛 \(e^{(B+1)/(2\kappa)+5/2}\)，用的是 Mertens 常数 2 的形式；本文用引理 M 的窗口常数 \(1+c+\log4<3.38\)（窗口两端各用一侧的界，比两次用常数 2 合计的 4 略好），结论略强，二者都成立。本文的 \(b_2\) 是显式的。

**推论 2′（单点使用不够）.** 设 \(b\ge b_2\)，\(s_0\in[1/b,b]\)。存在 \(L\)、core 满足 `RegularL`，且 \(\sum_{p\in P(s_0)}w(p)\ge\frac Bd+\frac bm\)。所以任何从「`RegularL`，且在某一个 \(s_0\) 处 \(\sum_{p\in P(s_0)}w(p)\ge\frac Bd+\frac bm\)」推出矛盾的论证（允许所构造的对象依赖 \(s_0\)、\(L\)、core）都不成立。更一般地，从 `RegularL` 与 `BandExcess` 推出矛盾的论证必须用到 \(\log H\) 的直径 \(>\varepsilon_0\)。

*证明.* 取 \(H:=\exp\big([\tau_0,\tau_0+\varepsilon_0]\big)\) 或 \(\exp\big([\tau_0-\varepsilon_0,\tau_0]\big)\) 中含于 \([1/b,b]\) 的一个（\(\varepsilon_0<\log b\)，至少一个可用），它是 band，直径 \(\varepsilon_0\)。命题 2 给出 \(L\)、core，`BandExcess` 在 \(s_0\in H\) 处即所需不等式。第二句：若论证只用到直径 \(\le\varepsilon_0\) 的 \(H\) 上的 `RegularL` 与 `BandExcess`，命题 2 给出满足这些前提的真实配置。∎

## 5. 命题 3（\(d\ne1\)）

**命题 3.** 设 \(w=w_0\) 或 \(w(p)=\frac{\log p}p\)，\(d=0\) 或 \(d\ge2\)，\(J\ge2\)。令
\[
r(b):=2\beta_0+(2+B)\,\eta(X/b)+(2B+2)\,\frac bX,\qquad\beta_0=3bm^{-100},
\]
\(\eta\) 如 K2′。存在 \(b_3=b_3(q,J)\)，使对一切 \(b\ge b_3\)：\(r(b)+\frac bm\le\frac B2\)，且对一切 \(H\subseteq[1/b,b]\)，取 \(L=[1,q]\)、\(\mathrm{core}=[e^{\beta_0},qe^{-\beta_0}]\)，`RegularL` 与 `BandExcess` 成立，并且对一切 \(s\in[1/b,b]\)：\(F(\log s)\ge B-r(b)\)。

*证明.* \(b_3\) 的条件：\(b\ge q\)（(R1)）；(C3)、(C5)；\(X/b\ge2\)；\(r(b)+\frac bm\le\frac B2\)。最后一条对充分大的 \(b\) 成立，因为 \(X/b=b^{2J+99}\to\infty\)，\(\eta(X/b)\to0\)（K2′），其余各项显然趋于 0。门槛只依赖 \((q,J)\)；由于 \(\eta\) 的收敛速度未显式化，\(b_3\) 不显式。

**`RegularL`.** (R1) \([1,q]\subseteq[1/b,b]\)。(R2) 一个区间。(R3) \(\log x\) 模 \(B\) 落在 \([0,B)\)，对数长度 \(B\)。(R4) 显然。(R5) 同命题 2 第 5 步：\(\lvert\log y-\log x\rvert\le2m^{-100}<\beta_0\)（这里 \(x\ge1\)）。(R6) \(B-2\beta_0\ge B-m^{-3}\)。

**下界.** 对 \(s\in[1/b,b]\)，\(P(s)\) 为 \([x,y]\) 中的素数，\(x=Xe^{\beta_0}/s\ge X/b\)，\(y=qXe^{-\beta_0}/s\)，\(\log\frac yx=B-2\beta_0\)。令 \(W:=\sum_{x<p\le y}\frac{\log p}p\)。由 K2′，\(W\ge B-2\beta_0-(2+B)\eta(x)\) 且 \(W\le B+(2+B)\eta(x)\le2B+2\)。对 \(w_0\)：\(w_0(p)\ge\frac{\log p}p-\frac1x\frac{\log p}p\)（\(p>x\)），故
\[
F(\tau)\ge W-\frac Wx\ge B-2\beta_0-(2+B)\eta(X/b)-(2B+2)\frac bX=B-r(b)
\]
（\(\eta\) 不增，\(x\ge X/b\)）。\(w=\frac{\log p}p\) 时更直接。

**`BandExcess`.** \(d\ge2\)：\(B-r(b)\ge\frac B2+\frac bm\ge\frac Bd+\frac bm\)。\(d=0\)：\(B-r(b)\ge\frac bm\)。∎

**一致性.** 余项 \(r(b)\) 只依赖 \((q,J,b)\)：与 \(s\)、\(H\) 无关，是对 \(s\in[1/b,b]\) 一致的界，不是逐点的 \(o(1)\)。它来自 \(x\ge X/b\) 与 \(\eta\) 不增。

**意义.** 在 \(\mathbb Q\) 上只有 \(d=1\) 使 `BandExcess` 有内容。外部 `RoundStatement` 允许任意 \(d\)（`Month11_RoundStatement.md` §4 第 8 步说明 1），与此不矛盾。

## 6. 命题 4（对伸缩参数平均）

**命题 4.** 设 \(I=[\tau_1,\tau_1+\ell]\subseteq[-\log b,\log b]\)，\(\ell>0\)；\(C\subseteq[-\log b,\log b]\) 为有限个区间之并；\(w\ge0\)；\(F_C(\tau):=\sum_pw(p)\mathbf 1[y_p(\tau)\in C]\)。则
\[
\int_IF_C(\tau)\,d\tau=\int_C\rho_I(c)\,dc,\qquad\rho_I(c):=\sum_{p:\ c-\tau_1-\ell\le x_p\le c-\tau_1}w(p).
\]
若另有 `RegularL`（\(C=\log\mathrm{core}\)）、\(\exp(I)\subseteq H\)、`BandExcess`、\(d\ge1\)，则 \(|C|>0\) 且
\[
\sup_{c\in C}\rho_I(c)\ \ge\ \frac\ell{|C|}\Big(\frac Bd+\frac bm\Big)\ \ge\ \ell\Big(\frac1d+\frac b{mB}\Big).
\]

*证明.* \(\tau\in I\)、\(x_p+\tau\in C\) 推出 \(x_p\in[-2\log b-\ell,\ 2\log b]\)，只有有限个素数参与，有限和与积分可交换。对每个 \(p\)：
\[
\int_I\mathbf 1[x_p+\tau\in C]\,d\tau=\lvert C\cap(x_p+I)\rvert=\int_C\mathbf 1[c\in x_p+I]\,dc=\int_C\mathbf 1[c-\tau_1-\ell\le x_p\le c-\tau_1]\,dc .
\]
乘 \(w(p)\) 求和得恒等式。第二部分：`BandExcess` 给出 \(F_C\ge\frac Bd+\frac bm>0\) 在 \(I\) 上处处成立，故左端 \(\ge\ell(\frac Bd+\frac bm)>0\)，从而 \(|C|>0\)，且 \(\ell(\frac Bd+\frac bm)\le|C|\sup_C\rho_I\)。`RegularL` 给出 \(C\subseteq\log L\)，\(|C|\le|\log L|=B\)。∎

**范围.** \(\rho_I(c)\) 是 \([Y,Ye^\ell]\)（\(Y=Xe^{c-\tau_1-\ell}\)）上的素数加权和，\(\rho_I(c)\le\sum_{Y\le n\le Ye^\ell}\frac{\Lambda(n)}n\)。命题 4 只给出平均之后的**必要**信息；`BandExcess` 是对一切 \(\tau\) 的逐点陈述，比平均强，命题 4 不说明逐点信息可以被平均替代。只经这一平均使用 `BandExcess` 的候选，其素数输入是 \(\psi\) 的窗口增量，须对照 X2。

## 7. 推论 5（以 RH 为假设：长 \(H\)）

**推论 5.** 假设 RH。令 \(C_1:=1+\frac1{2\pi}\)（\(<1.16\)）。对一切 \(q\ge2\)、\(J\ge1\)、整数 \(b\ge2\)、\(d=1\)、\(0\le w\le\frac{\log p}p\)：若 \(H\supseteq\exp(I)\)，\(I\subseteq[-\log b,\log b]\) 为区间，\(|I|=\ell>C_1\,B\,b^{-50}\log^2U\)，则不存在满足 `RegularL` 与 `BandExcess` 的 \(L\)、core。

*证明.* 设存在。命题 4（\(d=1\)）给出 \(c\in C\) 使 \(\rho_I(c)\ge\ell(1+\frac b{mB})-\epsilon\)，\(\epsilon>0\) 任意。另一方面，对 \(c\in C\subseteq[-\log b,\log b]\)，\(Y=Xe^{c-\tau_1-\ell}\ge Xb^{-2}=b^{2J+98}\ge74\)，\(Ye^\ell=Xe^{c-\tau_1}\le Xb^2=U\)。由 \(w(p)\le\frac{\Lambda(p)}p\) 与引理 K3′：
\[
\rho_I(c)\le\sum_{Y\le n\le Ye^\ell}\frac{\Lambda(n)}n\le\ell+C_1\,Y^{-1/2}\log^2U\le\ell+C_1\,b\,X^{-1/2}\log^2U .
\]
两式比较，令 \(\epsilon\to0\)：\(\ell\frac b{mB}\le C_1bX^{-1/2}\log^2U\)，即 \(\ell\le C_1BmX^{-1/2}\log^2U=C_1Bb^{-50}\log^2U\)（\(mX^{-1/2}=b^{-50}\)），与假设矛盾。∎

**限定.**
- 这是以 RH 为假设的推论，不是 RH 的证据。
- 常数 \(C_1\) 来自 K3（外部文献，本项目未复核）；本项目没有独立证明 von Koch 估计。只用其 \(O\) 形式时，\(C_1\) 为不显式的绝对常数（K3「常数依赖」）。
- **对 `RegularH` 型 \(H\)**：外部 `RegularH b m c_H H` 要求区间个数 \(\ge c_H\log m>0\)、每段对数长度 \(\ge c_H\)（`PrimeExcess.md` 第 166 行），所以 \(H\) 含长度 \(\ge c_H\) 的区间；\(b\) 大于只依赖 \((q,J,c_H)\) 的门槛时 \(c_H>C_1Bb^{-50}\log^2U\)。
- 证明只用 \(F\) 在一个区间上的平均。`Month11_MechanismAudit.md` §1.2 问题 3 所说「碎片化 core 使逐点误差无法累加控制」的障碍，在 \(d=1\) 与含长度 \(>C_1Bb^{-50}\log^2U\) 区间的 \(H\) 上由此绕开；更短的 \(H\) 仍未判定（§12）。

## 8. 注 6（渐近 R8 目标与 RH 的等价，量词已改正）

**定义.** 对整数 \(J\ge1\)，\(T(J)\) 表示：对一切整数 \(q\ge2\)、一切 \(c_H>0\)，存在 \(b_0\)，使对一切整数 \(b\ge b_0\)、一切满足 `RegularH b m c_H H` 的 \(H\)、一切满足 \(0\le w\le\frac{\log p}p\) 的 \(w\)，不存在满足 `RegularL b m q L core` 与 `BandExcess b m q H core 1 w` 的 \(L\)、core。

**注 6.** 在 H1(\(\mathbb Q\))、命题 S、`RoundStatement` 三份已审核手写证明的前提下：
\[
\mathrm{RH}\iff\exists J_0\ \forall J\ge J_0:\ T(J).
\]

*证明.*
- **RH ⇒ 对一切 \(J\ge1\)，\(T(J)\)**：推论 5 与其「对 `RegularH` 型 \(H\)」一条（\(b_0\) 取只依赖 \((q,J,c_H)\) 的门槛）。
- **¬RH ⇒ 存在 \(J_1\)，对一切 \(J\ge J_1\)，¬\(T(J)\)**：取零点 \(\rho_0\)，\(\frac12<\Re\rho_0<1\)。命题 S（`PrimeExcess.md` §3.5，条件化于 H1(\(\mathbb Q\))）给出 \(J_0'\)：对 \(J\ge J_0'\) 与 \(q=2\)，存在 \(c_H>0\)，对一切充分大的 \(b\) 存在 \(H\) 满足 `RegularH b m c_H H` 与 `Smoothed b m q H 1 w_0`。`RoundStatement`（`Month11_RoundStatement.md`，\(J\ge10^5\)）把 `Smoothed` 变为 `RegularL` 与 `BandExcess`，且 \(0\le w_0\le\frac{\log p}p\)。取 \(J_1=\max(J_0',10^5)\)：对 \(J\ge J_1\)，上述 \(q=2\)、\(c_H\) 是 \(T(J)\) 的反例（任何 \(b_0\) 之后都有反例 \(b\)）。
- **合并**：(⇒) 取 \(J_0=1\)。(⇐) 若 ¬RH，对任意 \(J_0\)，\(J=\max(J_0,J_1)\) 使 \(T(J)\) 不成立。∎

**为什么不能对固定 \(J\) 断言等价.** ¬RH 时，\(J_1\) 经命题 S 依赖零点 \(\rho_0\)（`PrimeExcess.md` §3.5 中 \(J_0\) 由 \(\rho_0\) 的实部与块引理的常数决定，后者不显式，P51）。对 \(J<J_1\)，¬RH 并不排除 \(T(J)\) 成立。所以「RH ⟺ \(T(J)\)」对某个固定 \(J\) 是否成立，本文不断言：RH ⇒ \(T(J)\) 成立，反方向未知。

**口径.** 若 R8 目标定义为 \(T(J)\) 对所有充分大的 \(J\) 成立，则该渐近 R8 目标与 RH 等价（在三份已审核手写证明的前提下）。这是强度定位，不是 RH 的证明或证据。三份证明均已审核、未形式化；H1(\(\mathbb Q\)) 尚无第二位独立人类读者。

## 9. 命题 7（S-1：插值行列式的两个子类）

### 9.1 命题 7(a)：多项式行、整数节点

**陈述.** 设 \(D\ge1\)，\(\varphi_1,\dots,\varphi_D\in\mathbb Z[x]\)，\(x_1,\dots,x_D\) 为互不相同的整数，\(\Delta:=\det(\varphi_j(x_i))\)。
1. \(\Delta=V(x)\,S(x)\)，其中 \(S\in\mathbb Z[X_1,\dots,X_D]\) 对称，\(V(x)=\prod_{i<j}(x_j-x_i)\)。
2. 若 \(\Delta\ne0\)：\(\lvert\Delta\rvert\ge\lvert V(x)\rvert\ge\prod_{k<D}k!\)。
3. 若 \(\deg\varphi_j=j-1\) 恰好成立（首项系数 \(a_j\)），则 \(S=\prod_ja_j\) 为常数。
4. 次数互不相同但不是 \(0,\dots,D-1\) 时，\(S\) 一般不是常数。例：\(\varphi_1=1\)，\(\varphi_2=x^2\)，\(\Delta=x_2^2-x_1^2\)，\(S=X_1+X_2\)。

*证明.* 1：\(\Delta(X):=\det(\varphi_j(X_i))\in\mathbb Z[X]\) 交错，用 K5。2：\(S(x)\) 是非零整数；把节点排序 \(x_{(1)}<\dots<x_{(D)}\)，\(x_{(j)}-x_{(i)}\ge j-i\)，\(\prod_{i<j}(j-i)=\prod_{k<D}k!\)（`Month11/R8A_MainTerm.md` :: 引理 1）。3：写 \(\varphi_j(x)=\sum_{k<D}c_{jk}x^k\)，\((\varphi_j(x_i))=(x_i^k)\cdot C^{\mathsf T}\)，\(C=(c_{jk})\) 下三角、对角为 \(a_j\)，故 \(\Delta=V(x)\prod_ja_j\)。4：直接计算。∎

**范围与归约.** 阿基米德一侧：任何上界都 \(\ge\log\lvert V(x)\rvert\ge\sum_{k<D}\log k!\)，与 X1 的阿基米德下限相同。局部一侧：\(V\) 部分取统一抽屉下界即为 X1；\(S\) 部分本文没有可证的局部下界。**本文没有排除**特殊节点或特殊 \(\varphi_j\) 使 \(S(x)\) 有大的 core 局部赋值的可能。

**审核后改正.** `R8_Intake.md` 初稿写「各 \(\varphi_j\) 次数互不相同时 \(S\) 为首项系数之积」，不对；改为第 3、4 条。

### 9.2 命题 7(b)：素数节点、指数行

**陈述.** 设 \(D\ge1\)，素数 \(p_1<\dots<p_D\)，整数 \(0\le k_1<\dots<k_D\)，\(\Delta:=\det(p_i^{k_j})\)。
1. \(\Delta\ne0\)。
2. \(\Delta=\prod_ip_i^{k_1}\cdot V(p)\cdot s\)，\(s\in\mathbb Z\setminus\{0\}\)。
3. 对每个 \(i\)：\(v_{p_i}(\Delta)\ge k_1\)。这是行因子保证的、对一切节点配置统一成立的局部贡献。
4. 对每个 \(i\)，\(V(p)\) 中含 \(p_i\) 的因子 \(\pm(p_j-p_i)\) 满足 \(p_j-p_i\equiv p_j\not\equiv0\pmod{p_i}\)。

*证明.* 1：K4′（节点为不同正数，指数为不同实数）。2：第 \(i\) 行提出 \(p_i^{k_1}\)，余下 \(\det(p_i^{e_j})\)，\(e_j=k_j-k_1\) 为不同的非负整数；\(\det(X_i^{e_j})\in\mathbb Z[X]\) 交错，由 K5 被 \(V\) 整除，商 \(s(X)\in\mathbb Z[X]\)；\(s(p)\ne0\) 由 1。3：由 2。4：直接计算。∎

**限定（审核后）.** \(v_{p_i}(\Delta)=k_1+v_{p_i}(V(p))+v_{p_i}(s)\)。第 4 条只说明 \(V\) 中**含 \(p_i\) 的因子**与 \(p_i\) 互素；\(V\) 中其他节点之差可能被 \(p_i\) 整除（例：节点 3、5、103，\(5\mid103-3=100\)，\(v_5(V)\ge2\)），\(s\) 的局部赋值也未知。这些偶然贡献依赖节点配置，本文**未分析**，不算作行因子付费，也不声称它们为 0。

**归约.** 行因子保证的局部量 \(k_1\sum_i\log p_i\) 恰好等于阿基米德一侧的因子 \(\log\prod_ip_i^{k_1}\)：\(\log\lvert\Delta\rvert-k_1\sum_i\log p_i=\log\lvert V(p)\rvert+\log\lvert s\rvert\ge0\)。这部分局部整除由构造本身付费，超额不出现在任何一侧，落入 X6。另外，节点取自单个 \(P(s)\) 的对象只在一个 \(s\) 上使用 `BandExcess`，由推论 2′ 不能导出矛盾（R-1）。

**附注（不使用）.** 经典恒等式给出 \(s=s_\lambda(p)\)，\(s_\lambda\) 为 Schur 多项式，系数为非负整数，因而 \(s\ge1\)（I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed. (1995), Ch. I §3 式 (3.1) 与 §5 式 (5.12)；R. P. Stanley, *Enumerative Combinatorics* Vol. 2 (1999), Theorem 7.15.1；编号据通行版本，未逐页核对）。本文第 1、2 条只需要 \(s\) 是非零整数，已由 K4、K5 自包含地得到，不依赖这一恒等式。

## 10. 命题 8（S-2：同余格）

**对象的定义（完整）.** 设 \(M\ge1\)，\(P'\) 为有限素数集，\(Q=\prod_{p\in P'}p^{k_p}\)，\(n_0\in\mathbb Z\)。\(\Lambda_Q:=\{F\in\mathbb Z[x]_{<M}:\ Q\mid F(n_0)\}\)，看作 \(\mathbb Z^M\)（系数向量）的子群。映射 \(F\mapsto F(n_0)\bmod Q\) 是满射（常数项已取遍），故指数 \([\mathbb Z^M:\Lambda_Q]=Q\)。由 K6，存在 \(F\in\Lambda_Q\setminus\{0\}\)，系数绝对值 \(\le\lfloor Q^{1/M}\rfloor\)。取线性函数 \(\ell\)（例如 \(\ell(F)=F(n_0)\)），\(N:=\ell(F)\)。

**命题 8.** 设 \(\Lambda\subseteq\mathbb Z^M\) 为子群，\(\ell:\mathbb Z^M\to\mathbb Z\) 为加法同态，\(\ell(\Lambda)\subseteq Q\mathbb Z\)。则对一切 \(F\in\Lambda\)：\(\ell(F)=0\)，或 \(\log\lvert\ell(F)\rvert\ge\log Q\)。所以若某论证给出 \(\log\lvert\ell(F)\rvert\le A<\log Q\)，它只证明了 \(\ell(F)=0\)；整除 \(Q\mid\ell(F)\) 对 \(\Lambda\) 中一切向量成立，与 `BandExcess` 无关。

*证明.* \(\ell(F)\in Q\mathbb Z\)，非零时绝对值 \(\ge Q\)。∎

**例（审核后补边界）.** 设 \(M\ge2\)、\(Q\ge2\)，\(F=\sum_{i<M}a_ix^i\) 为上面 K6 给出的向量，\(\lvert a_i\rvert\le Q^{1/M}\)。
- \(n_0=0\)：\(F(0)=a_0\)，\(\lvert a_0\rvert\le Q^{1/M}\le Q^{1/2}<Q\)，又 \(Q\mid a_0\)，故 \(F(0)=0\)。
- \(\lvert n_0\rvert\ge1\)：\(\lvert F(n_0)\rvert\le\sum_i\lvert a_i\rvert\lvert n_0\rvert^i\le MQ^{1/M}\lvert n_0\rvert^{M-1}\)；此时 \(\log\lvert n_0\rvert\ge0\) 有定义，若 \(\log M+\frac{\log Q}M+(M-1)\log\lvert n_0\rvert<\log Q\)，则 \(\lvert F(n_0)\rvert<Q\)，于是 \(F(n_0)=0\)。

两种情形都只证明了 \(\ell(F)=0\)。格中确有这样的非零向量，如 \((x-n_0)G(x)\)（\(G\ne0\)，次数 \(<M-1\)）。

**范围与归约.** 阿基米德上界只依赖指数与维数（无条件）；局部下界 \(\log Q\) 由同余条件构造付费（X6 的局部一侧）；超额只可能经 \(P'\subseteq P(s)\) 的选取或约束个数进入，二者都不是超额（按 \(k_p\approx M/p\) 加权时两侧同乘 \(\sum_{P'}\frac{\log p}p\)，比为 \(\frac1M\)）。剩下唯一可能的入口是**非零性**：须有一个用到 \(H\) 长度（R-2）的零点估计证明 \(\ell(F)\ne0\)。

**记录口径（审核后）.** S-2 的失败不是 Siegel 引理本身无效，而是尚未找到让超额进入非零性证明的机制。这是一个**未解决的数学障碍**；本文不声称所有 Siegel 引理路线已被排除。

## 11. 命题 9（S-3：Padé 型算术因子）

**命题 9.** 设整数 \(N_n\ne0\) 满足：对 \(p\in[X/b^2,U]\)，\(v_p(N_n)=G_n(p)\)，\(G_n\) 只依赖 \((n,p)\)；阿基米德上界 \(\log\lvert N_n\rvert\le A_n\) 只依赖 \(n\)。则：
1. 只在单个 \(s\) 上使用 `BandExcess` 的比较不能导出矛盾。
2. 若局部一侧取固定区间 \([y,z]\) 内的全部素数（不按 core 选取），局部量 \(\sum_{y\le p\le z}G_n(p)\log p\) 是 \(\theta\) 的线性统计 \(\int_y^zG_n\,d\theta\)，属于 X2 的输入形状。

*证明.* 1：\(N_n\)、\(G_n\)、\(A_n\) 都不依赖 core 与 \(s\)；推论 2′ 给出满足单点前提的真实配置。2：按定义改写。∎

**哪些经典构造满足前提**（K7）：
- \(n!\)、二项式系数、多项式系数与阶乘比 \(\prod_i(a_in)!/\prod_j(b_jn)!\)：\(v_p=\sum_{k\ge1}\big(\sum_i\lfloor a_in/p^k\rfloor-\sum_j\lfloor b_jn/p^k\rfloor\big)\)，只依赖 \((n,p)\)。
- \(\operatorname{lcm}(1,\dots,n)^r\)：\(v_p=r\lfloor\log n/\log p\rfloor\)。
- 以上因子的乘积与商。
- 对这些因子，\(p>\max_ia_in\) 时 \(v_p=0\)；要让 core 素数（\(p\ge X/b^2\)）有正赋值，须 \(n\gg X/b^2\)。

**范围.** 命题 9 只覆盖算术因子的 \(p\) 进赋值只由 \((n,p)\) 决定的情形，即经典组合型构造（Apéry–Beukers 型积分的分母与系数）。它**不覆盖**分母或算术因子依赖其他数据的 Padé / Hermite–Padé 构造（例如依赖插值节点、依赖目标数的算术、或依赖一族伸缩参数的构造）；那类构造本周没有找到可写出的具体对象，也没有被排除。

## 12. 未解决：中等长度 \(H\)（登记，冻结）

对数长度 \(\ell\) 满足 \(\varepsilon_0=\frac1{16U}<\ell\le C_1Bb^{-50}\log^2U\) 的区间：命题 2 不覆盖（直径超过 \(\varepsilon_0\)），推论 5 不覆盖（且以 RH 为假设）。在这一范围内，取 \(d=1\)、\(w_0\)，`RegularL` 与 `BandExcess` 能否无条件同时满足，未判定。按审核决定登记为 `OpenProblems.md` P63，本月不研究。它是对 `BandExcess` 假设本身的分析问题，不是新的 R8 算术对象，也不代表它能为 RH 提供证明。

## 13. 数值核对（不是证明）

`Experiments/Month12/r8_reductions_check.py`，0 失败，约 3 秒：
- (a) 引理 M 第 5 步的有限计算（交叉检查；严格证明见第 5′ 步与 (g)）：\(\sum_{p\le13}=0.694719\ldots\)，尾项界 \(0.293788\ldots\)，合计 \(0.988508\ldots<1\)（50 位十进制；审核后不再作为证明的一部分）；与前 2000 个素数的部分和 \(0.75531\ldots\) 一致；
- (b) 引理 M：\(x\in[2,2\cdot10^6]\) 上 \(\sup(S(x)-\log x)=-0.347\)，\(\inf=-1.332\)，在 \([-1-c,\log4]\) 内；
- (c) 命题 7(a) 第 4 条的反例；
- (d) 命题 7(b) 第 1、2 条：60 组随机素数节点与指数；
- (e) K6：40 个 \(\Lambda_Q\)，找到 \(\|F\|_\infty\le\lfloor Q^{1/M}\rfloor\) 的非零向量；
- (f) K7：Legendre 公式，\(n<300\)、8 个素数。
- (g) 引理 M 第 5′ 步（审核后补）：用 `fractions.Fraction` 精确复算六个 \(\Sigma_K+R_K\) 不超过所列六位小数、\(c^+=\frac{2120355253}{2145000000}<0.9886\)、窗口常数 \(<3.38\)。有理数运算无舍入；这是对手写有理计算的机械复核，不替代第 5′ 步。(a) 的 50 位十进制计算降为交叉检查。

  （第四周按审核建议补）精确分数与交叉相乘比较（\(\Sigma_K+R_K=\frac pq\)，所列上界约分后为 \(\frac rs\)，核对 \(ps\le rq\)）：

  | \(u\) | \(K\) | \(\Sigma_K+R_K\) | 上界 | \(ps\) | \(rq\) |
  |---|---|---|---|---|---|
  | \(\frac13\) | 4 | \(\frac{1910051}{2755620}\) | \(\frac{173287}{250000}\) | 477512750000 | 477513122940 |
  | \(\frac15\) | 2 | \(\frac{3041}{7500}\) | \(\frac{405469}{1000000}\) | 3041000000 | 3041017500 |
  | \(\frac19\) | 2 | \(\frac{97603}{437400}\) | \(\frac{27893}{125000}\) | 12200375000 | 12200398200 |
  | \(\frac1{13}\) | 2 | \(\frac{142241}{922740}\) | \(\frac{154151}{1000000}\) | 142241000000 | 142241293740 |
  | \(\frac1{21}\) | 1 | \(\frac{1321}{13860}\) | \(\frac{95311}{1000000}\) | 1321000000 | 1321010460 |
  | \(\frac1{25}\) | 1 | \(\frac{1873}{23400}\) | \(\frac{80043}{1000000}\) | 1873000000 | 1873006200 |

第一周脚本 `r8_intake_check.py` 仍适用于引理 1、命题 2 的构造与命题 4 的恒等式。有限样本不是证明。

## 14. 与 `R8_Intake.md` 的逐条差异

| 位置 | `R8_Intake.md` | 本文 | 性质 |
|---|---|---|---|
| 命题 2 第 7 步 | Mertens \(\lvert S-\log x\rvert\le2\)，外部文献 | 引理 M，自包含；窗口常数 3.38；门槛显式 | 补出处，结论略强 |
| 命题 3 | 素数定理，外部文献；「各至多含一个素数」处理端点 | K2（Mathlib 定理）+ K2′；显式余项 \(r(b)\)；不再需要端点论证 | 补出处与一致性 |
| 推论 5 | 「充分大的 \(b\)」，\(C_1\) 不显式 | \(C_1=1+\frac1{2\pi}\)（以 K3 的文献常数为输入），\(b\ge2\) | 显式化 |
| 注 6 | 「R8 的目标陈述与 RH 等价」 | 只对渐近目标 \(\exists J_0\,\forall J\ge J_0\,T(J)\)；说明固定 \(J\) 为何不行 | **改正**（审核指出） |
| 命题 7(a) | 「次数互不相同时 \(S\) 为首项系数之积」 | 只在次数恰为 \(0,\dots,D-1\) 时成立；附反例 | **改正**（审核指出） |
| 命题 7(b) | 局部整除「由行因子构造付费」；依赖 Schur 恒等式 | 只到 \(v_{p_i}\ge k_1\)；偶然贡献未分析；用 K4、K5 去掉 Schur 依赖 | 收窄 + 去掉外部依赖 |
| S-2 结论 | 「归约到 X6」 | 局部一侧 X6；非零性是未解决障碍 | 口径（审核指出） |

写证明时没有发现第一周其余结论的错误。

## 15. 不声称

- 不声称三类来源已被排除。命题 7–9 只覆盖写明的子类。
- 命题 2 只说明短 \(H\) 上 `BandExcess` 没有内容，不说明外部路线有误：外部使用 `RegularH` 型 \(H\)（外部声称，本项目未复核 GB-3、GB-4）。
- 推论 5 与注 6 是强度定位，不是 RH 的证明或证据。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵。不声称 RH、Weil 正性或「谱 = 零点」。**RH 未由本项目证明。**
