# Strassen 张量谱：定义、对照与本项目的有限模型

第八个月第 2 周（W08-05、W08-06、W08-07）。日期：2026-12-19（实际执行）。

前置核验见 [`Week02_Precheck.md`](../../WeeklyReports/Month08/Week02_Precheck.md)；Lean 模块为 `ATNP/Tensor/ArithmeticTensorSpectrum.lean`。

**状态等级。** 本文对每条结论标注以下之一：

| 标注 | 含义 |
|---|---|
| **Lean 已证** | 本项目 Lean 定理，只依赖标准三公理，引用为 `文件 :: 声明` |
| **手写证明** | 本文给出完整论证，未形式化 |
| **文献，未核对** | 引自文献，本项目没有核对原文证明 |
| 外部声明已读 / 本项目机械核对 / 独立数学验证 | 只用于外部 `openai/math` 的材料，含义同第 1 周 |

本文的定义先于 Lean 写出；Lean 只实现其中 §1–§2 和 §6 的一部分，见 §8。

---

## 1. 对象（W08-05）

### 1.1 三阶张量

\(K\) 为域，\(\alpha,\beta,\gamma\) 为有限集。三阶张量是坐标数组
\[
T\in K^{\alpha}\otimes K^{\beta}\otimes K^{\gamma},\qquad T=(T_{abc})_{a\in\alpha,b\in\beta,c\in\gamma}.
\]
Lean：`Tensor3 K α β γ := α → β → γ → K`。三个张量因子称为三「方」。

### 1.2 限制

\(S\in K^{\alpha'}\otimes K^{\beta'}\otimes K^{\gamma'}\)，\(T\in K^{\alpha}\otimes K^{\beta}\otimes K^{\gamma}\)。称 \(S\le T\)（\(S\) 是 \(T\) 的限制），若存在矩阵 \(A\in K^{\alpha'\times\alpha}\)、\(B\in K^{\beta'\times\beta}\)、\(C\in K^{\gamma'\times\gamma}\) 使
\[
S=(A\otimes B\otimes C)\,T,\qquad S_{ijk}=\sum_{a,b,c}A_{ia}B_{jb}C_{kc}T_{abc}.
\]
Lean：`mode₁/₂/₃`（单方作用）与 `Restricts S T`。\(\le\) 是预序（**Lean 已证**：`Restricts.refl`、`Restricts.trans`）。不同格式之间可以比较，因此 \(\le\) 不是偏序；同构张量互为限制。

### 1.3 张量积与直和

- **张量积**（Kronecker）：\(T\otimes T'\in K^{\alpha\times\alpha'}\otimes K^{\beta\times\beta'}\otimes K^{\gamma\times\gamma'}\)，\((T\otimes T')_{(a,a'),(b,b'),(c,c')}=T_{abc}T'_{a'b'c'}\)。注意这是**逐方**的积，三方仍是三方，不是六阶张量。
- **直和**：\(T\oplus T'\in K^{\alpha\sqcup\alpha'}\otimes K^{\beta\sqcup\beta'}\otimes K^{\gamma\sqcup\gamma'}\)，在 \(\alpha\times\beta\times\gamma\) 块上为 \(T\)，在 \(\alpha'\times\beta'\times\gamma'\) 块上为 \(T'\)，其余为 0。

本周 Lean **没有**定义这两个运算（任务单 §2「不做」）。

### 1.4 单位张量与具体张量

- 单位张量 \(\langle r\rangle=\sum_{i<r}e_i\otimes e_i\otimes e_i\)。Lean：`unitTensor K (Fin r)`。\(\langle1\rangle\) 是张量积的单位；\(\langle r\rangle\oplus\langle s\rangle\cong\langle r+s\rangle\)，\(\langle r\rangle\otimes\langle s\rangle\cong\langle rs\rangle\)。
- 简单张量 \(u\otimes v\otimes w\)。Lean：`simpleTensor u v w`。
- \(\langle2\rangle\)（GHZ 张量）：非简单。
- W 张量 \(W=e_1\otimes e_0\otimes e_0+e_0\otimes e_1\otimes e_0+e_0\otimes e_0\otimes e_1\)。Lean：`wTensor K`。非简单。

## 2. 五种「秩」（W08-05）

