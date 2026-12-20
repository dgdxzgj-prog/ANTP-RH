# 饱和斜率：定义、性质与量词设计（第十个月第 1 周，B-0）

依据：[`Research/MonthlyPlans/Month10.md`](../MonthlyPlans/Month10.md) §二、§三；任务单 [`Month10_Week01.md`](../MonthlyPlans/Month10_Week01.md)。

**证据级别.** 本文全部结论是**手写证明**，另附有限样本数值核对（`scripts/month10_b0_checks.py`，检查 1–8，标准库精确有理运算；不是证明）。凡引用 Lean 的地方，只是指出某一步已有第九个月的机器检查定理，不表示本文结论已形式化。本文**没有** Lean 模块（计划红线 4）。RH 未由本项目证明。

**名称.** 「方向 B」指本文的饱和斜率路线；「主线 B」指 Weil Gram（P62），二者无关。\(\iota\) 是**候选测量**，不是 Strassen 谱点、渐近量或 von Neumann 熵，也不是已成立的算术增益。

---

## 1. 定义与退化情形（T1）

设 \(M\in\mathbb Z^{m\times n}\)（\(m,n\ge1\)），\(\rho=\mathrm{rk}_{\mathbb Q}M\)。

- **行格** \(L=L(M)=\sum_i\mathbb Z\,M_{i\cdot}\subset\mathbb Z^n\)（行可以线性相关、重复或为零）。\(L\) 是秩 \(\rho\) 的自由 \(\mathbb Z\) 模。
- **饱和格** \(L^{\mathrm{sat}}=(\mathbb Q L)\cap\mathbb Z^n\)。\(L\subset L^{\mathrm{sat}}\)，二者秩均为 \(\rho\)，指数有限。
- **行列式因子** \(\Delta_t(M)=\gcd\{\det M_{I,J}:|I|=|J|=t\}\)（\(t\le\min(m,n)\)；全为 0 时记 0）。
- **饱和指数** \(G(M)=\Delta_\rho(M)\)。\(\rho>0\) 时有非零 \(\rho\) 阶子式，故 \(G(M)\ge1\)。
- **饱和斜率** \(\iota(M)=\log G(M)/\rho\)；**局部部分** \(\iota_p(M)=v_p(G(M))\log p/\rho\)。由 \(G=\prod_pp^{v_p(G)}\)，\(\iota=\sum_p\iota_p\)（有限和）。
- **高度** \(h(M)=\log\max(1,\max_{i,j}|M_{ij}|)\)。
- **超额量** \(g_2(M)=\iota(M)-h(M)-\tfrac12\log n\)；\(g_2^S(M)=\sum_{p\in S}\iota_p(M)-h(M)-\tfrac12\log n\)。\(g_2^S\le g_2\)。

**与第九个月谓词的关系.** `ATNP/Tensor/TensorMultiplicity.lean :: MinorDvd d r M` 表示 \(d\) 整除全部 \(r\) 阶子式（允许重复指标，此时子式为 0）。因此 \(d\mid G(M)\iff\) `MinorDvd d ρ M`，特别地 \(p^k\mid G(M)\iff\) `MinorDvd (p^k) ρ M`，于是 \(\iota_p\ge k\log p/\rho\)。又由 `flatRank₁_castT_zmod_lt_iff_minorDvd`，对展平矩阵，\(p\mid G\iff\) 模 \(p\) 秩下降。

**退化情形.**

| 情形 | 处理 |
|---|---|
| \(\rho=0\)（零矩阵） | \(\Delta_0=1\)（空行列式），\(G=1\)，\(\iota\) 的分母为 0：**约定 \(\iota(0):=0\)**，与 `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain_zero_outputs`（输出数 0 时增益为 0）一致。下面所有公式在出现 \(\rho=0\) 因子时单独说明 |
| 零行、重复行、行的整线性组合 | 不改变 \(L\)，故（由定理 2.1）不改变 \(G\)、\(\iota\) |
| 零列 | 含零列的子式为 0，不含的与删去零列后相同：\(G\) 不变；但 \(n\) 变化，故 \(g_2\) 中的 \(\tfrac12\log n\) 改变（这是 \(g_2\) 用 \(n\) 而非 \(\rho\) 的代价，见 §6.2） |
| \(h=0\) | 当且仅当元素全在 \(\{-1,0,1\}\) |

## 2. \(G(M)=[L^{\mathrm{sat}}:L]\)（T2）

**引理 2.0（行列式因子的幺模不变性）.** 若 \(U\in GL_m(\mathbb Z)\)、\(V\in GL_n(\mathbb Z)\)，则 \(\Delta_t(UMV)=\Delta_t(M)\)。

