# 第七个月第 2 周周报：整除结构、商映射与共享指标

日期：2026-12-19（**提前启动**；名义周期 2027-05-27 – 06-02）。第 1 周独立审核 A−、通过、允许启动第 2 周（归档 `Audit/Month07_Week01.md`）。  
任务单：`Research/MonthlyPlans/Month07_Week02.md`（版本 1.0）。  
状态：**第 2 周完成，停止，等待独立审核。** 第 3 周未启动。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `ebfcdd8e3839da84e31c1944662d6f58bf1a2a1f`（两个新模块、根导入、脚本、任务单、审核归档、实验） |
| CI | [run 50466385200](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50466385200)，success，`headSha` 一致；Month 03 / 04 / 05 / 06 / 07 五个验证步骤均 success |
| 验证日志 | `Research/WeeklyReports/Month07/Week02-verify.log`：在该提交的独立 git worktree（Mathlib 包与主仓库共享）上运行 `scripts/verify_month07.sh`，首行为 `commit: ebfcdd8…` |
| 第 1 周文档提交的 CI（补记） | `5774aa7`，[run 50463144629](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50463144629) success |
| 冻结 | 23 个冻结模块 `sha256sum -c` 通过；第 1 周模块 `ArithmeticTensorModel.lean` 未改（新增 `scripts/Month07Week01.sha256`，verify 检查） |
| 公理 | `scripts/Month07Axioms.lean` 112 个声明（第 1 周 57 + 本周 55）：107 个只依赖标准三项的子集，5 个不依赖任何公理；`Month07AxiomsAll.lean` 扫描三个模块全部 156 个常量（77 + 51 + 28），非标准公理 0 |
| 依赖审计 | 闭包 5713 个常量，禁用项 0；闭包中的 ATNP 模块只有 `DensityMatrix`、`ArithmeticTensorModel`、`ArithmeticDivisibility`、`SharedIndexNetwork`；正对照 `ZMod.prodEquivPi`、`ZMod.chineseRemainder`、`ATNP.ptrace`、`ATNP.entropy` 在闭包中 |
| 导入 | `ArithmeticDivisibility` 只导入 `ArithmeticTensorModel`；`SharedIndexNetwork` 只导入 `ArithmeticDivisibility`（verify 检查） |
| Lint | 两个新模块在 `lake build`（Mathlib 风格 linter）下零警告；`decide` 用于 \(N=12\) 边表与纤维表，未用 `native_decide` |

## 2. 第 1 周审核要求的处理

| 要求 | 结果 | 位置（`文件路径 :: 声明名`） |
|---|---|---|
| 五.1 命题 A / B 分开；向量层映射不称部分迹 | 命题 A 只涉及 `quotMap`（向量 → 向量）；命题 B 用 `conjReduce`（算子 → 算子）与第六月 `ptrace` 比较。docstring 明写「It is **not** a partial trace」，verify grep | `ATNP/Tensor/ArithmeticDivisibility.lean` 模块文档 |
| 五.2 实际计算差异，检查是否为固定向量收缩 | **是固定向量收缩，但只有一个向量**：经 CRT，\(r_{a\leftarrow ac}=\mathrm{id}\otimes\langle\mathbf 1\rvert\)；部分迹是标准基上**全部** \(\mathrm{id}\otimes\langle z\rvert\) 的共轭之和。差异 = \(\mathbb Z/c\) 因子的非对角元之和（§4） | `:: quotMatrix_eq_onesContract`、`vecContract_conj_apply`、`ptrace_eq_sum_vecContract`、`conjReduce_apply_eq_ptrace_add`、`conjReduce_eq_ptrace_iff` |
| 五.3 \(N=12\) 手算 + 形式化复合 | 手算 §6；14 条边、三条极大链、路径无关、纤维表均形式化 | `ATNP/Tensor/SharedIndexNetwork.lean :: coverEdges_twelve`、`quotMap_twelve_chains`、`quotMap_twelve_four_two_eq_six_two`、`fiber_twelve_four_one` |
| 五.4 保留反例；障碍记录 | 反例 \(c=2\)；障碍 \(\mathbb Z/p^2\)；均为定理，定义未改 | `:: exists_conjReduce_trace_zero`、`not_nonempty_ringEquiv_zmod_sq` |
| 一.1 指标基数 vs 向量空间维数 | `finrank_siteIdx`；对应表分列 | `ArithmeticDivisibility.lean :: finrank_siteIdx` |
| 一.2 熵 API | 无 `hρ` 参数版本 | `:: entropy_reducedStateDep_ghzVec_of_density` |
| 三.1–三.3 | 本周不做；列入未决（§10） | — |

