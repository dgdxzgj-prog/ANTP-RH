# 主线 B 第十个月第 1 周：小支撑族上的显式 Hermitian 形式与一个受限正性结果（P62）

依据：[`Month10.md`](../../MonthlyPlans/Month10.md) §7.1（只保留 P62，20%）；第九个月 [`TrackB-Week04.md`](../Month09/TrackB-Week04.md) §3（「本周没有写出 \(\mathcal K\) 的显式核，也没有尝试证明」）。

**证据级别.** §2 的改写与 §3 的定理是**手写证明**；§4 是有限精度数值（`scripts/month10_trackB_p62.py`，不是证明）。没有新增 Lean 模块。文献（Yoshida；Connes–Consani）仍是外部声称，本项目未复核，本文不使用。**即使正性成立，它也不含素数信息，不是 RH 的证据。** RH 未由本项目证明。

## 1. 设定（按本项目 Lean 规范）

- `ATNP/Weil/ExplicitFormula.lean :: explicitFormulaRHS g = PoleCorrection g - PrimePowerContribution g + ArchimedeanContribution g`；`PoleCorrection g = ĝ(0) + ĝ(1)`（\(\hat g(s)=\int_0^\infty x^{s-1}g(x)\,dx\)）；`ArchimedeanContribution g = -C·g(1) - ∫_{x>1} archimedeanIntegrand g x`，\(C=\log4\pi+\gamma\)，被积函数 \((g(x)+x^{-1}g(x^{-1})-2x^{-1}g(1))/(x-x^{-1})\)。
- `ATNP/Weil/MulConvolution.lean`：`mulConv` 在 \(u=\log x\) 坐标下是加法卷积；`invol_apply`：\(\tilde h(x)=x^{-1}\overline{h(x^{-1})}\)；`testMellin_mulConv_invol`：\(\widehat{g*\tilde h}(s)=\hat g(s)\overline{\hat h(1-\bar s)}\)。
- `ATNP/Weil/RestrictedGram.lean :: weilGram_self_of_small_support`：\(\mathrm{supp}\,g\subset[a,b]\)，\(0<a\)，\(b<2a\) 时 \(W(g):=\)`weilGram g g` \(=\)`PoleCorrection f + ArchimedeanContribution f`，\(f=g*\tilde g\)（素数项为 0，Lean）。

记 \(\ell=\log(b/a)<\log2\)，\(G(t)=g(e^t)\)，\(\tilde G(t)=e^{t/2}G(t)\)（支撑在长度 \(\ell\) 的区间），\(\|g\|^2=\int_0^\infty|g(y)|^2dy=\int|\tilde G|^2dt\)。

## 2. 对数坐标中的显式形式（手写）

令 \(F(u)=f(e^u)\)，\(\Phi(u)=e^{u/2}F(u)\)。由卷积与对合的定义，
\[
\Phi(u)=\int\tilde G(t)\,\overline{\tilde G(t-u)}\,dt,\qquad \Phi(-u)=\overline{\Phi(u)},\qquad |\Phi(u)|\le\Phi(0)=\|g\|^2,
\]
且 \(|u|\ge\ell\) 时 \(\Phi(u)=0\)。

**命题 2.1.**
\[
W(g)=\underbrace{2\,\mathrm{Re}\big(\langle\tilde G,u_0\rangle\overline{\langle\tilde G,u_1\rangle}\big)}_{\text{极点项}}
+\big(\log\coth\tfrac{\ell}{2}-C\big)\|g\|^2
+\int_0^{\ell}\frac{\Phi(0)-e^{u/2}\,\mathrm{Re}\,\Phi(u)}{\sinh u}\,du,
\]
其中 \(u_0(t)=e^{-t/2}\)、\(u_1(t)=e^{t/2}\)（限制在支撑区间上）。

*推导.* 极点项：\(\hat g(0)=\int G\,dt=\langle\tilde G,u_0\rangle\)，\(\hat g(1)=\int e^tG\,dt=\langle\tilde G,u_1\rangle\)，再用 `testMellin_mulConv_invol` 于 \(s=0,1\)。阿基米德积分：代换 \(x=e^u\)，\(x-x^{-1}=2\sinh u\)，\(dx=e^udu\)，被积式变为 \([e^uF(u)+F(-u)-2F(0)]/(2\sinh u)=[e^{u/2}(\Phi(u)+\Phi(-u))-2\Phi(0)]/(2\sinh u)\)。在 \(u\ge\ell\) 上只剩 \(-\Phi(0)/\sinh u\)，\(\int_\ell^\infty du/\sinh u=\log\coth(\ell/2)\)。\(u\to0\) 处 \(\Phi(0)-\mathrm{Re}\,\Phi(u)=O(u^2)\)（\(\mathrm{Re}\,\Phi\) 光滑且在 0 处取最大），积分收敛。∎