*证明.* 由 Cauchy–Binet，\(UMV\) 的每个 \(t\) 阶子式是 \(M\) 的 \(t\) 阶子式的整系数组合，故 \(\Delta_t(M)\mid\Delta_t(UMV)\)；对 \(U^{-1},V^{-1}\) 同理得反向整除。二者非负，故相等。∎（整除方向在 Lean 中已有：`TensorMultiplicity.lean :: MinorDvd.mul_mul`，等价形式 `KroneckerRank.lean :: minorDvd_mul_mul_iff`。）

**引理 2.S（矩阵 Smith 标准形，含长方形；标准定理）.** 对任意 \(M\in\mathbb Z^{m\times n}\)（\(m,n\ge1\)，不要求 \(m=n\)），存在 \(U\in GL_m(\mathbb Z)\)、\(V\in GL_n(\mathbb Z)\) 使 \(UMV=D\)，\(D_{ii}=d_i\)（\(1\le i\le\rho\)），\(d_i\ge1\)，\(d_i\mid d_{i+1}\)，其余元素（包括 \(i>\rho\) 的对角元与全部非对角元）为 0。

*证明要点.* 对 \(M\ne0\) 归纳于 \(\min(m,n)\)。在全部非零元中取绝对值最小者 \(a\)，经行列交换移到 \((1,1)\)。若第一行或第一列有元素不被 \(a\) 整除，用带余除法的初等行（列）变换得到绝对值更小的非零余数，重新开始；若某元素 \(b\) 不被 \(a\) 整除而第一行、第一列都已被 \(a\) 整除，先把 \(b\) 所在行加到第一行再做上一步。每次重开都使 \(|a|\) 严格下降，故有限步后 \(a\) 整除全部元素，再消去第一行、第一列其余元素，得 \(\mathrm{diag}(a)\oplus M'\)，\(a\) 整除 \(M'\) 的全部元素，对 \(M'\)（尺寸 \((m-1)\times(n-1)\)，可以是 \(0\times k\) 或零矩阵）归纳。所用初等变换（交换、加倍数、乘 \(-1\)）都是幺模的，非零对角元个数等于 \(\mathrm{rk}_{\mathbb Q}M=\rho\)。∎（Mathlib v4.37.0 只有子模形式 `Submodule.smithNormalForm`，没有矩阵形式；P60。）

**引理 2.1′（广义对角矩阵的子式）.** 若矩阵 \(E\) 每行每列至多一个非零元，则其任一方子矩阵的行列式或为 0，或为 \(\pm\) 所含非零元之积（子矩阵非奇异当且仅当所选行列恰好配成非零元的完美匹配）。特别地，若 \(E\) 恰有 \(\rho\) 个非零元 \(e_1,\dots,e_\rho\)，则 \(\Delta_\rho(E)=|e_1\cdots e_\rho|\)，因为唯一可能非零的 \(\rho\) 阶子式必须包含全部 \(\rho\) 个非零元。∎

**定理 2.1.** \(\rho>0\) 时 \(G(M)=d_1\cdots d_\rho=[L^{\mathrm{sat}}:L]\)。

*证明.* 由引理 2.0 与 2.1′，\(G(M)=\Delta_\rho(D)=d_1\cdots d_\rho\)。另一方面：(i) \(L(UM)=L(M)\)（\(U\) 幺模，行的整组合可逆）。(ii) 映射 \(x\mapsto xV\) 是 \(\mathbb Z^n\) 的自同构，也是 \(\mathbb Q^n\) 的自同构，把 \(L\) 映到 \(L(MV)=LV\)，把 \(\mathbb QL\cap\mathbb Z^n\) 映到 \(\mathbb Q(LV)\cap\mathbb Z^n\)，故 \([L(MV)^{\mathrm{sat}}:L(MV)]=[L^{\mathrm{sat}}:L]\)。(iii) \(L(D)=\bigoplus_{i\le\rho}d_i\mathbb Z e_i\)，\(L(D)^{\mathrm{sat}}=\bigoplus_{i\le\rho}\mathbb Z e_i\)，指数 \(d_1\cdots d_\rho\)。∎

**推论.** \(L^{\mathrm{sat}}/L\cong\bigoplus_i\mathbb Z/d_i\) 是 \(\mathbb Z^n/L\) 的挠子群；\(G(M)\) 只依赖于行格 \(L\)。数值：检查 1（398 例，0 失败；饱和格经独立的整数列化简计算，不经子式）。

## 3. 张量积（T3）

\(M\otimes N\) 指 Kronecker 积（\(M\in\mathbb Z^{m\times n}\)，\(N\in\mathbb Z^{m'\times n'}\)），\(\rho=\mathrm{rk}M\)，\(\rho'=\mathrm{rk}N\)。秩可乘：`ATNP/Tensor/KroneckerRank.lean :: rank_kronecker`（Lean，任意域）。

**引理 3.0（幺模矩阵的 Kronecker 积仍幺模）.** 若 \(U\in GL_m(\mathbb Z)\)、\(U'\in GL_{m'}(\mathbb Z)\)，则 \(U\otimes U'\in GL_{mm'}(\mathbb Z)\)。

