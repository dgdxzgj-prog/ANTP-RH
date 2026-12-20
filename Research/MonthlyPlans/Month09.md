# ANTP-RH 第九个月研发计划

**Frobenius、Dwork 与局部整除机制**

| 项 | 内容 |
|---|---|
| 计划版本 | V1.1（2026-12-20：按用户意见并入主线 B、C 的逐周任务与月末验收；V1.0 同日制定） |
| 制定日期 | 2026-12-20 |
| 所属总方案 | [`研发方案V2.0.md`](../../研发方案V2.0.md) §4「第九个月」（主线 A，Gate C） |
| 计划周期 | 2027-07-19 至 2027-08-17（名义周期，接第八个月名义周期 2027-06-19 – 07-18；实际启动以用户批准为准，提前执行在周报中注明） |
| Git 分支 | `master` |
| 工具链 | Lean `v4.37.0` / Mathlib `v4.37.0`，未经用户确认不升级 |
| 依据 | 用户第九个月意见（2026-12-20 粘贴）；V2.0 §4、§5（Gate A–E）、§2.6（依赖三层隔离）、§10.2（Mathlib 缺口）；第八个月月末审计 [`Audit/Month08.md`](../../Audit/Month08.md) §12 与第 4 周复审 [`Audit/Month08_Week04.md`](../../Audit/Month08_Week04.md) §八 |
| 状态 | **用户已批准（2026-12-20），第 1 周启动。** 每周经审核通过后才启动下一周 |

---

## 〇、与 V2.0 及仓库现状的对照（制定时机械核对）

本计划以用户意见为主体。下列各项是制定时对照 V2.0、第八个月审计与仓库现状后作出的补充或调整，不改变用户意见的方向。凡「制定时检索到」的 Mathlib 声明，只是在本机 Mathlib 源码中用文本检索定位到，第 1 周开工时须逐个编译核对名称与陈述。

