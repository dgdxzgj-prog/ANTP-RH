# Month 04 · 阿代尔动力学数学笔记

本文件按周增补。§1 对应 W1（局部 \(p\)-进数与阿代尔环），§2 对应 W2，§3 对应 W3，§4 对应 W4。Lean 引用格式为 `文件路径 :: 声明名`。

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

## §2 \(dx/x\)、\(L^2(\mathbb R_{>0},dx/x)\) 与幺正缩放群（W2）

### 2.1 测度

\(\mathbb R_{>0}\) 的乘法 Haar 测度是 \(d^\times x=dx/x\)。Lean 中把它实现为 \(\mathbb R\) 上的测度
\[
\texttt{multHaar}=\exp_*(du),
\]
即 Lebesgue 测度在 \(\exp\) 下的前推。它与「\(\mathbb R_{>0}\) 上的 \(dx/x\)」相同：

- `ATNP/Physics/AdelicMeasure.lean :: multHaar_eq_withDensity`：\(\texttt{multHaar}=\mathbf 1_{x>0}\,x^{-1}\,dx\)。证明用一维换元公式 `lintegral_image_eq_lintegral_abs_deriv_mul`：\(\exp\) 把 \(\exp^{-1}(s)\) 双射到 \(s\cap(0,\infty)\)，Jacobian \(e^u\) 与密度 \(e^{-u}\) 相消。
- `ATNP/Physics/AdelicMeasure.lean :: multHaar_Iic_zero`、`ae_multHaar_pos`：\((-\infty,0]\) 是零测集，所以 \(L^2(\mathbb R,\texttt{multHaar})\) 就是 \(L^2(\mathbb R_{>0},dx/x)\)。

缩放不变性（`ATNP/Physics/AdelicMeasure.lean :: measurePreserving_mul_left_multHaar`）：对 \(c>0\)，
\[
(c\cdot)_*\exp_*(du)=\exp_*\big((\cdot+\log c)_*du\big)=\exp_*(du),
\]
因为 \(c\,e^u=e^{u+\log c}\)，且 Lebesgue 测度平移不变。

### 2.2 符号约定

本月固定
\[
(U_tf)(x)=f(e^{-t}x),\qquad U_t=e^{-itH},\qquad H=-i\,\frac{d}{du}\quad(x=e^u).
\]
第三月预备报告 `Research/AdelicPrep/Month03.md` 用的是 \(f(e^tx)\)，本月不再使用。对数坐标下 \((T_t\varphi)(u)=\varphi(u-t)\)，形式上 \(T_t=e^{-t\,d/du}=e^{-itH}\)；生成元的严格处理是第 3 周的任务，本节只记录约定。

### 2.3 算子都作用在实际的 \(L^2\) 元素上

所有算子都由 Mathlib 的 `Lp.compMeasurePreservingₗᵢ` 构造：给定保测映射 \(\sigma\)，它把 \(L^2\) 的等价类 \([f]\) 送到 \([f\circ\sigma]\)。保测性保证这是良定义的（\(\sigma\) 把零测集的原像映成零测集），且保范。因此下面的结论对**每个** \(L^2\) 元素成立，不是先在稠密子空间上证明再延拓。

| 结论 | Lean |
|---|---|
| \(U_tf=f(e^{-t}\cdot)\) a.e. | `ATNP/Physics/UnitaryDilation.lean :: coeFn_dilation` |
| 复线性 | `dilation t : L2mult →ₗᵢ[ℂ] L2mult` 的类型 |
| \(\|U_tf\|=\|f\|\)，\(\langle U_tf,U_tg\rangle=\langle f,g\rangle\) | `norm_dilation`、`inner_dilation` |
| \(U_0=I\) | `dilation_zero` |
| \(U_{t+s}=U_tU_s\) | `dilation_add` |
| \(U_{-t}U_t=U_tU_{-t}=I\) | `dilation_neg_dilation`、`dilation_dilation_neg` |
| 线性等距同构，逆为 \(U_{-t}\) | `dilationEquiv`、`dilationEquiv_symm` |
| \(U_t\in\mathcal U(L^2)\)，\(U_{-t}=U_t^*\) | `dilationUnitary`、`dilationUnitary_neg` |
| \(t\mapsto U_t\) 是群同态 \(\mathbb R\to\mathcal U(L^2)\) | `dilationHom` |

（以上声明都在 `ATNP/Physics/UnitaryDilation.lean`。）

`dilationUnitary` 不是带 `unitary` 字段的结构体：它是把已证明的线性等距同构 `dilationEquiv t` 经 Mathlib 的 `Unitary.linearIsometryEquiv`（Hilbert 空间上 unitary 元素与线性等距同构之间的群同构）送进 `unitary (L² →L[ℂ] L²)`。