*证明.* 元素是整数乘积，故为整数矩阵；\(\det(U\otimes U')=\det(U)^{m'}\det(U')^{m}=\pm1\)（Mathlib `Matrix.det_kronecker`）。也可直接给出逆：由混合积 \((U\otimes U')(U^{-1}\otimes U'^{-1})=I_m\otimes I_{m'}=I_{mm'}\)，而 \(U^{-1}\otimes U'^{-1}\) 是整数矩阵。∎

**引理 3.0′（混合积）.** 对尺寸相容的矩阵，\((A\otimes A')(B\otimes B')=(AB)\otimes(A'B')\)。特别地 \((U\otimes U')(M\otimes N)(V\otimes V')=(UMV)\otimes(U'NV')\)。（标准恒等式，逐元素展开即得；Mathlib `Matrix.mul_kronecker_mul`。）

**定理 3.1.** \(\rho,\rho'>0\) 时 \(G(M\otimes N)=G(M)^{\rho'}G(N)^{\rho}\)，从而
\[
\iota(M\otimes N)=\iota(M)+\iota(N),\qquad \iota_p(M\otimes N)=\iota_p(M)+\iota_p(N).
\]

*证明.* 由引理 2.S（长方形情形）取 Smith 形 \(UMV=D\)、\(U'NV'=D'\)。由引理 3.0′，\((U\otimes U')(M\otimes N)(V\otimes V')=D\otimes D'\)；由引理 3.0，\(U\otimes U'\)、\(V\otimes V'\) 均幺模，故由引理 2.0，\(G(M\otimes N)=\Delta_{\rho\rho'}(D\otimes D')\)（秩可乘见上）。\(D\otimes D'\) 每行每列至多一个非零元，恰有 \(\rho\rho'\) 个非零元 \(d_id'_j\)。由引理 2.1′：
\[
G(M\otimes N)=\Delta_{\rho\rho'}(D\otimes D')=\prod_{i\le\rho,\,j\le\rho'}d_id'_j=\Big(\prod_id_i\Big)^{\rho'}\Big(\prod_jd'_j\Big)^{\rho}.
\]
取对数除以 \(\rho\rho'\) 得可加性；取 \(v_p\) 得局部版本。∎

**不经 Smith 形的一半.** \(G(M\otimes N)\mid G(M)^{\rho'}G(N)^{\rho}\)：乘积型子式 \(\det M_{f,g}^{\rho'}\det N_{f',g'}^{\rho}\) 是 \(M\otimes N\) 的 \(\rho\rho'\) 阶子式（Lean：`KroneckerRank.lean :: det_kronecker_submatrix`、`MinorDvd.dvd_of_kronecker`），而对整数族，\(\gcd_{a,b}(a^{\rho'}b^{\rho})=(\gcd a)^{\rho'}(\gcd b)^{\rho}\)（逐素数取 \(\min(\rho'v_p(a)+\rho v_p(b))=\rho'\min v_p(a)+\rho\min v_p(b)\)）。反向整除 \(G(M)^{\rho'}G(N)^{\rho}\mid G(M\otimes N)\) 需要非乘积型子式的信息，本文经 Smith 形得到；这是 B-2 若启动时的形式化难点（P60 的 \(t=\rho\) 特例）。

**零秩因子.** 若 \(\rho=0\) 或 \(\rho'=0\)，\(M\otimes N=0\)，按约定 \(\iota=0\)；可加性在此情形不成立（例如 \(\iota(M\otimes0)=0\ne\iota(M)\)），与第九个月的零秩遮蔽（`flatRank₁_iTensorProd_not_drop_of_rank_zero`）同类。下文的张量积公式都假定 \(\rho,\rho'>0\)。

