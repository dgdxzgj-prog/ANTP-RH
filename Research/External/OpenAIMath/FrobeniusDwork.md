# Artin–Hasse 系数与 Dwork 局部整除：本项目独立证明与外部依赖分栏

第九个月第 2 周（W09-06 至 W09-09）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §三，任务单 [`Month09_Week02.md`](../../MonthlyPlans/Month09_Week02.md)。日期 2026-12-20。

**写作顺序（审核第七节第 1 条）。** §1–§4 的定义、递推与证明先写出并在 Lean 中完成（`ATNP/NumberTheory/DworkDivisibility.lean`），之后才读外部 `Pressure/Tag/ArtinHasse.lean`、`Pressure/Tag/Dwork.lean` 的**陈述**（§6）。外部证明没有被复制、改写或导入；外部文件头与声明签名之外的内容，本项目只在 §6 记录路线差异，不作依赖。

**状态用语。** 外部内容按三级记录：外部声明已读 / 本项目机械核对 / 独立数学验证。依赖按三层记录：文件导入 / 声明调用 / 证明依赖。凡未注明「Lean」的论证都是手写证明，未形式化。

---

## 1. Artin–Hasse 级数：定义与约定

### 1.1 数学定义

固定素数 \(p\)。在 \(\mathbb Q[[x]]\) 中
\[
L_p(x)=\sum_{k\ge0}\frac{x^{p^k}}{p^k},\qquad E_p(x)=\exp L_p(x)=\sum_{n\ge0}a_nx^n,\qquad a_0=1 .
\]
\(L_p\) 的常数项为 0，故复合 \(\exp\circ L_p\) 在形式幂级数环中有定义。

### 1.2 系数递推（手写证明）

