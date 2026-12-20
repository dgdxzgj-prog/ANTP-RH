# 子式权重与张量多重性（第九个月第 3 周，主线 A，P56）

计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §四（W09-10 至 W09-14）；任务单 [`Month09_Week03.md`](../../MonthlyPlans/Month09_Week03.md)。日期 2026-12-20。Lean：`ATNP/Tensor/TensorMultiplicity.lean`（张量层；只导入冻结模块 `ATNP.Tensor.ArithmeticTensorSpectrum` 与 3 个 Mathlib 模块；不导入 `ATNP.NumberTheory.*`）。下文 Lean 声明一律写 `TensorMultiplicity.lean :: 声明名`。

**一句话结论。** 本周定义了一个真正的张量测量候选——展平矩阵的**子式权重**——并证明：(1) 它在整数限制下单调；(2) 它恰好控制展平秩的模 \(p\) 下降：模 \(p\) 展平秩严格小于 \(\mathbb Q\) 上的展平秩，当且仅当 \(p\) 整除全部 \(r\times r\) 子式（\(r\) 为 \(\mathbb Q\) 上的秩）。这是计划第 4 周的候选 1，本周提前证明；它**不经过 Frobenius 或 Dwork**，是否满足 Gate C 在月末判断。`DivWeightGE`（第 2 周的内容权重）没有被改名为多重性，它与本周的对象无关。

---

## 1. 对象与约定

| 对象 | 定义 | Lean |
|---|---|---|
| 整数三阶张量 | \(T:\alpha\times\beta\times\gamma\to\mathbb Z\)，指标集有限 | `Tensor3 ℤ α β γ`（冻结模块中的类型，未修改） |
| 三个整数展平 | \(\flat_1T\in\mathbb Z^{\alpha\times(\beta\times\gamma)}\)，\(\flat_2T\in\mathbb Z^{\beta\times(\gamma\times\alpha)}\)，\(\flat_3T\in\mathbb Z^{\gamma\times(\alpha\times\beta)}\) | `iflat₁`、`iflat₂`、`iflat₃`；第二、三个与冻结的 `flatRank₂ = flatRank₁ ∘ rotate`、`flatRank₃ = flatRank₁ ∘ rotate²` 约定一致 |
| 铸造到域 | \(T\mapsto(T_{abc}\bmod p)\) 或 \(T\mapsto T\in\mathbb Q\) | `castT K T` |
| 展平秩 | 冻结的 `flatRank₁/₂/₃`（要求 `[Field K]`） | `flatRank₁_castT`：`flatRank₁ (castT K T)` 就是 `iflat₁ T` 映到 `K` 后的矩阵秩（`rfl`） |
| 整数限制 | \(S=(A\otimes B\otimes C)T\)，\(A,B,C\) 整数矩阵 | `iRestrict`、`IntRestricts` |

冻结模块中的 `Tensor3` 节要求域，所以整数张量只能经铸造进入展平秩；本周的整数展平与铸造是新定义，不改冻结模块。

## 2. 子式权重的定义与退化情形

**数学定义.** 对整数矩阵 \(M\)、素数 \(p\)、\(r\ge0\)：
\[
w_p^{(r)}(M)\;=\;\min\{\,v_p(\det M_{I,J})\;:\;|I|=|J|=r\,\}\in\mathbb N\cup\{\infty\},
\]
约定 \(v_p(0)=\infty\)、\(\min\varnothing=\infty\)。它就是第 \(r\) 个行列式因子 \(d_r(M)=\gcd\{r\times r\text{ 子式}\}\) 的 \(p\)-进赋值。

**Lean 中的表述：子式权重的整除谓词表达.** Lean 只形式化了下面的整除谓词及其性质，**没有**构造取值于 \(\mathbb N\cup\{\infty\}\) 的数值函数 \(w_p^{(r)}\)；本文中凡写 \(w_p^{(r)}\ge k\) 处，Lean 对象都是谓词 `MinorDvd (p^k) r`（第 3 周审核修订）。Mathlib 约定 `padicValInt p 0 = 0`，与 \(v_p(0)=\infty\) 冲突，所以不用数值赋值，而用谓词
\[
\texttt{MinorDvd}\;d\;r\;M\;:\iff\;\forall f:\mathrm{Fin}\,r\to m,\;\forall g:\mathrm{Fin}\,r\to n,\;d\mid\det M_{f,g}.
\]
于是 \(w_p^{(r)}(M)\ge k\iff\) `MinorDvd (p^k) r M`。子式按函数 \(f,g\) 取行、列，允许重复：重复行或列的子式为 0（\(v_p=\infty\)），不影响最小值；行、列次序只改变符号。所以这与按 \(r\) 元子集取子式等价。