## 3. 命题 A（向量层）

对 \(a\mid b\)，\(r_{a\leftarrow b}\) 的矩阵为 \(Q_{yx}=[x\bmod a=y]\)（`quotMatrix`，由 `ZMod.castHom` 定义），\((r\psi)(y)=\sum_{x\equiv y\,(a)}\psi(x)\)（`quotMap_apply`）。

- 基向量：\(r|x\rangle=|x\bmod a\rangle\)（`quotMap_single`）。
- 函子性：\(r_{a\leftarrow b}\circ r_{b\leftarrow c}=r_{a\leftarrow c}\)（`quotMap_comp`；关键是 `castHom_comp`，由 `RingHom.ext_zmod`：\(\mathbb Z/c\) 出发的环同态唯一）；\(r_{a\leftarrow a}=\mathrm{id}\)（`quotMap_self`）；满射（`quotMap_surjective`）。
- CRT（\(\gcd(a,c)=1\)）：`ZMod.chineseRemainder` 的第一分量就是模 \(a\) 约化（`fst_chineseRemainder`，同样由环同态唯一性）。于是 \(Q=(\mathrm{id}\otimes\langle\mathbf 1\rvert)\circ U\)（`quotMatrix_eq_onesContract`），即 \((r\psi)(y)=\sum_{z\in\mathbb Z/c}\psi(U^{-1}(y,z))\)（`quotMap_eq_sum_crt`）。这里 \(\langle\mathbf 1\rvert=\sum_z\langle z\rvert=\sqrt c\,\langle u\rvert\)，\(u\) 为均匀单位向量；\(r\) 不是等距（\(\lVert r\lvert x\rangle\rVert=1\) 但 \(\lVert r(\lvert x\rangle-\lvert x'\rangle)\rVert=0\) 当 \(x\equiv x'\)）。

## 4. 命题 B（算子层）：商映射共轭与部分迹的精确差异

设 \(\rho\) 是 \(\mathbb Z/a\times\mathbb Z/c\) 上的矩阵，\(R=\mathrm{id}\otimes\langle\mathbf 1\rvert\)。

1. **固定向量收缩。** 对任意 \(v\)，\(V_v=\mathrm{id}\otimes\langle v\rvert\)（`vecContract`），
   \[(V_v\rho V_v^\dagger)_{yy'}=\sum_{z,z'}\overline{v_z}\,\rho_{(y,z),(y',z')}\,v_{z'}\quad(\texttt{vecContract\_conj\_apply}).\]
   \(R=V_{\mathbf 1}\)（`onesContract_eq_vecContract`）；经 CRT，\(Q\rho Q^\dagger=R\,(U\rho U^\dagger)\,R^\dagger\)（`quotMatrix_conj`）。
2. **部分迹 = 基上固定向量收缩之和。** \(\operatorname{Tr}_c\rho=\sum_z V_{e_z}\rho V_{e_z}^\dagger\)（`ptrace_eq_sum_vecContract`）。
3. **精确差异。**
   \[(R\rho R^\dagger)_{yy'}=(\operatorname{Tr}_c\rho)_{yy'}+\sum_{z\ne z'}\rho_{(y,z),(y',z')}\quad(\texttt{conjReduce\_apply\_eq\_ptrace\_add}),\]
   故 \(R\rho R^\dagger=\operatorname{Tr}_c\rho\iff\) 对所有 \(y,y'\)，\(\sum_{z\ne z'}\rho_{(y,z),(y',z')}=0\)（`conjReduce_eq_ptrace_iff`）。充分条件：矩阵 \(\rho\) 在第二因子 \(\mathbb Z/c\) 上对角（`conjReduce_eq_ptrace_of_diag`；对任意矩阵成立，不要求密度矩阵。第 3 周按审核意见四.1 修订措辞）。
4. **乘积纯态。** \(R\,|\varphi\otimes\chi\rangle\langle\varphi\otimes\chi|\,R^\dagger=\lvert\textstyle\sum_z\chi_z\rvert^2\,|\varphi\rangle\langle\varphi|\)（`conjReduce_pureState_tensorVec`），而 \(\operatorname{Tr}_c=\langle\chi|\chi\rangle\,|\varphi\rangle\langle\varphi|\)（`ptrace_pureState_tensorVec`）。
5. **反例（保留）。** \(c=2\)，\(\chi=(|0\rangle-|1\rangle)/\sqrt2\)（`minusVec`）：\(\sum\chi=0\)、\(\langle\chi|\chi\rangle=1\)，所以 \(R\rho R^\dagger=0\)、\(\operatorname{Tr}_2\rho=|\varphi\rangle\langle\varphi|\)（`conjReduce_pureState_minusVec`、`ptrace_pureState_minusVec`）。取 \(\varphi=e_0\)：存在密度矩阵 \(\rho\) 使 \(\operatorname{Tr}(R\rho R^\dagger)=0\)、\(\operatorname{Tr}(\operatorname{Tr}_2\rho)=1\)、二者不等（`exists_conjReduce_trace_zero`）。反方向：\(\chi=(|0\rangle+|1\rangle)/\sqrt2\) 时迹为 2（数值，`output.txt`）。故共轭约化**既不保迹、也不是迹的压缩**，不是量子通道。

**结论（数学障碍，按要求记录）。** 商映射**不**诱导部分迹。正确的关系是：\(r\) 是**一个**固定向量 \(\mathbf 1\) 的收缩，部分迹是**一组正交基**的收缩之和；二者在算子层只在「\(\mathbb Z/c\) 因子的非对角和为零」时相等。手算补充（未形式化）：归一化后 \(\tfrac1cR\rho R^\dagger=V_u\rho V_u^\dagger\) 是部分迹在任何包含 \(u\) 的正交基（例如 \(\mathbb Z/c\) 的 Fourier 基）下的**一项**，所以 \(0\le\tfrac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\)（Loewner 序），对应「向 \(u\) 投影测量并后选择」。这一项不在本周定理中，周末不作为已证结论引用。

## 5. 障碍：非互素分解

\(\mathbb Z/p^2\) 与 \(\mathbb Z/p\times\mathbb Z/p\) 不是环同构（`not_nonempty_ringEquiv_zmod_sq`：后者中 \(p=0\)，前者中 \(p\ne0\)）。所以 \(r_{p\leftarrow p^2}\) **不是** CRT 张量因子的收缩，§3 的 CRT 描述需要 \(\gcd(a,b/a)=1\)。

手算补充（未形式化，避免过度解读）：在**集合**层面，\(r_{a\leftarrow b}\) 的每条纤维都有 \(b/a\) 个元素，所以总存在（非典范、非环同态的）双射 \(\mathbb Z/b\simeq\mathbb Z/a\times\{0,\dots,b/a-1\}\)（如 \(x\mapsto(x\bmod a,\lfloor x/a\rfloor)\)）使 \(r=\mathrm{id}\otimes\langle\mathbf 1\rvert\)。障碍在于这个第二因子没有环结构、不与乘法相容，不能作为算术张量模型的位点；不是向量层的形式不存在。

## 6. \(N=12\) 手算实例

**顶点与覆盖边。** \(a\to b\) 当 \(b/a\) 为素数，\(1\le a,\ b\le12\)：
\[(1,2),(1,3),(1,5),(1,7),(1,11),(2,4),(2,6),(2,10),(3,6),(3,9),(4,8),(4,12),(5,10),(6,12)\]
共 14 条（`coverEdges_twelve`、`card_coverEdges_twelve`，`decide`）。一般定理：\(1\le a\)、\(1\le b\le N\) 时 \(a\mid b\iff\) 沿覆盖边可达（`dvd_iff_reflTransGen`；证明对 \(k=b/a\) 强归纳，取最小素因子）。

**12 的因子子图（Hasse 图）**：\(1\to2,\ 1\to3,\ 2\to4,\ 2\to6,\ 3\to6,\ 4\to12,\ 6\to12\)。极大链 \(12\to1\) 恰三条：\(12\to4\to2\to1\)、\(12\to6\to2\to1\)、\(12\to6\to3\to1\)。

**纤维表** \(r_{a\leftarrow12}\)：

| \(a\) | 纤维（\(y=0,1,\dots\)） |
|---|---|
| 1 | \(\{0,\dots,11\}\) |
| 2 | \(\{0,2,4,6,8,10\},\{1,3,5,7,9,11\}\) |
| 3 | \(\{0,3,6,9\},\{1,4,7,10\},\{2,5,8,11\}\) |
| 4 | \(\{0,4,8\},\{1,5,9\},\{2,6,10\},\{3,7,11\}\) |
| 6 | \(\{0,6\},\{1,7\},\{2,8\},\{3,9\},\{4,10\},\{5,11\}\) |
| 12 | 单点 |

形式化核对 \(a=4,y=1\)：纤维 \(\{1,5,9\}\)（`fiber_twelve_four_one`，`decide`），\((r_{4\leftarrow12}\psi)(1)=\psi(1)+\psi(5)+\psi(9)\)（`quotMap_twelve_four_one`）。

**复合（手算）。** \(r_{2\leftarrow4}\circ r_{4\leftarrow12}\)：\(y=0\) 的纤维为 \(\{0,4,8\}\cup\{2,6,10\}\)；\(r_{2\leftarrow6}\circ r_{6\leftarrow12}\)：\(\{0,6\}\cup\{2,8\}\cup\{4,10\}\)；两者都等于 \(r_{2\leftarrow12}\) 的纤维 \(\{0,2,4,6,8,10\}\)。\(y=1\) 同理。形式化：`quotMap_twelve_four_two_eq_six_two`；三条极大链给出同一 \(r_{1\leftarrow12}\)（`quotMap_twelve_chains`）。数值核对对 12 的全部因子与全部链前缀逐一检查（`output.txt`）。

**CRT 实例。** \(12=4\cdot3\)，\(\gcd(4,3)=1\)：\(x\mapsto(x\bmod4,x\bmod3)\)，\(r_{4\leftarrow12}=\mathrm{id}_{\mathbb Z/4}\otimes\langle\mathbf 1_{\mathbb Z/3}\rvert\)（一般定理的实例；数值核对 `output.txt`）。\(12=2\cdot6\) 不互素，\(r_{2\leftarrow12}\) 不能作为 \((2,6)\) 的 CRT 收缩；沿 \(12\to4\to2\)，第二步 \(r_{2\leftarrow4}\) 正是 \(p^2\) 障碍（§5）。

**共享指标。** \(\gcd(4,6)=2\)（`gcd_four_six`）：在 \(L=12\) 中方块 \(r_{2\leftarrow4}r_{4\leftarrow12}=r_{2\leftarrow6}r_{6\leftarrow12}\) 交换（`quotMap_gcd_comm` 的实例）。\(\gcd(4,9)=1\)（`gcd_four_nine`）：共享指标是 \(\mathbb Z/1\)，\(r_{1\leftarrow L}\) 是全和（`quotMap_one_apply`）；注意 \(\operatorname{lcm}(4,9)=36>12\)，此方块不在 \(G_{12}\) 内。泛性质：任何公共商 \(\mathbb Z/d\)（\(d\mid a,\ d\mid b\)）都经 \(\mathbb Z/\gcd\) 分解（`quotMap_factor_gcd`），分解唯一（`factor_gcd_unique`，因 \(r_{\gcd\leftarrow a}\) 满射）。

## 7. 定义来源清单

| 来源 | 内容 |
|---|---|
| Mathlib | `ZMod.castHom`、`ZMod.chineseRemainder`、`RingHom.ext_zmod`、`Module.finrank_pi`、`Relation.ReflTransGen`、`Nat.minFac`、`Nat.dvd_gcd` |
| 第六月 | `ptrace`、`pureState`、`isDensityMatrix_pureState`、`entropy` |
| 第 1 周 | `SiteIdx`、`card_siteIdx`、`ghzVec`、`dotProduct_ghzVec`、`entropy_reducedStateDep_ghzVec`、`invSqrtTwo` |
| 本周新增 | `quotMatrix`、`quotMap`、`onesContract`、`vecContract`、`conjReduce`、`tensorVec`、`minusVec`、`coverEdge` 及 §3–§6 的全部定理 |

## 8. 正确性审查（逐条；`#print axioms` 不代替此项）

每条回答：定义与数学对象一致吗？假设是否过强？结论是否被定义直接假定？是否只是重述标准定理？是否有隐含类型转换错误？

1. **`quotMatrix` / `quotMap_apply` / `quotMap_single`。** 一致：\(Q_{yx}=[x\bmod a=y]\)，`castHom` 是 \(\mathbb Z/b\to\mathbb Z/a\) 的唯一环同态，即模约化。`quotMap` 是 `mulVec`，自动线性。假设只有 \(a\mid b\)、\(b\ne0\)（有限求和需要）；陪域 \(a\) 的 `NeZero` 已用 `omit` 去掉。标准，Check 级。无类型转换（`castHom` 直接作用于 `ZMod b`，没有经 `ℕ`）。
2. **`quotMap_comp` / `quotMap_self` / `quotMap_surjective`。** 结论不由定义给出：复合需交换两重和并用 `castHom_comp`（环同态唯一性）。满射性构造了显式原像（代表元 `y.val` 提升）。属标准事实的形式化，Check 级；价值在于后续定理的基础。
3. **`fst_chineseRemainder` / `quotMatrix_eq_onesContract` / `quotMap_eq_sum_crt`。** 一致：Mathlib 的 CRT 第一分量与 `castHom` 是同一环同态（唯一性给出，不是假定）。`onesContract` 是「第一分量相等则 1」的矩阵，即 \(\mathrm{id}\otimes\langle\mathbf 1\rvert\)，未归一化——这一点在 docstring 与 §3 写明（\(\langle\mathbf 1\rvert=\sqrt c\langle u\rvert\)），避免把它误称为投影或等距。假设 \(\gcd(a,c)=1\) 必要（§5）。
4. **`vecContract` / `vecContract_conj_apply` / `ptrace_eq_sum_vecContract`。** `vecContract a v` 的矩阵元 \([p_1=y]\,\overline{v_{p_2}}\)，即 \(\mathrm{id}\otimes\langle v\rvert\)（共轭线性约定：\(\langle v\rvert\) 取 \(\overline v\)）。`onesContract_eq_vecContract` 用 \(\overline1=1\)。部分迹等式右端用 `Pi.single z 1`，对 `ptrace` 定义（`∑ k, submatrix`）不是重述：需要矩阵乘法展开与两次 `sum_eq_single`。是标准事实（Kraus 表示）的有限维形式化，但正是审核要求「检查是否对应固定向量收缩」所需的对照。
5. **`conjReduce_apply_eq_ptrace_add` / `conjReduce_eq_ptrace_iff` / `conjReduce_eq_ptrace_of_diag`。** 本周的核心比较。`conjReduce` 定义为 \(R\rho R^\dagger\)，`ptrace` 是第六月原定义，二者**定义互不相关**，差异公式是计算出来的。等价条件是逐矩阵元的「非对角和为零」，没有更强的隐藏假设；对角条件是充分不必要（例如非对角元成对相消也可以）。`conjReduce_eq_ptrace_iff` 的右端 `if z = z' then 0 else …` 是「\(z\ne z'\) 求和」的写法，与 §4 第 3 条一致。
6. **`conjReduce_pureState_tensorVec` / `ptrace_pureState_tensorVec` / `dotProduct_tensorVec`。** 一致：\(\lvert\sum\chi\rvert^2\) 写作 \((\sum\chi)\overline{(\sum\chi)}\)，\(\langle\chi|\chi\rangle\) 写作 `star χ ⬝ᵥ χ`，类型都是 `ℂ`（标量乘矩阵）。无假设（不要求归一）。
7. **反例 `exists_conjReduce_trace_zero`。** \(\rho\) 由 `isDensityMatrix_pureState` 证明为密度矩阵（归一由 `dotProduct_tensorVec` 与 `dotProduct_minusVec` 得到），不是假设。`univ_zmod_two`（\(\mathbb Z/2=\{0,1\}\)）由 `decide`。结论是存在性，对每个 \(a\ne0\) 成立。这一反例说明 Proposition B 中「不相等」是实质的，而非由 `conjReduce` 的定义方式造成（同一 \(\rho\) 的部分迹迹为 1）。
8. **`not_nonempty_ringEquiv_zmod_sq`。** 一致：只否定**环**同构；§5 写明集合层面的双射存在，避免过度解读。证明用 `map_natCast` 与 `ZMod.natCast_eq_zero_iff`；\(p<p^2\) 由 \(p\ge2\)。假设 \(p\) 素数可放宽到 \(p\ge2\)（证明只用 \(p\ge2\)），保留素数形式以对应 \(G_N\) 的语境。
9. **`coverEdge` / `dvd_iff_reflTransGen`。** `coverEdge N a b` 是 `Prop`（四个合取，含 \((b/a)\) 素数），`b / a` 是自然数除法，在 \(a\mid b\) 下精确。假设 \(1\le a\)、\(1\le b\le N\) 必要（\(a=0\) 时 \(0\mid0\) 但无边）。结论不被定义假定：方向「⇒」需要按最小素因子强归纳构造路径。标准事实（Hasse 图生成偏序），Check 级。
10. **`coverEdges_twelve` / `card_coverEdges_twelve` / `fiber_twelve_four_one`。** 内核 `decide`；只核对 \(N=12\)，是 Check。
11. **`quotMap_twelve_chains` / `quotMap_twelve_four_two_eq_six_two`。** 函子性的实例（`simp only [quotMap_comp]`）；整除证明项由证明无关性统一，不涉及类型转换。注意：这说明路径无关**完全来自**函子性，不是 \(N=12\) 的特殊性质。
12. **`quotMap_gcd_comm` / `quotMap_factor_gcd` / `factor_gcd_unique`。** 一致：交换方块与泛性质是函子性与 `Nat.dvd_gcd` 的组合；唯一性用满射性。`neZero_gcd` 实例只需 \(a\ne0\)。属标准事实；「\(\gcd\) 是最大公共商」意义下的唯一性成立，其他意义（例如网络整体收缩的刻画）未研究。
13. **`finrank_siteIdx`。** 用 `Module.finrank_pi`（\(\operatorname{finrank}(\iota\to\mathbb C)=|\iota|\)）与 `card_siteIdx`。这是向量空间维数，区别于第 1 周的指标基数。`DecidableEq ι` 只在证明中用 `classical` 引入，不进入陈述。
14. **`entropy_reducedStateDep_ghzVec_of_density`。** Hermitian 证明由 `IsDensityMatrix.reducedStateDep` 与 `isDensityMatrix_pureState (dotProduct_ghzVec …)` 构造，\(0\ne1\) 由 `hA` 推出（\(A\) 上 \(0\ne1\) 蕴含全局 \(0\ne1\)），不需要 `hρ`。值与第 1 周定理相同（证明无关性）。

结论：没有发现定义与数学对象不一致、结论被定义假定或类型转换错误。实质性新内容：命题 B 的精确差异公式与等价条件、固定向量收缩 / 基上收缩之和的对照、\(c=2\) 反例（含迹 0 的密度矩阵）。其余（函子性、CRT 相容、Hasse 图、gcd 泛性质）是标准事实的有限维形式化，按 Check 级计。

## 9. 与任务单的差异

1. 增加了任务单之外的 `vecContract` 一族（为回答审核五.2 的「固定向量收缩」）与 `quotMap_surjective`、`factor_gcd_unique`（计划要求「说明唯一性是否成立」）。
2. 计划第 2 周第 1 项「复核第五月 `piTensor` 与第 1 周模型的指标结构」：第 1 周 `reducedStateDep_qubitMod`（`rfl`）已说明对照模型与第六月 `reducedState` 同型；本周没有新的 `piTensor` 定理。
3. 计划第 4 项「沿 \(G_N\) 的网络收缩与 gcd / lcm 的关系」：只完成 gcd 方块与泛性质；与 lcm 的关系只作手算观察（共同上界 \(L\) 最小可取 \(\operatorname{lcm}(a,b)\)，\(4,9\) 时为 36，超出 \(G_{12}\)），未形式化。
4. 数值核对：`Research/Experiments/Month07/Week02/quotient_vs_ptrace.py` 与 `output.txt`（标准库，只作核对，不作证据）。

## 10. 没有做、也不声称的内容

- 没有 \(\Delta I\)、相对熵、\(e(T)\) 或维数障碍定理（第 3 周）。
- 没有证明「商映射诱导部分迹」——相反，证明了一般不相等并给出反例。\(\tfrac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) 只是手算补充，未形式化。
- 第 1 周遗留：区间态 \(L\ge3\)、\(M=6\) 位点类型与 `PrimeSites` 的统一、逐位点 vs 整体归一化——均未处理，保留为未决。
- 不涉及 \(\zeta\)、Euler 因子、零点、无限张量积或极限；不声称 RH、Weil 正性、显式公式或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- 不复核、不复制、不导入 `openai/math`；外部 gain 是几何张量泛函，与本项目 von Neumann 熵量之间的映射不预先假定。

## 11. 自评

**A−（待独立审核）。** P0 项全部完成，零 `sorry`、零非标准公理、零 lint 警告；审核的四项第 2 周要求逐条有定理对应；商映射与部分迹的关系以等式 + 等价条件 + 反例给出，障碍以定理记录。不评 A 的原因：大部分定理是标准事实的有限维形式化（Check 级）；网络收缩与 lcm 的关系只有手算观察；Loewner 不等式未形式化；第 1 周的三项遗留未处理。

## 12. 台账

`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` 已更新（含第 1 周审核结论与第 1 周文档提交 `5774aa7` 的 CI run 50463144629）。`Research/InformationGain.md` 已更新（维数分列、商映射两行、§4 本周事实）。`Research/OpenProblems.md` 新增 P29（区间态 \(L\ge3\)、\(M=6\) 位点类型、逐位点归一化）与 P30（\(\tfrac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) 的形式化；网络收缩与 lcm）。

## 13. 下一步

**停止，等待第 2 周独立审核。** 第 3 周（\(e(T)\) 定义固定、\(\Delta I\)、维数障碍）在审核通过并获批准后再启动。
