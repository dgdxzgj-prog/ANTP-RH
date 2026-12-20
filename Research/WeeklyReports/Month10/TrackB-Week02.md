# 主线 B 第十个月第 2 周：P62 的文献核对与规范对照

依据：[`Month10.md`](../../MonthlyPlans/Month10.md) §7.1 第 1–2 项（核对 Yoshida 与 Connes–Consani；核对支撑条件、归一化、函数空间与对偶约定）；任务单 [`Month10_Week02.md`](../../MonthlyPlans/Month10_Week02.md) §4。资源 20%。

**证据级别.** §1 是**本项目机械核对**（逐项比对公式文本与本项目 Lean 定义）；§2 的文献结论是**外部声明已读**，本项目未复核其证明（没有独立数学验证）。没有 Lean。小支撑族上素数项为 0，以下任何正性结论都不含素数信息，不是 RH 的证据，也不是完整 Weil 正性。RH 未由本项目证明。

## 1. 规范对照（本项目机械核对）

来源：E. Bombieri, *Remarks on Weil's quadratic functional in the theory of prime numbers, I*, Rend. Mat. Acc. Lincei s.9 v.11 (2000) 183–233，显式公式 (2) 与 §12（读取的是 BDIM 公开 PDF 的文本）。

| 项 | Bombieri (2)（乘法坐标，\(f^*(x)=x^{-1}f(1/x)\)） | 本项目 Lean（`ATNP/Weil/ExplicitFormula.lean`） | 一致 |
|---|---|---|---|
| 极点项 | \(\int_0^\infty f+\int_0^\infty f^*\) | `PoleCorrection g = testMellin g 0 + testMellin g 1`；\(\int f=\hat f(1)\)，\(\int f^*=\hat f(0)\) | 是 |
| 素数项 | \(-\sum_n\Lambda(n)\{f(n)+f^*(n)\}\) | `- PrimePowerContribution`，`primePowerTerm f n = Λ(n)(f n + n⁻¹ f(n⁻¹))` | 是 |
| 常数项 | \(-(\log4\pi+\gamma)f(1)\) | `-(archimedeanConstant) * g 1`，`archimedeanConstant = log(4π) + γ` | 是 |
| 积分项 | \(-\int_1^\infty\{f+f^*-\tfrac2xf(1)\}\frac{x\,dx}{x^2-1}\) | `- ∫ x in Ioi 1, archimedeanIntegrand g x`，被积函数 \((f+x^{-1}f(x^{-1})-2x^{-1}f(1))/(x-x^{-1})\) | 是（\(\frac{x}{x^2-1}=\frac1{x-x^{-1}}\)） |

**坐标.** Bombieri §12 的加法坐标 \(F(t)\) 与第 1 周 `TrackB-Week01.md` 命题 2.1 的 \(\tilde G(t)=e^{t/2}g(e^t)\) 相同：\(\int f+\int f^*=\int(e^{t/2}+e^{-t/2})F(t)\,dt=\int2\cosh(t/2)F\)，与 Bombieri (12.1) 后的极点项一致；\(\|F\|_{L^2(\mathbb R)}=\|g\|_{L^2(0,\infty)}\)。**支撑.** \(\mathrm{supp}\,g\subset[a,b]\iff\mathrm{supp}\,F\subset[\log a,\log b]\)，区间长度 \(|I|=\ell=\log(b/a)\)；P62 的 \(b<2a\) 即 \(|I|<\log2\)。形式在平移下不变（Bombieri §12 证明第一句；第 1 周检查 1 的数值平移不变性与此一致）。

## 2. 文献结论（外部声明已读，本项目未复核）