对 \(E=\exp L\) 有 \(E'=L'E\)，乘以 \(x\)：\(xE'(x)=\big(\sum_{k\ge0}x^{p^k}\big)E(x)\)。比较 \(x^n\)（\(n\ge1\)）的系数：
\[
n\,a_n=\sum_{k\ge0,\ p^k\le n}a_{n-p^k}. \tag{R}
\]
反过来，(R) 与 \(a_0=1\) 唯一决定全部系数。因此「由 (R) 定义的序列」与「\(\exp L_p\) 的系数」相同；这一等同是上面两行的手写论证，**Lean 中没有形式化**（Lean 只有递推定义）。

### 1.3 Lean 中的约定

| 对象 | 声明 | 约定 |
|---|---|---|
| 系数 | `ATNP/NumberTheory/DworkDivisibility.lean :: ahCoeff` | `ahCoeff p n = aₙ ∈ ℚ`；对**任意**自然数 `p` 定义（求和只取 `0 < p^k ≤ n`），素数性只在需要的定理中作假设 |
| 初值 | `ahCoeff_zero` | \(a_0=1\) |
| 递推 | `ahCoeff_rec`（`0 < p`，`0 < n`） | 即 (R)，求和范围写成 `range (n+1)` 加条件 `p^k ≤ n` |
| \(n<p^2\) 的两项递推 | `ahCoeff_rec_lt_sq`（`1 < p`） | \(na_n=a_{n-1}+[p\le n]\,a_{n-p}\) |
| \(n<p\) | `ahCoeff_eq_inv_factorial`、`ahCoeff_eq_coeff_exp` | \(a_n=1/n!\)，与 Mathlib `PowerSeries.exp ℚ` 的系数相同 |
| \(n=p\) | `ahCoeff_self`、`ahCoeff_self_sub_coeff_exp` | \(a_p=\dfrac{1+(p-1)!}{p!}\)，比指数系数 \(1/p!\) 多出恰好 \(1/p\) |

**数值（Lean 中由递推计算并证明）。**

| \(n\) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| \(p=2\) | 1 | 1 | 1 | 2/3 | 2/3 | 7/15 | 16/45 | 67/315 | 88/315 | — |
| \(p=3\) | 1 | 1 | 1/2 | 1/2 | 3/8 | 7/40 | 9/80 | 39/560 | 137/4480 | 569/4480 |

## 2. \(p\)-进赋值的定义域、归一化与特殊情况（W09-07）

| 定义域 | Mathlib 对象 | 归一化 | 在 0 处 | 本项目的用法 |
|---|---|---|---|---|
| \(\mathbb N\) | `padicValNat p n`（v4.37.0 中经 `multiplicity` 定义，部分旧接口已弃用） | \(v_p(p)=1\)（\(p\) 素） | `padicValNat p 0 = 0` | 不直接使用 |
| \(\mathbb Z\) | `padicValInt p z = padicValNat p z.natAbs` | 同上 | 0 | 只在 `isPIntegral_iff_padicValRat` 的证明中出现 |
| \(\mathbb Q\) | `padicValRat p q = v(num) − v(den)` | 同上；可取负值 | `padicValRat p 0 = 0` | 只用于陈述等价 |
| 数学约定 | — | — | \(v_p(0)=+\infty\) | — |

**两个约定的冲突与处理.** Mathlib 把 \(v_p(0)\) 记为 0，数学上是 \(+\infty\)。凡是形如「\(v_p(x)\ge k\)」的命题，两种约定在 \(x=0\)、\(k\ge1\) 时给出相反的答案。本项目因此**不用 `padicValRat` 定义任何东西**，改用两个与约定无关的谓词：

- `IsPIntegral p q := ¬ p ∣ q.den`（\(q\in\mathbb Z_{(p)}\)）。\(q=0\) 时分母为 1，判为整，与 \(+\infty\) 约定一致。对 \(q\ne0\)，`isPIntegral_iff_padicValRat`（`[Fact p.Prime]`）证明它等价于 `0 ≤ padicValRat p q`；\(q=0\) 时两边恰好也一致（都成立），但这是巧合，不写成定理。
- `DivWeightGE p k T := ∀ i, (p:ℤ)^k ∣ T i`（「\(w_p(T)\ge k\)」）。零张量对一切 \(k\) 成立，与 \(w_p(0)=+\infty\) 一致；不需要在空指标集或零张量上定义 \(\min\)。

**其他特殊情况.**

- \(p\) 非素数：`ahCoeff`、`DivWeightGE` 仍有定义；关于整性、精确性（`not_divWeightGE_outerInt`、`not_pow_dvd_pow_pow_sub_pow_pow`）的定理都带 `p.Prime` 假设。`pow_dvd_pow_pow_sub_pow_pow` 不需要素数性（对任意交换环与任意 `p`）。
- \(k=0\)：`divWeightGE_zero`，平凡。
- 升幂引理的精确性只对奇素数成立；\(p=2\) 的反例是 `two_counterexample`（\(2\,\Vert\,3-1\)，但 \(2^3\mid3^2-1^2\)）。

## 3. 本项目证明的整除结果

### 3.1 \(p\)-整性（Lean）

| 声明 | 内容 | 证明的算术输入 |
|---|---|---|
| `IsPIntegral.natCast` … `div_natCast`（9 条） | \(\mathbb Z_{(p)}\) 对 \(+,\times,-\)、有限和、除以与 \(p\) 互素的整数封闭 | `Rat.add_den_dvd`、`Rat.mul_den_dvd`、素数的 `dvd_mul` |
| `not_isPIntegral_inv_self`、`not_isPIntegral_coeff_exp` | \(1/p\notin\mathbb Z_{(p)}\)；\(1/p!\notin\mathbb Z_{(p)}\) | `Nat.Prime.dvd_factorial` |
| `ahCoeff_self_isPIntegral` | \(a_p\in\mathbb Z_{(p)}\) | **Wilson 定理** `ZMod.wilsons_lemma`：\(p\mid1+(p-1)!\)，故 \(a_p=c/(p-1)!\)，\(pc=1+(p-1)!\) |
| `ahCoeff_isPIntegral_of_not_dvd` | 若 \(p\nmid n\) 且 \(a_m\in\mathbb Z_{(p)}\)（\(m<n\)），则 \(a_n\in\mathbb Z_{(p)}\) | 递推 (R)：右端是整元的和，除以与 \(p\) 互素的 \(n\) |
| `ahCoeff_isPIntegral_of_lt` | \(n<2p\) ⇒ \(a_n\in\mathbb Z_{(p)}\)（每个素数 \(p\)） | 上两条：\(n<2p\) 中 \(p\) 的正倍数只有 \(p\) |
| `ahCoeff_two_isPIntegral`、`ahCoeff_three_isPIntegral` | \(p=2\)：\(n\le8\)；\(p=3\)：\(n\le9\) | 由递推算出精确值（§1.3 的表），分母不被 \(p\) 整除（`decide` 判定自然数整除；不用 `native_decide`）。包含 \(n=2p\) 与 \(n=p^2\) |
| `isPIntegral_pow_pred_div_factorial` | \(p^{n-1}/n!\in\mathbb Z_{(p)}\)（\(n\ge1\)） | \(v_p(n!)<n\)（`multiplicity_factorial_lt_of_ne_zero`）。等价地：\(\exp(px)-1\) 的系数 \(p^n/n!\) 属于 \(p\mathbb Z_{(p)}\) |

**非平凡性.** 指数级数的系数 \(1/p!\) 不是 \(p\)-整的，Artin–Hasse 系数 \(a_p\) 是；两者之差恰为 \(1/p\)（`ahCoeff_self_sub_coeff_exp`）。整性来自 \(L_p\) 中 \(x^p/p\) 一项与 Wilson 定理的配合，不是指数级数本身的性质。这是计划 §3.4 要求的「Wilson 那一步以上」：\(n<2p\) 的一般结论与 \(p=2,3\) 越过 \(2p\)、\(p^2\) 的实例。

**\(n=2p\) 处的障碍.** 由 (R)，\(2p\,a_{2p}=a_{2p-1}+a_p\)。要 \(a_{2p}\) 整，需要 \(a_{2p-1}+a_p\in p\mathbb Z_{(p)}\)，即两个 \(p\)-整数之和在模 \(p\) 下抵消。这种抵消不能由逐项整性推出，正是 Dwork 引理提供的信息。Python 精确有理数计算（数值证据，不是证明）：\(p=3,5,7\) 时 \(a_{2p-1}+a_p\) 的分子都被 \(p\) 整除；\(p\le13\)、\(n\le200\) 的全部 \(a_n\) 都是 \(p\)-整的。

### 3.2 Dwork 论证的结构（手写证明；Lean 只有输入的一半）

**函数方程（手写）.** 在 \(\mathbb Q[[x]]\) 中
\[
pL_p(x)-L_p(x^p)=p\sum_{k\ge0}\frac{x^{p^k}}{p^k}-\sum_{k\ge0}\frac{x^{p^{k+1}}}{p^k}=px,
\]
因为 \(k\ge1\) 的项 \(p\cdot x^{p^k}/p^k\) 与 \(x^{p^k}/p^{k-1}\) 相消。取指数：
\[
\frac{E_p(x)^p}{E_p(x^p)}=\exp(px). \tag{F}
\]

**Dwork 引理（手写证明）.** 设 \(f=\sum a_nx^n\in1+x\mathbb Q[[x]]\)，且 \(f(x)^p=f(x^p)\,u(x)\)，其中 \(u\in1+px\mathbb Z_{(p)}[[x]]\)。则 \(f\in\mathbb Z_{(p)}[[x]]\)。

*证明.* 对 \(n\) 归纳，设 \(a_0,\dots,a_{n-1}\in\mathbb Z_{(p)}\)（\(n\ge1\)）。令 \(f_{<n}=\sum_{i<n}a_ix^i\in\mathbb Z_{(p)}[x]\)。

1. \(f^p\) 的 \(x^n\) 系数：\([f^p]_n=[f_{<n}^p]_n+p\,a_n\)。（\(f=f_{<n}+a_nx^n+O(x^{n+1})\)，展开 \(p\) 次幂，含 \(a_nx^n\) 两次及以上的项次数 \(>n\)；含一次的项为 \(p\,a_nx^nf_{<n}^{p-1}\)，其 \(x^n\) 系数为 \(pa_n\)，因 \(f_{<n}(0)=1\)。）
2. 右端：\([f(x^p)u]_n=\sum_{j\le n}[f(x^p)]_j[u]_{n-j}\)。\([f(x^p)]_j\) 只涉及 \(a_{j/p}\)，\(j/p\le n/p<n\)，故整；\([u]_0=1\)，\([u]_m\in p\mathbb Z_{(p)}\)（\(m\ge1\)）。所以 \([f(x^p)u]_n\equiv[f(x^p)]_n\pmod{p\mathbb Z_{(p)}}\)。
3. **剩余域 \(\mathbb F_p\) 上的 Frobenius 是恒等**：\(\mathbb Z_{(p)}/p\cong\mathbb F_p\)，其中 \(c^p=c\)；又 \((\sum c_ix^i)^p\equiv\sum c_i^px^{ip}\pmod p\)。故 \(f_{<n}(x)^p\equiv f_{<n}(x^p)\pmod{p\mathbb Z_{(p)}[x]}\)，\([f_{<n}^p]_n\equiv[f_{<n}(x^p)]_n=[f(x^p)]_n\)（最后一步因 \(n/p<n\)）。
4. 由 1–3：\(pa_n=[f(x^p)u]_n-[f_{<n}^p]_n\in p\mathbb Z_{(p)}\)，故 \(a_n\in\mathbb Z_{(p)}\)。∎

**应用到 \(E_p\).** 由 (F)，\(u(x)=\exp(px)\)，其系数 \(p^n/n!\)。\(u\in1+px\mathbb Z_{(p)}[[x]]\) 正是 Lean 定理 `isPIntegral_pow_pred_div_factorial`（\(p^n/n!=p\cdot p^{n-1}/n!\)）。所以 \(E_p\in\mathbb Z_{(p)}[[x]]\)。

**与第 1 周的联系（本周的观察）.** 第 3 步用到的正是第 1 周「恒等」一类：\(\mathbb Z/p\) 上 \(x\mapsto x^p\) 是恒等（`ATNP/Tensor/InformationLowerBound.lean :: frobenius_comp_eq`，第 1 周 C7 的已证障碍）。在第 1 周它被判为「不产生信息」；在 Dwork 引理里它是把模 \(p\) 同余提升为 \(p\)-整性的关键一步。两者不矛盾：恒等 Frobenius 本身不产生多重性，但它与 \(p\) 次幂展开中的因子 \(p\)（第 1 步的 \(pa_n\)）结合，把一阶同余变成整性。

**形式化状态.**

| 部分 | 状态 |
|---|---|
| \(u=\exp(px)\) 的系数在 \(p\mathbb Z_{(p)}\) 中 | Lean（`isPIntegral_pow_pred_div_factorial`） |
| 递推定义的序列 = \(\exp L_p\) 的系数（§1.2） | 手写，未形式化 |
| 函数方程 (F) | 手写，未形式化（需要 `PowerSeries.subst`、`expand` 与指数的加法公式） |
| Dwork 引理 | 手写，未形式化（P57） |
| 全部 \(a_n\in\mathbb Z_{(p)}\) | **未在 Lean 中证明**；只由上面的手写链条推出 |

**另一条文献路线（未核对，仅登记）.** \(n!\,a_n\) 等于 \(S_n\) 中阶为 \(p\) 的幂的元素个数（指数公式），而 Frobenius（1895）定理说：有限群中 \(x^m=1\) 的解数是 \(\gcd(m,|G|)\) 的倍数。取 \(m=p^k\)、\(k\) 充分大，得 \(p^{v_p(n!)}\mid n!\,a_n\)，即 \(a_n\in\mathbb Z_{(p)}\)。两条结论的陈述与指数公式的适用条件本项目都没有核对，不作依赖。

## 4. 整除权重（W09-07、W09-08）

### 4.1 定义

对任意指标类型 \(\iota\) 上的整数数组 \(T:\iota\to\mathbb Z\)，`DivWeightGE p k T` 表示 \(p^k\) 整除每个分量。若 \(T\ne0\)、指标有限，它等价于 \(w_p(T):=\min_iv_p(T_i)\ge k\)（内容赋值，计划 W09-07 的第一个候选）。本项目只用谓词形式（§2）。

### 4.2 性质（Lean）

| 声明 | 内容 | 性质 |
|---|---|---|
| `divWeightGE_zero`、`DivWeightGE.mono` | \(w\ge0\)；\(w\ge k\Rightarrow w\ge j\)（\(j\le k\)） | 非负、单调 |
| `DivWeightGE.mulVec` | \(w(T)\ge k\)，矩阵 \(A\) 的元素都被 \(p^a\) 整除 ⇒ \(w(AT)\ge a+k\) | **可加**（线性映射） |
| `DivWeightGE.mulVec_of_int` | 整数矩阵不降低权重 | 在一切整线性映射下单调 |
| `outerInt`、`DivWeightGE.outerInt`、`not_divWeightGE_outerInt` | \(w(T\otimes S)\ge j+k\)；若 \(w(T)=j\)、\(w(S)=k\) 恰好（\(p\) 素），则 \(w(T\otimes S)=j+k\) 恰好 | **精确可加**（外积） |
| `pow_dvd_pow_pow_sub_pow_pow` | 任意交换环中：\(p^j\mid a-b\)（\(j\ge1\)）⇒ \(p^{j+r}\mid a^{p^r}-b^{p^r}\) | 同余精度随迭代**线性增长** |
| `DivWeightGE.pow_pow_sub` | 上式逐分量：\(w(T-S)\ge j\Rightarrow w(T^{\circ p^r}-S^{\circ p^r})\ge j+r\) | 同上（数组层面） |
| `not_pow_dvd_pow_pow_sub_pow_pow` | \(p\) 奇、\(p\nmid a\)、\(p^j\Vert a-b\) ⇒ \(p^{j+r}\Vert a^{p^r}-b^{p^r}\) | 增长恰为 \(r\)（Mathlib 升幂引理 `Int.emultiplicity_pow_sub_pow`） |
| `two_counterexample` | \(p=2\) 时精确性失败 | 反例 |

**定性（计划 §1.3 第 2 条）.** 线性映射与外积下的可加性直接来自 \(v_p(ab)=v_p(a)+v_p(b)\) 与 \(v_p(a+b)\ge\min\)，**是初等性质**，单独不能支撑 Gate C。升幂一行有真正的算术内容（二项式展开中 \(p\) 的分布；Mathlib 的 LTE），但它是关于单个整数差的。

### 4.3 对审核关注点的回答：\(p\)-进赋值的增长变成了什么数学对象

审核最关心「能否把 \(p\)-进赋值的增长从独立的数论事实推进到第 3 周可用的数学对象」。本周的回答：

1. **对象.** 一个整数数组（\(\iota\) 任意，可以是三阶张量的指标集 \(\alpha\times\beta\times\gamma\)）连同它的整除权重谓词 `DivWeightGE p k`。增长被表述为数组之间的**关系**，而不是一个数：从 \(w(T-S)\ge j\)（\(j\ge1\)）得到 \(w(T^{\circ p^r}-S^{\circ p^r})\ge j+r\)。
2. **可组合性.** 权重在三种运算下有明确的规则：整线性映射加上矩阵权重；外积精确相加；逐分量 \(p^r\) 次幂加 \(r\)。第 3 周的张量运算（模积、限制、张量积）都是前两种的特例：限制 \((A,B,C)\cdot T\) 是 \(T\) 乘以 Kronecker 矩阵 \(A\otimes B\otimes C\)，故权重至少加上 \(a+b+c\)。
3. **限制（必须写明）.**
   - 逐分量 \(p^r\) 次幂**不是**张量限制，也不与模积交换；它不在限制预序 `Restricts` 之内。第 3 周若要用增长，必须先决定在哪个对象上取 \(p\) 次幂（张量的元素？限制矩阵的元素？），这一选择本周没有做。
   - 内容权重对展平秩只给出平凡信息：\(w_p(T)\ge1\) 意味着 \(T\bmod p=0\)，模 \(p\) 的秩为 0；而 \(\mathbb Q\) 上的秩不受 \(T\mapsto p^kT\) 影响。**真正影响秩的是子式的赋值**（计划 W4 候选 1：模 \(p\) 的秩严格下降当且仅当 \(p\) 整除全部 \(r\times r\) 子式），而子式在矩阵乘积下的行为需要 Cauchy–Binet 公式；Mathlib v4.37.0 中没有找到它，本周不定义子式权重，登记为 P56。
   - 所以本周得到的是一个**可组合的整除对象**，不是一个**测量**。它是否影响张量测量，是第 3、4 周的问题，本周不预设。

## 5. 与张量模型的联系（W09-09，调查结论，不写桥接定理）

| 已有对象 | 系数 | 与 `DivWeightGE` 的关系 |
|---|---|---|
| 第七月 `ATNP/Tensor/ArithmeticTensorModel.lean`、`ArithmeticDivisibility.lean`（冻结） | \(\mathbb C\) 值向量与密度矩阵；「整除」指指标集 \(\mathbb Z/b\to\mathbb Z/a\)（\(a\mid b\)）的商映射 `quotMap` 与 CRT 分解 | **没有直接联系**：\(\mathbb C\) 上没有 \(p\)-进赋值；第七月的「整除」是指标结构，不是系数的整除。要联系，需要一个整数结构（例如 `quotMatrix` 的 0/1 元素是整数），本周没有构造 |
| 第八月 `ATNP/Tensor/ArithmeticTensorSpectrum.lean :: Tensor3`、`flatRank₁₂₃`、`Restricts`（冻结） | 一般域 `K`（该节变量 `[Field K]`） | `Tensor3 ℤ` 不能直接使用（\(\mathbb Z\) 不是域）。整数张量须经两个铸造进入：\(T_{\mathbb Q}\)（铸到 \(\mathbb Q\)）与 \(T_{\mathbb F_p}\)（铸到 `ZMod p`）。`DivWeightGE` 作用在铸造之前的整数数组上（`α × β × γ → ℤ`，或柯里化前后转换）。第 4 周的桥接须写出这两个铸造与权重的关系 |
| 分层（计划 C8） | — | 第 3 周的 `TensorMultiplicity` 在张量层，不能导入 `DworkDivisibility`；权重与张量测量只能在第 4 周的桥接层 `LocalGlobalGain` 相遇。`DivWeightGE` 对指标类型是泛型的，桥接时不需要修改本模块 |

**调查结论.** 本周的整除对象与第七、八月的张量模型之间目前只有「整数张量 → 两个铸造」这一条可行的接口；它能否产生非平凡的测量约束，取决于子式权重（P56）与第 3 周的张量多重性定理。

## 6. 外部对照（只对照陈述；外部声称，本项目未复核）

只读副本 `openai/math @ d8a83e95`（与上游 `25d68c0` 在 ERH 目录逐字节相同），前缀 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Pressure/Tag/`。外部工具链为 Lean `v4.34.1`，与本项目 `v4.37.0` 不同；本项目**没有**构建外部仓库。

| 外部声明 | 陈述（外部声明已读） | 与本项目的对照 | 状态 |
|---|---|---|---|
| `ArtinHasse.lean :: logSeries` | 系数为 \(1/n\)（若 \(n=q^j\)），否则 0 | 即 §1.1 的 \(L_p\)（\(q=p\)） | 外部声明已读；定义层面一致（本项目机械核对：读定义） |
| `ArtinHasse.lean :: series` | `subst (logSeries K q) (exp K)`，即 \(\exp\circ L_q\)，系数在一般域 `K` 中 | 本项目用递推 (R) 定义系数；两者相等是 §1.2 的手写论证 | 外部声明已读；等同未在 Lean 中核对 |
| `ArtinHasse.lean :: series_eq`（private） | `expand p (series K p) * rescale p (exp K) = (series K p) ^ p`，即 \(E(x^p)\exp(px)=E(x)^p\) | 即 §3.2 的 (F) | 外部声明已读（private 引理，只读签名） |
| `ArtinHasse.lean :: dwork`（private） | 环 `A` 带 `φ : A →+* K`、`r : A →+* ZMod p`（`r a = 0 ⇒ p ∣ a`），`map r g = 1`，`expand p f * map φ g = f ^ p` ⇒ `f` 的系数来自 `A` | 即 §3.2 的 Dwork 引理（外部把 \(\mathbb Z_{(p)}\) 抽象为 `A`，把「\(u\equiv1\bmod p\)」写成 `map r g = 1`） | 外部声明已读 |
| `ArtinHasse.lean :: integral` | 非阿基米德绝对值 `v`，`v p < 1` ⇒ 对一切 `n`，`v (coeff n (series K p)) ≤ 1` | 本项目只有有限范围（§3.1）；全部 \(n\) 只有手写链条 | 外部声称，本项目未复核 |
| `Dwork.lean :: dwork_integral` | 在某个带 \(\pi^{p-1}=-p\) 的数据 `D` 下，\(\exp(\pi s\,x-\pi s^p\,x^p)\) 的系数整（文件中的斜率论证） | 本项目本周没有对应对象（Dwork 指数 \(\theta(x)=\exp(\pi(x-x^p))\) 未定义） | 外部声明已读；与本项目无对应 |

**路线差异.** 外部经 `PowerSeries.subst` 与指数的加法公式得到 (F)，再用抽象环 `A` 上的 Dwork 判别法；本项目经系数递推与有限范围的逐项论证，Dwork 引理只有手写证明。本项目的任何 Lean 定理都**不依赖**外部结论（文件导入层、声明调用层、证明依赖层都不含外部代码；`scripts/Month09DependencyAudit.lean` 的 Dwork 层审计）。

## 7. 本项目独立证明 / 外部依赖 一览

| 结论 | 本项目独立证明 | 依赖外部 |
|---|---|---|
| 系数递推与 \(n<p\)、\(n=p\) 的闭式 | Lean | 否 |
| \(n<2p\) 与 \(p=2,3\) 有限范围的 \(p\)-整性 | Lean | 否 |
| \(\exp(px)\) 系数在 \(p\mathbb Z_{(p)}\) | Lean | 否 |
| 递推 = \(\exp L_p\)；函数方程 (F)；Dwork 引理；全部系数整 | 手写，未形式化 | 否（外部有对应 Lean 声明，未复核，未使用） |
| 整除权重的单调、可加、外积精确可加 | Lean（初等） | 否 |
| 同余精度的线性增长与 LTE 精确性 | Lean（LTE 引用 Mathlib） | 否 |
| Dwork 指数 \(\exp(\pi(x-x^p))\) 的整性 | 无 | 外部 `dwork_integral`（未使用） |

**不以公理或结构体字段假定整除性**：`DworkDivisibility.lean` 没有 `axiom`、`structure`、`class`；`IsPIntegral`、`DivWeightGE` 是 `def` 谓词，没有任何定理把它们当作前提而不证明（verify 脚本检查）。

## 8. 边界

- 本文没有张量测量，没有增益，没有 Gate C 的结论。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵；本文不假设二者之间的任何映射。
- \(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- **RH 未由本项目证明。**
