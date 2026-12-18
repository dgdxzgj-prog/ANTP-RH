# Month 04 · 阿代尔动力学数学笔记

本文件按周增补。§1 对应 W1（局部 \(p\)-进数与阿代尔环）。Lean 引用格式为 `文件路径 :: 声明名`。

## §1 局部 \(p\)-进数与 \(\mathbb Q\) 的阿代尔环

### 1.1 \(p\)-进绝对值

对素数 \(p\) 和 \(x\in\mathbb Q^\times\)，写 \(x=p^{v}\,a/b\)，其中 \(p\nmid a\)、\(p\nmid b\)，则 \(v_p(x)=v\)，
\[
|x|_p=p^{-v_p(x)},\qquad |0|_p=0 .
\]
它满足强三角不等式 \(|x+y|_p\le\max(|x|_p,|y|_p)\)。若 \(|x|_p\ne|y|_p\)，不妨设 \(|x|_p>|y|_p\)：由 \(|x|_p\le\max(|x+y|_p,|y|_p)\) 及 \(|x|_p>|y|_p\) 得 \(|x|_p\le|x+y|_p\le|x|_p\)，所以 \(|x+y|_p=\max\)。

\(\mathbb Q_p\) 是 \(\mathbb Q\) 关于 \(|\cdot|_p\) 的完备化，\(\mathbb Z_p=\{\|x\|\le1\}\)。

| 事实 | Lean |
|---|---|
| \(\lvert p\rvert_p=p^{-1}\) | Mathlib `Padic.norm_p`、`padicNorm.padicNorm_p_of_prime` |
| 强三角不等式 | Mathlib `Padic.nonarchimedean` |
| 不等时取等 | Mathlib `Padic.add_eq_max_of_ne`；在 `ATNP/Physics/Padic.lean` 的 Checks 中调用 |
| \(p\nmid\) 分子、分母 \(\Rightarrow|q|_p=1\) | `ATNP/Physics/Padic.lean :: padicNorm_eq_one_of_not_dvd` |
| \(q\ne0\Rightarrow\{p:|q|_p\ne1\}\) 有限 | `ATNP/Physics/Padic.lean :: finite_setOf_padicNorm_ne_one` |
| \(q=0\) 时该集合无限 | `ATNP/Physics/Padic.lean :: setOf_padicNorm_zero_ne_one_infinite` |
| 乘积公式 \(\lvert q\rvert\prod_p\lvert q\rvert_p=1\) | `ATNP/Physics/Padic.lean :: rat_product_formula` |

### 1.2 受限直积

\[
\mathbb A_{\mathbb Q}=\mathbb R\times\prod_p{}'(\mathbb Q_p,\mathbb Z_p),\qquad
\prod_p{}'(\mathbb Q_p,\mathbb Z_p)=\{(a_p)_p:\ a_p\in\mathbb Z_p\text{ 对除有限多个 }p\text{ 外成立}\}.
\]
拓扑：基本开集为 \(\prod_{p\in S}U_p\times\prod_{p\notin S}\mathbb Z_p\)（\(S\) 有限，\(U_p\subseteq\mathbb Q_p\) 开）。

**为什么不用完整直积 \(\prod_p\mathbb Q_p\)：**

1. 范数无意义。\(a=(1/p)_p\) 的局部范数为 \(|1/p|_p=p\)，\(\prod_p p\) 发散。受限条件保证 \(|a_p|_p\le1\) 几乎处处成立；对单位，几乎处处 \(=1\)，乘积是有限积。
2. 不局部紧。无穷多个空间的积在积拓扑下局部紧，当且仅当每个因子局部紧且除有限多个外都紧（一般拓扑的标准事实）。\(\mathbb Q_p\) 不紧，所以 \(\prod_p\mathbb Q_p\) 不局部紧，上面没有 Haar 测度可用。受限直积以 \(\prod_p\mathbb Z_p\)（紧）为开子群，因此局部紧。
3. \((1/p)_p\) 不满足受限条件，所以它不是有限阿代尔。这一点只作数学说明，Lean 中不构造。

### 1.3 Mathlib 的索引方式

Mathlib 不用素数作索引，也不用 `ℚ_[p]` 作分量：

- 索引集是 `HeightOneSpectrum ℤ`，即 \(\mathbb Z\) 的非零素理想 \(v\)；
- 分量是 `v.adicCompletion ℚ`，即 \(\mathbb Q\) 关于 \(v\)-进赋值的一致完备化；
- 局部范数以 `absNorm v`（\(=|\mathbb Z/v|\)）为底：\(\|x\|_v=(\mathrm{absNorm}\,v)^{-\mathrm{ord}_v(x)}\)。

三者与经典写法的对应：

| 经典 | Mathlib | 桥接 |
|---|---|---|
| 素数 \(p\) | `v : HeightOneSpectrum ℤ` | `Rat.HeightOneSpectrum.primesEquiv`；本仓库 `ATNP/Physics/Adeles.lean :: primeIdeal`、`primeIdeal_asIdeal`（\(v=(p)\)） |
| \(\mathbb Q_p\) | `v.adicCompletion ℚ` | `Padic.adicCompletionEquiv`；本仓库 `ATNP/Physics/Adeles.lean :: finiteAdeleComponent` |
| \(\mathbb Z_p\) | `v.adicCompletionIntegers ℚ` | `PadicInt.coe_adicCompletionIntegersEquiv_symm_apply` |
| \(\lvert\cdot\rvert_p\) | `adicAbv ℚ v`（底为 `absNorm v`） | `ATNP/Physics/Adeles.lean :: absNorm_primeIdeal`（`absNorm (p) = p`）、`adicAbv_primeIdeal_eq_padic` |