| 文献 | 陈述（按所读文本） | 与 P62 的关系 | 状态 |
|---|---|---|---|
| Bombieri (2000) Theorem 12 | \(F\) 支撑在长度 \(|I|<\log2\) 的区间内时，\(T[F*\overline{F(-\cdot)}]\ge\big(\log\frac1{|I|}-\log^+\log\frac1{|I|}-O(1)\big)\|F\|^2\)。证明在 Fourier 侧：\(\mathrm{Re}\,\psi(\tfrac14+\tfrac{iv}2)=\log^+|v|+O(1)\)，再用支撑估计低频部分 | 与本项目定理 3.2 **同形**（主项 \(\log(1/\ell)\)），但 \(O(1)\) 不显式，只对「充分小」的 \(|I|\) 给出正性 | 外部声明已读；证明步骤 (12.3)–(12.9) 已读，未逐行验证 |
| Bombieri (2000) 摘要 | 二次泛函在支撑于 \([-t,t]\) 的 \(L^2\) 函数单位球上取到最小值；重新证明 Yoshida 的小支撑正定性 | 若成立，与正定性合起来给出 Rayleigh 商下确界为正（不只是逐点为正） | 外部声明已读 |
| Yoshida (1992)，Adv. Stud. Pure Math. 21, 281–325，Theorem 1 | 形式在 \(K(a)\)（\([-a,a]\) 上光滑 \(2a\) 周期函数的限制）上正定，\(a=\tfrac12\log2\)，即支撑长度 \(\log2\)；方法是把正性归约为有限计算 | 若成立，P62 在 \(b/a\le2\)（Yoshida 的函数空间）上肯定回答 | 外部声明已读：只读到 DOI 页摘要与 Bombieri 的转述，**未读原文** |
| Connes–Consani (2021)，Selecta Math. 27，arXiv:2006.13771，Theorem 1 | \(g\in C_c^\infty\) 支撑在 \([2^{-1/2},2^{1/2}]\)，Fourier 变换在 \(\tfrac i2\) 与 0 处为零时，\(W_\infty(g*g^*)\ge\mathrm{Tr}(\vartheta(g)\mathbf S\vartheta(g)^*)\ge0\)（\(\mathbf S\) 为 Sonin 空间投影）；Theorem 6.11 去掉 0 处条件，代价 \(-c|\hat g(0)|^2\)，\(13<c<17\) | 支撑长度同为 \(\log2\)（以 1 为中心，平移不变故不失一般性），但**附加了消去极点项的条件**（\(\hat g(\pm\tfrac i2)=0\)），研究的是 \(W_\infty\)，与 P62 中「极点项 + 阿基米德项」的形式不同 | 外部声明已读（arXiv 文本） |

**规范差异须注意.** Connes–Consani 的 \(W_\infty\) 与本项目的 \(W\) 差极点项；他们的条件 \(\hat g(\tfrac i2)=0\) 在本项目坐标中对应 \(\hat g\) 在 \(s=0\) 或 \(s=1\) 处为零（取决于 \(\tfrac i2\) 对应的 Mellin 变量约定，本文未逐式换算），不能把他们的结论直接当作 P62 的回答。Yoshida 的函数空间 \(K(a)\) 是周期函数的限制，不要求在端点为零，比 \(C_c^\infty\) 大；正定性对子空间仍成立。

## 3. 与本项目结果的比较

1. **定理 3.2 的位置.** 与 Bombieri Theorem 12 同属「小支撑 ⇒ 正定」，主项同为 \(\log(1/\ell)\)。本项目在核侧（对数坐标中的显式 Hermitian 形式）证明，常数显式（\(\ell\le0.085\)），没有 \(\log\log\) 损失；但覆盖范围远小于 Yoshida 的 \(\ell\le\log2\)。不声称新颖性。
2. **数值的解释.** 第 1 周检查 2 在 \(\ell=0.69\) 处最小 Rayleigh 商随 \(N\) 下降到 0.0030（\(N=48\)）。若 Yoshida 与 Bombieri 的两条外部声称都成立，下确界为正，数值仍在下降与之不矛盾（阶梯函数子空间的最小值单调逼近真实下确界），也不能确认它。
3. **P62 状态建议.** 「\(b<2a\) 时是否半正定」按外部文献（Yoshida 1992 Theorem 1）已被肯定回答，本项目未复核；本项目独立证明的部分仍只有 \(b/a\le e^{0.08}\)。建议把 P62 改为「文献已回答（外部声称，未复核）；本项目独立部分：\(\ell\le0.085\)」，是否关闭由审核决定。

## 4. 下一步（第 3 周起，仍 20%，待用户决定）

- (a) 读 Yoshida 原文，核对 \(K(a)\) 的定义、有限计算的归约与 Theorem 1 的确切陈述（升到「本项目机械核对」）；
- (b) 按第 1 周 §5 的思路保留 \(\int(\Phi(0)-\mathrm{Re}\Phi)/\sinh u\)，用支撑在长 \(\ell\) 区间上函数的平移差下界（prolate 型不确定性）改进 \(\ell_0\)——独立证明，但不会超过文献；
- (c) 是否形式化定理 3.2（第 1 周提出，仍待决定）。

本周不写 Lean，不使用外部结论作为任何证明的前提。