| 名称 | 定义 | 与限制的关系 | 张量积 / 直和 |
|---|---|---|---|
| 矩阵秩（展平秩）\(\mathrm{rk}_i(T)\) | 第 \(i\) 方对其余两方的展平矩阵的秩，例如 \(\mathrm{rk}_1(T)=\operatorname{rank}\big(T_{a,(b,c)}\big)\) | 单调（**Lean 已证**） | 乘法、可加（**手写证明** §6.3） |
| 张量秩 \(\mathrm R(T)\) | \(\min\{r:T\le\langle r\rangle\}\)，即最少的简单张量之和 | 单调（**Lean 已证**） | 次乘、次可加；一般**不**乘法（§3.3） |
| 边界秩 \(\underline{\mathrm R}(T)\) | \(T\) 是秩 \(\le r\) 张量之极限（Zariski 闭包；\(K\) 无拓扑时用退化 \(T\unlhd\langle r\rangle\)）的最小 \(r\) | 单调 | 次乘、次可加 |
| 渐近秩 \(\tilde{\mathrm R}(T)\) | \(\lim_n\mathrm R(T^{\otimes n})^{1/n}\)（Fekete 引理保证极限存在） | 单调 | 次乘 |
| 渐近子秩 \(\tilde{\mathrm Q}(T)\) | \(\lim_n\mathrm Q(T^{\otimes n})^{1/n}\)，\(\mathrm Q(T)=\max\{r:\langle r\rangle\le T\}\) | 单调 | 超乘 |

一般有 \(\tilde{\mathrm Q}\le\tilde{\mathrm R}\le\underline{\mathrm R}\le\mathrm R\)，且 \(\mathrm{rk}_i\le\underline{\mathrm R}\)（**文献，未核对**；\(\mathrm{rk}_i\le\mathrm R\) 为 **Lean 已证**）。

本周 Lean 只定义了第一、二行。**边界秩、渐近秩、子秩均未定义，不出现在任何 Lean 陈述中。**

## 3. 谱点（W08-06）

### 3.1 定义

设 \(\mathcal T(K)\) 为所有三阶张量（所有有限格式）。Strassen 渐近谱 \(\Delta(K)\) 是满足下列六条的函数 \(f:\mathcal T(K)\to\mathbb R_{\ge0}\) 的集合：

1. 非负：\(f(T)\ge0\)；
2. 零：\(f(0)=0\)；
3. 归一：\(f(\langle1\rangle)=1\)；
4. 单调：\(S\le T\Rightarrow f(S)\le f(T)\)；
5. 乘法：\(f(T\otimes T')=f(T)f(T')\)；
6. 直和可加：\(f(T\oplus T')=f(T)+f(T')\)。

由 3、6 得 \(f(\langle r\rangle)=r\)；由 4 得 \(f\) 在同构下不变。元素称为**谱点**。

（Strassen, *J. reine angew. Math.* 384 (1988)；**文献，未核对**。）

### 3.2 对偶定理

\[
\tilde{\mathrm R}(T)=\max_{f\in\Delta(K)}f(T),\qquad\tilde{\mathrm Q}(T)=\min_{f\in\Delta(K)}f(T).
\]
（Strassen 1988；**文献，未核对**。）本项目不使用。

### 3.3 已知谱点与非谱点

| 函数 | 是否谱点 | 依据 |
|---|---|---|
| 展平秩 \(\mathrm{rk}_1,\mathrm{rk}_2,\mathrm{rk}_3\)（Strassen 的 gauge points） | 是，任意域 | §6.3 **手写证明**；Lean 只证了 1–4 |
| 量子泛函 \(F^\theta\)（\(\theta\) 为三方上的概率向量） | 是，\(K=\mathbb C\) | Christandl–Vrana–Zuiddam, STOC 2018；**文献，未核对** |
| 支撑泛函 \(\zeta^\theta\) | 只在 oblique 张量类上是谱点 | Strassen 1991；**文献，未核对** |
| 张量秩 \(\mathrm R\) | **否** | 不乘法：\(\mathrm R(W)=3\)，\(\mathrm R(W\otimes W)\le8<9\)（Christandl–Jensen–Zuiddam 2018；Chen–Friedland 2018 称 \(=8\)）。**文献，未核对** |
| 边界秩 \(\underline{\mathrm R}\) | **否** | 直和不可加（Schönhage 1981 的例子）；**文献，未核对** |

### 3.4 对数谱点