| 情形 | 结果 | Lean |
|---|---|---|
| \(w=\infty\)（全部 \(r\times r\) 子式为 0） | `MinorDvd 0 r M` \(\iff\) 对一切 \(k\)，`MinorDvd (p^k) r M`（\(p>1\)） | `minorDvd_zero_iff`、`minorDvd_zero_iff_forall_pow` |
| \(r=0\) | 唯一的空子式等于 1，\(w=0\)；`MinorDvd d 0 M ↔ d ∣ 1` | `minorDvd_size_zero_iff` |
| \(r\) 大于行数 | 每个子式都有重复行，\(w=\infty\)，谓词空真 | `minorDvd_of_card_lt` |
| \(r\) 大于列数 | 同上（转置后用上一行） | `MinorDvd.transpose` + `minorDvd_of_card_lt` |
| 空指标集，\(r\ge1\) | 同「\(r\) 大于行数」 | `minorDvd_of_card_lt` |
| \(d=0\) | 「全部子式为 0」 | `minorDvd_zero_iff` |
| \(p\) 不是素数 | 谓词对任意整数 \(d\) 有定义；与秩的联系（§4）要求 `[Fact p.Prime]` | — |
| 对 \(d\) 单调 | \(e\mid d\) 且 `MinorDvd d` ⇒ `MinorDvd e` | `MinorDvd.dvd` |
| 对 \(r\) 单调 | \(w^{(r+1)}\ge w^{(r)}\)（Laplace 展开） | `MinorDvd.succ`、`MinorDvd.mono` |
| 子矩阵 | 子矩阵的子式是原矩阵的子式 | `MinorDvd.submatrix` |
| 重新标号 | 行、列的双射重排不改变谓词 | `minorDvd_submatrix_equiv_iff` |

**与内容权重的区别.** 元素全被 \(d\) 整除 ⇒ 每个 \(r\times r\) 子式被 \(d^r\) 整除（`minorDvd_pow_of_dvd_entries`）。反之不成立：全 1 矩阵（\(r\ge2\)）的全部子式为 0，却没有元素被任何素数整除（`minorDvd_zero_ones`、`not_natCast_dvd_one`）。所以子式权重不是第 2 周 `DivWeightGE` 的改名，二者一般没有反向关系。

## 3. Cauchy–Binet 下的行为

Mathlib v4.37.0 只有方阵的 `Matrix.det_mul`，没有长方形矩阵的 Cauchy–Binet。本周证明了它的**未求和形式**（按函数而不是按递增子集求和）：

\[
\det(XY)=\sum_{f:\mathrm{Fin}\,r\to n}\Bigl(\prod_iY_{f(i),i}\Bigr)\det X_{\cdot,f},\qquad X\in R^{r\times n},\;Y\in R^{n\times r}
\]
（`det_mul_eq_sum_fun`，任意交换环；证明用行列式的多重线性 `Matrix.detRowAlternating`、`MultilinearMap.map_sum`、`map_smul_univ`）。按递增子集合并、得到 \(\sum_S\det X_{\cdot S}\det Y_{S\cdot}\) 的标准形式**没有证明**（P58）；整除性只需要未求和形式。

**推论（Lean）.**

| 结论 | Lean |
|---|---|
| \((XY)_{f,g}=X_{f,\cdot}\,Y_{\cdot,g}\) | `submatrix_mul_submatrix` |
| \(w^{(r)}(XY)\ge w^{(r)}(X)\)，\(w^{(r)}(XY)\ge w^{(r)}(Y)\)（整数矩阵） | `MinorDvd.mul_right`、`MinorDvd.mul_left`（经转置） |
| \(w^{(r)}(XMY)\ge w^{(r)}(M)\) | `MinorDvd.mul_mul` |
| 展平的限制公式：\(\flat_1((A\otimes B\otimes C)T)=A\,\flat_1T\,(B\otimes C)^{\mathsf T}\)，另两个展平同理 | `iflat₁_iRestrict`、`iflat₂_iRestrict`、`iflat₃_iRestrict` |
| **子式权重在整数限制下单调**：\(S\le_{\mathbb Z}T\) ⇒ \(w^{(r)}(\flat_iS)\ge w^{(r)}(\flat_iT)\)，\(i=1,2,3\) | `IntRestricts.minorDvd₁/₂/₃` |

于是若 \(S\le_{\mathbb Z}T\) 且 \(T\le_{\mathbb Z}S\)（例如经 \(\mathrm{GL}(\mathbb Z)\) 变换），二者的子式权重相等。注意方向：限制只能**增大**子式权重（变得更可整除），不能减小。乘积的上界（\(w(XY)\le\cdots\)）一般不成立，本周不陈述。

## 4. 子式权重控制什么：模 \(p\) 秩