**平移不变.** 把支撑整体平移（\(a\mapsto ca\)），\(\langle\tilde G,u_0\rangle\) 与 \(\langle\tilde G,u_1\rangle\) 分别乘 \(c^{\mp1/2}\)，乘积不变；其余各项只依赖 \(\Phi\)。所以 \(W(g)/\|g\|^2\) 的下确界只依赖 \(\ell\)。

## 3. 受限正性（手写定理）

**引理 3.1（极点项）.** 对复 Hilbert 空间中的实向量 \(u_0,u_1\)，Hermitian 形式 \(v\mapsto2\mathrm{Re}(\langle v,u_0\rangle\overline{\langle v,u_1\rangle})\) 的特征值为 \(\langle u_0,u_1\rangle\pm\|u_0\|\|u_1\|\) 与 0。此处 \(\langle u_0,u_1\rangle=\ell\)，\(\|u_0\|\|u_1\|=\big((1-e^{-\ell})(e^\ell-1)\big)^{1/2}=2\sinh(\ell/2)\)。故极点项 \(\ge(\ell-2\sinh\tfrac{\ell}{2})\|g\|^2\)（负，约 \(-\ell^3/24\)）。∎

**定理 3.2.** 设 \(g\) 为 `WeilTestFunction`，\(\mathrm{supp}\,g\subset[a,b]\)，\(0<a\)，\(\ell=\log(b/a)<\log2\)。则
\[
W(g)\ \ge\ \lambda(\ell)\,\|g\|^2,\qquad
\lambda(\ell)=\log\coth\tfrac{\ell}{2}-(\log4\pi+\gamma)-K(\ell)+\ell-2\sinh\tfrac{\ell}{2},\quad
K(\ell)=\int_0^\ell\frac{e^{u/2}-1}{\sinh u}\,du .
\]
特别地，\(\ell\le0.1\) 时 \(\lambda(\ell)\ge\log(2/\ell)-3.1084-0.526\,\ell-\ell^3/20\)，于是 **\(b/a\le e^{0.08}\approx1.083\) 时 \(W(g)\ge0.068\,\|g\|^2>0\)**；该初等下界在 \(\ell\le0.085\) 时仍为正。

*证明.* 命题 2.1 的积分项写成 \(\int_0^\ell\frac{\Phi(0)-\mathrm{Re}\Phi(u)}{\sinh u}du-\int_0^\ell\frac{(e^{u/2}-1)\mathrm{Re}\Phi(u)}{\sinh u}du\)。第一项 \(\ge0\)（\(|\Phi(u)|\le\Phi(0)\)）；第二项 \(\le\Phi(0)K(\ell)\)。再用引理 3.1。初等下界：\(\coth x\ge1/x\)；\(e^{u/2}-1\le\tfrac u2e^{u/2}\)、\(\sinh u\ge u\)，故 \(u\le0.1\) 时被积函数 \(\le e^{0.05}/2<0.526\)；\(2\sinh(\ell/2)-\ell=\ell^3/24+\dots\le\ell^3/20\)；\(C=2.531024\ldots+0.577215\ldots<3.1084\)。\(\ell=0.08\)：\(\log25-3.1084-0.0421-0.00003>0.068\)。∎

**推论 3.3（第 1 周审核后分开陈述，`Audit/Month10_Week01.md` §三第 4 项）.** 适用条件：\(0<a\)，\(b/a\le e^{0.08}\)，\(g_1,\dots,g_k\)（\(k\ge1\)）均为 `WeilTestFunction` 且支撑在**同一个**区间 \([a,b]\) 中。\(G=(W(g_i,g_j))_{i,j}\) 为 Gram 矩阵。

- **(a) 正半定（对任意这样的有限族）.** \(G\) 正半定。
- **(b) 正定（只在 \(g_1,\dots,g_k\) 线性无关时）.** \(G\) 正定；更强地，\(\sum c_i\bar c_jW(g_i,g_j)\ge0.068\,\|\sum c_ig_i\|^2\)。若 \(g_i\) 线性相关，取 \(c\ne0\) 使 \(\sum c_ig_i=0\)，则二次型在 \(c\) 处为 0，\(G\) 不正定——(b) 不能无条件推广。

*证明.* 由 Lean `ATNP/Weil/GramExpansion.lean :: weilGram_sum_sum`，\(\sum c_i\bar c_jW(g_i,g_j)=W(\sum c_ig_i)\)，而 \(\sum c_ig_i\) 仍是支撑在 \([a,b]\) 中的测试函数，定理 3.2 给出 \(W(\sum c_ig_i)\ge0.068\|\sum c_ig_i\|^2\ge0\)，得 (a)（再用 `posSemidef_weilGramMatrix_iff`）。线性无关时 \(c\ne0\Rightarrow\sum c_ig_i\ne0\Rightarrow\|\sum c_ig_i\|>0\)，得 (b)。∎

