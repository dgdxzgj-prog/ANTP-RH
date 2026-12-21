# R8-A：整数节点 Vandermonde 族 F1 的主项检验

| 项 | 内容 |
|---|---|
| 依据 | 第三周审核 [`Audit/Month11_Week03.md`](../../../Audit/Month11_Week03.md) §三（候选问题采用，拆为 R8-A / R8-B）；任务单 [`Week04_Tasks.md`](Week04_Tasks.md) T2（族、比较量与判定规则在计算前写定） |
| 问题 | 停止报告 [`Month11_Conclusion.md`](../Month11_Conclusion.md) §3：在 \(K=\mathbb Q\) 上，不经外部价格，能否由带状素数超额直接构造非零整数对象，使其阿基米德高度上界小于 core 素数上的局部整除量 |
| 性质 | 手写计算（第四周审核：有条件通过，限于通用抽屉计数方案；本版按审核补正必要条件与误差项）；数值核对 `Experiments/Month11/r8a_vandermonde_check.py` 不是证明 |
| 日期 | 2026-12-21 |

**边界.** 这是一个候选族的主项检验，不是证明路线，也不是新路线。不声称 RH、Weil 正性或「谱 = 零点」；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。外部 gain 是几何张量价格之差，不是 von Neumann 熵。**RH 未由本项目证明。**

## 0. 结论

**停止的范围（第四周审核后收窄）.** 本报告停止的是以下方案：用抽屉计数给出对一切节点选择都成立的**统一**局部下界，再把它与整数节点 Vandermonde 的阿基米德下界比较。这个方案停止（停止条件 1），不进入 R8-B。
- 形式主项系数比较（命题 4）：阿基米德系数与 core 局部系数之差 \(\ge(2J+90)\log b\)，不是 0。
- 含误差项的完整比较（命题 4′）：统一抽屉下界在一切 \(D\) 上都至少比 \(\log|\Delta|\) 小 \(\frac{D^2}2(2J+89)\log b\)（统一下界为 0 时差值 \(\ge0\)）；超额对统一下界的贡献至多 \(\frac{D^2}2\cdot\frac bm\)，填不上这个差距。

**不排除的情形.** \(D>\min P(s)\) 不是实际整除量为正的必要条件，而是统一抽屉下界开始对部分素数给出正贡献的门槛（对整个 \(P(s)\) 都有正贡献则需 \(D>\max P(s)\)）。特殊节点（例如 \(x_1=0,x_2=p\)）在 \(D\le p\) 时也可以有模 \(p\) 碰撞。本报告**不**断言：所有整数节点 Vandermonde 选择都已被排除；任意特殊节点结构都不能让带状素数超额进入；不存在 F1 形式的矛盾构造。

结构性观察（§5）：整数节点之间的每一次 \(p\) 进重合都在阿基米德一侧逐对付出至少 \(\log p\)；在统一抽屉方案下，core 素数（\(p\asymp X\)）只能解释 \(\log|\Delta|\) 主项的 \(O(1/J)\)。两个主项相消的变体中超额不进入（§5.2、§5.3），但这只是两个例子，不是对特殊节点的一般排除。

**R8 状态（第四周审核决定）.** 当前仍缺乏具体数学入口，研究暂停；F1 的通用抽屉计数方案已停止，第二族未构造、未检验。不写成「两个族均失败」，也不写成「已证明不存在数学入口」。今后出现满足 §6 三条的具体候选，再提交独立任务单。

## 1. 设定

沿用 `Month11_RoundStatement.md` §1 的记号：\(m=b^J\)（\(J\ge10^5\)），\(X=m^2b^{100}\)，\(H\subseteq[1/b,b]\)，\(\mathrm{core}\subseteq L\subseteq[1/b,b]\)，\(0\le w(p)\le\frac{\log p}p\)。`BandExcess` 断言：对一切 \(s\in H\)，
\[
\sum_{p\in P(s)}w(p)\ \ge\ \frac{\log q}d+\frac bm,\qquad P(s):=\{p:\ (s/X)p\in\mathrm{core}\}.
\]
**core 素数的范围.** \(s\in[1/b,b]\)，\((s/X)p\in[1/b,b]\)，故 \(P(s)\subseteq[X/b^2,\,Xb^2]\)。

**超额进入的位置.** 由 \(w(p)\le\frac{\log p}p\)，`BandExcess` 给出 \(\sum_{p\in P(s)}\frac{\log p}p\ge\frac{\log q}d+\frac bm\)。这是假设能够提供的全部信息；超额是其中的 \(\frac bm\)（A1：相对尺度 \(X^{-1/2+o(1)}\)，`Month11_MechanismAudit.md` §1）。

## 2. 族 F1

