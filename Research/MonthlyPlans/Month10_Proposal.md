# 第十个月研究方向建议（决策文档，不是计划）

版本 0.1 · 2026-12-20。依据：第九个月第 4 周与月末审核（A−，通过；第九个月阶段性完成，Gate C 未通过），归档 [`Audit/Month09_Week04.md`](../../Audit/Month09_Week04.md)；月末审计 [`Audit/Month09.md`](../../Audit/Month09.md)；开放问题 P60–P62（[`OpenProblems.md`](../OpenProblems.md)）。

**状态：第十个月未启动。** 本文只为 P61 的方向决策提供材料：每个方向的数学内容、启动前必须通过的检验与停止规则。用户决定方向后再写正式计划 `Month10.md`。本文所有新数学都是手写或有限样本数值，**不是**定理；数值见 `scripts/month09_postreview_checks.py`。RH 未由本项目证明。

---

## 1. 第九个月留下的教训

1. **Frobenius 在域上看不见.** 在 \(\mathbb F_p\) 上 Frobenius 是恒等；在 `frobPair` 族上域秩对迭代不变（Lean）。在一般族上域秩可以随迭代变化，但审核后的数值检查显示这不是 Frobenius 特有的：Hadamard 幂 \((1+x_iy_j)^k\) 的 \(\mathbb Q\) 秩为 \(k+1\)，\(\mathbb F_p\) 秩只依赖 \(k\bmod(p-1)\)，\(p\) 的幂与其他 \(k\equiv1\pmod{p-1}\) 表现相同（检查 1）。
2. **能看见 Frobenius 的是精度，而精度有高度代价.** `frobPair` 的 \(p\)-进精度为 \(j+r\)，但元素高度的对数增长约 \(p^r\)；按高度归一化后趋于 0（检查 3c：\(r=0,\dots,4\) 时 \(p\) 部分 / 高度 \(=0.40,0.26,0.13,0.059,0.025\)）。
3. **局部与全局只用互素就能连接**（`LocalGlobalGain.lean :: prod_pow_le_natAbs_of_minorDvd`），这一步本身没有算术内容；有内容的必须是「局部下界从哪里来」。
4. **抽象接口不能替代对象.** 第八个月的 `gain_contradiction` 是逻辑骨架；无条件上界与下界本身不相容（`GainContradiction.lean :: not_unconditionalUpper_and_lower`），没有具体对象时它不产生信息。

## 2. 三个方向

### 方向 A：保留 C6（域上的展平秩、张量秩、限制预序）

**要找的东西.** 一个张量族，其域上的测量随 Frobenius 迭代严格变化，且变化不能由次数或有限域大小解释。

**现有证据.** 不利。\(\mathbb F_p\) 上 Frobenius 是恒等，任何模 \(p\) 测量只能经由 \(\mathbb Q\) 秩的变化间接看到迭代；而 \(\mathbb Q\) 秩看到的是多项式次数，不是 \(p\)。在 Hadamard 族上，指数选择对 \(\mathbb F_p\) 秩的影响至多 \(p-2\)，且由一切 \(k\equiv1\pmod{p-1}\) 共享（检查 1）。

**启动前检验.** 写出一个候选族并手写证明：同一 \(\mathbb Q\) 秩下，\(k=p^r\) 与一切非 \(p\) 幂指数的域测量不同。**停止规则.** 一周内给不出候选即停止。

**建议：不选。** 与审核判断一致。

### 方向 B（推荐）：扩展测量——饱和斜率

#### B.1 定义

对整数矩阵 \(M\)（\(\rho=\mathrm{rk}_{\mathbb Q}M>0\)），设行格为 \(L\subset\mathbb Z^n\)，饱和格为 \(L^{\mathrm{sat}}=(L\otimes\mathbb Q)\cap\mathbb Z^n\)。令

\[
G(M)=\gcd\{\rho\text{ 阶子式}\}=[L^{\mathrm{sat}}:L],\qquad
\iota(M)=\frac{\log G(M)}{\rho}=\mu(L^{\mathrm{sat}})-\mu(L),
\]