最后一行是 W1 T6 的关键：Mathlib 的 \(v\)-进绝对值与 Ostrowski 的 \(p\)-进绝对值是**同一个**绝对值，而不只是等价。证明在素数上比对两边（\(\ell=p\) 时都是 \(p^{-1}\)，\(\ell\ne p\) 时都是 \(1\)），由乘法性推到全体自然数，再由 `Rat.AbsoluteValue.eq_on_nat_iff_eq` 推到 \(\mathbb Q\)。

W1 已证的阿代尔结论：

| 结论 | Lean |
|---|---|
| 对角嵌入单射 | `ATNP/Physics/Adeles.lean :: ratAdele_algebraMap_injective` |
| 对角元的 \(p\)-分量就是 \(q\) | `ATNP/Physics/Adeles.lean :: finiteAdeleComponent_algebraMap` |
| 任一有限阿代尔几乎所有分量在 \(\mathbb Z_p\) | `ATNP/Physics/Adeles.lean :: eventually_norm_finiteAdeleComponent_le_one` |
| \(\lvert q\rvert\cdot\|q\|_{\mathbb A_f}=1\)（\(q\ne0\)） | `ATNP/Physics/Adeles.lean :: ratFiniteAdele_norm_algebraMap` |
| \(\|q\|_{\mathbb A_{\mathbb Q}}=1\)（\(q\ne0\)） | `ATNP/Physics/Adeles.lean :: ratAdele_norm_algebraMap_eq_one` |

### 1.4 无穷部分

`InfiniteAdeleRing ℚ` 是对 `InfinitePlace ℚ` 中每个无穷位取完备化后的直积。\(\mathbb Q\) 只有一个无穷位 `Rat.infinitePlace`（\(|\cdot|\)），而且是实位（`Rat.isReal_infinitePlace`），它的完备化就是 \(\mathbb R\)。于是
\[
\texttt{InfiniteAdeleRing }\mathbb Q\;\cong\;\mathbb R
\]
作为环同构：`ATNP/Physics/Adeles.lean :: ratInfiniteAdeleEquivReal`。它把对角元 \(q\) 映到 \(q\)：`ATNP/Physics/Adeles.lean :: ratInfiniteAdeleEquivReal_algebraMap`。

### 1.5 三个空间

| 对象 | 定义 | 结构 | Mathlib / 本仓库 |
|---|---|---|---|
| \(\mathbb A_{\mathbb Q}\) | 受限直积 \(\mathbb R\times\prod'_p(\mathbb Q_p,\mathbb Z_p)\) | 局部紧拓扑环 | `AdeleRing ℤ ℚ`，别名 `ATNP/Physics/Adeles.lean :: RatAdele` |
| \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) | \(\mathbb Q^\times\) 以乘法作用于（加法的）\(\mathbb A_{\mathbb Q}\) 的轨道空间 | 乘法下降为交换幺半群（\([a][b]=[ab]\) 与代表元无关），但 \(0\) 等非单位没有逆元，所以不是群；加法不下降（\([qa+b]\) 一般不等于 \([a+b]\)）；拓扑上是「坏商」——**文献断言**，见下 | 无；本仓库**不定义** |
| \(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\) | 伊代尔群模主伊代尔 | 局部紧 Abel 群；\(\cong\mathbb R_{>0}\times\hat{\mathbb Z}^\times\)——**文献事实**，本周不形式化 | `NumberField.IdeleClassGroup ℤ ℚ`，别名 `ATNP/Physics/Adeles.lean :: RatIdeleClassGroup` |

**关于第二行。** Connes 把 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 称为阿代尔类空间，并指出它是非交换几何意义下的「坏商」，商拓扑不是 Hausdorff 的，因此要用非交换代数（交叉积）代替商空间本身：

- A. Connes, *Trace formula in noncommutative geometry and the zeros of the Riemann zeta function*, Selecta Math. (N.S.) **5** (1999), 29–106；
- A. Connes, M. Marcolli, *Noncommutative Geometry, Quantum Fields and Motives*, AMS Colloquium Publications **55** (2008), Ch. 2。

本仓库没有给出完整的非 Hausdorff 证明。因此这一条只记为**文献断言**，不是本项目的定理。可以直接核对的部分只有一点：\(0\) 的轨道是 \(\{0\}\)，而 \(\mathbb A_{\mathbb Q}\setminus\{0\}\) 中的元素不全是伊代尔，所以 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 与 \(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\) 作为集合就不同，不能混用。

**关于第三行。** 同构 \(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\cong\mathbb R_{>0}\times\hat{\mathbb Z}^\times\) 见 J. Tate 的博士论文（收于 J. W. S. Cassels, A. Fröhlich (eds.), *Algebraic Number Theory*, 1967, Ch. XV）以及同书 Ch. II（Cassels, *Global Fields*）。本周只作引用。

**测度。** 本周不在任何一个空间上定义测度。\(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 上是否有、有怎样的不变测度，列入开放问题 P14；Mathlib v4.37.0 中 `ℚ_[p]` 连 `MeasurableSpace` 实例都没有（见 `Research/AdelicPrep/Month04_MathlibSurvey.md` §2.4）。
