# `RoundStatement` 的手写证明与 `Fits` 对照（第十一个月第三周 T2）

| 项 | 内容 |
|---|---|
| 对象 | 外部 `ERH/Primes/Round/Statement.lean :: RoundStatement`（外部声明已读，本周重读原文） |
| 前一版 | [`Month11_MechanismAudit.md`](Month11_MechanismAudit.md) §4.3（第二周，证明要点 R1–R7；审核：完整证明未通过，缺口识别通过） |
| 任务 | [`Week03_Tasks.md`](../../MonthlyPlans/Month11/Week03_Tasks.md) T2：R-a 最后一格；R-b 周期回绕；R-c `Fits` 十六条逐项对照 |
| 性质 | 手写证明（待审核）；概率方法；不复制外部代码，外部只用于 §5 的对照 |

**边界.** `RoundStatement` 是纯组合 / 概率引理，不涉及 \(\zeta\)、L 函数或素数定理；素数只作为一个有限、对数间隔有下界、权重有上界的点集出现。它不是 RH 的证明，也不是 RH 的证据。**RH 未由本项目证明。**

## 0. 结论

| 编号 | 结论 |
|---|---|
| R-a 最后一格 | **补齐**（§2 构造 M）：前 \(n-1\) 格等宽 \(\eta\)，最后一格吸收余数；\(\eta\) 取在长度 \(B/(2n^2)\) 的区间内，保证**每一格**宽度在 \([B/(2n),\,2B/n]\) 内，core 不退化 |
| R-b 周期回绕 | **补齐**（§3 引理 D、§4 第 6 步）：切点集合作为 \(\mathbb R\) 中的 \(B\) 周期集合 \(\mathcal C\) 处理，差集 \(\mathcal C-\mathcal C=\{i\eta+kB\}\) 显式；「近切点素数」分为不同切点序号（由 \(\eta\) 的选取排除）与同一序号、不同周期（直接计数 \(\le2\log b/B\)）两类，对一切伸缩、一切周期提升成立 |
| R-c `Fits` 十六条 | **逐项对上**（§5）：14 条在本证明中有同一用途；`tilt`、`union_bd` 是外部指数矩方法特有的形式，本证明用 Hoeffding 不等式，对应条件 (F11′) 另列；本证明另有 2 条外部没有单列的条件 |
| 第二版的修订 | 第二周 R6「等宽格 + 每个伸缩至多一个近切点素数」改为「不同序号由 \(\eta\) 排除 + 同序号按周期计数」；R4 的 Hoeffding 偏离量由 \(\frac b{4m}\) 改为 \(\frac b{2m}\)，误差预算与外部 `errors` 一致 |

**自评.** R-a、R-b 写出了完整论证，R1–R7 整理成下面一份连续的证明。`RoundStatement` 的**手写证明完整（待审核）**；P46 中「`Smoothed` ⇒ `BandExcess`」一环的缺口按本文关闭的建议由审核决定。

**审核状态（第三周审核 `Audit/Month11_Week03.md`，2026-12-21）.** 原则上通过；按审核要求在 §4 第 8 步补严格量词说明后，P46 中「`Smoothed` ⇒ `BandExcess`」一环关闭。**已审核、未形式化**：手写证明，非 Lean；§6 的有限参数抽查不是证明。这不是对外部 `Round/Statement.lean`、`Round/Mesh.lean` 证明的复核。

---

## 1. 陈述与记号

\(\forall q,J\in\mathbb N\)，\(q>1\)，\(J\ge10^5\)；\(\forall^\infty b\in\mathbb N\)，令 \(m=b^J\)，\(X=m^2b^{100}\)（外部 `Xval`）；\(\forall\) band \(H\)、\(d\in\mathbb N\)、\(w:\text{素数}\to\mathbb R\)，若 \(H\subseteq[1/b,b]\)、\(0\le w(p)\le\frac{\log p}p\)、`Smoothed b m q H d w`，则 \(\exists L,\mathrm{core}\)：`RegularL b m q L core` ∧ `BandExcess b m q H core d w`。

