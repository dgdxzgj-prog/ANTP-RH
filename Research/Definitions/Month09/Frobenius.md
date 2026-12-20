# Frobenius：有限域、\(\mathbb Z/p^r\) 与数环（第九个月第 1 周）

Lean：`ATNP/NumberTheory/FrobeniusStructure.lean`（数论层；只导入 Mathlib；无 \(\zeta\)、L 级数、其他 `ATNP` 模块）。引用格式 `文件 :: 声明名`；文中「本模块」指该文件。凡标「Mathlib」的结论只引用，不算本项目成果。

本周的关键问题是

\[
\text{Frobenius 的局部作用}\ \stackrel{?}{\Longrightarrow}\ \text{可累计的算术多重性}.
\]

本周只研究前半部分：Frobenius 在三类对象上各自产生什么信息。后半部分不预设。

---

## 1. 定义与约定

| 记号 | 定义 | 定义域与约定 |
|---|---|---|
| \(F_p\) | \(x\mapsto x^p\) | 任意幺半群上都可写；只有在特征 \(p\) 的交换环上才是环同态（Mathlib `frobenius R p`，需 `ExpChar R p`） |
| \(F_p^{\,d}\) | \(d\) 次迭代，\(x\mapsto x^{p^d}\) | `pow_iterate`（Mathlib）；本模块 `isPeriodicPt_pow_iff`：\(x\) 是 \(F_p\) 的 \(d\) 周期点 ⇔ \(x^{p^d}=x\) |
| 轨道长度 | \(x\) 在 \(F_p\) 下的最小周期 `minimalPeriod (·^p) x` | 非周期点的最小周期按 Mathlib 约定为 0；有限域中每个点都是周期点 |
| 有限域 | \(K\)，`Nat.card K = p ^ n` | 本模块不要求 \(p\) 为素数的地方不加该假设；计数结论要求 \(p\) 素、\(n\ne0\) |
| \(\mathbb Z/p^r\) | `ZMod (p ^ r)` | \(p\) 素（`Fact p.Prime`）；多数结论要求 \(r\ne0\) 或 \(r\ge2\) |
| 算术 Frobenius | `AlgHom.IsArithFrobAt φ Q`：\(\forall x,\ \varphi(x)-x^{q}\in Q\)，\(q=\#(R/(Q\cap R))\)（Mathlib） | 不要求未分歧；**唯一性**需要未分歧（`AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`，Mathlib） |
| Frobenius 类 | `frobClass R G Q := ConjClasses.mk (arithFrobAt R G Q)`（本模块） | \(G\) 有限群作用于 \(S\)，\(R\) 为不变子环（`Algebra.IsInvariant R S G`），\(Q\) 素且 \(S/Q\) 有限 |
| 辅助素数条件 | `AuxPrimeCond N B p` := \(p\) 素 \(\wedge\) \(B<p\) \(\wedge\) \(p\equiv1\pmod N\)（本模块） | \(N=0\) 时同余退化为 \(p=1\)，与素性矛盾，故存在性定理要求 \(N\ne0\) |

---

## 2. 有限域：置换与轨道（W09-02）

设 \(K\) 有限域，\(\#K=p^n\)。

| 结论 | Lean | 来源 |
|---|---|---|
| \(x^{p^n}=x\) | `pow_card_eq_self_of_card` | Mathlib `FiniteField.pow_card` 的改写 |
| \(x^{p^d}=x\iff x^{p^{\gcd(d,n)}}=x\) | `pow_pow_eq_self_iff_gcd` | 本模块。周期点的 gcd 引理 `IsPeriodicPt.gcd`（Mathlib） |
| 轨道长度整除 \(n\) | `minimalPeriod_pow_dvd` | 本模块 |
| 在有限整环中 \(x\mapsto x^m\)（\(m>1\)）至多 \(m\) 个不动点 | `card_fixed_pow_le` | 本模块（\(X^m-X\) 的根数） |
| \(F_p^{\,d}\) 至多 \(p^{\gcd(d,n)}\) 个不动点 | `card_fixed_pow_pow_le` | 本模块 |
| \(n\ge2\) ⇒ \(\exists x,\ x^p\ne x\) | `exists_pow_ne_self` | 本模块 |
| \(\mathbb F_4\)：\(\exists x,\ x^2\ne x\)；存在长度 2 的轨道 | `galoisField_two_two_exists_pow_ne_self`、`galoisField_two_two_minimalPeriod` | 本模块（非平凡有限域实例） |
| \(F_p\) 作为 \(\mathrm{Gal}(\mathbb F_{p^n}/\mathbb F_p)\) 的元素阶为 \(n\)、生成 Galois 群 | `FiniteField.orderOf_frobeniusAlgEquivOfAlgebraic`、`bijective_frobeniusAlgEquivOfAlgebraic_pow` | **Mathlib**，只引用 |

**推论（\(\gcd(d,n)=1\)）。** \(F_p^{\,d}\) 的不动点至多 \(p\) 个，即只有素子域。这是「迭代次数」与「可见信息」之间的第一个精确关系：\(d\) 次迭代能看到的只是 \(\gcd(d,n)\) 次迭代能看到的东西。

**未证（P52）。** 等号 \(\#\mathrm{Fix}(F_p^{\,d})=p^{\gcd(d,n)}\) 需要子域存在性（或 \(X^{p^e}-X\) 在 \(K\) 中分裂），本周不做。

---

## 3. \(\mathbb Z/p^r\)：有限域结论不能推广（W09-03）

设 \(p\) 素，\(r\ge1\)。

**术语（第 1 周审核修订）。** 本节把 \(\mathbb Z/p^r\) 上的映射 \(P_p:x\mapsto x^p\) 一律称为「\(p\) 次幂映射」。\(r\ge2\) 时它**不是环同态**（`zmod_not_ringHom_pow`），因此不是有限域意义下的 Frobenius 环自同态；「Frobenius」在本节只作为对其迭代行为的类比。表中 \(P_p^{\,k}\) 表示 \(k\) 次迭代 \(x\mapsto x^{p^k}\)。

| 结论 | Lean | 说明 |
|---|---|---|
| \(r\ge2\) ⇒ \(x\mapsto x^p\) 不是单射 | `zmod_pow_not_injective` | 见证：\((p^{r-1})^p=0=0^p\)，而 \(p^{r-1}\ne0\)（`zmod_natCast_pow_pred_ne_zero`）。需要 \((r-1)p\ge r\) |
| \(r\ge2\) ⇒ \(x\mapsto x^p\) 不是环同态 | `zmod_not_ringHom_pow` | `ZMod n` 到自身的环同态只有恒等（`RingHom.ext_zmod`，Mathlib），而 \(x^p\) 不是恒等 |
| \(x^{p^r}=x^{p^{r-1}}\)，即 \(P_p^{\,r}=P_p^{\,r-1}\) | `zmod_pow_pow_eq`、`zmod_pow_iterate_succ` | 单位：\(x^{\varphi(p^r)}=1\)，\(\varphi(p^r)=p^{r-1}(p-1)\)。非单位：\(p\mid x\)（`zmod_dvd_of_not_isUnit`），且 \(r\le p^{r-1}\)（`le_prime_pow_pred`），两边都是 0 |
| \(x^{p^{r-1}}\) 是 \(P_p\) 的不动点 | `zmod_teichmuller_fixed` | Teichmüller 代表元 |
| 不动点上 \(P_p^{\,k}\) 为恒等 | `zmod_teichmuller_of_fixed` | 故 \(x\mapsto x^{p^{r-1}}\) 是到 \(\mathrm{Fix}(P_p)\) 的收缩 |
| 不动的非单位只有 0 | `zmod_eq_zero_of_pow_eq_self` | |
| 不动的单位满足 \(x^{p-1}=1\) | `zmod_pow_pred_eq_one` | |
| \(\mathbb Z/9\)：\(\mathrm{Fix}(x^3)=\{0,1,8\}=\mathrm{Im}(x^3)\) | `zmod9_fixed_pow_three`、`zmod9_image_pow_three` | `decide`。\(r=2\)：一步即稳定 |
| \(\mathbb Z/27\)：\(\#\mathrm{Im}(x^3)=7\)；\(\mathrm{Im}(x^9)=\mathrm{Fix}(x^3)=\{0,1,26\}\) | `zmod27_card_image_pow_three`、`zmod27_image_pow_nine`、`zmod27_fixed_pow_three` | `decide`。\(r=3\)：第一步未稳定，第二步稳定 |

**三类有限环的对照。**

| 环 | \(p\) 次幂映射 \(x\mapsto x^p\) 是环同态？ | 单射？ | 迭代行为 |
|---|---|---|---|
| 有限域 \(\mathbb F_{p^n}\) | 是 | 是（置换） | 周期，\(F^n=\mathrm{id}\)；轨道长度整除 \(n\) |
| 特征 \(p\) 的有限约化环（有限域之积） | 是 | 是（Mathlib `PerfectRing.ofFiniteOfIsReduced`） | 同上，逐分量 |
| 特征 \(p\) 的非约化有限环，如 \(\mathbb F_p[\varepsilon]/(\varepsilon^2)\) | 是（Mathlib `frobenius`） | 否（\(\varepsilon^p=0\)） | 本周未形式化，标准事实 |
| \(\mathbb Z/p^r\)，\(r\ge2\)（特征 \(p^r\)） | **否**（`zmod_not_ringHom_pow`） | **否**（`zmod_pow_not_injective`） | 第 \(r-1\) 步后稳定，像收缩为不动点集（`zmod_pow_iterate_succ`） |

所以「有限域上 Frobenius 是自同构」不能推广到 \(\mathbb Z/p^r\)：那里的 \(p\) 次幂映射根本不是环同态。在 \(\mathbb Z/p^r\) 上，\(p\) 次幂映射的迭代**丢失**信息：经过 \(r-1\) 步，每个元素被它的 Teichmüller 代表元取代。

**与整除的关系（第 2 周的入口）。** `zmod_pow_pow_eq` 说的是 \(x^{p^r}\equiv x^{p^{r-1}}\pmod{p^r}\)。换成整数，这是「\(p\) 次幂迭代使差的 \(p\)-进赋值逐步增加」的一个实例；一般形式是升幂引理（Mathlib `emultiplicity_pow_sub_pow_of_prime`），第 2 周研究。这里累计的是**同余精度**，不是多重性。

**未证（P52）。** \(\mathbb Z/p^r\) 中 \(F_p\) 的不动点恰有 \(p\) 个（0 与 \(p-1\) 个单位根）的一般证明；本周只有 \(p=3\)、\(r=2,3\) 的实例。

---

## 4. 数环：Frobenius 恒等与共轭类（W09-04）

设 \(R\to S\) 交换环的代数，\(Q\subset S\) 素理想，\(S/Q\) 有限，\(P=Q\cap R\)，\(q=\#(R/P)\)。

**定理（`isArithFrobAt_id_iff`）。** 恒等映射是 \(Q\) 处的算术 Frobenius，当且仅当 \(\#(S/Q)=q\)，即剩余次数 \(f(Q\mid P)=1\)。

证明要点：\(S/Q\) 是有限整环，故为域；\(R/P\hookrightarrow S/Q\) 给出 \(q\le\#(S/Q)\)，且 \(q\ge2\)。若恒等是 Frobenius，则 \(S/Q\) 的每个元素都是 \(X^q-X\) 的根，故 \(\#(S/Q)\le q\)。反之，\(\#(S/Q)=q\) 时 \(y^q=y\) 对 \(S/Q\) 的每个元素成立（`FiniteField.pow_card`）。

**解释。** 在 \(Q\) 处，「Frobenius 恒等」与「剩余域没有扩张」是同一件事：此时 Frobenius 不携带任何轨道信息。这是 `frobenius_comp_eq`（第七个月：\(\mathbb Z/p\) 上 \(x^{p^r}=x\)）在数环中的一般形式。

**Frobenius 类（`frobClass`、`frobClass_eq`）。** 在 \(G\) 有限、\(R\) 为不变子环时，Frobenius 元素存在（Mathlib `IsArithFrobAt.exists_of_isInvariant`），同一 \(P\) 上不同 \(Q\) 的 Frobenius 共轭（Mathlib `isConj_arithFrobAt`）。`frobClass_eq` 只是把它写成共轭类相等，**不是本项目的成果**。

**未分歧条件。** `IsArithFrobAt` 本身不要求未分歧；Frobenius 在分歧素数处只确定到惯性群的元素（Mathlib `IsArithFrobAt.mul_inv_mem_inertia`），唯一性需要未分歧（`eq_of_isUnramifiedAt`）。数域中「\(p\nmid\) 判别式 ⇒ 未分歧」本周未形式化，是辅助素数条件中「不整除 \(D\)」一项的来源（§5）。

**共轭类与分解型（文献，未形式化）。** 对 Galois 扩张 \(L/K\) 与未分歧素数 \(\mathfrak p\)，Frobenius 类的阶等于剩余次数 \(f\)，\(\mathfrak p\) 分解为 \(g=[L:K]/f\) 个素理想。轨道语言：\(\mathrm{Frob}\) 在 \(\mathrm{Hom}(L,\overline K)\) 上的轨道长度都是 \(f\)、轨道个数是 \(g\)。本模块只证明了 \(f=1\) 的一端（恒等 ⇔ \(f=1\)）。

---

## 5. 辅助素数（W09-05）

| 结论 | Lean |
|---|---|
| `AuxPrimeCond N B p` ⇒ \(\gcd(p,N)=1\) | `AuxPrimeCond.coprime` |
| `AuxPrimeCond N B p`，\(0<D\le B\) ⇒ \(p\nmid D\) | `AuxPrimeCond.not_dvd` |
| \(N\ne0\) ⇒ 对任意 \(B,k\) 存在 \(k\) 个互不相同的 \(p\) 满足 `AuxPrimeCond N B p` | `exists_auxPrimes` |

存在性用 Mathlib `Nat.exists_prime_gt_modEq_one`（分圆多项式的初等证明，不经 L 级数）。于是四个局部条件——素数、大于给定界、\(\equiv1\pmod N\)、不整除给定的非零 \(D\)（如判别式，取 \(B\ge D\)）——可以**同时**满足，且可取任意多个互不相同的素数。

**本周最重要的限制。** \(p\equiv1\pmod N\) 恰好是 \(p\) 在分圆域 \(\mathbb Q(\zeta_N)\) 中完全分裂的条件，即 \(\mathrm{Frob}_p\) 在 \(\mathrm{Gal}(\mathbb Q(\zeta_N)/\mathbb Q)\cong(\mathbb Z/N)^\times\) 中**为恒等**（标准事实，未形式化，P53）。所以本层能无条件提供的辅助素数，在分圆域里恰好属于「Frobenius 恒等」这一类。要得到 Frobenius 非平凡的辅助素数（\(p\equiv a\pmod N\)，\(a\ne1\)），需要 Dirichlet 定理（Mathlib 有，经 L 级数，按计划 C5、C8 不进本层），或一般 Galois 扩张中的 Chebotarev（Mathlib 没有）。

---

## 6. Frobenius 产生的四类信息（W09-05）

| 类型 | 出现在哪里 | 信息 | 是否随迭代累计 |
|---|---|---|---|
| 恒等 | \(\mathbb Z/p\)（`frobenius_comp_eq`）；数环中 \(f=1\) 的素理想（`isArithFrobAt_id_iff`）；\(p\equiv1\pmod N\) 的素数在 \(\mathbb Q(\zeta_N)\) 中 | 无 | 否 |
| 置换 | \(\mathbb F_{p^n}\)，\(n\ge2\) | 轨道结构：每点的轨道长度 \(\mid n\)（`minimalPeriod_pow_dvd`）；\(d\) 次迭代只看到 \(\gcd(d,n)\)（`pow_pow_eq_self_iff_gcd`） | 否：\(F^n=\mathrm{id}\)，周期 |
| 非平凡轨道 | \(\mathbb F_4\) 中长度 2 的轨道（`galoisField_two_two_minimalPeriod`）；数域中 \(f\ge2\) | 轨道长度 = 剩余次数（数域情形未形式化） | 否 |
| 收缩（非单射；类比） | \(\mathbb Z/p^r\)，\(r\ge2\) 上的 \(p\) 次幂映射（不是环同态） | 第 \(r-1\) 步后只剩 Teichmüller 代表元（`zmod_pow_iterate_succ`、`zmod_teichmuller_fixed`） | **丢失**而非累计；累计的只是同余精度 |

**轨道数与轨道长度分别表达的信息。** 在 \(\mathbb F_{p^n}\) 上，长度为 \(e\) 的轨道恰由次数为 \(e\) 的元素组成，长度 \(e\) 的轨道数等于 \(\mathbb F_p\) 上 \(e\) 次首一不可约多项式的个数（文献，未形式化）。数域中，Frobenius 类的轨道长度给出剩余次数 \(f\)，轨道个数给出分裂个数 \(g\)。二者都是**离散、有界**的量（\(f\mid n\) 或 \(f\le[L:K]\)），不随迭代增长。

---

## 7. 第 1 周对关键问题的回答

**前半部分（本周证明）。** Frobenius 的局部作用产生三类可验证的结构：有限域上的置换与轨道（周期 \(n\)），\(\mathbb Z/p^r\) 上 \(p\) 次幂映射的收缩（第 \(r-1\) 步稳定；该映射不是环同态，「Frobenius」只是类比），数环中的共轭类（恒等 ⇔ \(f=1\)）。

**后半部分（不预设）。** 这三类结构都**不是**可累计的多重性：置换是周期的，共轭类的数据有界，\(\mathbb Z/p^r\) 上 \(p\) 次幂映射的迭代丢失信息。唯一随迭代单调增长的量是同余精度（\(p\)-进赋值），它属于第 2 周的整除权重，能否转化为张量测量的约束，第 3、4 周研究。

**本周没有**：张量；增益；放大。费马小定理 \(a^p\equiv a\pmod p\) 是「恒等」一类的特例，不是 Frobenius 放大。

---

## 8. 开放问题（登记于 `Research/OpenProblems.md`）

- **P52**：有限域中 \(\#\mathrm{Fix}(F_p^{\,d})=p^{\gcd(d,n)}\) 的等号；\(\mathbb Z/p^r\) 中 \(\#\mathrm{Fix}(F_p)=p\) 的一般证明。
- **P53**：分圆域 \(\mathbb Q(\zeta_N)\) 中 \(\mathrm{Frob}_p\leftrightarrow p\bmod N\) 的形式化；由此「\(p\equiv1\pmod N\) ⇔ Frobenius 恒等」；数域中 \(p\nmid\mathrm{disc}\) ⇒ 未分歧。
- **P54**：Frobenius 非平凡的辅助素数的存在性：经 Dirichlet（L 级数）或 Chebotarev，只能在条件化或桥接层使用。