\(D\ge2\) 个互不相同的整数 \(x_1,\dots,x_D\)（任意选取，包括取 \(P(s)\) 中的素数为节点），
\[
\Delta:=\det\big(x_i^{\,k-1}\big)_{1\le i,k\le D}=\prod_{i<j}(x_j-x_i)\ne0 .
\]
非零性无条件成立。对 F1，任何阿基米德高度上界 \(A\) 都满足 \(A\ge\log|\Delta|\)；矛盾所需的是 \(A<\sum_{p\in P(s)}v_p(\Delta)\log p\) 的一个可证下界。

## 3. 阿基米德一侧

**引理 1.** 对 F1 的一切成员，
\[
\log|\Delta|\ \ge\ \sum_{k=1}^{D-1}\log k!\ \ge\ \frac{(D-1)^2}2\Big(\log(D-1)-\frac32\Big)+\frac34 .
\]
*证明.* 排序后 \(x_1<\dots<x_D\) 不改变 \(|\Delta|\)，此时 \(x_j-x_i\ge j-i\)，故 \(|\Delta|\ge\prod_{i<j}(j-i)=\prod_{j=2}^D(j-1)!\)。第二个不等式：\(k!\ge(k/e)^k\) 给出 \(\log k!\ge f(k)\)，\(f(t)=t\log t-t\)；\(f\) 在 \([1,\infty)\) 上递增，故 \(f(k)\ge\int_{k-1}^kf\)（\(k\ge2\)），且 \(\log1!=0\)，于是 \(\sum_{k=1}^{D-1}\log k!\ge\int_1^{D-1}f=\big[\frac{t^2}2\log t-\frac{3t^2}4\big]_1^{D-1}\)。∎

等号（第一个不等式）当且仅当节点是连续整数。

## 4. 局部一侧