外部 `Scaled p` 的右支是 \(p=a\log_2\varphi\)，其中 \(\varphi\) 为谱点、\(a>0\)（前置核验 §2.4）。本文称这样的 \(p\) 为**对数谱点**。它满足：\(p(T\otimes T')=p(T)+p(T')\)；单调；\(p(\langle r\rangle)=a\log_2r\)。直和律**不是**加法，而是
\[
p(T\oplus T')=a\log_2\!\big(2^{p(T)/a}+2^{p(T')/a}\big),
\]
即外部 ERH 价格公理中的 `soft (W s)`（\(a=W(s)\)，自然对数版本）。

### 3.5 底域

| | 本项目（本周） | 外部 ERH 价格 | 量子泛函 |
|---|---|---|---|
| 底域 | 任意域 \(K\)（Lean 中 `[Field K]`） | 任意域，配一个绝对值 \(v\)；成为谱点只在平凡 \(v\) 下（前置核验 §3） | \(\mathbb C\) |
| 已知谱点的适用范围 | 展平秩：任意域 | 平凡绝对值、任意域 | 只在 \(\mathbb C\) 上构造（**文献，未核对**） |

本周的所有 Lean 定理对任意域成立，因此不涉及底域差异。外部下界在 \(\mathbb Z/q\) 上取 \(J\) 时经 `toTensorPrice` 换到非数域（前置核验 §1.2，外部声明已读）。

## 4. 外部两种价格与谱点（W08-06）

细节见前置核验 §1–§3，这里只给结论。

| 外部对象 | 本文分类 | 状态 |
|---|---|---|
| ERH 价格 `Price W (trivAV K)` | 对每个有限位点集 \(s\)（\(W(s)>0\)），\(p_s/\ln2\) 是对数谱点（\(a=W(s)\)）；整体是一族对数谱点，**本身不是谱点** | 外部声明已读：`ERH/SpectralPrice/TensorPrice.lean :: Price.toRates`；本项目机械核对：声明与证明文本存在；独立数学验证：**无** |
| ERH 价格，非平凡绝对值（\(p\)-进局部价格） | 只对整核单调；不是谱点，也不经 `toRates` | 本项目机械核对：`ERH/Price/Defs.lean :: FlexPrice.mono_kernel` 的陈述 |
| Schanuel 张量价格 `Price K S` | 宽度归一后为对数谱点（`Scaled`） | 外部声明已读：`ERH/TensorRate/FullWidth.lean :: Full.scaled`、`Full.rates`；独立数学验证：**无** |
| `ColdPrice K` | ERH 价格的特例，同第一行 | 外部声明已读 |

外部的放置张量（`Layout`）允许一个位点上有多条腿，三阶张量是其特例（每个位点一条腿、三个位点）。本项目的 `Tensor3` **不**等同于外部的 `Obj K S`，两者之间本周没有建立任何映射。

反方向（每个谱点是否来自某个几何价格）外部不声称，本项目不讨论（`IndependentVerification.md` §10 第 2 条，仍开放）。

## 5. 依赖层次（审核四.2）

| 层 | 本项目（本周） | 外部材料 |
|---|---|---|
| 文件导入层 | `scripts/Month08DependencyAudit.lean` 第 1 层：`ArithmeticTensorSpectrum` 的传递导入闭包中没有其他 `ATNP` 模块，没有 L 级数 / ζ 模块 | 前置核验 §1.4（文件级闭包） |
| 声明调用层 | 同脚本第 2 层：从本模块全部常量出发，沿类型与定义体（不进入定理证明） | 前置核验 §1.4 末：`toRates` 的调用位置，文本检索 |
| 证明依赖层 | 同脚本第 3 层：再沿定理证明（`.thmInfo`）；正向对照 `Matrix.rank_mul_le_left` 等确在其中 | **未做** |

外部材料只到前两层。文件导入闭包不是证明依赖闭包，本文不把二者混称。

## 6. 有限模型（W08-07）

### 6.1 命名

本周的 Lean 对象统称为「**三阶有限维张量的有限模型**」。它不是 Strassen 渐近谱，也不是渐近谱的任何截断：渐近谱是 \(\mathcal T(K)\) 上满足 §3.1 的**全部**函数的集合，而本模型只研究几个具体函数，并只证明了其中部分公理。