**适用范围.** 定理 3.2 与推论 3.3 只覆盖 \(b/a\le e^{0.08}\)（初等下界在 \(\ell\le0.085\) 时仍为正）；\(e^{0.08}<b/a<2\) 不由本文覆盖。不同支撑区间上的函数混合成族时，须取包含全部支撑的一个区间，并检查它满足 \(b/a\le e^{0.08}\)。

这是主线 B 的第一个受限正性结果（第九个月验收 §7.1 第 (3) 项「受限正性结果」当时未达到）。它是**初等的**：正性来自阿基米德项在窄支撑上的 \(\log\coth(\ell/2)\approx\log(2/\ell)\) 增长压过常数 \(C\)；没有用到任何素数或零点信息。

## 4. 数值（`scripts/month10_trackB_p62.py`）

**检查 1：推导与 Lean 公式一致.** 光滑 bump \(g\)，直接按 Lean 的 \(x\) 域被积函数计算阿基米德项，与命题 2.1 的对数形式比较：

| \(\ell\) | 平移 | 阿基米德项（直接） | 阿基米德项（对数形式） | \(W/\|g\|^2\) | \(\lambda(\ell)\) |
|---|---|---|---|---|---|
| 0.05 | \(a=1\) | \(+1.042613\times10^{-5}\) | \(+1.042613\times10^{-5}\) | 2.148 | 0.556 |
| 0.05 | \(a=e^{0.53}\) | \(+1.771329\times10^{-5}\) | \(+1.771329\times10^{-5}\) | 2.147 | 0.556 |
| 0.08 | \(a=1\) | \(+1.310785\times10^{-5}\) | \(+1.310785\times10^{-5}\) | 1.705 | 0.071 |
| 0.30 | \(a=1\) | \(+9.252782\times10^{-6}\) | \(+9.252797\times10^{-6}\) | 0.580 | \(-1.360\) |
| 0.60 | \(a=1\) | \(-3.596282\times10^{-5}\) | \(-3.596278\times10^{-5}\) | 0.155 | \(-2.201\) |

两种算法一致到约 \(10^{-6}\) 相对误差；平移不改变比值；\(\ell\le0.08\) 时 \(W\ge\lambda\|g\|^2\)。

**检查 2：阶梯函数子空间上的最小 Rayleigh 商**（子空间上的最小值 \(\ge\) 真实下确界，所以正值**不是**正性的证明，负值才是反例）：

| \(\ell\) | \(N=8\) | 16 | 24 | 32 | 48 |
|---|---|---|---|---|---|
| 0.05 | 1.608 | 1.598 | 1.595 | | |
| 0.08 | 1.189 | 1.178 | 1.175 | | |
| 0.10 | 0.999 | 0.989 | 0.986 | | |
| 0.20 | 0.475 | 0.464 | 0.461 | | |
| 0.30 | 0.238 | 0.225 | 0.222 | 0.220 | 0.219 |
| 0.50 | 0.057 | 0.041 | 0.038 | 0.036 | 0.035 |
| 0.69 | 0.034 | 0.012 | 0.0068 | 0.0047 | 0.0030 |

观察：(i) 定理 3.2 的常数很保守（\(\ell=0.08\) 时数值约 1.18，定理给 0.068），被丢掉的非负项 \(\int(\Phi(0)-\mathrm{Re}\Phi)/\sinh u\) 是主要部分；(ii) 至 \(\ell\le0.5\) 数值稳定为正；(iii) \(\ell\to\log2\) 时最小值随 \(N\) 持续下降，**无法判断**极限是正、零还是负。

## 5. P62 状态与下一步

- **P62 部分回答（手写）**：\(b/a\le e^{0.08}\) 时 \(W(g)\ge0.068\|g\|^2\)（定理 3.2）；Gram 矩阵正半定，线性无关时正定（推论 3.3 (a)(b)）。文献核对见 [`TrackB-Week02.md`](TrackB-Week02.md)。\(e^{0.08}<b/a<2\) 仍开放；数值至 \(\ell=0.5\) 为正，接近 \(\log2\) 时不确定。
- 下一步（第 2 周起，仍 20%）：(1) 保留 \(\int(\Phi(0)-\mathrm{Re}\Phi)/\sinh u\)，用 \(\Phi(0)-\mathrm{Re}\Phi(u)\ge\) 某个依赖 \(\ell\) 的谱间隙下界改进 \(\ell_0\)；(2) 核对文献的支撑条件与规范，比较本定理与文献结论（外部声称，未复核）；(3) 是否形式化定理 3.2（需要 \(\log\coth\) 积分、Cauchy–Schwarz 型 \(|\Phi|\le\Phi(0)\)、秩 2 形式的特征值）由用户决定，计划 §7.1 规定「没有严格定理不增加 Lean 模块」，现在有了手写定理，但本月资源中未列这一项。
- 边界：小支撑族上素数项为 0，本结果不含素数信息，不是 RH 的证据，不是完整 Weil 正性。
