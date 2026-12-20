# 主线 B 第十个月第 3 周：P62 原文获取与函数空间对应

依据：[`Month10.md`](../../MonthlyPlans/Month10.md) §7.1；任务单 [`Month10_Week03.md`](../../MonthlyPlans/Month10_Week03.md) W3-4、S4；第 2 周审核 [`Audit/Month10_Week02.md`](../../../Audit/Month10_Week02.md)（P62 不得关闭）。资源 20%。

**证据级别.** §1 是获取记录；§2 是**本项目机械核对**（本项目 Lean 定义与文献函数空间的逐项对照，手写）；凡涉及 Yoshida Theorem 1 的结论都是**外部声明已读**（且只读到二手转述），本项目未复核，没有独立数学验证。没有 Lean。小支撑族上素数项为 0，任何正性结论都不含素数信息，不是 RH 的证据，也不是完整 Weil 正性。RH 未由本项目证明。

**P62 状态（按审核措辞）.** 外部文献存在肯定结果的明确线索；本项目独立证明范围仍为 \(\ell\le0.085\)，文献原文及函数空间对应关系待复核。**P62 保持开放。**

## 1. Yoshida 原文获取（W3-4 第 1 项）
10→
| 来源 | 结果 |
|---|---|
| 出版方 PDF（Adv. Stud. Pure Math. 21 (1992) 281–325，Project Euclid / MSJ） | **原文无法获取**：下载请求被站点的 Incapsula 反爬虫页面拦截，得到的是一段 HTML 挑战页，不是 PDF |
| 二手转录 | 只读到一份网络上的 LaTeX 转录稿，转录者自注「未经核对」；本项目不把它当作原文，只用来定位需要核对的条目 |
| Bombieri (2000) 的转述 | 第 2 周已读：Yoshida 在 \(K(\tfrac12\log2)\) 上证明正定，方法是把正性归约为有限计算 |

结论：Yoshida 一项的状态仍为「外部声明已读（二手）」，不能升到「本项目机械核对」。

## 2. 函数空间对应（本项目机械核对，手写）

20→**本项目一侧.** `ATNP/Weil/TestFunctions.lean :: WeilTestFunction` 是 `TestFunction positiveRay ℂ ⊤`，即 \((0,\infty)\) 上紧支撑的 \(C^\infty\) 复值函数。对数坐标 `ATNP/Weil/MulConvolution.lean :: WeilTestFunction.ofLog` 与第 2 周 §1 的加法坐标 \(F(t)=e^{t/2}g(e^t)\)（Bombieri §12）一致。

**对应.** 设 \(\mathrm{supp}\,g\subset[a',b']\)，\(\ell=\log(b'/a')\)。
1. \(F\in C_c^\infty(\mathbb R)\)，\(\mathrm{supp}\,F\subset[\log a',\log b']\)，长度 \(\ell\)；平移 \(t\mapsto t-\tfrac12\log(a'b')\) 后支撑在 \([-\tfrac\ell2,\tfrac\ell2]\)。形式在平移下不变（第 2 周 §1）。
2. 取 \(a=\tfrac12\log2\)。若 \(\ell\le\log2\)，则平移后的 \(F\) 支撑在 \([-a,a]\) 内，且 \(F\) 及其各阶导数在 \(\pm a\) 处为零（光滑紧支撑函数在支撑边界上所有导数为零），所以它的 \(2a\) 周期延拓是光滑的。于是平移后的 \(F\) 属于 \(K(a)\)（按 Bombieri 对 Yoshida 的转述：\([-a,a]\) 上光滑 \(2a\) 周期函数的限制）。
3. 所以，在归一化一致的前提下，「Yoshida Theorem 1 在 \(K(\tfrac12\log2)\) 上正定」⇒「本项目 \(W(g)>0\)，对一切非零、支撑比 \(b'/a'\le2\) 的 \(g\)」。正定性对子空间成立，\(C_c^\infty\) 比 \(K(a)\) 小，方向正确。

**仍待复核的两点**（审核所说的「函数空间对应关系待复核」）：
- (i) **归一化.** 二手材料显示 Yoshida 用的是带 \(\Lambda(n)/\sqrt n\) 的显式公式，即与 Bombieri 加法形式相同的规范；但这是从二手转录读到的，原文未见，极点项与常数项 \(\log4\pi+\gamma\) 的写法是否完全一致未核对。
- (ii) **\(K(a)\) 的确切定义**（是否要求周期延拓光滑、形式在 \(K(a)\) 上如何定义——卷积 \(F*\overline{F(-\cdot)}\) 的支撑为 \([-2a,2a]\)，需要原文的处理方式）。第 2 步只用到「\(C_c^\infty(-a,a)\subset K(a)\)」的方向，若原文定义不同，该步须重做。

30→## 3. 与本项目结果的关系（不变）

- 本项目独立证明：`TrackB-Week01.md` 定理 3.2，\(\ell\le0.085\)（即 \(b/a\le e^{0.08}\)）时 \(W(g)\ge0.068\|g\|^2\)，手写，未形式化。
- 外部：Bombieri Theorem 12 同形但常数不显式；Yoshida Theorem 1 覆盖 \(\ell\le\log2\)（二手）；Connes–Consani 附加消去极点项的条件，不直接回答 P62。
- 不声称新颖性；不使用外部结论作为任何证明的前提。

## 4. 下一步（第 4 周，待用户决定）

- 原文获取的其他途径（图书馆 / 作者主页 / 其他镜像）；取得后核对 §2 的 (i)(ii)，升到「本项目机械核对」；
- 是否形式化定理 3.2 仍待决定（第十个月计划主线 B 只占 20%，方向 B 已停止，不因此扩大 Lean 范围）。