### 2.4 对数坐标

\(V:L^2(\mathbb R_{>0},dx/x)\to L^2(\mathbb R,du)\)，\(Vf=f\circ\exp\)；逆为 \(\varphi\mapsto\varphi\circ\log\)。

- \(V\) 保范，因为 \(\exp:(\mathbb R,du)\to(\mathbb R,\texttt{multHaar})\) 保测（定义即如此）。
- \(\varphi\circ\log\) 保范，因为 \(\log_*\texttt{multHaar}=(\log\circ\exp)_*du=du\)。
- \(V(V^{-1}\varphi)=\varphi\)：\(\log\circ\exp=\mathrm{id}\) 处处成立。
- \(V^{-1}(Vf)=f\)：\(\exp\circ\log=\mathrm{id}\) **只在** \((0,\infty)\) 上成立，需要 `ae_multHaar_pos`。

Lean：`ATNP/Physics/UnitaryDilation.lean :: logCoordEquiv`（酉同构）、`logCoord_dilation`（\(VU_t=T_tV\)）、`dilation_eq_conj`（\(U_t=V^{-1}T_tV\)）。验证 \(VU_t=T_tV\)：\((U_tf)(e^u)=f(e^{-t}e^u)=f(e^{u-t})=(Vf)(u-t)\)。

### 2.5 \(\mathbb Q_p\) 上的 Haar 测度

Mathlib v4.37.0 没有 `MeasurableSpace ℚ_[p]` 实例（在整个 Mathlib 源码中检索不到；`Mathlib/NumberTheory/Padics/Measure/` 讲的是 \(p\)-进**分布** `AbstractMeasure X R E := C(X, R) →L[R] E`，不是测度论意义上的测度）。`ℚ_[p]` 是局部紧的（`ProperSpace`）。

`ATNP/Physics/AdelicMeasure.lean :: exists_padic_addHaar`：对 `ℚ_[p]` 的给定（范数）拓扑，在与之兼容的 `MeasurableSpace`、`BorelSpace` 实例下（以实例参数给出，即可测结构就是该拓扑的 Borel σ-代数），存在加法 Haar 测度 \(\mu\)，且 \(\mu(\mathbb Z_p)=1\)。其中 \(\mathbb Z_p\) 就是闭单位球（`padicUnitBall_eq`）。定理不是对与拓扑无关的任意可测结构成立；`BorelSpace` 把可测结构钉死为 Borel σ-代数，所以实例参数只是对这一唯一结构的选取，不是额外的数学假设。（W3 按 Week02 审核修订措辞。）

这只是局部结果。阿代尔环 \(\mathbb A_{\mathbb Q}\) 上的乘积 Haar 测度、阿代尔类空间上的商测度都**没有**构造，见 P14、P15。

## §3 强连续性与生成元（W3）

### 3.1 强连续性

**定理（Lean 无条件）。** 对每个 \(\varphi\in L^2(\mathbb R,du)\)，\(t\mapsto T_t\varphi\) 连续；对每个 \(f\in L^2(\mathbb R_{>0},dx/x)\)，\(t\mapsto U_tf\) 连续。特别地 \(\|U_tf-f\|_2\to0\)（\(t\to0\)）。

| 结论 | Lean |
|---|---|
| \(t\mapsto T_t\varphi\) 连续，全部 \(\varphi\in L^2(\mathbb R)\) | `ATNP/Physics/StrongContinuity.lean :: continuous_translation_apply` |
| \(\|T_t\varphi-\varphi\|\to0\) | `ATNP/Physics/StrongContinuity.lean :: tendsto_translation_sub_zero` |
| \(U_tf=V^{-1}T_tVf\) | `ATNP/Physics/StrongContinuity.lean :: expCoord_logCoord_dilation` |
| \(t\mapsto U_tf\) 连续，全部 \(f\in L^2(dx/x)\) | `ATNP/Physics/StrongContinuity.lean :: continuous_dilation_apply` |
| \(\|U_tf-f\|\to0\) | `ATNP/Physics/StrongContinuity.lean :: tendsto_dilation_sub_zero` |