**适用范围（第 2 周审核后修订，2026-12-19）。** 本模型只处理有限指标类型。`tensorRank` 与 `flatRank₁/₂/₃` 的定义显式要求 `[Finite α] [Finite β] [Finite γ]`，对无限指标类型不定义。修订前 `tensorRank` 不带有限性参数，无限指标时 \(\{r:T\le\langle r\rangle\}\) 可能为空而 `sInf ∅ = 0`，定义失去「最少简单项数」的含义（审核三、四.1）。有限维定理不受影响。

### 6.2 测量与对照

- **测量**：三个展平秩 \(\mathrm{rk}_1,\mathrm{rk}_2,\mathrm{rk}_3\)。Lean：`flatRank₁/₂/₃`。\(\mathrm{rk}_2,\mathrm{rk}_3\) 由循环换方 `rotate` 化为 \(\mathrm{rk}_1\)。
- **对照**：张量秩 \(\mathrm R\)。Lean：`tensorRank`，定义为 \(\inf\{r:T\le\langle r\rangle\}\)，与测量**分别定义**，二者之间只有已证的不等式 \(\mathrm{rk}_i\le\mathrm R\)。

### 6.3 展平秩是谱点：手写证明

（**手写证明**，经典事实。Lean 只完成 1–4，见 §8。）以 \(\mathrm{rk}_1\) 为例，记 \(M_T=(T_{a,(b,c)})\in K^{\alpha\times(\beta\times\gamma)}\)。

1. 非负、零：\(\operatorname{rank}\ge0\)，\(\operatorname{rank}0=0\)。
2. 归一：\(M_{\langle1\rangle}=(1)\)，秩 1。
3. 单调：\(M_{(A\otimes B\otimes C)T}=A\,M_T\,(B\otimes C)^{\top}\)，秩不增。
4. 乘法：重排列指标 \(((b,b'),(c,c'))\leftrightarrow((b,c),(b',c'))\) 后 \(M_{T\otimes T'}=M_T\otimes_{\mathrm{Kr}}M_{T'}\)。写 \(M_T=P\,\mathrm{diag}(I_r,0)\,Q\)（\(P,Q\) 可逆），则 \(M_T\otimes M_{T'}=(P\otimes P')\,\mathrm{diag}(I_r,0)\otimes\mathrm{diag}(I_{r'},0)\,(Q\otimes Q')\)，中间矩阵是秩 \(rr'\) 的 0/1 对角阵，两侧可逆，故秩为 \(rr'\)。
5. 直和可加：\(M_{T\oplus T'}\) 的行为 \(\alpha\sqcup\alpha'\)；行 \(\alpha\) 只在列 \(\beta\times\gamma\) 上非零，行 \(\alpha'\) 只在列 \(\beta'\times\gamma'\) 上非零，其余列全零。删去零列后是分块对角阵 \(\mathrm{diag}(M_T,M_{T'})\)，秩为和。

故 \(\mathrm{rk}_i\in\Delta(K)\)。Mathlib v4.37.0 没有 `Matrix.rank` 的 Kronecker 乘积公式和分块对角公式，第 4、5 条本周未形式化（P37）。

### 6.4 计算

| 张量 | \(\mathrm{rk}_1,\mathrm{rk}_2,\mathrm{rk}_3\) | \(\mathrm R\) | 状态 |
|---|---|---|---|
| \(0\) | \(0,0,0\) | 0 | **Lean 已证**：`flatRank₁_zero`（及 ₂、₃）、`tensorRank_zero` |
| 简单 \(u\otimes v\otimes w\) | \(\le1\)（\(\mathrm{rk}_1\)） | \(\le1\) | **Lean 已证**：`flatRank₁_simpleTensor_le`、`tensorRank_simpleTensor_le` |
| \(\langle r\rangle\) | \(r,r,r\) | \(r\) | **Lean 已证**：`flatRank₁_unitTensor`（及 ₂、₃）、`tensorRank_unitTensor` |
| \(\langle2\rangle\)（GHZ） | \(2,2,2\) | 2；不是任何简单张量的限制 | **Lean 已证**：`tensorRank_unitTensor 2`、`not_restricts_unitTensor_two_simpleTensor` |
| \(W\) | \(2,2,2\) | \(2\le\mathrm R(W)\le3\) | **Lean 已证**：`flatRank₁_wTensor`（及 ₂、₃）、`two_le_tensorRank_wTensor`、`tensorRank_wTensor_le_three` |
| \(W\) | — | \(\mathrm R(W)=3\)，\(\underline{\mathrm R}(W)=2\)，\(\tilde{\mathrm R}(W)=2\) | \(\mathrm R=3\)、\(\underline{\mathrm R}=2\)：**文献，未核对**。\(\tilde{\mathrm R}(W)=2\)：由 \(\underline{\mathrm R}(W)=2\) 与 \(\mathrm{rk}_1\) 乘法（§6.3）**手写**推出，依赖前者 |