其中 \(\mu=\widehat{\deg}/\mathrm{rk}\)，\(\widehat{\deg}(L)=-\log\mathrm{covol}(L)\)（Arakelov / Bost 斜率；等式 \(\mathrm{covol}(L)=[L^{\mathrm{sat}}:L]\,\mathrm{covol}(L^{\mathrm{sat}})\) 是标准事实，手写）。局部部分 \(\iota_p(M)=v_p(G(M))\log p/\rho\)，\(\iota=\sum_p\iota_p\)。对张量 \(T\) 取展平：\(\iota_i(T)=\iota(\flat_iT)\)。

与第九个月的关系：\(v_p(G(M))\ge k\iff\) `MinorDvd (p^k) ρ M`，且 \(p\mid G(M)\iff\) 模 \(p\) 秩下降（`TensorMultiplicity.lean :: flatRank₁_castT_zmod_lt_iff_minorDvd` 在 \(t=\rho\) 处）。所以 \(\iota\) 把第九个月候选 1–3 收进一个数：局部整除给 \(\iota_p\) 的下界，一个非零 \(\rho\) 阶子式 \(\Delta\) 给 \(\iota\le\log|\Delta|/\rho\)（候选 2）。

#### B.2 审核要求的四项性质

| 要求 | 现状 | 证据级别 |
|---|---|---|
| (i) 张量积下的行为 | \(G(M\otimes N)=G(M)^{\mathrm{rk}N}G(N)^{\mathrm{rk}M}\)，故 \(\iota(M\otimes N)=\iota(M)+\iota(N)\)（可加）；直和 \(G(M\oplus N)=G(M)G(N)\)，故 \(\iota(M\oplus N)\) 是按秩加权的平均 | 手写（Smith 标准形：\(M\otimes N=(U\otimes U')(D\otimes D')(V\otimes V')\)，幺模矩阵的 Kronecker 积幺模）；数值 298 例 0 不符（检查 2）。是 P60 在 \(t=\rho\) 处的特例，不需要最小和组合 |
| (ii) 高度相容的归一化 | \(h(M)=\log\max|M_{ij}|\)。\(h(M\otimes N)=h(M)+h(N)\)（精确），故 \(\iota/h\) 在张量积下取**中间值** \((\iota_1+\iota_2)/(h_1+h_2)\) | 手写；初等 |
| (iii) 非平凡上下界 | 上界 \(0\le\iota\le\log\mathrm{covol}(L)/\rho\le h+\tfrac12\log n\)（\(\mathrm{covol}(L^{\mathrm{sat}})\ge1\) 与 Hadamard）。下界：局部整除 \(p^{k_p}\mid\) 全部 \(\rho\) 阶子式 ⇒ \(\iota\ge\sum_pk_p\log p/\rho\) | 上界手写 + 数值 400 例（检查 3b）；下界即 `MinorDvd` 的定义。**「非平凡」尚未达到**，见 B.3 |
| (iv) 与 `ArithmeticGain` 的严格联系 | 取配置 \(y=L\)，`base y` \(=L^{\mathrm{sat}}\)，`aug y` \(=L\)，两个价格都取同一个函数 \(H=J=\log\mathrm{covol}\)，`charge` \(=0\)，`n` \(=\rho\)，则 `ATNP/Tensor/ArithmeticGain.lean :: configGain` \(=\iota\)，是**等式**而非类比 | 手写；Lean 需要 \(\log\mathrm{covol}\) 的定义（Gram 行列式）与上述指数等式 |

另有一条手写性质：整数限制 \(S=AMB\) 且秩不变时 \(G(M)\mid G(S)\)，即 \(\iota(S)\ge\iota(M)\)（Cauchy–Binet，第九个月已有同类引理；数值 364 例 0 失败，检查 3a）。\(\iota\) 在限制下**增大**，单位张量处为 0。所以 \(\iota\) 是价格，**不是** Strassen 谱点，不得称谱点、渐近量或熵。

#### B.3 难点：要求 (iii) 的「非平凡」

- **张量幂不放大.** 由 (i)(ii)，\(\iota(T^{\otimes m})/h(T^{\otimes m})=\iota(T)/h(T)\)。任何增益只能来自非乘积结构（扭曲、限制、算术构造），不能来自张量幂。
- **规定的局部整除可以廉价买到（中国剩余定理基线）.** 对任意有限素数集 \(S\)，取 \(P=\prod_{p\in S}p\)、\(N=P+1\)，行 \((1,N),(N,1)\) 的行内容为 1，\(G=N^2-1=P(P+2)\)，于是 \(\sum_{p\in S}\iota_p/h\ge\tfrac12-o(1)\)，与 \(|S|\) 无关（检查 3d：\(|S|=3,\dots,15\) 时为 \(1.00,0.63,0.55,0.52,0.52\)；整体 \(\iota/h\approx1\)）。所以「机制对增长的素数集给出 \(\sum_S\iota_p/h\ge c\)」这类下界，只要 \(c\le\tfrac12\)（一般地 \(c\le1\)）就**不含信息**。
- **乘积公式约束.** \(\sum_{p\in S}\iota_p\le\iota\le h+\tfrac12\log n\)，且上界在一般矩阵上是紧的（基线已接近）。`frobPair` 只给一个素数，且 \(\iota_p/h\to0\)（检查 3c），远低于基线。

因此要求 (iii) 中「非平凡下界」唯一有内容的形式是**超额**：

> **(Q-B)** 是否存在一个**由固定算术规则决定**的族（元素是固定函数或幂级数在固定点的值，只有尺寸参数，没有为 \(S\) 调节的自由参数），以及一个假设 \(E\)，使得在 \(E\) 下机制强制 \(\sum_{p\in S}\iota_p>h+\tfrac12\log n\)（或加上阿基米德小性后超过），从而与无条件上界矛盾？

这正是 Liouville / 插值行列式 / 斜率方法的形状：方向 B 提供语言（斜率、张量可加、`configGain` 实例），有内容的一步与方向 C 相同。**评估：方向 B 的成功条件与方向 C 的启动条件重合；目前没有候选。** 方向 B 的独立价值是 B-0（把第九个月结果统一成一个有上下界和接口的量，并确定 \(\iota\) 不是谱点），这一步只需一周。

#### B.4 量词核对（要求 (iv) 的边界）

第八个月的 `LowerBound` 要求 \(\forall R\) 最终存在配置使增益 \(\ge R\)，而 \(\iota/h\le1+\log n/(2h)\) 无条件成立；归一化量不可能满足无界下界，且无条件上下界不相容（`not_unconditionalUpper_and_lower`）。所以接入接口时只能用未归一化的 \(\iota\)，高度约束放进可容许集 `adm`（尺度 \(s\) 下 \(h\le c\,s\)），而这时 `UpperBound` 中的常数 \(B\) 会依赖 \(s\)。启动前必须写出一个使两边量词都成立的 `adm`，否则 (iv) 只是实例化，不产生 Gate D。

#### B.5 检验点与停止规则

| 检验点 | 内容 | 通过条件 | 不通过时 |
|---|---|---|---|
| B-0（第 1 周） | 手写证明 B.2 全部四项与 B.4 的量词设计；由用户批准把 \(\iota\) 作为 C6 之外的新测量（扩大定义） | 四项手写证明完整；`adm` 写出 | 停止方向 B |
| B-1（第 2 周） | 研究 (Q-B)：候选族（Frobenius 扭曲 Vandermonde / 插值矩阵、Artin–Hasse 系数的 Hankel 矩阵、二项式系数矩阵中的 Kummer 进位），先数值、再手写；每个候选与中国剩余定理基线比较 | 一个由固定规则决定的族，在明确的假设 \(E\) 下手写证明局部下界**超过**无条件上界 \(h+\tfrac12\log n\)；低于基线或只达到基线的结果不算通过 | **停止方向 B**，转方向 C 储备或 Gate 重新设计；不进入 Lean |
| B-2（第 3–4 周，仅 B-1 通过后） | Lean：\(G\) 定义为最高阶子式的 `Finset.gcd`；限制整除（Cauchy–Binet）；张量积公式（需要 P60 \(t=\rho\) 特例）；`configGain` 等式 | 无 `sorry`、无新公理；依赖审计 | 记为形式化未完成，不影响数学判定 |

**不允许**：把 \(\iota\) 改名为增益而没有 B-1；在 B-1 之前写 Lean；用单素数、标量放大或中国剩余定理式的构造充当下界。

**项目方的判断.** 审核推荐 B；本文同意先做 B-0（低成本、能把第九个月的结果收拢，并给出接口实例与「不是谱点」的结论）。但 B.3 表明 B-1 的通过条件就是一个 Liouville 型超额论证，难度与方向 C 相同，**不应预期在第十个月通过**。建议把 B-1 视为方向 C 的第一次具体尝试，并按停止规则执行。

### 方向 C（储备）：放弃 Frobenius 放大

保留第九个月已证结果。若方向 B 在 B-1 停止（或直接选 C），候选机制是**插值行列式 / 乘积公式**：一个非零整数行列式满足 \(|\Delta|\ge1\)（Liouville 型下界），而解析或 \(p\)-进的局部小性给出上界；两者冲突即得矛盾。这与 B.3 的乘积公式约束是同一形状，所以方向 B 的定义（斜率、饱和指数）可以原样复用。文献（Laurent 的插值行列式、Bost 的斜率方法）为外部材料，本项目未复核。**启动条件**：写出一个与 \(\zeta\) 或素数分布有关、且局部小性可证的具体行列式；没有则不启动。

## 3. 其他主线

- **主线 B（Weil Gram，P62）.** 继续，但缩到一个问题：小支撑族（\(b<2a\)，素数项为 0）上极点项 + 阿基米德项的 Hermitian 形式是否半正定，先核对文献（Yoshida；Connes–Consani）的支撑条件与规范。即使成立也不含素数信息，不是 RH 的证据；文献结果外部声称，本项目未复核。
- **主线 C（算术谱模型）.** 按审核：保留为算术谱模型，**不再作为零点谱候选**；只有出现新结构（例如与方向 B / C 的斜率或行列式有关的谱量）时才继续。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- **Gate A（素数超额）.** 连续两个月未通过且无新输入，按 V2.0 §五建议资源转出（自第八个月起相关构造已暂停），请用户确认。
- **P60.** 方向 B 只需要 \(t=\rho\) 的特例；完整 P60（四项关闭条件）不作为第十个月目标。

## 4. 资源分配建议（若选方向 B）

| 项目 | 比例 | 说明 |
|---|---|---|
| 方向 B（B-0、B-1；B-2 视检验点） | 55% | 前两周只做手写与数值 |
| 主线 B（P62 文献核对与小支撑族） | 20% | 不做 Lean 扩展，除非得到可陈述的半正定定理 |
| P60 的 \(t=\rho\) 特例 | 10% | 仅 B-1 通过后 |
| 审计与工程 | 15% | 冻结清单不动；新模块单独审计 |
| 主线 C、Gate A 相关构造 | 0% | 暂停 |

## 5. 请用户决定

1. 方向：A / **B（建议）** / C。
2. 若选 B：是否批准把饱和斜率 \(\iota\) 作为 C6 之外的新测量（扩大定义），以及 B-0、B-1 两个检验点与「B-1 不通过即停止」的规则；并确认 B-1 的通过条件采用 B.3 的「超额」形式（中国剩余定理基线以下的下界不算）。
3. 主线 B 是否只保留 P62；主线 C 是否按上文暂停。
4. Gate A 的资源转出是否确认。

## 6. 边界

- 不声称 RH、Weil 正性或「谱 = 零点」。RH 未由本项目证明。
- \(\iota\) 不是 Strassen 谱点、不是渐近量、不是熵；外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假设任何映射。
- 外部 `openai/math`：外部声称，本项目未复核（机械核对的文件事实除外）；不复制、不导入。
- 文中所有 \(\iota\) 的性质均为手写或有限样本，不是 Lean 定理。