**证明路线。** 平移 \(\sigma_t(u)=u-t\) 打包为 \(\texttt{shiftMap}:\mathbb R\to C(\mathbb R,\mathbb R)\)（`ContinuousMap.curry`，紧开拓扑下关于 \(t\) 连续）。Mathlib 的 `MeasureTheory.Lp.compMeasurePreserving_continuous` 断言 \((g,\sigma)\mapsto g\circ\sigma\) 在 \(L^p(\nu)\times\{\sigma\in C(X,Y):\sigma\text{ 保测}\}\) 上联合连续；它的证明正是「简单函数在 \(L^p\) 中稠密（`Lp.simpleFunc.dense`）+ 每个 \(g\mapsto g\circ\sigma\) 是等距（`Lp.isometry_compMeasurePreserving`）」。因此稠密逼近与等距控制误差都在这个 Mathlib 定理内部完成，结论直接对整个 \(L^p\) 成立，本仓库没有「先对测试函数证明再推广」的步骤。

前提逐条核对（\(X=Y=\mathbb R\)，\(\mu=\nu=\) Lebesgue，\(p=2\)），全部由实例给出，`#synth` 实测：

| 前提 | 实例 |
|---|---|
| `R1Space ℝ` | `instR1Space` |
| `BorelSpace ℝ` | `Real.borelSpace` |
| `μ.InnerRegularCompactLTTop` | `Measure.Regular.instInnerRegularCompactLTTop`，由 `Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure` 给出 `Regular volume` |
| `IsLocallyFiniteMeasure ν` | `Real.locallyFinite_volume` |
| `Fact (1 ≤ 2)`，\(p\ne\infty\) | 实例；`ENNReal.ofNat_ne_top` |
| \(\sigma_t\) 保测 | `MeasureTheory.measurePreserving_sub_right` |

**为什么不直接对 \(dx/x\) 用。** 前提 `IsLocallyFiniteMeasure ν` 对 \(\nu=\texttt{multHaar}\)（作为 \(\mathbb R\) 上的测度）不成立：\(\texttt{multHaar}((0,\varepsilon))=\mathrm{vol}((-\infty,\log\varepsilon))=\infty\)，而 \(0\) 的任一邻域都包含某个 \((0,\varepsilon)\)。Lean：`ATNP/Physics/StrongContinuity.lean :: multHaar_Ioo_zero_eq_top`、`not_isLocallyFiniteMeasure_multHaar`。所以先在 \(L^2(\mathbb R,du)\) 上证明，再经酉同构 \(V\)（`logCoordEquiv`）搬回：\(t\mapsto U_tf=V^{-1}(T_t(Vf))\) 是连续映射 \(V^{-1}\) 与连续映射 \(t\mapsto T_t(Vf)\) 的复合。

### 3.2 生成元：定义与已证性质

抽象接口 `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup`：有界算子族 \(U_t\)，满足 \(U_0=I\)、\(U_{t+s}=U_tU_s\)、\(\langle U_tv,w\rangle=\langle v,U_{-t}w\rangle\)、\(t\mapsto U_tv\) 连续。这是一组**性质**；平移群与缩放群的实例 `translationGroup`、`dilationGroup` 的每个字段都由已证定理填充（`translation_add`、`inner_translation`、`continuous_translation_apply` 等），不是假设。

生成元 `generator`（类型 `E →ₗ.[ℂ] E`，即 Mathlib `LinearPMap`）：
\[
D(H)=\Big\{v:\ \lim_{t\to0,\,t\ne0}\frac{U_tv-v}{t}\ \text{存在}\Big\},\qquad Hv=i\lim_{t\to0}\frac{U_tv-v}{t}.
\]
与本月约定 \(U_t=e^{-itH}\) 一致：形式上 \(\frac{d}{dt}U_tv|_{t=0}=-iHv\)（`tendsto_diffQuot_generator`：差商 \(\to-iHv\)）。

| 性质 | 状态 | Lean（`ATNP/Physics/StoneGenerator.lean`） |
|---|---|---|
| \(D(H)\) 是子空间，\(H\) 线性 | 已证 | `StronglyContinuousUnitaryGroup.domain`、`derivative`、`generator` |
| 差商 \(\to w\) 蕴含 \(v\in D(H)\) 且 \(Hv=iw\) | 已证 | `StronglyContinuousUnitaryGroup.generator_eq_of_tendsto` |
| **对称**：\(\langle Hv,w\rangle=\langle v,Hw\rangle\)（\(v,w\in D(H)\)） | 已证 | `StronglyContinuousUnitaryGroup.generator_isFormalAdjoint`；`dilationGroup_generator_isFormalAdjoint` |
| Check：平凡群 \(U_t=I\) 的生成元在全空间上为 \(0\) | 已证 | `StronglyContinuousUnitaryGroup.generator_trivial` |
| \(D(H)\) 稠密 | **未证** | — |
| \(H\) 闭、自伴；\(U_t=e^{-itH}\) | **未证** | — |