- `Smoothed`：存在 \(W\ge0\)，\(W(x)\le W(y)+|x-y|\)，对一切 \(x\) 与有限 \(F\subset\mathbb Z\)，\(\sum_{k\in F}W(x+kB)\le1\)；且对一切 \(s\in H\)：
\(\frac{\log q}d+\frac{2b}m\le\sum_pw(p)\,\mathbf 1\big[|y_p(\tau)|\le\tfrac{\log b}2\big]\,W(y_p(\tau))\)，其中 \(\tau=\log s\)。
- `RegularL`：\(L\subseteq[1/b,b]\)；区间数 \(\le m^{100}\)；\(L\) 是 \(q\) 的基本 band（覆盖：\(\forall x>0\ \exists n\in\mathbb Z\)，\(xq^n\in L\)；对数长度 \(=\log q\)）；\(\mathrm{core}\subseteq L\)；core 中每点的 \(m^{-100}\) 邻域在 \(L\) 的内部；core 的对数长度 \(\ge\log q-m^{-3}\)。
- `BandExcess`：对一切 \(s\in H\)，\(\frac{\log q}d+\frac bm\le\sum_{p:\ (s/X)p\in\mathrm{core}}w(p)\)。
- band：有限个非退化闭区间（\(0<\alpha<\beta\)），两两至多在端点接触。

**记号.** \(B:=\log q\ge\log2\)。\(x_p:=\log p-\log X\)，\(y_p(\tau):=x_p+\tau\)。\((s/X)p\in\mathrm{core}\iff y_p(\log s)\in\log\mathrm{core}\)。参数：
\[
U:=Xb^2,\quad M:=\frac{b^3}X,\quad n:=Xb^4=m^2b^{104},\quad \delta':=m^{-32}.
\]
**相关素数** \(\mathcal R:=\{p:\ |x_p|\le\frac32\log b\}\)。若 \(s\in H\)（\(|\tau|\le\log b\)）且 \(|y_p(\tau)|\le\frac{\log b}2\)，则 \(p\in\mathcal R\)。

## 2. 参数条件与构造 M（R-a）

**(P) 参数条件**（均对充分大的 \(b\) 成立，\(J\) 固定；\(\log\) 形式的核对见 §6）：