**域上的秩判据（Lean）.** 对域 \(K\) 上的矩阵 \(A\)：\(r\le\mathrm{rank}\,A\) 当且仅当存在非零的 \(r\times r\) 子式（`le_rank_iff_exists_det_ne_zero`）；等价地 \(\mathrm{rank}\,A<r\) 当且仅当全部 \(r\times r\) 子式为 0（`rank_lt_iff_det_eq_zero`）。证明：取 \(r\) 个线性无关的行（`exists_linearIndependent_rows`，经 `exists_linearIndependent'`），再在转置中取 \(r\) 个线性无关的列，得到可逆子矩阵；反向用 `rank_submatrix_le` 与可逆矩阵的秩。

**模 \(p\) 与 \(\mathbb Q\)（Lean）.** 对整数矩阵 \(M\) 与素数 \(p\)：

| 结论 | Lean |
|---|---|
| \(\mathrm{rank}_{\mathbb F_p}M<r\iff\) `MinorDvd p r M` \(\iff w_p^{(r)}(M)\ge1\) | `rank_map_zmod_lt_iff` |
| \(\mathrm{rank}_{\mathbb Q}M<r\iff\) `MinorDvd 0 r M` | `rank_map_rat_lt_iff` |
| \(\mathrm{rank}_{\mathbb F_p}M\le\mathrm{rank}_{\mathbb Q}M\) | `rank_map_zmod_le_rank_map_rat` |
| **局部整除 ⇔ 秩下降**：\(\mathrm{rank}_{\mathbb F_p}M<\mathrm{rank}_{\mathbb Q}M=r\iff p\) 整除全部 \(r\times r\) 子式 | `rank_map_zmod_lt_rank_map_rat_iff` |
| 三个展平秩的同一结论 | `flatRank₁/₂/₃_castT_zmod_lt_iff`、`flatRank₁/₂/₃_castT_zmod_le`、`flatRank₁/₂/₃_castT_zmod_lt_iff_minorDvd` |

**与限制的关系（第 3 周审核修订）.** 整数限制保持**固定阶数 \(r\)** 的子式整除条件：若 \(T\) 的展平的 \(r\times r\) 子式全被 \(p\) 整除，则 \(S\le_{\mathbb Z}T\) 的也是（§3）。若限制同时改变了 \(\mathbb Q\) 上的秩，则不能仅凭该固定阶数条件断言 \(S\) 相对于自身 \(\mathbb Q\) 秩仍发生模 \(p\) 秩下降。例：\(T=I_2\)，\(S=\mathrm{diag}(1,0)=\mathrm{diag}(1,0)\cdot I_2\)；`MinorDvd p 2 S` 成立（二阶子式为 0），但 \(\mathrm{rank}_{\mathbb Q}S=\mathrm{rank}_{\mathbb F_p}S=1\)，没有下降。这也与冻结的 `flatRank₁_le_of_restricts`（域上限制单调）是两回事。

**它判断了什么、没判断什么.**

- 审核要求「判断是否能控制秩或其他已有测量」：能。子式权重是否 \(\ge1\) 精确决定模 \(p\) 展平秩相对 \(\mathbb Q\) 展平秩的下降；整个模 \(p\) 秩序列由「哪些 \(r\) 满足 \(w_p^{(r)}\ge1\)」决定。
- \(w_p^{(r)}\ge2\) 等更高的值，模 \(p\) 秩看不到。手写（标准结论，未在 Lean 中核对）：\(w_p^{(r)}(M)=\sum_{i\le r}v_p(e_i)\)，\(e_i\) 为 Smith 标准形的不变因子；所以更高的值对应 \(\mathbb Z/p^k\) 上的模结构，而不是某个域上的秩。
- 对张量秩 `tensorRank`、Strassen 谱点：没有结论。展平秩仍只是「部分公理函数」（P37 未解决），本周不把它称为谱点。

## 5. 标签空间与数字位编码（W09-10）