对称性的证明：\(\big\langle\frac{U_tv-v}{t},w\big\rangle=-\big\langle v,\frac{U_{-t}w-w}{-t}\big\rangle\)（`inner_diffQuot`，只用 \(U_t^*=U_{-t}\)），取 \(t\to0\)：左边 \(\to\langle-iHv,w\rangle=i\langle Hv,w\rangle\)（Mathlib 内积第一个变元共轭线性），右边 \(\to-\langle v,-iHw\rangle=i\langle v,Hw\rangle\)。

### 3.3 形式生成元与自伴生成元

- **形式生成元** \(-i\,d/du\)（乘法坐标下 \(-i\,x\,d/dx\)）：一个微分表达式，没有指定定义域。本仓库**没有**证明 \(C_c^\infty(\mathbb R)\subseteq D(H)\)，也没有证明在其上 \(H=-i\,d/du\)；期望的 \(D(H)=H^1(\mathbb R)\) 未证（P19）。
- **生成元** `translationGroup.generator`、`dilationGroup.generator`：上面定义的 `LinearPMap`，对称性已证。
- **自伴生成元**：Stone 定理断言上述生成元稠定且自伴。Mathlib `v4.37.0` 没有 Stone 定理；本周只把这一结论写成**未证**的 `Prop` `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.StoneGeneratorStatement`（\(D(H)\) 稠密 \(\wedge\) `IsSelfAdjoint H`）。它不是公理，也没有对任何群证明；唯一用到它的定理 `generator_isClosed_of_stone` 把它作为显式假设。\(U_t=e^{-itH}\) 需要无界自伴算子的函数演算，Mathlib 没有，因此不写陈述（P18）。

**Week03 审核后澄清（W4）。** 已证的只有**对称性** `LinearPMap.IsFormalAdjoint H H`：\(\langle Hv,w\rangle=\langle v,Hw\rangle\)，\(v,w\in D(H)\)。下面三步都**未证**，且依次依赖：

1. \(D(H)\) 稠密；
2. \(H\subseteq H^*\)：由对称性经 Mathlib `LinearPMap.IsFormalAdjoint.le_adjoint` 得到，但该定理的前提就是第 1 步的稠密性。在稠密性之前，`LinearPMap.adjoint` 取垃圾值，\(H\subseteq H^*\) 不能陈述为已证；
3. \(D(H^*)\subseteq D(H)\)，从而 \(H=H^*\)（自伴）。