| 编号 | 事项 | 处理 |
|---|---|---|
| C1 | 外部版本漂移 | 2026-12-20 `git ls-remote https://github.com/openai/math HEAD` 返回 `25d68c071b4859f800ddbe07a3d51f37830104d2`；第七、八个月锁定并审计的只读副本是 `d8a83e95f2784780115951f4e26343f0de305676`。上游已前进。W09-01 第一项：记录新 SHA，比较两版中与本月相关的文件（见 C2）是否改动，写明本月审计依据哪一版。未比较前，一切外部引用默认指 `d8a83e9` |
| C2 | 外部已有 Artin–Hasse / Dwork 的 Lean 文件 | 只读副本 `d8a83e9` 中有 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Pressure/Tag/ArtinHasse.lean`（258 行，文件头写明「用 Dwork 判别法而不是 Euler 乘积证明整性」）、`Pressure/Tag/Dwork.lean`（169 行）、`Pressure/Tag/Valid.lean`（171 行）。制定时只读了文件头与声明列表，未读证明，未复核。用户意见要求「独立构造」：本项目先写自己的数学证明草稿（W09-06），之后才对照外部**陈述**；不复制、不改写外部证明；对照结论按三级状态记录 |
| C3 | Mathlib 中已有的 Frobenius 工具 | 制定时检索到：`frobenius`（`Mathlib/Algebra/CharP/Lemmas.lean`）；`PerfectRing.bijective_frobenius`（`FieldTheory/Perfect.lean`）；`ZMod.pow_card`、`FiniteField.pow_card`（`FieldTheory/Finite/Basic.lean`）；数域与一般扩张中的算术 Frobenius `AlgHom.IsArithFrobAt`、`arithFrobAt`、`isConj_arithFrobAt`、`exists_primesOver_isConj`（`RingTheory/Frobenius.lean`）；分歧与惯性 `Ideal.ramificationIdx`、`Ideal.inertiaDeg`（`NumberTheory/RamificationInertia/*`）。因此 V2.0 §4 第 1 周的「数域 Frobenius 共轭类」**不必自建**，用 Mathlib 接口陈述，本项目只补辅助素数的选择条件。这修正了「全部需自建」的预期 |
| C4 | Mathlib 中已有的赋值与整除工具 | 制定时检索到：`padicValNat`、`padicValRat`（含 `padicValRat.mul`）；阶乘与二项式系数的 Legendre / 数字和公式（`NumberTheory/Padics/PadicVal/Basic.lean`；旧名 `sub_one_mul_padicValNat_factorial` 等于 2026-10-28 弃用，新名第 2 周核对）；Wilson 定理 `ZMod.wilsons_lemma`；升幂引理 `emultiplicity_pow_sub_pow_of_prime`（`NumberTheory/Multiplicity.lean`）；`PowerSeries.exp`；Witt 向量（`RingTheory/WittVector/*`）。**没有** Artin–Hasse 指数与 Dwork 理论（与 V2.0 §10.2 一致） |
| C5 | 辅助素数的存在性与依赖层 | Dirichlet 定理（`LSeries/PrimesInAP.lean`）经 L 级数，按 V2.0 §2.6 不能进入将被张量侧导入的模块。制定时检索到初等结论 `Nat.exists_prime_gt_modEq_one`、`Nat.frequently_atTop_modEq_one`（`NumberTheory/PrimesCongruentOne.lean`，分圆多项式证明，不经 L 级数），可给出「\(p\equiv1\pmod N\) 的素数无穷多」。一般同余类的辅助素数若必须用 Dirichlet，则单列为条件化 `Prop` 或放在不被张量侧导入的声明中 |
| C6 | 本月可用的张量测量 | 本项目已有：`ATNP/Tensor/ArithmeticTensorSpectrum.lean` 中的限制预序 `Restricts`、三个展平秩 `flatRank₁₂₃`、张量秩 `tensorRank`，以及展平秩在限制下单调（`flatRank₁_le_of_restricts` 等）。第八个月审计把展平秩定位为「部分公理函数」，**不是**已证的谱点（乘法性与直和可加 P37 未证；Strassen 谱 P39 未定义）。本月 Gate C 中的「张量测量」默认指这些已定义的量；若要用谱点或渐近量，须先补定义与性质，并如实标注 |
| C7 | 已证障碍 | `ATNP/Tensor/InformationLowerBound.lean :: frobenius_comp_eq`：素数位点 \(\mathbb Z/p\) 上 \(x\mapsto x^{p^r}\) 是恒等。V2.0 §3 已规定「不沿用素数位点上的简单映射」。W09-01 从这条障碍出发，先说明本月的 Frobenius 对象在哪里不是恒等（\(\mathbb F_{p^n}\)，\(n\ge2\)；\(\mathbb Z/p^r\)，\(r\ge2\)；数域的剩余域） |
| C8 | 依赖分层（细化 V2.0 §2.6） | `FrobeniusStructure`、`DworkDivisibility` 属数论层，但本月要求其闭包**不含** \(\zeta\)、L 级数、`ATNP.Weil`、`BostConnes*`、`ATNP.NumberTheory.PrimeExcess`（比 V2.0 对数论层的要求更严，目的是让 W4 可以导入它们）。`TensorMultiplicity` 属张量层，只导入 Mathlib 与 `ATNP.Tensor.*`，不导入任何 `ATNP.NumberTheory.*`。`LocalGlobalGain` 按 V2.0 命名放在 `ATNP/Tensor/`，功能上是桥接：白名单导入 `FrobeniusStructure`、`DworkDivisibility`、`TensorMultiplicity`、`ArithmeticTensorSpectrum`、`ArithmeticGain`，禁止 `PrimeExcess`、\(\zeta\)、L 级数。依赖审计沿用第八个月 `auditModule` 的白名单参数 |
| C9 | 问题编号对应 | 用户意见中的 P42 = 台账 P42（含复审新增的「外部 `primeWeight` 在 \(K=\mathbb Q\) 时是否恰为 `dLog`」）；用户的 P46「独立验证 `RoundStatement`」对应台账 P46（`Selects` / `Smoothed` / `BandExcess` 的条件化推导，`RoundStatement` 是其中 S ⇒ `BandExcess` 一环）；P50、P51 与台账一致。不重新编号 |
| C10 | 开放问题台账 | 用户意见写「`Research/UnresolvedProblems.md` 更新」。项目统一台账是 [`Research/OpenProblems.md`](../OpenProblems.md)（第八个月计划 C5 已说明）；V2.0 §4 把 `UnresolvedProblems.md` 定为第十二个月年度交付。本月新问题续编 P52 起登记在 `OpenProblems.md`，不新建文件；如用户坚持本月单列，再迁移 |
| C11 | Gate 连续判定 | 第八个月 Gate A、B 首次判定「未通过」（`Audit/Month08.md` §3、§12）。若第九个月仍未通过且没有新的数学输入，按 V2.0 §5 资源转向。本月可能的新输入：Gate A——P42、P46 的核验结论；Gate B——P37（展平秩的乘法性 / 直和可加），与 W3 的张量积工作重合。月末必须对 A、B 单独说明有无新输入 |
| C12 | 冻结 | `scripts/Month07Final.sha256` 的 29 个模块与 `scripts/Month08Final.sha256` 的 4 个模块（`ArithmeticTensorSpectrum`、`PrimeExcess`、`ArithmeticGain`、`GainContradiction`）本月不修改，只导入。若 W3 需要展平秩的新性质，写在新模块中 |
| C13 | 其他待决 | R20（`ATNP/Core.lean`）仍待用户决定，本月不实施 |
| C14 | 名称区分 | **主线 C**（阿代尔算子与谱理论，§7.2）与 **Gate C**（Frobenius / Dwork 局部整除到张量测量，主线 A 的核心验收）是两回事。文档中一律写全称 |

---

## 一、本月研究定位

### 1.1 核心目标

把局部同余关系变成可累计、可用于张量测量的算术约束（V2.0 §4）。第八个月回答了「矛盾应该怎样构造」；本月要回答「算术结构能不能产生这种矛盾所需要的量」。研究链条：

\[
\text{Frobenius}\longrightarrow\text{Dwork 整除}\longrightarrow\text{张量多重性}\longrightarrow\text{局部到全局约束}.
\]

**基本原则：Frobenius 同余成立，不代表张量测量必然改变。** 每一个箭头都必须是一个写明定义域、量词与假设的定理，不能只是概念上的联想。

### 1.2 本月不做

完整 Dwork 理论与 \(p\)-进上同调；Chebotarev 密度定理；具体增益上下界（第十个月）；把素数超额接入张量模块（第十个月桥接层）；边界秩、渐近谱、量子泛函（第八个月第 2 周审核意见）；修改冻结模块。

### 1.3 必须避免的三种包装

1. 把 \(a^p\equiv a\pmod p\)（费马小定理）当作 Frobenius 放大；
2. 把 \(v_p(ab)=v_p(a)+v_p(b)\) 之类的初等性质集合当作张量增益定理；
3. 把张量因子个数或普通维数的增加当作测量的增加。

---

## 二、第一周：有限域 Frobenius 与数域中的共轭类（W09-01）

时间：2027-07-19 至 2027-07-25。开工时写任务单 `Research/MonthlyPlans/Month09_Week01.md`，固定形式化范围。

### 2.1 目标

弄清楚 Frobenius 究竟产生了什么算术信息，区分恒等、置换与非平凡多重性。本周只证明「Frobenius 的局部作用」这一半，不预设它能产生可累计的多重性。

### 2.2 任务

**W09-01 前置。** 处理 C1（外部版本）；按 C3、C4 编译核对 Mathlib 声明名；从 `frobenius_comp_eq`（C7）出发写出本月 Frobenius 对象的清单。

**W09-02 有限域 Frobenius。** \(F_q(x)=x^q\) 的加法性、乘法性、有限域上的双射；在 \(\mathbb F_{p^n}\) 上 \(F_p\) 的阶为 \(n\)，轨道长度整除 \(n\)，不动点集是素子域；\(F_p^{\,d}\) 的不动点个数为 \(p^{\gcd(d,n)}\)（若成本过高，降为 \(d\mid n\) 情形或具体实例，并在任务单中写明）。Mathlib 已有的部分只引用，不算本项目成果。

**W09-03 模素数幂。** 在 \(\mathbb Z/p^r\mathbb Z\)（\(r\ge2\)）上，\(x\mapsto x^p\) 不是环同态、也不是单射（具体反例，如 \(p=2,r=2\)：\(0^2=2^2\)）；单位群上的 \(x\mapsto x^{p^{r-1}(p-1)}\) 是平凡的（Euler）；Teichmüller 型的不动点（\(x^p=x\) 的解数）。写明有限域、\(\mathbb Z/p^r\)、一般有限环中各自成立与不成立的性质，**禁止**把有限域结论直接推广到素数幂剩余环。

**W09-04 数域 Frobenius 共轭类。** 用 Mathlib 的 `AlgHom.IsArithFrobAt` / `arithFrobAt` 陈述：未分歧素理想的条件；Frobenius 元素在 \(\mathrm{Gal}(L/K)\) 中的定义；同一素数上不同素理想的 Frobenius 共轭（`isConj_arithFrobAt`）；Frobenius 的阶等于剩余次数（若 Mathlib 已有则引用，否则写成接口并标明未证）。至少一个非平凡实例（如分圆域 \(\mathbb Q(\zeta_N)\) 中 Frobenius 对应 \(p\bmod N\)，按 Mathlib 可用性定）。

**W09-05 辅助素数与四类信息。** 区分：Frobenius 恒等（\(\mathbb Z/p\)）；Frobenius 置换（\(\mathbb F_{p^n}\) 的轨道结构）；非平凡轨道；轨道数与轨道长度分别携带的信息。辅助素数的选择条件（不整除判别式、给定同余类、大于给定界、彼此不同）写成独立的 `Prop`；可同时满足性只在有证明时陈述（C5：\(p\equiv1\pmod N\) 可用初等结论，其余条件化）。

### 2.3 交付

`ATNP/NumberTheory/FrobeniusStructure.lean`；`Research/Definitions/Month09/Frobenius.md`；周报 `Research/WeeklyReports/Month09/Week01.md`；并行支线 P50 的审查（§六）。

### 2.4 验收

有限域 Frobenius 至少一组非平凡定理（不止 Mathlib 已有结论的转述）；有限域与 \(\mathbb Z/p^r\) 的差异以 Lean 反例或定理给出；数域 Frobenius 共轭类有条件完整的陈述；辅助素数条件是独立命题；至少一个非平凡有限域实例；不把费马小定理写成 Frobenius 放大。

---

## 三、第二周：Artin–Hasse 系数与 Dwork 局部整除（W09-02）

时间：2027-07-26 至 2027-08-01。开工时写任务单 `Month09_Week02.md`。

### 3.1 目标

从 Frobenius 的模素数行为推进到 \(p\)-进整除权重，并确定 Artin–Hasse / Dwork 的**最小可证子集**。

### 3.2 任务

**W09-06 Artin–Hasse 系数。** 在 \(\mathbb Q[[x]]\) 中定义
\[
E_p(x)=\exp\Bigl(\sum_{k\ge0}\frac{x^{p^k}}{p^k}\Bigr)=\sum_{n\ge0}a_nx^n,
\]
写明系数约定（\(a_0=1\)）与递推。最小可证候选（由任务单确定，不预设都能完成）：

1. \(n<p\)：\(a_n=1/n!\)，故 \(v_p(a_n)=0\)；
2. \(n=p\)：\(a_p=\tfrac1{p!}+\tfrac1p=\tfrac{1+(p-1)!}{p!}\)，由 Wilson 定理 \(v_p(a_p)\ge0\)。这是第一个需要真正算术输入的整性；
3. 有限范围 \(n<N_0\)（如 \(n<2p\) 或 \(n<p^2\)）的整性，或一个固定小素数（\(p=2,3\)）上前若干系数的整性（可用 `decide` 验证有理数计算，但不用 `native_decide`）；
4. Dwork 判别法（\(f\in1+x\mathbb Q[[x]]\)，\(f(x^p)/f(x)^p\in1+px\mathbb Z_{(p)}[[x]]\) ⇒ \(f\in\mathbb Z_{(p)}[[x]]\)）的陈述；能否证明在本周评估。

**停止条件。** 完整整性的形式化成本过高时，缩小到可严格证明的有限系数范围；**不得**用未证的无限级数性质（包括外部已形式化的整性）支撑后续定理。外部 `Pressure/Tag/ArtinHasse.lean` 只在本项目草稿完成后对照陈述（C2）。

**W09-07 \(p\)-进赋值与整除权重。** \(v_p\) 在 \(\mathbb N\)、\(\mathbb Z\)、\(\mathbb Q\) 上的定义域、归一化与 \(v_p(0)\) 的约定（Mathlib `padicValNat 0 = 0`，与数学约定 \(+\infty\) 不同，必须写明）。为本项目的系数对象定义整除权重 \(w_p\)，候选：整数张量的内容赋值 \(w_p(T)=\min_{i,j,k}v_p(T_{ijk})\)（\(T\neq0\)）；展平矩阵 \(r\times r\) 子式的最小赋值。

**W09-08 权重的性质。** 非负性；可加性或超可加性（如内容赋值满足 \(w_p(T\otimes T')=w_p(T)+w_p(T')\)，但这直接来自 \(v_p\) 的乘法性，属 §1.3 第 2 条所说的初等性质，单独不足以支撑 Gate C；子式赋值在张量积下的行为才需要真正的证明）；乘法关系；与 Frobenius 迭代次数的关系：候选是升幂引理
\[
v_p\bigl(a^{p^r}-b^{p^r}\bigr)=v_p(a-b)+r\qquad(p\ \text{奇},\ p\mid a-b,\ p\nmid a)
\]
（Mathlib `emultiplicity_pow_sub_pow_of_prime`，C4），它说明 Frobenius 迭代使整除权重**线性累计**。本周写明这一累计在什么对象上发生，不预设它影响张量测量。

**W09-09 与张量模型的联系（调查）。** 权重能否与第七个月有限维模型（`ArithmeticTensorModel`、`ArithmeticDivisibility`，冻结）及第八个月展平秩建立联系。本周只写调查结论，不写桥接定理。

### 3.3 交付

`ATNP/NumberTheory/DworkDivisibility.lean`；`Research/External/OpenAIMath/FrobeniusDwork.md`（本项目独立证明与外部依赖分栏）；周报 `Week02.md`；并行支线 P42、P46、P51（§六）。

### 3.4 验收

Artin–Hasse 级数的定义与系数约定明确；至少一组非平凡的系数整除结果（Wilson 那一步以上）；\(v_p\) 的定义域、归一化与特殊情况完整；至少一个非平凡的权重正性或可加性定理；明确列出哪些是本项目独立证明、哪些依赖外部 Dwork 定理；不以公理或结构体字段假定整除性。

---

## 四、第三周：辅助素数、数字位与张量多重性（W09-03）

时间：2027-08-02 至 2027-08-08。开工时写任务单 `Month09_Week03.md`。

### 4.1 目标

把局部整除条件转化为张量输入中可识别的结构；区分因子数量、线性无关性与有效多重性。

### 4.2 任务

**W09-10 标签空间与数字位编码。** 辅助素数集合及各素数的标签空间；数字位 \(m=\sum_{j=0}^ra_jp^j\)（\(0\le a_j<p\)）作为编码映射，写明定义域与单射性；数字位与 Frobenius 迭代的对应（\(x\mapsto x^p\) 在 \(\mathbb Z/p^{r+1}\) 上对数字位的作用；Legendre 公式中数字和 \(s_p(n)\) 的出现）。

**W09-11 输入独立性。** 写出「不同输入独立」的数学条件（线性无关、支撑不交、或经限制可分离），并证明或否定标签 / 插值构造满足它。

**W09-12 张量多重性。** 对 \(T=T_1\otimes\cdots\otimes T_k\)，区分因子个数 \(k\)、各因子的展平秩、以及局部整除导致的有效多重性。候选定理（由任务单选择）：展平秩对张量积的乘法性（P37，需要 Kronecker 积的秩公式，Mathlib 没有，须自证）；直和可加性；单位张量 \(\langle r\rangle\otimes\langle s\rangle\) 与 \(\langle rs\rangle\) 互相限制。P37 若在本周解决，记为 Gate B 的新数学输入（C11）。

**W09-13 局部权重与张量运算。** 权重在限制预序、直和、张量积下的行为（单调、可加或反例）。

**W09-14 低维反例。** 标签碰撞；输入相关；辅助素数重复；数字位退化（\(a_j=0\)、\(r=0\)）；以及「局部整除成立而测量不变」——例如 \(\mathbb Z/p\) 上逐元素 \(x\mapsto x^p\) 不改变张量（C7），故不改变任何展平秩。每个反例写成 Lean 定理或带完整计算的文档条目。

### 4.3 交付

`ATNP/Tensor/TensorMultiplicity.lean`（张量层，不导入数论层，C8）；`Research/Definitions/Month09/TensorMultiplicity.md`；周报 `Week03.md`。

### 4.4 验收

标签空间与编码映射有严格定义；输入独立性的数学条件明确；至少一个非平凡多重性定理；退化情形有反例或排除条件；不把普通张量维数等同于 Strassen 谱测量；不把 Frobenius 恒等式解释为信息增益。**若只能证明因子数量增加而不能证明测量变化，如实记录，不判 Gate C 通过。**

---

## 五、第四周：局部到全局与月末验收（W09-04）

时间：2027-08-09 至 2027-08-17。开工时写任务单 `Month09_Week04.md`。

### 5.1 目标

尝试建立本月最重要的定理：
\[
\boxed{\text{LocalDivisibility}\Longrightarrow\text{TensorMeasurementBound}}
\]

### 5.2 任务

**W09-15 参数。** 固定 \(p,\ r,\ q=p^r,\ v_p,\ w_p\) 的定义域与非零性条件；不同素数贡献的组合方式。

**W09-16 候选桥梁（不预设可证）。** 由任务单从下列候选中选择，必要时更换：

1. **约化与秩下降。** 整数张量 \(T\) 的展平矩阵在 \(\mathbb F_p\) 上的秩不超过在 \(\mathbb Q\) 上的秩；严格下降当且仅当 \(p\) 整除全部 \(r\times r\) 子式（\(r\) 为 \(\mathbb Q\) 上的秩）。局部整除 ⇒ 测量的严格变化，条件与结论都具体。
2. **全局累计。** 固定一个非零 \(r\times r\) 子式 \(\Delta\)，秩下降的素数满足 \(\sum_{p\ \text{下降}}v_p(\Delta)\log p\le\log|\Delta|\)。这是局部到全局的累计约束（由算术基本定理，不需要独立性假设）。
3. **Frobenius 迭代与权重。** 把 W09-08 的升幂累计与 W09-13 的权重行为组合成关于某个展平秩或内容赋值的界。

候选 1、2 的整除输入不经过 Frobenius 或 Dwork；若只完成这两项，月末须判断它们是否满足 Gate C「Frobenius / Dwork 产生约束」的要求，不能默认满足。

**W09-17 与 `ArithmeticGain` 接口比较。** 比较新定理的结论、条件、适用范围与第八个月 `ArithmeticGain` / `GainContradiction` 的接口；不强行构造不存在的上界或下界（Gate D 可以「未到达」）。

**W09-18 月末审计。** 本月全部定理的依赖闭包、公理与反例审计；五问审查（定义域、量词、假设、边界情况、证明依赖）。

### 5.3 交付

`ATNP/Tensor/LocalGlobalGain.lean`（桥接，白名单导入，C8）；`Research/WeeklyReports/Month09/Week04.md`；`Audit/Month09.md`；`Research/OpenProblems.md` 更新（C10）；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`；`scripts/Month09Final.sha256`。

### 5.4 验收

至少一条非平凡的「局部整除 ⇒ 张量测量」严格定理，才允许 Gate C 通过；参数范围与非零性条件明确；局部到全局的组合不依赖未证的独立性；失败路线保留反例与停止理由；条件化定理不标为无条件定理。

---

## 六、并行审计支线（不挤占第 3、4 周的核心工作）

| 编号 | 问题 | 安排 | 交付 |
|---|---|---|---|
| P50 | 外部 `Admissible` 是否要求 \(n\ge1\)、是否排除零张量与退化配置；`center` 对 \(\bot\) 的约定 | 第 1 周：在只读副本中按声明名逐字段读定义与量词 | `Research/External/OpenAIMath/GainComparison.md` 补节 |
| P42 | H1(\(\mathbb Q\)) 的独立核验，尤其外部 `primeWeight` 在 \(K=\mathbb Q\) 时是否恰为 `dLog` | 第 1、2 周：按定义展开逐层比对两个权重对象；本项目 Lean 的 `mertensWeight_nonneg`、`mertensWeight_le` 只说明数值前提，不说明对象相同 | `PrimeExcess.md` §3.8 补核验报告 |
| P46 | `RoundStatement` 的条件与证明审查（S ⇒ `BandExcess`） | 第 1、2 周：逐条核对前提（\(J\ge10^5\)、\(H\subseteq[1/b,b]\)、\(0\le w\le\log p/p\)）与结论的量词；读证明结构，记录未复核的步骤 | 同上 |
| P51 | 块引理 3.3 的有效常数（\(n\ge2\)） | 第 2 周：评估成本，决定继续或保持登记；不阻塞主线 | `PrimeExcess.md` 或 `OpenProblems.md` 注记 |

P42、P46 不得被当作已证前提并入任何链条。即使它们未解决，Frobenius / Dwork 主线照常推进；从素数超额出发的链条保留条件。核验结论按「外部声明已读 / 本项目机械核对 / 独立数学验证」三级记录。

---

## 七、资源分配与主线 B、C 的并行任务

| 路线 | 比例 | 主要成果 |
|---|---|---|
| 主线 A：算术张量与 Frobenius / Dwork | 45% | 局部整除到全局张量测量的桥梁（§二至§五，含 P37） |
| 主线 B：Weil 正性 | 25% | 一个受限测试函数空间上的正性结果（§7.1） |
| 主线 C：阿代尔算子与谱理论 | 15% | 一个已有算子模型的严格谱性质审计（§7.2） |
| 支线 X：外部路线独立审计 | 10% | C1、C2 与 §六（H1(\(\mathbb Q\))、`RoundStatement` 等） |
| 工程与基础研究 | 5% | 构建、依赖审计、报告与版本管理；支线 Q 不作为重点 |

比例是月度总量，不要求每周平均。主线 B、C 不抢占主线 A 第 3、4 周的核心时间；三条主线不承担相同的证明责任：A 寻找新的算术约束机制；B 独立寻找 Weil 正性路线，不依赖 A，也不把有限维计算夸大为完整正性；C 先验证算子，再谈谱与素数的联系。B、C 的周报单独成文，月末分别判断有无数学进展。

### 7.1 主线 B：Weil 正性与显式公式（25%）

**本月问题。** 能否在一个严格限定的测试函数空间内，把显式公式转化为可验证的核正性或有限 Gram 矩阵正性？不尝试完整 Weil 正性（等价于 RH，V2.0 §10.3）。

| 周 | 任务 | 交付 |
|---|---|---|
| 1 | 梳理现有 Weil 显式公式、测试函数定义及其依赖（`ATNP/Weil/*`，第二、三个月）；各项的定义域、收敛条件与共轭对称性 | `Research/WeeklyReports/Month09/TrackB-Week01.md` |
| 2 | 选择一个受限测试函数族，展开 Weil 二次型；寻找核函数或 Gram 矩阵表示 | `TrackB-Week02.md` |
| 3 | 有限 Gram 正性条件：矩阵元素、正定性条件、可检验的低维实例 | `ATNP/Weil/RestrictedGram.lean`（**只在有可形式化内容时创建**）；否则 `TrackB-Week03.md` |
| 4 | 受限正性定理、未解决条件，及其与完整 Weil 正性的逻辑距离 | `TrackB-Week04.md` |

**验收。** (1) 一个非平凡的受限测试函数空间，不是任意有限维矩阵；(2) Weil 二次型在该空间上的严格定义；(3) 一个有实际数学内容的受限正性结果，或明确的反例及其适用范围；(4) 若用 Gram 矩阵，须给出矩阵元素与 Weil 二次型之间的等式，不只验证数值矩阵正定；(5) 写明结果是否依赖 RH，依赖 RH 的正性不能作为 RH 的独立证据。本月不要求完整 Weil 正性、不推出 RH、不把有限维 Gram 正性推广到无限维。`RestrictedGram.lean` 若创建，不修改第三个月 `ATNP/Weil/*`（只导入），与第十一个月计划的 `GramPositivity.lean` 的关系在第 3 周任务单中说明。

### 7.2 主线 C：阿代尔算子与谱理论（15%）

**本月策略。** 先审计已有算子模型（第四至第六个月：`ArithmeticHamiltonian`、`ArithmeticSelfAdjoint`、`ArithmeticResolvent`、`BostConnes*`、`StoneGenerator` 等，均冻结）的数学定义与谱性质，判断它们有无进一步连接素数信息的可能。不重启素数散射（R19）。

| 周 | 任务 | 交付 |
|---|---|---|
| 1 | 盘点已有算子：作用空间、定义域、稠密性、闭性 | `Research/WeeklyReports/Month09/TrackC-Week01.md` |
| 2 | 对称、自伴、本质自伴；区分形式对称与真正自伴 | `TrackC-Week02.md` |
| 3 | 紧性、预解式、迹类等谱性质；不满足时记录具体障碍 | `TrackC-Week03.md` |
| 4 | 谱、迹公式与素数信息之间是否有可证明的联系；继续或暂停建议 | `TrackC-Week04.md` |

**验收（至少回答）。** (1) 算子作用在哪个 Hilbert 空间上？(2) 定义域是什么，是否稠密？(3) 能否证明对称、自伴或本质自伴？(4) 有无紧性、迹类或离散谱方面的结果？(5) 谱或迹中是否真实包含素数信息？一个自伴算子有实谱，不能推出 \(\zeta\) 非平凡零点的实部为 \(1/2\)。

**素数散射的重启条件**（三条同时满足才允许恢复）：算子的构造不预先输入局部素数因子；行列式或迹结构确实携带素数信息；谱结构能与临界线上的目标对象建立严格联系。没有这样的候选时，本月只做已有模型的谱理论审计，不为完成任务人为构造算子。

### 7.3 月末分线验收（写入 `Audit/Month09.md`）

| 方向 | 月末最低验收条件 | 未达标处理 |
|---|---|---|
| 主线 A | 至少一个非平凡的「局部整除 ⇒ 张量测量约束」定理，依赖条件明确 | Gate C 不通过，暂停扩展抽象增益代码 |
| 主线 B | 一个受限测试函数空间上的正性定理，或有明确数学意义的反例 | 保留已验证结果，缩小测试函数范围 |
| 主线 C | 至少一个已有算子模型的严格谱性质结论 | 没有合格候选时继续暂停素数散射 |
| 外部审计 | 对 H1(\(\mathbb Q\))、`RoundStatement` 等关键依赖给出核验结论 | 未核验部分继续标为外部依赖 |
| 工程 | 构建、CI、依赖闭包、全局公理扫描证据齐全 | 缺证据的项目不标通过 |

---

## 八、Gate 判定

| Gate | 本月目标 | 月末判定 |
|---|---|---|
| A 素数超额 | P42、P46 核验；E′、S 的外部前提 | 通过 / 未通过 / 未到达；须说明有无新数学输入（C11） |
| B 张量谱测量 | 测量性质与局部映射关系；P37 | 同上（C11） |
| C Frobenius / Dwork | 局部整除到全局张量约束 | **本月核心验收** |
| D 独立上下界 | 检查具体增益是否出现 | 可以「未到达」 |
| E Weil 正性与谱连接 | 独立研究 | 不作为本月主验收 |

**Gate C 停止条件。** 若第 4 周仍只能证明 \(a^p\equiv a\pmod p\)、\(v_p(ab)=v_p(a)+v_p(b)\) 一类性质，而不能证明局部整除对张量测量产生实际约束，Gate C 判「未通过」；不把初等性质的集合包装成张量增益定理。连续两个月同一 Gate 未通过且没有新的数学输入，按 V2.0 §5 调整资源，不扩大代码规模。

---

## 九、Lean 工程与审计

1. Lean `v4.37.0`、Mathlib `v4.37.0`、Lake、GitHub Actions。
2. 不修改冻结模块（C12）；不新增 `axiom`；不用 `sorry`；不用 `native_decide`（`decide` 可用）。
3. 不用结构体字段直接假定要证明的数学性质；未证命题只以显式 `Prop` 参数出现。
4. 每个模块有独立的数学定义与证明边界；不建空文件或只有占位定义的模块。
5. 依赖审计分三层（文件导入 / 声明调用 / 证明依赖），按 C8 的分层与白名单检查；证明依赖层读取 `.thmInfo` 的证明体。
6. 关键定理 `#print axioms` 与全模块扫描；五问审查。
7. 每周：`lake build`；在该提交的独立 git worktree 上生成首行为 `commit: <sha>` 的验证日志；记录 CI run 与提交 SHA。
8. 新增 `scripts/verify_month09.sh`、`scripts/Month09Axioms.lean`、`scripts/Month09DependencyAudit.lean`（第 1 周首次出现 Lean 模块时建立）；月末生成 `scripts/Month09Final.sha256`。

每周材料：周报；数学定义（完整陈述、参数、假设）；完整 Lean 源码；构建日志；公理审计；三层依赖审计；数学审查（手写证明、反例、外部依赖）；版本记录（SHA256、CI、提交）。

---

## 十、本月最终验收表

| 编号 | 验收项目 | 必须提交的证据 |
|---|---|---|
| M09-01 | Frobenius 有限域性质 | 至少一组非平凡定理（Lean） |
| M09-02 | 素数幂模数 | 有限域与有限环的差异（Lean 定理或反例） |
| M09-03 | Artin–Hasse 系数 | 至少一组整除结果（Lean），范围写明 |
| M09-04 | \(p\)-进权重 | 正性或可加性定理（Lean） |
| M09-05 | 辅助素数与数字位 | 严格定义及退化反例 |
| M09-06 | 张量多重性 | 至少一条非平凡定理（Lean） |
| M09-07 | 局部到全局桥梁 | 至少一条严格的测量约束（Lean）；Gate C 判定 |
| M09-08 | 遗留问题 | P42、P46、P50、P51 的证据更新与未解决部分 |
| M09-09 | 工程审计 | 完整构建、公理、三层依赖、冻结清单、CI |
| M09-10 | 主线 B | §7.1 验收五项；四份 TrackB 周报 |
| M09-11 | 主线 C | §7.2 五个问题的回答；四份 TrackC 周报 |

没有提交证据的项目不标为通过。不以完成任务数量代替数学质量。

---

## 十一、月末必须回答的五个问题

1. Frobenius 的局部行为是否产生了可验证的非平凡多重性？
2. Dwork 整除权重能否独立定义，并证明其正性与可加性？
3. 辅助素数与数字位构造是否真正产生了独立的张量输入？
4. **局部整除能否严格约束一个具体的张量测量？**（本月最重要的验收指标）
5. 这个测量能否成为第十个月构造算术增益上界或下界的基础？

---

## 十二、本月结束后的决策

- **Gate C 通过**：第十个月研究具体算术上界与谱下界（V2.0 第十个月）。
- **Gate C 未通过**：如实记录数学障碍，形成阶段结论「当前选择的 Frobenius–Dwork 机制不足以支持这条路线，需要重新设计」；不提前启动第十个月的完整上下界证明，不继续堆积形式化代码。
- Gate A、B 按 C11 判定是否触发资源调整。

---

## 十三、本月文件结构

```text
ATNP/
├── NumberTheory/
│   ├── FrobeniusStructure.lean      (W1，无 ζ / L / PrimeExcess)
│   └── DworkDivisibility.lean       (W2，同上)
├── Weil/
│   └── RestrictedGram.lean          (主线 B W3，仅在有可形式化内容时)
└── Tensor/
    ├── TensorMultiplicity.lean      (W3，不导入数论层)
    └── LocalGlobalGain.lean         (W4，桥接，白名单导入)
Research/
├── Definitions/Month09/
│   ├── Frobenius.md                 (W1)
│   └── TensorMultiplicity.md        (W3)
├── External/OpenAIMath/
│   └── FrobeniusDwork.md            (W2)
├── MonthlyPlans/
│   ├── Month09.md                   (本文件)
│   └── Month09_Week0{1,2,3,4}.md    (各周开工时)
├── WeeklyReports/Month09/Week01.md … Week04.md、TrackB-Week0{1..4}.md、TrackC-Week0{1..4}.md
└── OpenProblems.md                  (续编 P52 起，C10)
Audit/Month09.md                     (W4)
scripts/verify_month09.sh、Month09Axioms.lean、Month09DependencyAudit.lean、Month09Final.sha256
```

文件按实际进度建立。

---

## 十四、待用户确认

| 事项 | 建议 |
|---|---|
| 主线 B、C 的本月具体任务 | **已决定**（2026-12-20）：按用户意见并入 §7.1、§7.2、§7.3 |
| 外部审计依据的版本（C1） | 默认继续用 `d8a83e9`；W09-01 比较后再报告是否切换 |
| 台账（C10） | 默认继续用 `OpenProblems.md` |
| R20 `Core.lean` | 继续待定 |

---

## 十五、边界声明

- 黎曼猜想仍未由本项目证明。本月任何结果都不构成 RH、Weil 正性或显式公式的证明，不声称「谱 = 零点」。
- \(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- 外部 `openai/math` 的结论是外部声称，本项目未复核（机械核对的文件事实除外）；外部 gain 是几何张量价格之差，不是 von Neumann 熵，二者之间不假设任何映射。
- 每周结束停止，等待独立审核；第 1 周审核通过后才启动第 2 周。