**引理 2（抽屉计数）.** 对素数 \(p\)，记 \(n_r=\#\{i:\ x_i\equiv r\bmod p\}\)。则
\[
v_p(\Delta)\ \ge\ \sum_{r\bmod p}\binom{n_r}2\ \ge\ \frac{D^2}{2p}-\frac D2 .
\]
*证明.* \(v_p(\Delta)=\sum_{i<j}v_p(x_j-x_i)\ge\#\{i<j:\ p\mid x_j-x_i\}=\sum_r\binom{n_r}2=\frac12(\sum_rn_r^2-D)\)，再用 Cauchy–Schwarz：\(\sum_rn_r^2\ge D^2/p\)。∎

**统一抽屉下界.** 记 \(m_p(D):=\min\sum_r\binom{n_r}2\)，最小值取遍一切 \(D\) 个互不相同整数的选择，它是抽屉计数对一切节点都保证的量。由凸性，最小值在各剩余类个数相差至多 1 时取到，故
\[
m_p(D)=0\iff D\le p;\qquad \frac{D^2}{2p}-\frac D2\ \le\ m_p(D)\ \le\ p\binom{\lceil D/p\rceil}2\ \le\ \frac{D^2}{2p}+\frac D2 .
\]
所以统一抽屉下界对素数 \(p\) 给出正贡献当且仅当 \(D>p\)；对 \(P(s)\) 中至少一个素数有正贡献当且仅当 \(D>\min P(s)\)，对 \(P(s)\) 中一切素数都有正贡献需 \(D>\max P(s)\)。**这只是统一保证的门槛，不是实际整除量为正的必要条件**：\(D\le p\) 时特殊节点仍可能模 \(p\) 碰撞（例如 \(x_1=0,\ x_2=p\)），抽屉原理只是不能保证碰撞。

**引理 3（core 系数的无条件上界）.** 对 \(1\le y\le z\)，
\[
\sum_{y\le p\le z}\frac{\log p}p\ \le\ \log4\,\Big(1+\log\frac zy\Big).
\]
特别地，\(\sum_{p\in P(s)}\frac{\log p}p\le\log4\,(1+4\log b)\)。

*证明.* \(\theta(t)=\sum_{p\le t}\log p\le t\log4\)（Mathlib `Mathlib/NumberTheory/Primorial.lean :: primorial_le_four_pow`：\(n\#\le4^n\)）。分部求和：\(\sum_{y\le p\le z}\frac{\log p}p=\frac{\theta(z)}z-\frac{\theta(y^-)}y+\int_y^z\frac{\theta(t)}{t^2}dt\le\log4+\log4\log\frac zy\)。取 \([y,z]=[X/b^2,Xb^2]\)。∎

**局部主项.** 由引理 2，可证的 core 整除量
\[
\sum_{p\in P(s)}v_p(\Delta)\log p\ \ge\ \frac{D^2}2\,C(s)-\frac D2\,\theta_{P(s)},\qquad C(s):=\sum_{p\in P(s)}\frac{\log p}p,
\]
其中 \(\theta_{P(s)}=\sum_{p\in P(s)}\log p\)。主项系数是 \(C(s)\)；超额只通过 \(C(s)\ge\frac{\log q}d+\frac bm\) 进入。

## 5. 主项比较与结构说明

**命题 4（形式主项系数比较）.** 设 \(b\ge22\)，\(D>\min P(s)\)（统一抽屉下界在 core 上非零的门槛；见 §4）。则
\[
\frac{\log|\Delta|}{D^2/2}\ -\ C(s)\ \ge\ (2J+90)\log b .
\]
*证明.* \(D-1\ge\min P(s)\ge X/b^2\)，故 \(\log(D-1)\ge\log X-2\log b=(2J+98)\log b\)。由引理 1，\(\frac{\log|\Delta|}{D^2/2}\ge\big(1-\frac2D\big)\big((2J+98)\log b-\frac32\big)\)；\(D\ge X/b^2\) 极大，\(\frac2D\big((2J+98)\log b\big)<1\)。由引理 3，\(C(s)\le\log4+4\log4\log b\le6\log b\)（\(b\ge22\) 时 \(\log4\le(6-4\log4)\log b\)）。相减：\(\ge(2J+98)\log b-\frac52-6\log b\ge(2J+90)\log b\)。∎

所以两侧主项系数之差 \(\mu\ge(2J+90)\log b\)，而超额在系数中的贡献是 \(\frac bm=b^{1-J}\)。命题 4 只比较主项系数，不处理误差项 \(\frac D2\theta_{P(s)}\)；完整比较见命题 4′。

**命题 4′（统一抽屉下界的完整比较，含误差项）.** 设 \(b\ge22\)，记统一抽屉下界 \(\mathcal L(D,s):=\sum_{p\in P(s)}m_p(D)\log p\)。则对一切 \(D\ge2\) 与 F1 的一切成员：
1. 若 \(D\le\min P(s)\)，则 \(\mathcal L(D,s)=0\)，超额不进入；
2. 若 \(D>\min P(s)\)，则 \(\mathcal L(D,s)\le\frac{D^2}2\big(C_{<D}(s)+\log4\big)\)，其中 \(C_{<D}(s):=\sum_{p\in P(s),\,p<D}\frac{\log p}p\)，并且
\[
\log|\Delta|-\mathcal L(D,s)\ \ge\ \frac{D^2}2\,(2J+89)\log b .
\]

*证明.* 1 由 §4 的 \(m_p(D)=0\iff D\le p\)。2：只有 \(p<D\) 的素数贡献，用 \(m_p(D)\le\frac{D^2}{2p}+\frac D2\)：
\[
\mathcal L(D,s)\le\frac{D^2}2C_{<D}(s)+\frac D2\sum_{p<D}\log p\le\frac{D^2}2C_{<D}(s)+\frac D2\cdot D\log4
\]
（\(\theta(D)\le D\log4\)，引理 3 的证明）。误差项因此被 \(\frac{D^2}2\log4\) 控制，与 \(P(s)\) 中更大的素数（直到 \(Xb^2\)）无关，因为 \(p\ge D\) 的素数在统一下界中贡献为 0。由引理 3，\(C_{<D}(s)+\log4\le6\log b+\log4\le7\log b\)。阿基米德一侧同命题 4 的证明：\(\log|\Delta|\ge\frac{D^2}2\big((2J+98)\log b-\frac52\big)\)。相减并用 \(\log b\ge\frac52\)。∎

超额在 \(\mathcal L\) 中至多贡献 \(\frac{D^2}2\cdot\frac bm\)（经 \(C_{<D}(s)\)），远小于差距。**按停止条件 1，统一抽屉计数方案停止。** 命题 4′ 只针对统一抽屉下界；它不处理特殊节点选择下实际整除量超过 \(m_p(D)\) 的情形。

**5.1 每次重合都已付费.** 对整数 \(x\ne y\) 与任何素数集 \(P\)，\(\log|x-y|\ge\sum_{p\in P}v_p(x-y)\log p\)。逐对相加：\(\log|\Delta|\ge\sum_{p\in P}v_p(\Delta)\log p\)。这就是 \(\mathbb Q\) 的乘积公式；它说明在 F1 中，任何素数集上的整除都已经在阿基米德一侧逐对付清。命题 4 量化的是：core 素数 \(p\asymp X\) 至多能解释 \(\log|\Delta|\) 主项中约 \(\frac{6}{2J+98}\) 的份额（按可证的抽屉下界计），其余来自 \(p<X/b^2\) 的素数，而 `BandExcess` 不约束这些素数。注意：乘积公式只约束实际整除量不超过 \(\log|\Delta|\)，单凭主项系数比较不能推出一切特殊节点构造都无效；特殊节点下的局部下界须另行给出，且要让超额进入（§6 第 2 条）。

**5.2 变体 F1′：主项相消，但假设不进入.** 取 \(x_i=iP\)，\(P\) 为若干 core 素数之积。则 \(v_p(\Delta)\ge\binom D2\)（\(p\mid P\)），\(\log|\Delta|=\binom D2\log P+\sum_{k<D}\log k!\)：core 局部主项与阿基米德主项精确相等，余项 \(\sum_{k<D}\log k!>0\) 无条件。但这里的相消是构造本身付出的，\(P\) 的选取不用超额，`BandExcess` 不出现在任何一侧。这正是第十个月 `Research/Definitions/Month10_B1_Excess.md` :: 命题 1.2 的情形（秩、局部、高度都已无条件证明时，假设没有独立作用），不满足任务单写定的比较规则（超额须通过 \(C(s)\) 进入）。

**5.3 连续节点：对一切素数的恒等式.** \(x_i=i-1\) 时 \(\log|\Delta|=\sum_{k<D}\log k!=\sum_{n<D}(D-n)\log n=\sum_{a\ge2}\Lambda(a)\sum_{n<D,\,a\mid n}(D-n)\)。若把局部一侧取为一切素数，乘积公式使主项**恒等**相消（\(\mu=0\)），但素数信息只以 \(\Lambda\) 的固定系数线性和进入，与 `Research/Definitions/Month10_DirectionC_Gate.md` :: 命题 4.1、推论 4.2 的「只经 \(\psi\)、线性边际」形状相同（形状对照，手写，不是新定理）；core 素数的贡献受引理 3 限制，带状超额仍不可见。

## 6. 第二个族须满足什么（不启动）

由 §5，整数节点的 Vandermonde 型对象里，阿基米德上界只能是 \(\log|\Delta|\) 本身，没有「小性」来源。第二个候选族至少要：

1. **阿基米德上界来自解析小性**，而不是整数差：例如矩阵元是某个增长受控的解析函数在节点处的值，用 Schwarz 引理（插值行列式在节点处高阶消没）给出 \(\log|\Delta|\) 远小于平凡界。这是超越数论中插值行列式的标准机制（外部经典方法，本项目未复核）。
2. **超额进入非零性或局部下界**，且该一侧不能无条件证明；否则成功即另证一条无条件定理（第十个月 `Month10_B1_Excess.md` :: 命题 1.1、1.2）。
3. **局部系数的主项须与阿基米德系数同阶**：core 素数 \(p\asymp X\) 必须承担 \(\log|\Delta|\) 主项的固定比例，而不是 \(O(1/J)\)。命题 4、4′ 表明，以 \(p\asymp X\) 为模的统一抽屉计数达不到这一点（特殊节点未被排除），除非节点数与高度的关系不同于整数节点。

目前没有满足 1–3 的具体对象。外部路线在这一段用的是几何张量价格的上下界（GB-3、GB-4，外部声称，本项目未复核），本项目没有独立对应物。

## 7. 数值核对（不是证明）

`Experiments/Month11/r8a_vandermonde_check.py`：
- (a) 引理 1 的第二个不等式，\(D=2,\dots,3000\)；排序下界在 200 组随机整数节点上；
- (b) 引理 3，\(y\in\{1,\dots,10^5\}\)、\(z/y\in\{2,\dots,10^4\}\)，\(z\le2\cdot10^6\)；
- (c) 引理 2，300 组随机节点 × 素数 \(<60\)。
- (d) §4 统一抽屉下界：均衡分布的 \(\sum_r\binom{n_r}2\) 在 \(2\le D\le300\)、素数 \(p<300\) 上满足 \(m_p(D)=0\iff D\le p\) 与 \(\frac{D^2}{2p}-\frac D2\le m_p(D)\le\frac{D^2}{2p}+\frac D2\)（第四周审核后补）。

结果：0 失败。有限样本不是证明。

## 8. 不声称

- 停止的只是「统一抽屉下界 + 整数节点 Vandermonde 阿基米德下界」的比较方案（命题 4、4′）。\(D>\min P(s)\) 是统一抽屉下界开始对部分素数给出正贡献的门槛，不是实际整除量为正的必要条件。本报告不排除特殊节点选择，不声称一切整数节点 Vandermonde 选择都已被排除，也不声称不存在 F1 形式的矛盾构造。
- 不声称 F1 以外的插值行列式族也不可行。「没有找到」不等于「不存在」。
- R8 记为「当前仍缺乏具体数学入口，研究暂停；F1 的通用抽屉计数方案已停止，第二族未构造、未检验」（第四周审核决定）。不声称两个族均失败，不声称已证明不存在数学入口。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵。不声称 RH、Weil 正性或「谱 = 零点」。**RH 未由本项目证明。**