\(W\) 与 \(\langle2\rangle\) 的三个展平秩相同。因此展平秩**不能**区分二者；能区分的是张量秩（\(3\) 对 \(2\)，文献），以及谱中的其他点（例如量子泛函，文献）。这说明有限模型中的三个测量远不足以刻画渐近谱。

### 6.5 简单 / 非简单的比较

\(\langle2\rangle\le T\) 蕴含 \(\mathrm{rk}_1(T)\ge2\)，而简单张量 \(\mathrm{rk}_1\le1\)，故 \(\langle2\rangle\) 不是简单张量的限制。这是用测量（单调性 + 归一）得到障碍的最小例子，也是谱点在本项目中的唯一「用法」：给出限制的否定。

## 7. 三分回答（审核五「结束时」）

| 对象 | 本项目的分类 | 已证（Lean） | 未证 |
|---|---|---|---|
| \(\mathrm{rk}_1,\mathrm{rk}_2,\mathrm{rk}_3\)（`flatRank₁/₂/₃`） | **部分公理函数** | 非负（取值 \(\mathbb N\)）、零、\(\langle r\rangle\mapsto r\)（含归一）、单调 | 乘法、直和可加（数学上成立，§6.3 手写证明） |
| \(\mathrm R\)（`tensorRank`） | **部分公理函数**，且数学上**不是**谱点 | 非负、零、\(\langle r\rangle\mapsto r\)、单调 | 乘法不成立（\(W\otimes W\)，文献）；直和可加一般也不成立（Shitov 2019 否定 Strassen 直和猜想）。均为**文献，未核对** |
| 对数谱点 | 本项目**没有**这样的对象 | — | — |
| 谱点 | 本项目**没有**在 Lean 中证明全部六条公理的对象 | — | — |

结论：本项目定义的测量（展平秩）**是**「仅满足部分谱点公理的函数」。它在数学上是 Strassen 谱点（手写证明，不是 Lean 定理），但本项目**不**称其为谱点，直到第 5、6 条形式化。它**不是**谱点的对数，也不是外部意义下的价格。

## 8. Lean 覆盖范围

`ATNP/Tensor/ArithmeticTensorSpectrum.lean`，只导入 `Mathlib.LinearAlgebra.Matrix.Rank`。

| 内容 | 声明 |
|---|---|
| 定义 | `Tensor3`、`mode₁/₂/₃`、`Restricts`、`rotate`、`flat₁`、`liftMode₂/₃`、`flatRank₁/₂/₃`、`unitTensor`、`tensorRank`、`simpleTensor`、`wTensor` |
| 预序 | `Restricts.refl`、`Restricts.trans`、`Restricts.rotate` |
| 测量的公理 1–4 | `flatRank₁_zero`、`flatRank₁_le_of_restricts`（及 ₂、₃）、`flatRank₁_unitTensor`（及 ₂、₃） |
| 张量秩 | `exists_restricts_unitTensor`（有限）、`tensorRank_le_of_restricts`、`flatRank₁_le_tensorRank`（及 ₂、₃）、`restricts_unitTensor_iff`、`tensorRank_unitTensor`、`tensorRank_zero` |
| 例子 | §6.4 表 |

没有 `axiom`、`sorry`、`native_decide`、`structure`、`class`；没有把任何谱点公理作为假设字段。全部常量只依赖 `propext`、`Classical.choice`、`Quot.sound`（`scripts/Month08AxiomsAll.lean`）。

## 9. 不声称

- 不声称本项目构造了 Strassen 渐近谱或其中的点；不声称展平秩在 Lean 中是谱点。
- 不声称外部价格 → 谱点的定理已由本项目复核：外部声称，本项目未复核。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵；本周的展平秩、张量秩与第七个月的 \(\Delta I\)、\(e\) 之间不假定任何映射。
- 不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