| 内容 | 结论 | 状态 |
|---|---|---|
| 编码 | \(m=\sum_{j=0}^{r}a_jp^j\)，\(0\le a_j<p\)，定义域 \(\{0,\dots,p-1\}^{r+1}\)，值域 \(\{0,\dots,p^{r+1}-1\}\) | Lean：`digitEncode p r : (Fin (r+1) → Fin p) ≃ Fin (p^(r+1))`（Mathlib `finFunctionFinEquiv`），`digitEncode_val` |
| 单射（实为双射） | 是 | Lean：`digitEncode_injective` |
| 去掉 \(a_j<p\) 的约束 | 碰撞：\((p,0)\) 与 \((0,1)\) 都编码为 \(p\) | Lean：`digit_collision` |
| \(r=0\) | 只有一位，\(\mathrm{Fin}\,p\simeq\mathrm{Fin}\,p\)；没有进位，编码不携带多位信息 | 由定义 |
| \(a_j=0\) | 允许；前导零使不同长度的编码在数值上重合，所以长度 \(r\) 必须固定 | 由定义 |
| 辅助素数的标签空间 | 每个辅助素数 \(p\) 一个标签空间 \(\mathrm{Fin}\,p^{r+1}\)；不同素数的标签空间是不交并 | 文档；辅助素数条件 `AuxPrimeCond` 在数论层，张量层不能导入（C8），所以张量层只把 \(p\) 当参数 |
| 与 Frobenius 迭代的对应 | \(x\mapsto x^p\) 在 \(\mathbb Z/p^{r+1}\) 上**不按位作用**（有进位）；第 1 周已证它在 \(r-1\) 步后稳定于 Teichmüller 代表元（`ATNP/NumberTheory/FrobeniusStructure.lean :: zmod_pow_iterate_succ`）。Legendre 公式 \(v_p(n!)=(n-s_p(n))/(p-1)\) 中出现数字和 \(s_p(n)\) | 文档，未进 Lean；张量层不使用 |

**结论.** 数字位给出带长度的单射标签，这是一个合法的标签空间；但它与本周的测量（子式权重、展平秩）没有逻辑联系——编码只决定指标集的名字，而测量对重新标号不变（`minorDvd_submatrix_equiv_iff`）。

## 6. 输入独立性（W09-11）

**数学条件.** 一族输入切片 \(v_1,\dots,v_k\)（某个展平的行）称为在域 \(K\) 上**独立**，若它们在 \(K\) 上线性无关；即 \(\mathrm{rank}_K\) 等于 \(k\)。另两种常见说法：支撑不交（直和，蕴含线性无关）；经限制可分离（存在限制把 \(T\) 送到单位张量 \(\langle k\rangle\)，蕴含展平秩 \(\ge k\)）。

**关键点：独立性依赖于域.** 在 \(\mathbb Q\) 上独立的整数输入，模 \(p\) 可以相关。例：\(v_1=(1,0)\)、\(v_2=(1,p)\)，\(\det=p\)。按 §4，这恰是「\(p\) 整除全部 \(r\times r\) 子式」的情形。所以「不同输入独立」必须写明在哪个域上，且：

- \(\mathbb Q\) 上的独立性**不**蕴含 \(\mathbb F_p\) 上的独立性；精确的障碍是 \(p\mid d_r\)（\(r\) 为输入个数）。
- \(\mathbb F_p\) 上的独立性蕴含 \(\mathbb Q\) 上的独立性（`rank_map_zmod_le_rank_map_rat`）。
- 对固定的整数输入，只有有限个素数破坏独立性：它们整除某个固定的非零 \(r\times r\) 子式 \(\Delta\)（手写；这正是计划第 4 周候选 2 的出发点，本周未形式化）。

**标签 / 插值构造满足吗.** 数字位标签是单射，所以不同标签对应的标准基向量在任何域上都线性无关——在「编码」这一层满足独立性。一旦输入切片带有整数系数（例如插值矩阵），独立性就回到上面的子式条件，需要逐个检查 \(p\nmid d_r\)。本周没有一个具体的插值构造需要检验。

## 7. 张量多重性（W09-12）：因子个数、展平秩与有效多重性

| 量 | 对 \(T=T_1\otimes\cdots\otimes T_k\) | 状态 |
|---|---|---|
| 因子个数 \(k\) | 组合量，不是测量 | — |
| 各因子的展平秩 | 若展平秩对张量积可乘（P37），\(\mathrm{rk}_i(T)=\prod_j\mathrm{rk}_i(T_j)\) | 手写成立（第八个月 `TensorSpectrum.md` §6.3）；Lean **未证**（Mathlib 无 Kronecker 积的秩公式）。**第 4 周：Lean 已证**（§11） |
| 有效多重性（模 \(p\)） | \(\mathrm{rk}_i(T\bmod p)\)；与 \(\mathbb Q\) 上的差由 §4 的子式条件精确刻画 | 对单个张量：Lean（§4）。对张量积：展平是 Kronecker 积，其子式一般**不是**因子子式的乘积；只有满秩方阵情形 \(\det(A\otimes B)=\det A^{n}\det B^{m}\)（手写） |

**本周的多重性定理是什么.** Lean 中的非平凡结论是「局部整除 ⇔ 展平秩下降」（§4）与「子式权重在整数限制下单调」（§3）。它们是**单个张量**上的测量结论，**不是**张量积上的多重性公式。张量积、直和下的子式权重（W09-13 的后两项）只有手写结论：

- 直和（分块对角）：手写，\(w_p^{(r)}(A\oplus B)=\min_{s+t=r}\bigl(w_p^{(s)}(A)+w_p^{(t)}(B)\bigr)\)（Smith 标准形的合并），\(\ge\) 方向来自广义 Laplace 展开。Lean 未证（P58）。
- 张量积：一般公式未知（P58）；只有满秩方阵的特例。