对称不能代替自伴。具体定义域 \(D(H)=H^1(\mathbb R)\)、\(H\varphi=-i\varphi'\) 是另一项独立任务（P19）。\(U_t=e^{-itH}\) 需要无界函数演算，是 Mathlib 缺口（P20）；`StoneGeneratorStatement` 只含「稠定 ∧ 自伴」，不能称为「Stone 定理已形式化」。

## §4 Mellin–Fourier 桥接与阿代尔作用分层（W4）

### 4.1 约定

\((U_tf)(x)=f(e^{-t}x)\)，\((T_t\varphi)(u)=\varphi(u-t)\)，\(Vf=f\circ\exp\)。Mathlib：\(\mathcal F\varphi(\xi)=\int_{\mathbb R}e^{-2\pi iu\xi}\varphi(u)\,du\)（`Real.fourier_real_eq`，`Real.fourierChar_apply`），\(\mathcal Mf(s)=\int_0^\infty x^{s-1}f(x)\,dx\)。两者都是对任意 \(f:\mathbb R\to\mathbb C\) 定义的 Bochner 积分，积分不存在时值为 \(0\)。下面的恒等式都来自换元，两边同时存在或同时为 \(0\)，所以**不带可积性假设**。它们是函数层面的恒等式，不是 `Lp.fourierTransformₗᵢ` 上的算子等式。

### 4.2 缩放 ↔ 相位乘法

\[
\mathcal M(U_tf)(s)=\int_0^\infty x^{s-1}f(e^{-t}x)\,dx\overset{y=e^{-t}x}{=}(e^{-t})^{-s}\mathcal Mf(s)=e^{ts}\,\mathcal Mf(s).
\]
在 \(s=i\tau\) 上因子是 \(e^{it\tau}\)，模为 1；在 \(\operatorname{Re}s=\sigma\) 上模为 \(e^{t\sigma}\)，只有 \(\sigma=0\) 时是相位。

Lean：`ATNP/Physics/MellinDynamics.lean :: mellin_dilation`、`mellin_dilation_imagAxis`、`norm_mellin_dilation_imagAxis`（Mathlib `mellin_comp_mul_left`）。

### 4.3 \(\operatorname{Re}s=0\) 上 Mellin = 对数坐标 Fourier

Mathlib `mellin_eq_fourier`：\(\mathcal Mf(s)=\mathcal F\big(u\mapsto e^{-\sigma u}f(e^{-u})\big)\big(\tfrac{\operatorname{Im}s}{2\pi}\big)\)。取 \(s=i\tau\) 并作反射 \(u\mapsto-u\)：
\[
\mathcal Mf(i\tau)=\mathcal F\big(u\mapsto f(e^{-u})\big)\!\left(\tfrac{\tau}{2\pi}\right)=\mathcal F(Vf)\!\left(-\tfrac{\tau}{2\pi}\right).
\]
平移：\(\mathcal F(T_t\varphi)(\xi)=e^{-2\pi it\xi}\mathcal F\varphi(\xi)\)（Lebesgue 平移不变，`MeasureTheory.integral_add_right_eq_self`）。

Lean：`ATNP/Physics/MellinDynamics.lean :: mellin_imagAxis_eq_fourier`、`fourier_comp_neg`、`mellin_imagAxis_eq_fourier_logCoord`、`fourier_translate`、`norm_fourier_translate`。

**一致性核对。** \((U_tf)\circ\exp=(Vf)(\cdot-t)\)，所以 \(\mathcal M(U_tf)(i\tau)=e^{-2\pi it(-\tau/2\pi)}\mathcal F(Vf)(-\tau/2\pi)=e^{it\tau}\mathcal Mf(i\tau)\)，与 4.2 一致。

**形式对应，不是定理。** \(e^{-2\pi it\xi}=e^{-it(2\pi\xi)}\) 与 \(U_t=e^{-itH}\) 对照，形式上 \(H\leftrightarrow2\pi\xi\)；在 Mellin 变量 \(\xi=-\tau/2\pi\) 下 \(H\leftrightarrow-\tau\)。把它变成定理需要：\(L^2\) 层面 Fourier 酉共轭（P21），以及生成元与乘法算子相等（P18）。

### 4.4 临界线扭转

\[
\mathcal M(x^{1/2}f)(i\tau)=\mathcal Mf(\tfrac12+i\tau),\qquad
\int_0^\infty|x^{1/2}f(x)|^2\,\frac{dx}{x}=\int_0^\infty|f(x)|^2\,dx .
\]
Lean：`ATNP/Physics/MellinDynamics.lean :: mellin_sqrt_twist`（Mathlib `mellin_cpow_smul`）、`lintegral_sqrt_twist`（`multHaar_eq_withDensity` + `lintegral_withDensity_eq_lintegral_mul`；对可测 \(f\)，以 \(\int^-\) 陈述，两边可同为 \(\infty\)）。

所以 \(f\mapsto x^{1/2}f\) 把 \(L^2((0,\infty),dx)\) 等距地送到 \(L^2((0,\infty),dx/x)\)，并把 \(\operatorname{Re}s=\tfrac12\) 上的 Mellin 值搬到 \(\operatorname{Re}s=0\)。这是变换恒等式，与 \(\zeta\) 的零点、算子的谱、RH 无关。

### 4.5 阿代尔作用的三层

| 层 | 对象 | 状态 |
|---|---|---|
| 1 | \(\mathbb A_{\mathbb Q}\) 上 \(\mathrm{scale}_c(a)=(c,1,1,\dots)\cdot a\)：实分量乘 \(c\)，\(p\)-进分量不变；\(\mathrm{scale}_1=\mathrm{id}\)，\(\mathrm{scale}_{cd}=\mathrm{scale}_c\circ\mathrm{scale}_d\) | 已构造、已证：`ATNP/Physics/AdelicScaling.lean :: adeleScale`、`adeleScale_fst`、`adeleScale_snd`、`adeleScale_one`、`adeleScale_mul` |
| 2 | 与对角 \(\mathbb Q\) 作用交换：\(\mathrm{scale}_c(q\cdot a)=q\cdot\mathrm{scale}_c(a)\)；\(\mathbb Q^\times\)-轨道送到轨道 | 已证：`adeleScale_smul`、`adeleScale_orbit`。这是作用下降到集合 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 的条件；商本身未构造 |
| 3 | 商上的拓扑、测度、\(L^2\)、幺正表示 | 未做（P14、P15、P17） |

第 1 层用 \(c\in\mathbb R\) 的乘法幺半群；\(c=0\) 时不是可逆作用，可逆的部分是 \(c\in\mathbb R^\times\)。本仓库没有证明 `adeleScale` 保测或保测度类（\(\mathbb A_{\mathbb Q}\) 上尚无测度），也没有定理把它和 \(L^2((0,\infty),dx/x)\) 上的 `dilation` 联系起来。