| 编号 | 条件 | 用途 |
|---|---|---|
| (F5) | \(\log U\le b\) | 权重界 |
| (F6) | \(4B\le\log b\) | 提升范围、周期计数 |
| (F7) | \(2B/n<1/U\) | 每个提升格至多一个相关素数 |
| (F8′) | \(4\delta'<1/U\) | 两个素数不能同时在同一切点的 \(2\delta'\) 邻域内 |
| (F9′) | \(288\,n^2U^2\delta'\log b\,(1+\log n)<B^2\) | 引理 D 的测度比较 |
| (F11′) | \((2\log b/\delta'+1)\,e^{-b^{92}/2}<1\) | Hoeffding + 网的并集界 |
| (F12) | \(\frac{2\log b}BM+UM\frac{2B}n\le\frac b{2m}\) | 合并误差 |
| (F13) | \(n\le m^{100}\) | 区间数 |
| (F14) | \(2\delta'<\frac{B}{2n}\cdot\frac12\)，即 \(4\delta'<\frac B{2n}\) | core 区间非退化 |
| (F15) | \(2b\,m^{-100}<\delta'\)；另 \(m^{-100}\le\frac1{2b}\) | buffer |
| (F16) | \(2n\delta'\le m^{-3}\) | core 长度 |

**R1 相关素数的三条性质.**
1. \(|\mathcal R|\le U\)：\(p\in\mathcal R\Rightarrow p\le Xb^{3/2}\le U\)。
2. **对数间隔**：\(p<p'\) 都 \(\le U\) 时，\(\log p'-\log p\ge\log(1+\frac1p)\ge\frac1{p+1}\ge\frac1U\)（\(p\le U-1\)）。
3. **权重界**：\(w(p)\le\frac{\log p}p\le\frac{\log U}{X/b^2}\le\frac{b^3}X=M\)（\(p\ge X/b^{3/2}\ge X/b^2\)，\(\log p\le\log U\le b\)，(F5)）。另外 \(p\in\mathcal R\) 时 \(|x_p-x_{p'}|\le3\log b\)。

**构造 M（网格，含最后一格）.** 设 \(\eta\in I:=\big[\frac Bn,\ \frac Bn+\frac B{2n^2}\big]\)（具体取值由 §3 引理 D 给出）。切点 \(\theta_j:=j\eta\)（\(0\le j\le n-1\)），\(\theta_n:=B\)。格 \(I_j:=[\theta_j,\theta_{j+1})\)，\(0\le j\le n-1\)。
- 前 \(n-1\) 格宽 \(\eta\in[\frac Bn,\frac Bn+\frac B{2n^2}]\)。
- **最后一格**宽 \(B-(n-1)\eta\)：上界 \(\le B-(n-1)\frac Bn=\frac Bn\)；下界 \(\ge B-(n-1)\big(\frac Bn+\frac B{2n^2}\big)=\frac Bn-\frac{(n-1)B}{2n^2}\ge\frac B{2n}\)。

所以**每一格**的宽度在 \([\frac B{2n},\frac Bn+\frac B{2n^2}]\subset[\frac B{2n},\frac{2B}n]\) 内，\(\theta_0<\theta_1<\dots<\theta_n\)，\(I_0,\dots,I_{n-1}\) 划分 \([0,B)\)。第二周版本假设 \(B\) 是格宽的整数倍，这里不再需要。

**提升.** \(I_{j,k}:=I_j+kB\)（半开），\(\bar I_{j,k}\) 为其闭包。所有 \(I_{j,k}\)（\(0\le j<n\)，\(k\in\mathbb Z\)）划分 \(\mathbb R\)。由 (F7) 与 R1.2，**每个 \(I_{j,k}\) 至多含一个 \(y_p(\tau)\)（\(p\in\mathcal R\)）**，对任意 \(\tau\)。

**切点集合（周期化）.** \(\mathcal C:=\{\theta_j+kB:\ 0\le j\le n-1,\ k\in\mathbb Z\}\)；它是 \(\mathbb R\) 中的 \(B\) 周期集合，包含全部 \(\bar I_{j,k}\) 的端点（\(\theta_n+kB=\theta_0+(k+1)B\)）。
\[
\mathcal C-\mathcal C=\{i\eta+kB:\ |i|\le n-1,\ k\in\mathbb Z\}.
\]
这里用到 \(\theta_j-\theta_{j'}=(j-j')\eta\)，对 \(0\le j,j'\le n-1\) 成立；\(\theta_n\) 不单独出现，因为它等于 \(\theta_0+B\)。**这就是回绕的处理**：不在 \([0,B)\) 上做模 \(B\) 的距离，而在 \(\mathbb R\) 上用周期集合与全部提升。

## 3. 引理 D（切点分散，R-b 的核心）

**引理 D.** 在 (P) 下，存在 \(\eta\in I\)，使对一切 \(p\ne p'\in\mathcal R\)、一切 \(1\le|i|\le n-1\)、一切 \(k\in\mathbb Z\)：
\[
\big|(x_p-x_{p'})-i\eta-kB\big|>4\delta'.
\]

*证明.* 固定有序对 \((p,p')\)，记 \(\Delta=x_p-x_{p'}\)，\(|\Delta|\le3\log b\)。

1. **\(k\) 的范围.** \(\eta\in I\) 时 \(|i|\eta\le(n-1)(\frac Bn+\frac B{2n^2})<2B\)。若 \(|kB|>3\log b+2B+1\)，则 \(|\Delta-i\eta-kB|\ge|kB|-|\Delta|-|i|\eta>1>4\delta'\)，这样的 \(k\) 不产生坏的 \(\eta\)。其余 \(k\) 的个数 \(\le2\big(\frac{3\log b+1}B+2\big)+1\le\frac{6\log b}B+\frac2B+5\le\frac{9\log b}B\)（\(B\ge\log2\) 故 \(\frac2B+5\le8\)，且 \(\frac{\log b}B\ge4\) 由 (F6)，故 \(8\le\frac{3\log b}B\)）。
2. **固定 \((i,k)\)，坏 \(\eta\) 的测度.** \(|\Delta-i\eta-kB|\le4\delta'\iff\big|\eta-\frac{\Delta-kB}i\big|\le\frac{4\delta'}{|i|}\)，测度 \(\le\frac{8\delta'}{|i|}\)。对 \(1\le|i|\le n-1\) 求和：\(\le16\delta'(1+\log n)\)。
3. **合计.** 有序对 \(\le U^2\) 个。坏 \(\eta\) 的总测度 \(\le U^2\cdot\frac{9\log b}B\cdot16\delta'(1+\log n)=\frac{144\,U^2\delta'\log b\,(1+\log n)}B\)。由 (F9′)，它 \(<\frac B{2n^2}=|I|\)。所以 \(I\) 中存在不坏的 \(\eta\)。∎

**推论 D′（近切点素数的计数）.** 取引理 D 的 \(\eta\)。对任意 \(\tau\)，令
\(N(\tau):=\{p\in\mathcal R:\ |y_p(\tau)|\le\frac{\log b}2,\ \mathrm{dist}(y_p(\tau),\mathcal C)<2\delta'\}\)。则 \(|N(\tau)|\le\frac{2\log b}B\)。

*证明.* 设 \(p\ne p'\in N(\tau)\)，\(y_p(\tau)=c+e\)，\(y_{p'}(\tau)=c'+e'\)，\(c,c'\in\mathcal C\)，\(|e|,|e'|<2\delta'\)。则 \(x_p-x_{p'}=(c-c')+(e-e')\)，\(c-c'=i\eta+kB\)，\(|e-e'|<4\delta'\)。由引理 D，\(i=0\)：**\(N(\tau)\) 中所有素数靠近同一序号 \(j\) 的切点 \(\theta_j+kB\)（不同的 \(k\)）。** 同一个 \(k\) 不能有两个素数（它们的距离 \(<4\delta'<1/U\)，与 R1.2 矛盾，(F8′)）。\(|y_p(\tau)|\le\frac{\log b}2\) 的点只能靠近长度 \(\log b+4\delta'\) 的区间中的 \(\theta_j+kB\)，这样的 \(k\) 至多 \(\frac{\log b}B+2\le\frac{2\log b}B\) 个（(F6)）。∎

这一步对一切 \(\tau\)、一切周期提升成立，不依赖 \(\tau\) 落在哪一格，也不依赖切点是否靠近 \(0\) 或 \(B\)。

## 4. 证明主体

**第 1 步：可用提升.** \(\mathcal K:=\{k\in\mathbb Z:\ [kB,(k+1)B]\subseteq[-\log b,\log b]\}\)。\(0\in\mathcal K\)。若 \(|y|\le\frac{\log b}2\) 且 \(y\in I_{j,k}\)，则 \(kB\le y\)、\((k+1)B\le y+B\le\frac{\log b}2+\frac{\log b}4\)，\(kB\ge y-B\ge-\frac{3\log b}4\)，故 \(k\in\mathcal K\)（(F6)）。

**第 2 步：随机提升.** 对每格 \(j\) 独立地取 \(a_j\in\mathcal K\)：
\(\Pr[a_j=k]=W(\theta_j+kB)\)（\(k\in\mathcal K\setminus\{0\}\)），\(\Pr[a_j=0]=1-\sum_{k\in\mathcal K\setminus\{0\}}W(\theta_j+kB)\)。由周期化条件 \(\sum_{k\in\mathcal K}W(\theta_j+kB)\le1\)，这是概率分布，且对一切 \(k\in\mathcal K\)，\(\Pr[a_j=k]\ge W(\theta_j+kB)\)。

**第 3 步：\(L\) 与 core.**
\[
\log L:=\bigcup_{j}\bar I_{j,a_j},\qquad \log\mathrm{core}:=\bigcup_j\big[\theta_j+a_jB+\delta',\ \theta_{j+1}+a_jB-\delta'\big],
\]
\(L,\mathrm{core}\) 取指数，各为 \(n\) 个闭区间。

**第 4 步：`RegularL`（对任何取值 \((a_j)\) 都成立）.**
- band 合法：区间非退化（宽度 \(\ge\frac B{2n}>2\delta'\)，(F14)）；不同 \(j\) 的提升在 \(\mathbb R\) 中内部不交（它们模 \(B\) 是 \([0,B)\) 中不交的格），至多端点接触。
- \(L\subseteq[1/b,b]\)：\(\bar I_{j,a_j}\subseteq[a_jB,(a_j+1)B]\subseteq[-\log b,\log b]\)。
- 区间数 \(n\le m^{100}\)（(F13)）。
- 基本 band：对 \(x>0\)，\(\log x\) 模 \(B\) 落在某个 \(I_j\)，故存在 \(N\in\mathbb Z\) 使 \(\log x+NB\in I_{j,a_j}\)，即 \(xq^N\in L\)；对数长度 \(=\sum_j(\theta_{j+1}-\theta_j)=B=\log q\)。
- \(\mathrm{core}\subseteq L\)。
- buffer：\(x\in\mathrm{core}\)，\(|y-x|\le m^{-100}\)。\(x\ge1/b\)，\(y\ge x-m^{-100}\ge\frac1{2b}\)，\(|\log y-\log x|\le\frac{|y-x|}{\min(x,y)}\le2bm^{-100}<\delta'\)（(F15)），所以 \(\log y\) 在 \(\bar I_{j,a_j}\) 的内部，\(y\in\operatorname{int}L\)。
- core 长度 \(\ge B-2n\delta'\ge\log q-m^{-3}\)（(F16)）。

**第 5 步：单个伸缩的得分与期望.** 对 \(\tau\) 定义
\[
\mathrm{Score}(\tau):=\sum_{p\in\mathcal R,\ |y_p(\tau)|\le\frac{\log b}2}w(p)\,\mathbf 1\big[y_p(\tau)\in I_{j_p,a_{j_p}}\big],
\]
其中 \((j_p,k_p)\) 是 \(y_p(\tau)\in I_{j_p,k_p}\) 的唯一指标。按格分组，\(\mathrm{Score}(\tau)=\sum_jZ_j(\tau)\)，\(Z_j(\tau)=\sum_kw(p_{j,k})\mathbf 1[a_j=k]\)（\(p_{j,k}\) 为落在 \(I_{j,k}\) 中的那个相关素数，若有；至多一个，第 2 节）。**\(Z_j\) 相互独立，取值于 \([0,M]\)**（只有一个 \(k\) 被选中，R1.3）。期望：
\[
\mathbb E\,\mathrm{Score}(\tau)\ge\sum w(p)W(\theta_{j_p}+k_pB)\ge\sum w(p)\big(W(y_p(\tau))-\tfrac{2B}n\big)\ge\Big(\frac{\log q}d+\frac{2b}m\Big)-UM\frac{2B}n
\]
（\(k_p\in\mathcal K\) 由第 1 步；\(W\) 1-Lipschitz，\(|y_p-\theta_{j_p}-k_pB|\le\) 格宽 \(\le\frac{2B}n\)；最后一步对 \(\tau=\log s\)，\(s\in H\) 用 `Smoothed`，相关素数至多 \(U\) 个、权重 \(\le M\)）。

**第 6 步：Hoeffding 与网.** 取 \(\mathcal N\subseteq\log H\) 为极大 \(\delta'\)-分离子集（\(\log H\subseteq[-\log b,\log b]\)），\(|\mathcal N|\le\frac{2\log b}{\delta'}+1\)，且每个 \(\tau\in\log H\) 距 \(\mathcal N\) 不超过 \(\delta'\)。对 \(\tau'\in\mathcal N\)，Hoeffding 不等式（独立、取值于 \([0,M]\) 的 \(n\) 个变量）：
\[
\Pr\Big[\mathrm{Score}(\tau')<\mathbb E\,\mathrm{Score}(\tau')-\frac b{2m}\Big]\le\exp\Big(-\frac{2(b/2m)^2}{nM^2}\Big)=\exp\Big(-\frac{b^{92}}2\Big),
\]
因为 \(nM^2=m^2b^{104}\cdot b^6/(m^4b^{200})=b^{-90}m^{-2}\)。由 (F11′) 并集界 \(<1\)，**存在一组 \((a_j)\)**，使对一切 \(\tau'\in\mathcal N\)：\(\mathrm{Score}(\tau')\ge\frac{\log q}d+\frac{2b}m-UM\frac{2B}n-\frac b{2m}\)。以下固定这组 \((a_j)\)。

**第 7 步：从网点到一切伸缩（含回绕）.** 设 \(s\in H\)，\(\tau=\log s\)，取 \(\tau'\in\mathcal N\)，\(|\tau-\tau'|\le\delta'\)。若 \(p\) 计入 \(\mathrm{Score}(\tau')\)（即 \(y_p(\tau')\in I_{j,a_j}\)）且 \(\mathrm{dist}(y_p(\tau'),\mathcal C)\ge2\delta'\)，则 \(y_p(\tau')\in[\theta_j+a_jB+2\delta',\ \theta_{j+1}+a_jB-2\delta']\)，于是 \(y_p(\tau)=y_p(\tau')+(\tau-\tau')\in\log\mathrm{core}\)，\(p\) 计入 `BandExcess` 在 \(s\) 处的和。其余计入 \(\mathrm{Score}(\tau')\) 的素数属于 \(N(\tau')\)，由推论 D′ 至多 \(\frac{2\log b}B\) 个，每个权重 \(\le M\)。权重非负，故
\[
\sum_{p:\ (s/X)p\in\mathrm{core}}w(p)\ \ge\ \mathrm{Score}(\tau')-\frac{2\log b}BM\ \ge\ \frac{\log q}d+\frac{2b}m-\frac b{2m}-\Big(\frac{2\log b}BM+UM\frac{2B}n\Big)\ \ge\ \frac{\log q}d+\frac bm
\]
（最后一步 (F12)）。这就是 `BandExcess`。∎

**第 8 步：量词与依赖（第三周审核后补充）.** 按陈述的量词次序 \(\forall q,J\ \forall^\infty b\ \forall H,d,w\ [\text{假设}]\ \exists L,\mathrm{core}\ \forall s\in H\)，逐层写明每个对象依赖什么。

| 层 | 对象 | 只依赖 | 依据 |
|---|---|---|---|
| 1 | 门槛 \(b_0\) | \((q,J)\) | (P) 各条只含 \(B=\log q\)、\(J\)、\(b\)（\(m,X,U,M,n,\delta'\) 都是 \(b,J\) 的函数），每条在 \(b\ge b_0(q,J)\) 时成立（§6） |
| 2 | \(X,U,M,n,\delta'\)；相关素数集 \(\mathcal R\) | \((J,b)\) | \(\mathcal R\) 由 \(X\) 与 \(b\) 决定 |
| 2 | 格宽 \(\eta\)、网格 M、切点集合 \(\mathcal C\)、可用提升 \(\mathcal K\) | \((q,J,b)\) | 引理 D 对 \(\mathcal R\) 中**一切**有序对取 \(\eta\)，在 \(H,d,w\) 给出之前选定 |
| 3 | `Smoothed` 的见证 \(W\) | \((H,d,w)\)（假设给出） | `Smoothed` 中 \(\exists W\) 在 \(\forall s\in H\) 之前 |
| 3 | \((a_j)\) 的分布 | \(W\) 与网格 | 第 2 步 |
| 3 | 网 \(\mathcal N\) | \(H\) | 第 6 步 |
| 3 | 选定的 \((a_j)\)，从而 \(L\)、core | \((H,d,w,W)\) 与第 2 层 | 第 6 步的存在性；**不依赖 \(s\)** |
| 4 | \(s\in H\) 处的不等式 | 以上全部 | 第 7 步对一切 \(s\in H\) 成立 |

补充说明：
1. **\(d\) 的取值不被使用.** \(\frac{\log q}d\) 只作为同一个实数项从 `Smoothed` 搬到 `BandExcess`，证明中没有以 \(d\) 作除数，也没有用 \(d>0\)。\(d=0\) 时按 Lean 实数除法的约定该项为 0，证明不变。
2. **\(H\) 可以为空.** 此时 `BandExcess` 空真；`RegularL` 由第 4 步对任意 \((a_j)\) 成立（例如全取 0），网为空，第 6 步不需要。
3. **概率空间有限.** \((a_j)\) 取值于有限集 \(\mathcal K^n\)，概率是有限加权和。「并集界 \(<1\) ⇒ 存在一组取值」是有限和的初等推论，不用测度论。引理 D 只用到有限个区间的长度次可加性。
4. **经典输入.** 有界独立变量的 Hoeffding 不等式（W. Hoeffding, *J. Amer. Statist. Assoc.* 58 (1963)，未核对定理编号与页码）。本文不重证；它是关于有限概率空间的初等经典结果，不涉及素数或 \(\zeta\)。其余只用初等不等式（\(\log(1+x)\ge\frac x{1+x}\)、\(|\log y-\log x|\le\frac{|y-x|}{\min(x,y)}\)、\(\sum_{1\le|i|\le n-1}\frac1{|i|}\le2(1+\log n)\)）。

## 5. R-c：外部 `Fits` 十六条逐项对照

外部 `ERH/Primes/Round/Numerics.lean :: Fits (B b m U M n δ)` 共 16 个字段（外部声明已读；本项目没有构建外部仓库）。外部实例化与本文相同：\(U=Xb^2\)、\(M=b^3/X\)、\(n=m^2b^{104}\)、\(\delta=m^{-32}\)。

| # | 外部字段 | 外部不等式 | 本文对应 | 关系 |
|---|---|---|---|---|
| 1 | `one_lt` | \(1<b\) | 全文 | 相同 |
| 2 | `m_pos` | \(0<m\) | 全文 | 相同 |
| 3 | `n_pos` | \(0<n\) | 构造 M | 相同 |
| 4 | `trim_pos` | \(0<\delta\) | 第 3 步 | 相同 |
| 5 | `log_bound` | \(\log U\le b\) | (F5)，R1.3 权重界 | 相同 |
| 6 | `window` | \(4B\le\log b\) | (F6)，第 1 步可用提升、引理 D 第 1 步、推论 D′ | 相同 |
| 7 | `width` | \(2(B/n)<1/U\) | (F7)，每个提升格至多一个相关素数 | 相同 |
| 8 | `spaced` | \(6\delta<1/U\) | (F8′) \(4\delta'<1/U\)，推论 D′ 同一切点至多一个素数 | 同一用途；本文常数更小（外部用 \(3\delta\) 邻域，本文 \(2\delta'\)）。外部条件蕴含本文条件 |
| 9 | `room` | \(n\,U^2\cdot18\delta\le\frac{B/n/2}n\) | (F9′)，引理 D 的测度比较 | 同一用途、同一可选区间长度 \(\frac B{2n^2}\)。外部按 \(n\) 个 \(i\) 粗计，本文按 \(\sum1/|i|\) 与 \(k\) 的个数计，多出 \(\log b\,(1+\log n)\) 因子、少一个 \(n\) 因子；两式在本参数下都成立（§6） |
| 10 | `tilt` | \(mM\le1\) | — | **外部方法特有**：指数倾斜参数 \(m\)；本文用 Hoeffding，不需要 |
| 11 | `union_bd` | \(\frac{2\log b}\delta+1\le\exp\big(m\cdot\frac{b/m}2-n(mM)^2\big)\) | (F11′) | 同一用途（网的并集界），形式不同：外部是指数矩（Chernoff）界，本文是 Hoeffding 界 \(e^{-b^{92}/2}\)。网点数 \(\frac{2\log b}\delta+1\) 相同 |
| 12 | `errors` | \(\frac{2\log b}BM+U\big(M\cdot\frac{2B}n\big)\le\frac{b/m}2\) | (F12)，第 7 步 | **相同**：第一项是推论 D′ 的近切点损失，第二项是第 5 步的 Lipschitz 误差 |
| 13 | `count` | \(n\le m^{100}\) | (F13) | 相同 |
| 14 | `small` | \(2\delta<\frac{B/n}2\) | (F14) | 相同（最小格宽 \(\frac B{2n}\)） |
| 15 | `buffer` | \(m^{-100}<\delta\cdot\frac1b\) | (F15) | 同一用途；本文写成 \(2bm^{-100}<\delta'\) 并另用 \(m^{-100}\le\frac1{2b}\)（控制 \(\min(x,y)\ge\frac1{2b}\)），比外部多一个因子 2。外部的写法在 \(|y-x|\le m^{-100}\) 时用什么下界控制 \(\min(x,y)\)，本文没有追到外部证明内部 |
| 16 | `loss` | \(n\cdot2\delta\le m^{-3}\) | (F16) | 相同 |

**本文用到、外部 `Fits` 没有单列的条件.** (1) 网格可选区间的宽度设计 \(I=[\frac Bn,\frac Bn+\frac B{2n^2}]\)（外部在 `Round/Mesh.lean` 中另有一套「宽度在 \([\frac B{2N},\frac{2B}N]\)」的网格构造，与本文同一宽度范围；外部声明已读，未逐行对照其证明）；(2) 引理 D 第 1 步用到 \(B\ge\log2\)（\(q\ge2\) 为整数）——外部对应的是 `fit` 的假设 `hBlo`：\(-\log b\le\log B\)。

**外部有、本文不需要.** `tilt`（见上）。

## 6. 参数条件的核对（\(\log\) 形式）

记 \(\ell=\log b\)，\(\log m=J\ell\)（\(J\ge10^5\)），\(\log U=2J\ell+102\ell\)，\(\log M=-(2J\ell+97\ell)\)，\(\log n=2J\ell+104\ell\)，\(\log\delta'=-32J\ell\)。\(B=\log q\) 固定。

- (F5) \(\log U=(2J+102)\ell\le b\)：\(b\) 大。
- (F6) \(4B\le\ell\)：\(b\ge q^4\)。
- (F7) \(\log(2B)-\log n<-\log U\)：\(\log(2B)-(2J+104)\ell<-(2J+102)\ell\iff\log(2B)<2\ell\)。
- (F8′) \(\log4-32J\ell<-(2J+102)\ell\)。
- (F9′) 左端对数 \(=\log288+2\log n+2\log U+\log\delta'+\log\ell+\log(1+\log n)=\log288-(24J-412)\ell+\log\ell+\log(1+\log n)\)，而 \(\log(1+\log n)\le\log(3J\ell)\)；右端 \(2\log B\ge2\log\log2>-0.74\)。\(J\ge10^5\) 时左端 \(\to-\infty\)。
- (F11′) \(\log(2\ell/\delta'+1)\le\log(3\ell)+32J\ell\ll b^{92}/2\)：\(b\) 大。
- (F12) 第一项对数 \(\le\log(2\ell/B)-(2J+97)\ell\)，第二项 \(=\log(2B)-(2J+99)\ell\)；右端的一半 \(\log\frac b{4m}=\ell-\log4-J\ell\)。两项都小于它（差 \(\ge(J+96)\ell-O(\log\ell)\)）。
- (F13) \((2J+104)\ell\le100J\ell\)。
- (F14) \(\log4-32J\ell<\log B-\log2-(2J+104)\ell\)。
- (F15) \(\log2+\ell-100J\ell<-32J\ell\)；\(-100J\ell\le-\ell-\log2\)。
- (F16) \(\log2+(2J+104)\ell-32J\ell\le-3J\ell\iff\log2+104\ell\le27J\ell\)。

全部是「\(b\) 充分大」或 \(J\ge10^5\) 下的单项式比较，与 `RoundStatement` 的 \(\forall^\infty b\) 一致。

数值抽查：`Experiments/Month11/round_params_check.py` 在 16 组 \((q,J,b)\)（\(q\in\{2,3,1009,10^6\}\)，\(J\in\{10^5,10^7\}\)）上以对数形式核对 (P) 与引理 D、推论 D′ 中的计数不等式共 15 项，0 失败。有限样本不是证明。

## 7. 与第二周版本的差别

| 第二周 | 本文 |
|---|---|
| 等宽格（宽 \(\approx B/n\)），\(B\) 不是格宽整数倍时未处理 | 构造 M：前 \(n-1\) 格宽 \(\eta\)，最后一格宽 \(\in[\frac B{2n},\frac Bn]\) |
| 「\(\{y_p\bmod d\}\) 在圆 \(\mathbb R/d\mathbb Z\) 上分离」，回绕未处理 | 周期切点集合 \(\mathcal C\subset\mathbb R\)，差集 \(\{i\eta+kB\}\)；不同序号由引理 D 排除，同一序号按周期计数（推论 D′） |
| 「每个伸缩至多一个近切点素数」 | 「至多 \(\frac{2\log b}B\) 个」，与外部 `errors` 的第一项一致 |
| Hoeffding 偏离 \(\frac b{4m}\)，误差预算未与外部对齐 | 偏离 \(\frac b{2m}\)，误差 (F12) 与外部 `errors` 相同 |

## 8. 不声称

- 不声称外部 `RoundStatement` 的 Lean 证明已由本项目复核；本文是独立的手写证明，只在 §5 对照外部数值条件。
- 「`Smoothed` ⇒ `BandExcess`」与「非临界零点 ⇒ `Smoothed`」合起来，是外部路线零点端在 \(\mathbb Q\) 上的手写重建（验证，不是创新）；比较端 GB-3、GB-4 外部声称，本项目未复核。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵。不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