（第 4 周更新见 §11：直和的模 \(p\) 下降与张量积的秩、下降条件、子式整除上下界已在 Lean 中证明；精确 \(p\)-进公式手写。）

按计划 §4.4：**本周没有只证明「因子数量增加」**；证明的是单个张量的测量变化（秩下降）及其精确条件。但它与张量积结构无关，W09-12 的多重性公式部分（P37）仍开放。

## 8. 低维反例（W09-14）

| 反例 | 内容 | 形式 |
|---|---|---|
| **局部整除成立而测量不变** | \(T_0\in\mathbb Z^{1\times1\times2}\)，\(T_0=(p,1)\)：一个元素被 \(p\) 整除，但模 \(p\) 与 \(\mathbb Q\) 上的第一展平秩都等于 1 | Lean：`localDvdTensor`、`localDvdTensor_dvd`、`flatRank₁_castT_localDvdTensor`、`flatRank₁_localDvdTensor_eq` |
| 逐元素 \(x\mapsto x^p\) 不改变约化（C7） | \(T\) 与 \(T^{\circ p}\) 模 \(p\) 相同，故模 \(p\) 的一切展平秩相同 | Lean：`castT_zmod_pow`（`ZMod.pow_card`） |
| \(p\cdot T\) | 模 \(p\) 约化为 0（全部模 \(p\) 展平秩为 0），\(\mathbb Q\) 上的秩不变 | Lean：`castT_zmod_natCast_mul`、`flatRank₁_castT_rat_mul`（任意非零整数倍） |
| 子式权重 ≠ 内容权重 | 全 1 矩阵 | Lean：`minorDvd_zero_ones`、`not_natCast_dvd_one` |
| 标签碰撞 | 去掉数字位约束 | Lean：`digit_collision` |
| 输入相关 | \((1,0),(1,p)\)：\(\mathbb Q\) 上无关，模 \(p\) 相关 | 文档（§6）；由 `rank_map_zmod_lt_iff` 直接得到 |
| 辅助素数重复 | 同一 \(p\) 用两次，约化映射相同，测量完全重复，不产生新信息 | 文档 |
| 数字位退化 | \(r=0\)；前导零 | 文档（§5） |

第一行是计划指定的反例：元素级的局部整除并不改变测量，改变测量的只能是**全部**相应子式的整除。

## 9. 与 Gate C 的关系（如实标注）

- 本周证明的「局部整除 ⇔ 展平秩下降」是计划第 4 周的**候选 1**，提前在第 3 周证明。
- 它的整除输入是 \(p\mid\det\)，**不经过 Frobenius，也不经过 Dwork**（依赖审计：`TensorMultiplicity` 的证明依赖闭包只含 `ATNP.Tensor.ArithmeticTensorSpectrum` 与本模块；verify 脚本检查模块中没有 `Frobenius`、`Dwork`、`ahCoeff`、`DivWeightGE` 等引用）。
- 计划 §5.2 写明：候选 1、2 若是唯一成果，月末须判断它们是否满足 Gate C「Frobenius / Dwork 产生约束」的要求，**不能默认满足**。本周不判 Gate C。
- 它也是一条初等线性代数事实（经典结论的形式化）。它的价值在于给出了一个对限制单调、对局部整除敏感的具体测量；它本身不是新数学。

## 10. 不声称

- 不声称子式权重是 Strassen 谱点、渐近量或熵；展平秩仍是部分公理函数（P37）。
- 不声称 Frobenius 或 Dwork 产生了本周的约束；不把 Frobenius 恒等式（`castT_zmod_pow`）解释为信息增益。
- 不声称张量积或直和的子式权重公式已证（P58）。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假定任何映射；外部材料本周未使用。
- 不声称 RH 或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

---

## 11. 第 4 周补：张量积与直和（P37 展平部分、P58）