**高度与超额量.** \(\rho,\rho'>0\) 时 \(X=\max|M_{ij}|\ge1\)、\(X'=\max|N_{ij}|\ge1\)，\(\max|(M\otimes N)_{\cdot}|=XX'\)，故 \(h(M\otimes N)=h(M)+h(N)\)；列数 \(nn'\)，\(\tfrac12\log(nn')\) 可加。所以
\[
g_2(M\otimes N)=g_2(M)+g_2(N).
\]
数值：检查 2（291 例，0 失败）。

**张量（三阶）版本.** 对整数张量 \(T\)，令 \(\iota_i(T)=\iota(\flat_iT)\)。第九个月 Lean：`KroneckerRank.lean :: iflat₁_iTensorProd`（及 ₂、₃）表明 \(\flat_i(T\otimes S)\) 是 \(\flat_iT\otimes\flat_iS\) 的行列重排，而重排不改变 \(G\)（置换矩阵幺模）。故 \(\iota_i(T\otimes S)=\iota_i(T)+\iota_i(S)\)（展平秩均为正时）。

## 4. 直和（T4）

**定理 4.1.** \(\rho,\rho'>0\) 时 \(G(M\oplus N)=G(M)G(N)\)，\(\mathrm{rk}(M\oplus N)=\rho+\rho'\)，从而
\[
\iota(M\oplus N)=\frac{\rho\,\iota(M)+\rho'\iota(N)}{\rho+\rho'}.
\]

*证明.* \((U\oplus U')(M\oplus N)(V\oplus V')=D\oplus D'\)，块对角幺模矩阵幺模；\(D\oplus D'\) 是恰有 \(\rho+\rho'\) 个非零元的广义对角矩阵，由引理 2.0、2.1′ 得 \(G=\prod d_i\prod d'_j\)。∎

若一方秩为 0，则 \(M\oplus0\) 的 \(G\) 与 \(M\) 相同（零块只添零行零列），\(\iota(M\oplus0)=\iota(M)\)。高度 \(h(M\oplus N)=\max(h(M),h(N))\)。张量直和的展平在去掉零列后是块对角（第九个月 `KroneckerRank.lean :: flatRank₁_castT_iTensorSum` 的证明结构），零列不改变 \(G\)（§1）。数值：检查 3（297 例，0 失败）。

## 5. 整数限制（T5）

**定理 5.1.** 设 \(A\in\mathbb Z^{m''\times m}\)、\(B\in\mathbb Z^{n\times n''}\)，\(S=AMB\)，且 \(\mathrm{rk}S=\mathrm{rk}M=\rho>0\)。则 \(G(M)\mid G(S)\)，故 \(\iota(S)\ge\iota(M)\)。

*证明.* `MinorDvd (G M) ρ M` 成立，由 `TensorMultiplicity.lean :: MinorDvd.mul_mul`（Lean，Cauchy–Binet）得 `MinorDvd (G M) ρ (A * M * B)`，即 \(G(M)\) 整除 \(S\) 的全部 \(\rho\) 阶子式，从而整除其 gcd \(G(S)\)（因 \(\mathrm{rk}S=\rho\)，\(G(S)\ge1\)）。∎

**秩下降时无结论.** \(M=\mathrm{diag}(1,p)\)，\(\iota(M)=\tfrac12\log p\)；取 \(A=(1\ 0)\)，\(S=(1\ 0)\)，\(\rho_S=1\)，\(\iota(S)=0<\iota(M)\)。而 \(S=pM\)（秩不变）使 \(\iota\) 增加 \(\log p\)。所以 \(\iota\) 在一般限制下既不单调增也不单调减（第九个月审核所指的 \(I_2\to\mathrm{diag}(1,0)\) 同一现象）。数值：检查 4（369 例，0 失败；反例 \(p=7\)）。

**推论 5.2（不是谱点）.** Strassen 谱点 \(F\) 满足 \(S\le T\Rightarrow F(S)\le F(T)\) 与 \(F(\langle1\rangle)=1\)。\(\iota\) 在保秩整数限制下**不减**（方向相反），单位张量的展平为单位矩阵，\(\iota=0\)，且在标量倍下 \(\iota(cM)=\iota(M)+\log|c|\)。所以 \(\iota\) 是价格型的量，不是谱点（红线 1）。

**推论 5.3（不是域上的测量）.** \(\iota\) 不在 \(GL(\mathbb Q)\) 等价下不变：\(\begin{psmallmatrix}1&1\\1&-1\end{psmallmatrix}\) 与 \(I_2\) 在 \(\mathbb Q\) 上等价，但 \(\iota\) 分别为 \(\tfrac12\log2\) 与 0（检查 8）。\(\iota\) 是整数矩阵在 \(GL_m(\mathbb Z)\times GL_n(\mathbb Z)\) 等价下的不变量。这就是「扩大 C6」的确切含义：C6 的测量（展平秩、张量秩、域上限制预序）都是域上的；\(\iota\) 不是。

## 6. 上界与局部下界（T6）

### 6.1 上界

**定理 6.1.** \(\rho>0\) 时，对任意非零 \(\rho\) 阶子式 \(\Delta\)，
\[
0\le\iota(M)\le\frac{\log|\Delta|}{\rho}\le h(M)+\tfrac12\log\rho\le h(M)+\tfrac12\log n .
\]

*证明.* \(G\ge1\) 给出下界 0。\(G\mid\Delta\ne0\) 给出 \(G\le|\Delta|\)。Hadamard 不等式：\(|\det A|\le\prod_i\|a_i\|_2\)；\(\Delta\) 的每行有 \(\rho\) 个元素，绝对值 \(\le X=\max|M_{ij}|\)（\(\rho>0\) 时 \(X\ge1\)），故 \(|\Delta|\le(\sqrt\rho X)^\rho\)。取对数除以 \(\rho\)；最后用 \(\rho\le n\)。∎

等价地 \(g_2(M)\le0\) 对一切 \(\rho>0\) 的整数矩阵成立（计划 §〇 C1）。

**可形式化的较弱形式.** Mathlib 无 Hadamard 不等式；`Matrix.det_le`（`Mathlib/LinearAlgebra/Matrix/AbsoluteValue.lean`）给出 \(|\Delta|\le\rho!\,X^\rho\)，于是 \(\iota\le h+\log(\rho!)/\rho\le h+\log\rho\)。若 B-2 启动，判据须与实际形式化的上界一致（计划 C5）。

### 6.2 上界是紧的

Sylvester–Hadamard 矩阵 \(H_{2^k}=\begin{psmallmatrix}1&1\\1&-1\end{psmallmatrix}^{\otimes k}\)：方阵满秩，\(G=|\det H|=(2^k)^{2^{k-1}}\)，\(\iota=\tfrac12\log2^k\)，\(h=0\)，\(n=\rho=2^k\)，故 \(g_2=0\)。（检查 5：\(k=1,2,3\) 时 \(G=2,16,4096\)，\(g_2=0\)。）所以 \(\sup g_2=0\) 且被取到：**无条件上界一个常数都不能改进**，B-1 要求的是严格的 \(g_2^S>0\)。

### 6.3 局部下界

**命题 6.3.** 设 \(S\) 为有限素数集，\(p^{k_p}\) 整除 \(M\) 的全部 \(\rho\) 阶子式（\(p\in S\)）。则 \(\prod_Sp^{k_p}\mid G\)（两两互素），故
\[
\sum_{p\in S}k_p\log p\le\rho\sum_{p\in S}\iota_p(M)\le\rho\,\iota(M)\le\rho\,h(M)+\tfrac{\rho}{2}\log n .
\]
∎ 这与第九个月 `ATNP/Tensor/LocalGlobalGain.lean :: prod_pow_le_natAbs_of_minorDvd`（\(\prod p^{k_p}\le|\Delta|\)，Lean）是同一不等式链在 gcd 层面的写法。数值：检查 5（399 例，0 失败）。

## 7. 余体积与 `configGain`（T7）

**定义.** 秩 \(\rho\) 的格 \(\Lambda\subset\mathbb Z^n\)，取基矩阵 \(B_\Lambda\in\mathbb Z^{\rho\times n}\)，\(\mathrm{covol}(\Lambda)=\det(B_\Lambda B_\Lambda^{\mathsf T})^{1/2}\)。换基 \(B\mapsto WB\)（\(W\in GL_\rho(\mathbb Z)\)）使 Gram 行列式乘 \(\det(W)^2=1\)，故良定义。\(\det(B_\Lambda B_\Lambda^{\mathsf T})\) 是正整数（Gram 矩阵正定、整），故 \(\mathrm{covol}(\Lambda)\ge1\)。

**定理 7.1.** \(\mathrm{covol}(L)=G(M)\,\mathrm{covol}(L^{\mathrm{sat}})\)。

*证明.* \(L\subset L^{\mathrm{sat}}\) 同秩，取二者基矩阵 \(B_L=WB_{\mathrm{sat}}\)，\(W\in\mathbb Z^{\rho\times\rho}\)，\(|\det W|=[L^{\mathrm{sat}}:L]\)（子格指数等于过渡矩阵行列式的绝对值；Mathlib `LinearAlgebra/FreeModule/Finite/CardQuotient.lean` 有对应陈述）。于是 \(\det(B_LB_L^{\mathsf T})=\det(W)^2\det(B_{\mathrm{sat}}B_{\mathrm{sat}}^{\mathsf T})\)；再用定理 2.1。∎ 数值：检查 1（过渡矩阵 \(W\) 整、\(|\det W|=G\)、Gram 恒等式，398 例 0 失败）。

**定理 7.2（`configGain` 实例，精确等式）.** 在 `ATNP/Tensor/ArithmeticGain.lean :: configGain H J base aug charge n y = normalizedGain (J (aug y)) (H (base y)) (charge y) (n y)`，`normalizedGain j h c n = (j - h - c) / n` 中取

| 槽位 | 取值 |
|---|---|
| 配置 \(y\) | \(\rho>0\) 的整数矩阵 \(M\) |
| `base y`、`aug y` | \(L^{\mathrm{sat}}(M)\)、\(L(M)\)（同一类型：\(\mathbb Z^n\) 中的格） |
| 价格 \(H=J\) | \(\Lambda\mapsto\log\mathrm{covol}(\Lambda)\)（即 \(-\widehat{\deg}\)） |
| `n y` | \(\rho\) |

则 (a) `charge` \(=0\) 时 `configGain` \(=\iota(M)\)；(b) `charge y` \(=\rho\,(h(M)+\tfrac12\log n)\) 时 `configGain` \(=g_2(M)\)。

*证明.* 由定理 7.1，\(\log\mathrm{covol}(L)-\log\mathrm{covol}(L^{\mathrm{sat}})=\log G=\rho\,\iota\)；代入定义。∎

(b) 的 `charge` 是第八个月 \((J-H-B)/n\) 中的「费用」\(B\)：它是 Hadamard 高度预算，把高度放进费用而不是放进可容许集。这是 \(\iota\) 与接口的严格联系；它**不是**改名：两个价格是同一个函数（Arakelov 度）在 \(L\) 与 \(L^{\mathrm{sat}}\) 上的值，费用是可证明的上界。\(\iota=\mu(L^{\mathrm{sat}})-\mu(L)\)，\(\mu=\widehat{\deg}/\mathrm{rk}\)（Bost 斜率；文献背景，外部材料，本项目只用上面的初等等式）。

## 8. 量词设计（T8，强制交付）

> **结论（第 1 周审核后补，`Audit/Month10_Week01.md` §三第 1 项）.** 对一切正秩整数矩阵 \(M\) 与一切素数集 \(S\)：
> \[
> \boxed{\;g_2^S(M)\le g_2(M)\le0\;}
> \]
> （第一个不等式：\(\sum_{p\in S}\iota_p\le\iota\)；第二个：定理 6.1。）所以**不存在**无条件满足 \(g_2^S(M)>0\) 的整数矩阵。B-1 只能以反证形式出现：证明某个独立、精确、非平凡的算术假设 \(\mathcal H\) 蕴含某个固定规则族中出现不可能的严格正值，从而得到 \(\neg\mathcal H\)。B-1 不是「寻找正增益实例」；\(\mathcal H\) 不得定义为（或按定义展开等价于）\(g_2^S(M)>0\)。张量幂 \(g_2(M^{\otimes s})=s\,g_2(M)\) 只在反证 \(\mathcal H\) 时使用，不解释为发现了正增益。\(\mathcal H\) 的容许条件见 `Research/Definitions/Month10_B1_Excess.md` §1。

第八个月接口（`ATNP/Tensor/GainContradiction.lean`，冻结）：

- `UpperBound F adm G E` ：\(\exists x\,\forall c\,\exists B\,\forall^{F}s,\ E\,s\to\forall y\in\mathrm{adm}\,x\,c\,s,\ G\,x\,y\le B\)；
- `LowerBound F adm G` ：\(\forall x\,\exists c\,\forall R\,\forall^{F}s\,\exists y\in\mathrm{adm}\,x\,c\,s,\ R\le G\,x\,y\)；
- `gain_contradiction`：`UpperBound` ∧ `LowerBound` ∧ \(\exists^{F}s,E\,s\) ⇒ False；
- `not_unconditionalUpper_and_lower`：\(F\) 非平凡时，不用 \(E\) 的上界与 `LowerBound` 不相容。

### 8.1 设计

| 槽位 | 取值 |
|---|---|
| \(F\) | \(\mathbb N\) 上的 `atTop` |
| 价格对类型 \(P\) | 单点类型 `Unit`，唯一的价格对是 \((\log\mathrm{covol},\log\mathrm{covol})\)。用通用的 `gain_contradiction`，**不用** `gain_contradiction_configGain`：后者的 \(P\) 是全部价格对 `(X → ℝ) × (X' → ℝ)`，而 `LowerBound` 要求 \(\forall x\)，对其他价格对无从给出下界 |
| 增益 \(G\,()\,y\) | 定理 7.2(b)：`configGain log covol log covol base aug charge n y` \(=g_2(y)\)（或其 \(S\) 部分 \(g_2^S\le g_2\)） |
| 可容许集 `adm x c s` | 由固定规则给出的整数矩阵族（\(c\) 为候选族 / 参数的编号，\(s\) 为尺度）；**任意**，见 8.2 |
| \(E\) | \(E\equiv\mathrm{True}\) |
| 算术假设 \(\mathcal H\) | 只作为**下界一侧**的前提：B-1 的目标形如 \(\mathcal H\Rightarrow\exists y\in\text{族},\ g_2^S(y)>0\) |

### 8.2 为什么量词一致

1. **上界与 `adm`、尺度无关.** 定理 6.1 给出 \(g_2(y)\le0\) 对**一切** \(\rho>0\) 的整数矩阵成立。所以对任意 `adm`、任意 \(c\)、任意 \(s\)，取 \(B=0\) 即得 `UnconditionalUpperBound`，从而 `UpperBound`（\(E\equiv\mathrm{True}\)）。`Month10_Proposal.md` §B.4 担心的「\(B\) 依赖于 \(s\)」不发生：高度不放进 `adm`，而放进 `charge`。上下界自动作用于同一 `adm`、同一尺度。
2. **下界不可能无条件成立.** 由 `not_unconditionalUpper_and_lower`，对任何 `adm`，`LowerBound` 为假。所以下界只能在假设 \(\mathcal H\) 下得到，结论是 \(\neg\mathcal H\)（计划 C1）。这就是「\(E\) 进入哪一侧」的回答：接口中的 \(E\) 槽取平凡值，算术假设进入下界一侧。
3. **`LowerBound` 的 \(\forall R\) 不比逐点更强（张量放大）.** 若 \(\mathcal H\) 下存在一个 \(y_0\) 使 \(g_2(y_0)=\varepsilon>0\)，取 `adm x c s` \(=\{y_0^{\otimes s}\}\)。由 §3，\(g_2(y_0^{\otimes s})=s\varepsilon\to\infty\)，于是 `LowerBound` 成立（\(P=\)`Unit`），`gain_contradiction`（\(E\equiv\mathrm{True}\)，`∃ᶠ s, True` 在 `atTop` 上成立）给出矛盾。反过来 `LowerBound` 显然蕴含逐点正值。所以在张量积封闭的族上，第八个月的 \(\forall R\) 形式与「一个严格正的超额实例」等价；B-1 只需要后者。这一步用到了 \(g_2\) 的张量可加性，是 §3 的实际用途。
4. **逐点版本.** 也可不经 Filter：`gain_contradiction_pointwise`（\(g\le U\)、\(L\le g\)、\(U<L\) ⇒ False），取 \(U=0\)、\(L=\varepsilon\)。

### 8.3 阿基米德小性的变体

若某候选能证明一个**指定的** \(\rho\) 阶子式 \(\Delta(y)\ne0\)，且有解析上界 \(\log|\Delta(y)|\le\rho A(y)\)，则 \(\iota\le A\)（定理 6.1 第一个不等式），可取 `charge` \(=\rho A\) 得增益 \(\iota-A\le0\)。矛盾条件变为 \(\sum_S\iota_p>A(y)\)，即乘积公式 \(\sum_pv_p(\Delta)\log p\le\log|\Delta|\) 的超额形式（Liouville / 插值行列式，方向 C 的形状）。**必要输入**：\(\Delta(y)\ne0\)（零点估计 / 秩已知）。B-1 的每个候选须分别给出：局部下界、阿基米德或 Hadamard 上界、某个 \(\rho\) 阶子式非零（或 \(\rho\) 的精确值）。

## 9. 中国剩余定理基线与局限（T9）

**基线.** \(P=\prod_{p\in S}p\)，\(N=P+1\)，\(M=\begin{psmallmatrix}1&N\\N&1\end{psmallmatrix}\)：行内容为 1，\(G=N^2-1=P(P+2)\)，\(h=\log N\)，\(n=\rho=2\)。
\[
g_2(M)=\tfrac12\log(N^2-1)-\log N-\tfrac12\log2=\tfrac12\log(1-N^{-2})-\tfrac12\log2\to-\tfrac12\log2\approx-0.3466,
\]
而 \(\sum_S\iota_p/h\ge\tfrac12\log P/\log(P+1)\to\tfrac12\)（检查 7：\(|S|=2,\dots,10\) 时 \(g_2=-0.357,-0.347,\dots\)，比值 \(0.995,0.629,0.634,0.543,0.561\)）。任意规定的局部整除都能以这种代价买到，所以**比值型下界没有信息**，判据只能是 \(g_2^S\) 的符号。

**注（第 2 周补）.** 上面的 \(-\tfrac12\log2\) 是 \(g_2\)（全部素数）。只计 \(S\) 时 \(G\) 的 \(S\) 外部分 \(P+2\) 不计入，\(g_2^S=\tfrac12\log P-\log(P+1)-\tfrac12\log2\to-\infty\)（\(S=\{2,3,5,7\}\) 时 \(-2.33\)，`scripts/month10_b1_checks.py` 检查 5）。另外 \(g_2=0\) 已被 \(1\times1\) 矩阵与 Sylvester 矩阵无条件取到（\(S\) 取其全部素因子时 \(g_2^S=0\)），所以「高于 \(-\tfrac12\log2\)」不是有意义的门槛；唯一的门槛是**严格**正值，它只能在 \(\mathcal H\) 下以反证形式出现（§8 开头）。

**局限（如实记录）.**

1. \(\sup g_2=0\) 被 Hadamard 矩阵取到（§6.2）：判据 \(g_2^S>0\) 对任何具体矩阵都不成立，只能以 \(\mathcal H\Rightarrow\) 矛盾的形式出现。
2. **标量不变.** \(G(cM)=|c|^\rho G(M)\)、\(h(cM)=h(M)+\log|c|\)（\(c\ne0\) 整数，\(\rho>0\)），故 \(g_2(cM)=g_2(M)\)（检查 6，200 例）。\(g_2\) 自动排除了「乘以 \(p\)」这类平凡放大，这是用 \(g_2\) 而不是 \(\iota\) 作判据的理由。
3. **张量幂不放大符号.** \(g_2(M^{\otimes k})=k\,g_2(M)\)：负的仍负。任何正超额必须来自非乘积结构。
4. **直和不帮助.** \(\iota\) 取加权平均、\(h\) 取最大、列数相加，\(g_2(M\oplus N)\le\max(g_2(M),g_2(N))\)（因 \(\iota(M\oplus N)\le\max\iota\)，\(h(M\oplus N)\ge h\) 各自，\(\log(n+n')>\log n\)）。
5. **Frobenius 族.** `frobPair`：\(\iota_p/h\to0\)（`scripts/month09_postreview_checks.py` 检查 3c），远低于基线。
6. **不是 C6 测量、不是谱点**（推论 5.2、5.3）。
7. **形式化缺口.** 定理 3.1 的反向整除需要矩阵 Smith 形；定理 6.1 的 \(\tfrac12\log\rho\) 需要 Hadamard 不等式；二者 Mathlib v4.37.0 都没有。

## 10. B-0 小结

| 任务 | 结论 | 证据 |
|---|---|---|
| T1 定义 | 完成；\(\rho=0\) 约定 \(\iota=0\) | 手写 |
| T2 \(G=[L^{\mathrm{sat}}:L]\) | 定理 2.1 | 手写 + 检查 1 |
| T3 张量积 | 定理 3.1；\(h\)、\(g_2\) 亦可加；零秩因子除外 | 手写（一半有第九月 Lean 步骤）+ 检查 2 |
| T4 直和 | 定理 4.1 | 手写 + 检查 3 |
| T5 限制 | 定理 5.1（核心一步即第九月 Lean `MinorDvd.mul_mul`）；秩下降反例；不是谱点、不是域测量 | 手写 + 检查 4、8 |
| T6 上下界 | 定理 6.1（紧，§6.2）、命题 6.3 | 手写 + 检查 5 |
| T7 接口 | 定理 7.1、7.2：`configGain` \(=\iota\)（charge 0）、\(=g_2\)（charge 为 Hadamard 预算） | 手写 + 检查 1 |
| T8 量词 | §8：\(E\equiv\mathrm{True}\)；上界对一切 `adm` 一致；下界只能在 \(\mathcal H\) 下；张量放大使逐点正值等价于 `LowerBound` | 手写（只用冻结接口的已证定理） |
| T9 基线与局限 | §9 | 手写 + 检查 6、7 |

**自评：B-0 的九项均有手写证明，未发现使方向 B 停止的数学问题；按计划进入 B-1 的条件满足（待用户审核）。** 但 B-0 同时把 B-1 的难度说清楚了：目标是在算术假设 \(\mathcal H\) 下证明某个固定规则族的 \(g_2^S>0\)，而无条件地 \(g_2\le0\) 且被取到。B-0 通过不等于 B-1 通过；Gate C 本周不判定。

## 11. 边界

- \(\iota\)、\(g_2\) 不是 Strassen 谱点、渐近量或熵；外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假设映射。
- 外部 `openai/math`：本文未使用；外部声称，本项目未复核。Bost 斜率、Laurent 插值行列式为文献背景，未复核，不作前提。
- 不声称 RH、Weil 正性或「谱 = 零点」。RH 未由本项目证明。