Lean：`ATNP/Tensor/KroneckerRank.lean`（张量层，只导入 `TensorMultiplicity` 与 Mathlib）。记号：\(\rho=\mathrm{rank}_{\mathbb Q}M\)，\(\rho'=\mathrm{rank}_{\mathbb Q}N\)；\(w^{(t)}\ge k\) 一律指 `MinorDvd (p^k) t`（没有数值函数）。

### 11.1 秩（任意域）

| 结论 | 声明 |
|---|---|
| 秩分解 \(A=CR\)，\(C\in K^{m\times\rho}\)，\(R\in K^{\rho\times n}\) | `exists_rank_factorization` |
| \(\mathrm{rank}(A\otimes B)=\mathrm{rank}A\cdot\mathrm{rank}B\) | `rank_kronecker`（由 \(A\otimes B=(C\otimes C')(R\otimes R')\) 与左右满秩因子） |
| \(\mathrm{rank}\begin{pmatrix}A&0\\0&D\end{pmatrix}=\mathrm{rank}A+\mathrm{rank}D\) | `rank_fromBlocks_zero` |
| 张量积的三个展平是因子展平的 Kronecker 积（列重排） | `iflat₁/₂/₃_iTensorProd`（均为 `rfl`） |
| \(\mathrm{rk}_i(T\otimes S)=\mathrm{rk}_i(T)\,\mathrm{rk}_i(S)\)，\(i=1,2,3\)，任意域 | `flatRank₁/₂/₃_castT_iTensorProd` |
| \(\mathrm{rk}_i(T\oplus S)=\mathrm{rk}_i(T)+\mathrm{rk}_i(S)\)，\(i=1,2,3\)，任意域 | `flatRank₁/₂/₃_castT_iTensorSum`（直和的展平去掉零列后是分块对角，`rank_eq_rank_submatrix_of_zero`） |

这解决了 P37 的**展平部分**（第八个月记录的「Mathlib 缺 Kronecker 与分块对角秩公式」）。Strassen 谱点、渐近秩（P39）未涉及。注意本周的张量积与直和是**整数张量**上的运算（`iTensorProd`、`iTensorSum`），乘法性与可加性对 `castT K` 后的展平秩成立；第八个月 `ArithmeticTensorSpectrum` 中的 `Restricts` 是域上的预序，本周没有证明 `iTensorProd`、`iTensorSum` 与它相容。因此本项目仍不称展平秩为谱点：Strassen 渐近谱本身没有定义（P39），本周也没有检查谱点公理所要求的相容性。

### 11.2 模 \(p\) 下降（精确）

| 结论 | 声明 |
|---|---|
| \(T\otimes S\) 模 \(p\) 第一展平秩下降 \(\iff\) \(\mathrm{rk}_{\mathbb Q}T>0\)、\(\mathrm{rk}_{\mathbb Q}S>0\)，且至少一个因子下降 | `flatRank₁_iTensorProd_drop_iff`；子式形式 `minorDvd_iflat₁_iTensorProd_iff` |
| 亏量 \(\rho\rho'-\sigma\sigma'=(\rho-\sigma)\rho'+\sigma(\rho'-\sigma')\)（\(\sigma,\sigma'\) 为模 \(p\) 秩） | `flatRank₁_iTensorProd_deficiency` |
| **零秩遮蔽**：\(\mathrm{rk}_{\mathbb Q}S=0\) ⇒ \(T\otimes S\) 不下降，无论 \(T\) 如何；\(T\otimes0=0\) | `flatRank₁_iTensorProd_not_drop_of_rank_zero`、`iTensorProd_zero_right` |
| \(T\oplus S\) 下降 \(\iff\) 某个直和项下降（无正性条件） | `flatRank₁_iTensorSum_drop_iff`；子式形式 `minorDvd_iflat₁_iTensorSum_iff` |

亏量公式说明：一次下降在张量积中被放大为 \(\rho'\) 倍（\((\rho-\sigma)\rho'\)），这是乘法性的直接推论，**不是**新的 \(p\)-进信息；下降**是否发生**只取决于因子是否下降。

### 11.3 子式整除在 Kronecker 积下（\(p\)-进精度）

| 结论 | 声明 | 方向 |
|---|---|---|
| 乘积型子式精确：\(\det\bigl((M\otimes N)_{(f,f'),(g,g')}\bigr)=\det(M_{fg})^s\det(N_{f'g'})^r\) | `det_kronecker_submatrix` | 恒等式 |
| \(d\) 整除全部 \(rs\) 阶子式 ⇒ \(d\mid\det(M_{fg})^s\det(N_{f'g'})^r\)；即 \(w^{(rs)}(M\otimes N)\le s\,w^{(r)}(M)+r\,w^{(s)}(N)\) | `MinorDvd.dvd_of_kronecker` | **上界** |
| 乘积型子式被 \(d^se^r\) 整除 | `dvd_det_kronecker_submatrix` | 乘积型子式的下界 |
| 1 阶：\(w^{(1)}(M\otimes N)=w^{(1)}(M)+w^{(1)}(N)\) | `MinorDvd.kronecker_one`（\(\ge\)）与 `MinorDvd.dvd_of_kronecker`（\(r=s=1\)，\(\le\)） | **精确** |
| 模 \(p\) 1 级下界：\(w^{(r)}(M)\ge1\) ⇒ \(w^{((r-1)|m'|+1)}(M\otimes N)\ge1\) | `MinorDvd.kronecker_left` | 下界 |
| 幺模不变：\(U'U=1\)、\(VV'=1\) ⇒ \(w^{(t)}(UMV)=w^{(t)}(M)\) | `minorDvd_mul_mul_iff` | 不变量 |
| **朴素公式的反例**：\(M=\mathrm{diag}(1,p)\) 有 \(w^{(2)}(M)\ge1\)；\(N=I_2\) 有 \(w^{(1)}(N)=0\)；朴素公式 \(w^{(rs)}(M\otimes N)=s\,w^{(r)}(M)+r\,w^{(s)}(N)\) 在 \(r=2,s=1\) 给出 \(\ge1\)，但 \(M\otimes I_2\) 有一个 \(2\times2\) 子式等于 1 | `minorDvd_two_diag`、`not_minorDvd_two_diag_kronecker_one` | 反例 |

**精确公式（手写，未形式化，P60）.** 设 \(M\)、\(N\) 在 \(\mathbb Z_{(p)}\) 上的 Smith 标准形指数分别为 \(a_1\le\dots\le a_\rho\)、\(b_1\le\dots\le b_{\rho'}\)。则对 \(1\le t\le\rho\rho'\)，
\[
w_p^{(t)}(M\otimes N)=\min_{|P|=t}\sum_{(i,j)\in P}(a_i+b_j),
\]
即 \(\{a_i+b_j\}\) 中最小的 \(t\) 个之和；\(t>\rho\rho'\) 时 \(w=\infty\)。证明：\(M=UDV\)、\(N=U'D'V'\)（\(U,V,U',V'\) 在 \(\mathbb Z_{(p)}\) 上可逆），则 \(M\otimes N=(U\otimes U')(D\otimes D')(V\otimes V')\)，Kronecker 因子仍可逆；\(D\otimes D'\) 是置换后的对角阵，对角元为 \(p^{a_i+b_j}\)；\(w^{(t)}\) 在可逆变换下不变（`minorDvd_mul_mul_iff` 的局部化版本），对角阵的 \(w^{(t)}\) 是最小 \(t\) 个指数之和。数值核对（不是证明）：`scripts/month09_smith_check.py`（Python，固定随机种子）对 \(p\in\{2,3,5\}\)、因子形状取自 \(1\times2,2\times1,2\times2,2\times3,3\times2\)（Kronecker 积不超过 \(6\times6\)）的随机整数矩阵，由全部子式直接计算 \(w^{(t)}(M\otimes N)\)，与由因子行列式因子得到的 Smith 指数公式比较：7920 个 \((p,M,N,t)\) 实例，0 例不符。

推论（手写）：

- \(t=\rho\rho'\)（满秩处）：\(w^{(\rho\rho')}(M\otimes N)=\rho'\,w^{(\rho)}(M)+\rho\,w^{(\rho')}(N)\)——朴素公式在满秩处**成立**，与 Lean 的上界一致；反例只在 \(s<\rho'\) 处出现。
- 一般 \(t=rs\)：\(w^{(rs)}(M\otimes N)\le s\,w^{(r)}(M)+r\,w^{(s)}(N)\)（Lean 的上界），可严格。

### 11.4 直和（P58 直和部分）

模 \(p\) 下降：Lean 精确（§11.2）。高精度：手写 \(w^{(t)}(A\oplus B)=\min_{s+u=t}(w^{(s)}(A)+w^{(u)}(B))\)（合并 Smith 指数后取最小 \(t\) 个）；Lean 只有 \(k=1\) 精度的版本（`minorDvd_iflat₁_iTensorSum_iff`）。

## 12. 第 4 周补：Frobenius 迭代与子式整除（候选 3）

Lean：`ATNP/Tensor/LocalGlobalGain.lean`（桥接层，导入恰好 `ATNP.NumberTheory.DworkDivisibility` 与 `ATNP.Tensor.KroneckerRank`）。

**构造.** 对 \(u,v:\iota\to\mathbb Z\)，`frobTensor p r u v` 是 \(2\times\iota\times1\) 整数张量，两行为 \(u^{p^r}\)、\(v^{p^r}\)（逐元素）。`frobPair p r a b` 取 \(u=(a,1)\)、\(v=(b,1)\)。

| 结论 | 条件 | 声明 |
|---|---|---|
| 精度表述：`MinorDvd N t M` \(\iff\) \(M\bmod N\) 的全部 \(t\) 阶子式为 0 | — | `minorDvd_natCast_iff` |
| 两行逐元素模 \(d\) 同余 ⇒ 全部 \(2\times2\) 子式被 \(d\) 整除 | — | `minorDvd_two_of_rows` |
| **Frobenius ⇒ 子式整除**：\(w_p^{(2)}(\flat_1\,\mathrm{frobTensor})\ge j+r\) | \(j\ge1\)，\(p^j\mid u_i-v_i\)（全部 \(i\)） | `minorDvd_iflat₁_frobTensor`（输入：第 2 周 `pow_dvd_pow_pow_sub_pow_pow`） |
| **精确**：\(w_p^{(2)}(\flat_1\,\mathrm{frobPair})\ge k\iff k\le j+r\) | \(p\) 奇素数，\(j\ge1\)，\(p^j\,\|\,a-b\)，\(p\nmid a\) | `minorDvd_iflat₁_frobPair_iff`、`frobPair_precision_iff`、`not_minorDvd_iflat₁_frobPair`（输入：第 2 周 `not_pow_dvd_pow_pow_sub_pow_pow`） |
| **域秩盲**：\(\mathrm{rk}_{\mathbb Q}=2\)、\(\mathrm{rk}_{\mathbb F_p}=1\)，对一切 \(r\) | 同上（\(\mathbb F_p\) 只要 \(p^j\mid a-b\)，\(j\ge1\)） | `flatRank₁_castT_rat_frobPair`、`flatRank₁_castT_zmod_frobPair` |
| 张量积存活：\(\mathrm{frobPair}\otimes S\) 在 \(2\,\mathrm{rk}_{\mathbb Q}S\) 阶下降 \(\iff\mathrm{rk}_{\mathbb Q}S>0\) | 同精确性条件 | `minorDvd_iflat₁_iTensorProd_frobPair` |
| 全局累计：不同素数 \(p\in s\)，\(p^{k_p}\) 整除全部 \(t\) 阶子式，\(\Delta\ne0\) 为一个 \(t\) 阶子式 ⇒ \(\prod p^{k_p}\le|\Delta|\) | 两两互素即可，无独立性 | `prod_pow_le_natAbs_of_minorDvd`、`prod_le_natAbs_of_rank_drop` |

**这条链说明了什么、没说明什么.**

1. Frobenius 迭代（\(x\mapsto x^{p^r}\) 在 \(\mathbb Z\) 上）确实使一个张量展平的关键子式获得**额外的 \(p\)-进赋值**：每迭代一次 \(+1\)，且在 \(p\) 奇时精确。这回答了第 3 周审核第六节第 2 项的字面问题：**能**。
2. 但改变的是 \(w_p^{(2)}\)，即模 \(p^k\) 下子式为零的精度；在 `frobPair` 族上，C6 的测量（任意域上的展平秩、张量秩、限制预序）**对 \(r\) 完全不变**：\(\mathbb Q\) 上恒为 2，\(\mathbb F_p\) 上恒为 1，下降在 \(r=0\)（没有 Frobenius）时已经存在（Lean 定理，只对该族）。
3. 输入是同余增长 \(a\equiv b\ (p^j)\Rightarrow a^{p^r}\equiv b^{p^r}\ (p^{j+r})\) 与升幂引理（Mathlib `Int.emultiplicity_pow_sub_pow`），属于计划 §八停止条件所说的初等性质一类；Artin–Hasse 系数与 Dwork 引理不出现（依赖审计负对照）。
4. 由第 3 周 `castT_zmod_pow`：在 \(\mathbb F_p\) 上 Frobenius 是恒等，任何模 \(p\) 测量都看不到它；在 `frobPair` 族上，能看到它的只有 \(\mathbb Z/p^k\)（\(k\ge2\)）上的精度，而那不是域上的秩。
5. **审核后修订（第 2、4 项的范围）.** 对一般族，\(\mathbb Q\) 秩可以随迭代增长：Hadamard 幂 \(A_{ij}=(1+x_iy_j)^k\) 的 \(\mathbb Q\) 秩为 \(k+1\)，\(\mathbb F_p\) 秩 \(\le p\) 且只依赖 \(k\bmod(p-1)\)。因此 \(k=p^r\) 时模 \(p\) 亏量 \(p^r-1\) 随 \(r\) 增长；但非 \(p\) 幂的 \(k\equiv1\pmod{p-1}\) 给出同样的 \(\mathbb F_p\) 秩 2，所以亏量增长来自次数与有限域大小，不是 Frobenius 特有（有限样本，`scripts/month09_postreview_checks.py` 检查 1，不是证明）。同一 \(\mathbb Q\) 秩 \(k+1\) 下，指数选择对 \(\mathbb F_p\) 秩的影响只在 \(2,\dots,p\) 之间，即至多 \(p-2\)，且最小值 2 由一切 \(k\equiv1\pmod{p-1}\) 共享。

所以这是两个独立结果之间的一座**窄桥**：Frobenius ⇒ 子式精度（辅助量）成立；子式精度 ⇒ C6 测量只在 \(k=1\) 处起作用（候选 1），而 \(k=1\) 处的信息与 Frobenius 无关。Gate C 判定见 `Audit/Month09.md` §1。
