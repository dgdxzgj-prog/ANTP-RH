# Month 09 · 月末审计

**日期。** 实际执行 2026-12-20；第九个月名义周期 2027-07-19 至 2027-08-17，四周均提前执行。

依据：[`Research/MonthlyPlans/Month09.md`](../Research/MonthlyPlans/Month09.md) V1.1 §五、§7.3、§八、§十至§十二；研发方案 V2.0 §五（Gate 与月末停止规则）。周报：[`Week01`](../Research/WeeklyReports/Month09/Week01.md)、[`Week02`](../Research/WeeklyReports/Month09/Week02.md)、[`Week03`](../Research/WeeklyReports/Month09/Week03.md)、[`Week04`](../Research/WeeklyReports/Month09/Week04.md)；主线 B、C 各四份周报。

**结论一句话。** 本月建立了 Frobenius 的局部结构、Artin–Hasse 系数在有限范围内的整性、子式权重（整除谓词）及其在张量积 / 直和下的行为，并证明了「一般局部整除 ⇒ 展平秩严格下降」的精确定理与全局累计界；也证明了 Frobenius 迭代使展平子式的 \(p\)-进精度精确增加 \(r\)。但在这个族（`frobPair`）上，域上的展平秩对 Frobenius 迭代**可证明地不变**（一般族上域秩可以随迭代变化，但那不是 Frobenius 特有的，见 §1 障碍 1 的审核后修订），Frobenius 只改变一个不属于 C6 的辅助精度，且输入是同余增长与升幂引理（停止条件所列的初等性质一类），Dwork 引理不进入任何依赖链。**Gate C 判定：未通过。** 黎曼猜想未由本项目证明。

---

## 1. Gate C 判定（W09-16，本月核心验收）

**判定准则**（第 4 周任务单 §5 开工时固定）：一条严格定理同时满足 (1) 结论是 C6 意义下的张量测量（展平秩、张量秩、限制预序）或其严格变化；(2) 整除输入经过 Frobenius 或 Dwork，且这一步不能被初等性质替换；(3) 参数与非零性条件明确，不依赖未证的独立性。

| 候选 | 定理（`文件 :: 声明`） | (1) C6 测量 | (2) 经过 Frobenius / Dwork | (3) 条件明确 |
|---|---|---|---|---|
| 1 约化与秩下降 | `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_zmod_lt_iff_minorDvd`（及 ₂、₃）；张量积 / 直和版 `ATNP/Tensor/KroneckerRank.lean :: flatRank₁_iTensorProd_drop_iff`、`flatRank₁_iTensorSum_drop_iff` | **是**（模 \(p\) 展平秩严格下降，当且仅当） | **否**：输入是 \(p\mid\det\)；依赖审计显示 `TensorMultiplicity`、`KroneckerRank` 闭包中没有数论层模块 | 是 |
| 2 全局累计 | `ATNP/Tensor/LocalGlobalGain.lean :: prod_pow_le_natAbs_of_minorDvd`、`prod_le_natAbs_of_rank_drop` | 是（秩下降的素数之积 \(\le|\Delta|\)） | **否**：只用两两互素 | 是（不需要独立性） |
| 3 Frobenius 迭代与权重 | `LocalGlobalGain.lean :: minorDvd_iflat₁_frobTensor`、`minorDvd_iflat₁_frobPair_iff`、`frobPair_precision_iff` | **否**：变化的是 \(w_p^{(2)}\)（模 \(p^k\) 下子式为零的精度），不是域上的秩；`flatRank₁_castT_rat_frobPair`（恒为 2）、`flatRank₁_castT_zmod_frobPair`（恒为 1）证明 C6 测量对 \(r\) 不变，下降在 \(r=0\) 已存在 | 经过 \(x\mapsto x^{p^r}\)，但这一步是同余增长 `pow_dvd_pow_pow_sub_pow_pow` 与升幂 `not_pow_dvd_pow_pow_sub_pow_pow`（Mathlib `Int.emultiplicity_pow_sub_pow` 的推论），属停止条件所列「初等性质」一类；Dwork 引理与 Artin–Hasse 系数**不出现**（依赖审计负对照：闭包中 `ahCoeff` / `IsPIntegral` / `DivWeightGE` 常量 0 个） | 是（\(p\) 奇，\(j\ge1\)，\(p^j\,\|\,a-b\)，\(p\nmid a\)） |

**判定：Gate C 未通过。** 没有一条定理同时满足三条。候选 1、2 是严格的测量约束，但与 Frobenius / Dwork 无关（计划 §5.2 末段要求不能默认满足）；候选 3 是唯一经过 Frobenius 的链，但它的结论不是 C6 测量，且其输入可由初等同余增长替换。按第 3 周审核第六节：「若最终只能证明前两周各自的局部结论，明确判定 Gate C 未通过，不降低验收标准」——本月比「各自的局部结论」多了一座窄桥（Frobenius ⇒ 子式精度），记为**部分链条已建立**，但不改变判定。

**数学障碍（如实记录）.**

1. **Frobenius 在 \(\mathbb F_p\) 上是恒等.** 任何经由 \(\mathbb F_p\) 的测量都看不到它（第 3 周 `castT_zmod_pow`）。在 `frobPair` 族上，能看到 \(x\mapsto x^{p^r}\) 的只有 \(\mathbb Z/p^k\)（\(k\ge2\)）上的精度，而 C6 的测量都是域上的秩。
   **审核后修订（范围收窄）.** 上一句只对 `frobPair` 族是定理。对一般族，\(\mathbb Q\) 秩可以随迭代增长，从而模 \(p\) 亏量随 \(r\) 增长：Hadamard 幂 \(A_{ij}=(1+x_iy_j)^k\) 的 \(\mathbb Q\) 秩为 \(k+1\)，\(\mathbb F_p\) 秩 \(\le p\) 且只依赖 \(k \bmod (p-1)\)（\(k\equiv1\) 时为 2）。但 \(k=p^r\) 与非 \(p\) 幂的 \(k\equiv1\pmod{p-1}\) 给出完全相同的秩对（如 \(p=3\)：\(k=3,5,7,9\) 的 \(\mathbb F_3\) 秩都是 2，\(\mathbb Q\) 秩为 \(k+1\)），所以亏量增长是多项式次数与有限域大小的效应，不是 Frobenius 特有的（有限样本，`scripts/month09_postreview_checks.py` 检查 1；不是证明）。Gate C 判定不变。
2. **精度增长的高度代价（手写）.** 对 `frobPair`，候选 2 给出 \(p^{j+r}\le|a^{p^r}-b^{p^r}|\le2\max(|a|,|b|)^{p^r}\)。精度增加 \(r\) 的代价是元素高度的对数增加约 \(p^r\)：按高度归一化的精度 \((j+r)/\log_pH\to0\)。所以候选 2 的上界在这个族上以指数余量占优，不会出现「增益」。
3. **Dwork 引理没有用途.** 连续两周（第 3、4 周）所需 Artin–Hasse 系数范围为空集（P57）。Dwork 引理提供的是幂级数系数的整性，本月没有找到把它变成张量子式整除的构造。

## 2. W09-17：与 `ArithmeticGain` / `GainContradiction` 接口比较

第八个月接口（`ATNP/Tensor/GainContradiction.lean`）：

- `UpperBound F adm G E`：\(\exists x\,\forall c\,\exists B,\ \forall^\mathcal F s,\ E\,s\to\forall y\in\mathrm{adm}\,x\,c\,s,\ G\,x\,y\le B\)。
- `LowerBound F adm G`：\(\forall x\,\exists c\,\forall R,\ \forall^\mathcal F s,\ \exists y\in\mathrm{adm}\,x\,c\,s,\ R\le G\,x\,y\)。
- `gain_contradiction` 要求二者**作用于同一** `adm`、`G`，并有频繁超额 \(E\)。

`G` 是实值的归一化增益 `normalizedGain j h charge n = (j - h - charge) / n`（`ArithmeticGain.lean`），其中 \(j,h\) 是价格。

| 本月结果 | 形状 | 能否实例化 | 缺什么 |
|---|---|---|---|
| 候选 2 `prod_pow_le_natAbs_of_minorDvd` | 单个整数矩阵上 \(\sum_pk_p\log p\le\log|\Delta|\) | 上界**形状**相似；要成为 `UpperBound` 需要对一族矩阵一致的 \(B\)：可由 Mathlib `Matrix.det_le`（\(|\Delta|\le r!\,x^r\)，元素绝对值 \(\le x\)）给出（手写，未形式化） | 价格 \(j,h\)；输出数 \(n\)；从子式精度到 `normalizedGain` 的映射——**不存在** |
| 候选 3 `minorDvd_iflat₁_frobPair_iff` | 精度 \(=j+r\)，对 \(r\) 无界 | 下界**形状**（\(\forall R\,\exists\) 配置使 \(R\le\) 精度）；但它与候选 2 作用于同一对象时，§1 障碍 2 说明归一化后趋于 0 | 同上；且下界不能以未归一化的精度表述，否则与高度代价不可比 |
| 候选 1、`KroneckerRank` 亏量公式 | 秩亏量（自然数）在张量积下按 \(\rho'\) 倍放大 | 乘法性的直接推论，不是增益 | 同上 |

**结论.** 不强行构造不存在的上界或下界。本月的结论都是整数 / 秩 / 精度上的陈述，与 `normalizedGain` 之间没有映射；第八个月的抽象矛盾定理无法被具体实例化。**Gate D：未到达。**

## 3. 五问审查（W09-18：定义域、量词、假设、边界情况、证明依赖）

第 1–3 周的模块已在各周周报与审核中逐条审查（`Audit/Month09_Week01.md`–`Week03.md`）；这里审查第 4 周的主定理，并复核跨周链条。

| 定理 | 定义域 | 量词 | 假设 | 边界情况 | 证明依赖 |
|---|---|---|---|---|---|
| `KroneckerRank.lean :: rank_kronecker` | 任意域 \(K\)，有限指标型 | 对一切 \(A,B\) | 无 | 零矩阵（秩 0 ⇒ 积 0）、空指标型均覆盖 | 秩分解 `exists_rank_factorization`；Mathlib `mul_kronecker_mul` |
| `flatRank₁_iTensorProd_drop_iff` | 整数张量，有限指标，\(p\) 素（`Fact`） | 对一切 \(T,S\) | 无 | 零秩因子：遮蔽（单列定理 `flatRank₁_iTensorProd_not_drop_of_rank_zero`） | `nat_mul_lt_mul_iff`、乘法性 |
| `MinorDvd.dvd_of_kronecker` | 整数矩阵，任意 \(d\in\mathbb Z\) | 对一切子式选择 \(f,g,f',g'\)（可重复指标：子式为 0，结论平凡） | 无 | \(r=0\) 或 \(s=0\)：\(\det\) 空矩阵 \(=1\) | `det_kronecker_submatrix`（Mathlib `det_kronecker`） |
| `not_minorDvd_two_diag_kronecker_one` | \(p\in\mathbb Z\) | 单个反例 | \(p\nmid1\) | \(p=\pm1\) 时结论为假，已排除 | 直接计算 |
| `minorDvd_iflat₁_frobTensor` | \(u,v:\iota\to\mathbb Z\)，\(p\in\mathbb N\) | 对一切 \(r\) | \(j\ge1\)；逐元素 \(p^j\mid u_i-v_i\) | \(r=0\)：退化为输入同余；\(p\) 不必为素数 | 第 2 周 `pow_dvd_pow_pow_sub_pow_pow` |
| `minorDvd_iflat₁_frobPair_iff` | \(a,b\in\mathbb Z\) | 对一切 \(r,k\) | \(p\) 素、奇；\(j\ge1\)；\(p^j\mid a-b\)、\(p^{j+1}\nmid a-b\)；\(p\nmid a\) | \(p=2\)：精确性失效（第 2 周 `two_counterexample`），已排除；\(k=0\) 平凡成立 | 第 2 周 `not_pow_dvd_pow_pow_sub_pow_pow`（LTE） |
| `flatRank₁_castT_zmod_frobPair` | 同上 | 对一切 \(r\) | 只用 \(p\) 素、\(j\ge1\)、\(p^j\mid a-b\)（其余假设 `omit`） | — | `rank_map_zmod_lt_iff` |
| `prod_pow_le_natAbs_of_minorDvd` | 整数矩阵；\(s\) 为素数的有限集 | 对一切 \(k:\mathbb N\to\mathbb N\) | \(\Delta\ne0\) | \(s=\varnothing\)：\(1\le|\Delta|\)；\(r=0\)：\(\Delta=1\) | `Finset.prod_dvd_of_coprime` |
| `GramExpansion.lean :: weilGram_sum_sum` | `WeilTestFunction`，有限集 \(s\) | 对一切系数 \(c\) | 无（不假设显式公式） | \(s=\varnothing\)：两边为 0 | 第三个月 `archimedeanIntegrable`、`summable_primePowerTerm` |
| `posSemidef_weilGramMatrix_iff` | 任意指标型 \(\iota\) | 对一切有限支撑 \(x\) | 无 | — | `weilGramMatrix_quadForm`、`isHermitian_weilGramMatrix` |

**跨周链条复核.** 候选 3 的链为：第 2 周同余增长 / LTE（数论层）→ 本周 `minorDvd_two_of_rows`（行运算）→ `MinorDvd`（第 3 周谓词）→ `rank_map_zmod_lt_iff`（第 3 周）→ 展平秩。最后一步只在精度 \(k=1\) 处起作用，而 \(k=1\) 处的整除来自 \(j\ge1\)（输入同余），不来自 Frobenius。链条中**没有**第 1 周 `FrobeniusStructure` 的任何定理，也没有第 2 周的 Artin–Hasse 部分。

## 4. 本月证据

### 4.1 证据类型（分列）

| 类型 | 本月内容 |
|---|---|
| Kernel 检查（Lean） | 8 个新模块；`scripts/Month09AxiomsAll.lean` 扫描 411 个常量，非标准公理 0 个；`scripts/Month09Axioms.lean` 266 条 `#print axioms` |
| 三层依赖审计 | `scripts/Month09DependencyAudit.lean`：8 个审计段（Frobenius、Dwork、Weil 卷积、TensorMultiplicity、Weil Gram、KroneckerRank、LocalGlobalGain 桥接、Weil Gram 展开），全部通过；桥接层有正对照与 Artin–Hasse 负对照 |
| 独立工作树构建 | 每周一份 `Week0N-verify.log`（首行为提交 SHA） |
| 有限样本搜索（不是证明） | Artin–Hasse 系数 \(p\le13\)、\(n\le200\)（第 2 周）；Kronecker 子式权重公式 7920 例（本周，`scripts/month09_smith_check.py`） |
| 手写证明 | Dwork 引理（`FrobeniusDwork.md` §3.2）；Smith 指数公式（`TensorMultiplicity.md` §11.3）；主线 B 阿基米德项下界；主线 C 迹类、Weyl 律 |
| 第三方审计 | 第 1–3 周审核（A−、A−、B+）；审核者未重跑 Lean |
| 外部材料 | 外部声称，本项目未复核（机械核对的文件事实除外） |

### 4.2 本月冻结清单

`scripts/Month09Final.sha256`（8 个模块）：`ATNP/NumberTheory/FrobeniusStructure.lean`、`ATNP/NumberTheory/DworkDivisibility.lean`、`ATNP/Weil/MulConvolution.lean`、`ATNP/Tensor/TensorMultiplicity.lean`、`ATNP/Weil/RestrictedGram.lean`、`ATNP/Tensor/KroneckerRank.lean`、`ATNP/Tensor/LocalGlobalGain.lean`、`ATNP/Weil/GramExpansion.lean`。`verify_month09.sh` 校验；第七、八个月的 29 + 4 个冻结模块未动。

## 5. 最终验收表（计划 §十）

| 编号 | 验收项目 | 证据 | 判定 |
|---|---|---|---|
| M09-01 | Frobenius 有限域性质 | `FrobeniusStructure.lean :: pow_pow_eq_self_iff_gcd`、`card_fixed_pow_pow_le`、`exists_pow_ne_self`、`galoisField_two_two_minimalPeriod` | 通过 |
| M09-02 | 素数幂模数 | `zmod_pow_not_injective`、`zmod_not_ringHom_pow`、`zmod_pow_pow_eq`、`zmod_teichmuller_*` | 通过 |
| M09-03 | Artin–Hasse 系数 | `DworkDivisibility.lean :: ahCoeff_isPIntegral_of_lt`（\(n<2p\)）、`ahCoeff_two_isPIntegral`（\(n\le8\)）、`ahCoeff_three_isPIntegral`（\(n\le9\)） | 通过（范围写明；全部系数整只有手写，P57） |
| M09-04 | \(p\)-进权重 | `DivWeightGE`（非负、单调、外积精确可加）；`MinorDvd`（第 3 周）；`MinorDvd.kronecker_one`（1 阶精确可加） | 通过（谓词形式，无数值函数） |
| M09-05 | 辅助素数与数字位 | `AuxPrimeCond`、`exists_auxPrimes`；`digitEncode`、`digit_collision` | 通过 |
| M09-06 | 张量多重性 | 单个张量：`flatRank₁_castT_zmod_lt_iff_minorDvd`；张量积 / 直和：`flatRank₁/₂/₃_castT_iTensorProd`、`_iTensorSum`、`flatRank₁_iTensorProd_drop_iff`、`flatRank₁_iTensorProd_deficiency` | 通过（限展平秩；不是 Strassen 谱测量） |
| M09-07 | 局部到全局桥梁 | 候选 1、2、3（§1）；Gate C 判定 | **部分**：严格测量约束有（Lean），**Gate C 未通过** |
| M09-08 | 遗留问题 | P50 定义与量词部分关闭（W1）；P42 部分改写（W1）；P46 陈述与量词机械核对（W2、W3）；P51 评估后保持（W2） | 证据已更新；P42、P46、P51 未解决部分保留 |
| M09-09 | 工程审计 | §4；CI 见 `Week04.md` §10 | 通过（CI 以本周补记为准） |
| M09-10 | 主线 B | `TrackB-Week01`–`04`；§7.1 五项中 (1)(2)(4)(5) 达到，(3) 受限正性结果**未达到** | 部分通过 |
| M09-11 | 主线 C | `TrackC-Week01`–`04`；§7.2 五问全部回答 | 通过 |

## 6. 分线验收（计划 §7.3）

| 方向 | 最低验收条件 | 结果 | 处理 |
|---|---|---|---|
| 主线 A | 至少一个非平凡的「局部整除 ⇒ 张量测量约束」定理，依赖条件明确 | 字面上有（候选 1、2，Lean）；但按计划 §5.2 与审核要求，局部整除须来自 Frobenius / Dwork，**未达到** | Gate C 不通过；**暂停扩展抽象增益代码** |
| 主线 B | 一个受限测试函数空间上的正性定理，或有明确数学意义的反例 | 未达到：P59 展开等式与 PSD 改写（Lean），无正性、无反例 | 保留已验证结果；缩小到小支撑族的阿基米德核（`TrackB-Week04.md` §6） |
| 主线 C | 至少一个已有算子模型的严格谱性质结论 | 达到：\(H\) 自伴、紧预解式、点谱 \(\{\log n\}\)、单重（Lean） | 素数散射继续暂停（三条重启条件不满足） |
| 外部审计 | 对 H1(\(\mathbb Q\))、`RoundStatement` 给出核验结论 | 陈述与量词机械核对；证明未独立验证 | 继续标为外部依赖（P42、P46 开放） |
| 工程 | 构建、CI、依赖闭包、全局公理扫描证据齐全 | 齐全 | — |

## 7. Gate 判定（计划 §八、V2.0 §五）

| Gate | 判定 | 有无新的数学输入（C11） | 说明 |
|---|---|---|---|
| A 素数超额 | **未通过**（连续第二个月） | **无**：P42 部分改写、P46 陈述机械核对，均无独立数学验证 | 触发 V2.0 §五「连续两个月未通过且无新输入」：建议资源转出依赖素数超额的构造（这些构造自第八个月起已暂停），由用户决定 |
| B 张量谱测量 | **未通过**（连续第二个月） | **有**：P37 的展平部分（Kronecker 乘法性、直和可加性）本月在 Lean 中证明；但这是经典事实的形式化，测量仍是普通秩 | 按 V2.0 §五「只得到普通秩……不得称为已建立的 Strassen 谱测量」；Strassen 谱（P39）未定义。有新输入，不触发强制转向 |
| C Frobenius / Dwork | **未通过**（首次判定） | 有（候选 3 的窄桥） | §1 |
| D 独立上下界 | **未到达** | — | §2 |
| E Weil 正性与谱连接 | **未通过**（本月首次实质尝试；不作为主验收） | 有（P59、PSD 改写；主线 C 的否定性谱结论） | 没有独立于 RH 的正性来源；算术谱系统不产生 \(\Xi\) |

## 8. 本月结束后的决策（计划 §十二）

按计划 §十二 Gate C 未通过一栏，形成阶段结论：

> **当前选择的 Frobenius–Dwork 机制不足以支持这条路线，需要重新设计。**

据此：

1. **不提前启动第十个月的完整上下界证明**；不继续堆积形式化代码；暂停扩展抽象增益代码（`ArithmeticGain`、`GainContradiction` 不再扩展）。
2. 保留本月全部已证结果（冻结于 `Month09Final.sha256`），失败路线保留反例与停止理由（§1 障碍 1–3；`TensorMultiplicity.md` §11–§12）。
3. 重新设计的方向只列为待评估选项，不启动（P61）：
   - (a) 把测量换成能看见 \(p^k\) 精度的对象（如 \(\mathbb Z_{(p)}\) 上的 Smith 指数剖面），但须先说明它为何是「张量测量」并重新审定 C6——这是扩大定义，须用户批准；且 §1 障碍 2 的高度代价对它同样适用。
   - (b) 寻找 Dwork 引理（幂级数整性）真正进入张量子式的构造；本月没有候选。
   - (c) 放弃 Frobenius 放大，把主线 A 的资源转向其他机制。
4. Gate A 连续两个月未通过且无新输入：按 V2.0 §五建议资源转向（由用户决定第十个月计划）。

## 9. 边界核对

- 不声称 Gate C 通过；不把初等性质的集合包装成张量增益定理；不把 Frobenius 恒等式或精度增长解释为信息增益。
- 不声称子式权重或展平秩是 Strassen 谱点、渐近量或熵。外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假设任何映射。
- 外部 `openai/math`：外部声称，本项目未复核（机械核对的文件事实除外）；本月未复制、未导入。
- 不声称 Weil 正性或显式公式；`ExplicitFormulaStatement` 未证、未假设。
- 不声称「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- **RH 未由本项目证明。**
- 审计边界：审核者未重跑 Lean；编译、公理与依赖结论来自本机、独立工作树与 CI。

## 10. 自评

**B+（待用户审核）。** 本月的形式化质量与诚实度达到计划要求：每条候选都有精确定理，失败的地方有定理级的证据（`frobPair` 族上的域秩盲、零秩遮蔽、朴素公式反例）与依赖审计负对照。但核心验收 Gate C 未通过，主线 B 没有正性结果，主线 A 的新数学主要是经典线性代数的形式化。按「不以完成任务数量代替数学质量」，不自评 A−。

## 11. 审核后归档（2026-12-20）

审核意见归档于 [`Audit/Month09_Week04.md`](Month09_Week04.md)。

**结论.** 第 4 周 **A−，通过**；第九个月按**阶段性完成**归档，核心目标未通过，**Gate C 未通过**；无需返工 Lean；**暂停启动第十个月**，等待 P61 方向决策。§10 的自评 B+ 是审核前的月度自评，正式结论以本节为准。

| 方向 | 审核判定 |
|---|---|
| 主线 A | 部分通过 |
| 主线 B | 部分通过 |
| 主线 C | 通过 |
| 工程 | 通过 |

Gate 表（§7）不变：A、B、C、E 未通过，D 未到达。RH 未由本项目证明。

**两处修订.**

1. 第 3 周等级以归档 `Audit/Month09_Week03.md` 为准，统一为 **B+**（§4.1「第 1–3 周审核（A−、A−、B+）」本来如此，无需改动）。
2. Smith 公式数值核对：7920 例是 `scripts/month09_smith_check.py` 的可复现输出，为唯一正式记录；任务单曾写的 2056 例来自未保存脚本的探索运行，不作证据。P60 的四项关闭条件写入 `Research/OpenProblems.md`。

**项目方自查的表述收窄.** 「域秩对 Frobenius 迭代不变」只对 `frobPair` 族是定理；本文结论句、§1 障碍 1、§10 已收窄，并记录一般族上的数值情况（Hadamard 幂：亏量随迭代增长，但非 \(p\) 幂指数相同，不是 Frobenius 特有；`scripts/month09_postreview_checks.py` 检查 1，有限样本）。Gate C 判定不变。

**开放问题.** P37 展平部分关闭（Strassen 部分归 P39）；P59 关闭；P60 保持开放；P61 写入审核对方向 B 的四项要求。

**第十个月方向建议.** [`Research/MonthlyPlans/Month10_Proposal.md`](../Research/MonthlyPlans/Month10_Proposal.md)（决策文档，未启动）：方向 B 的候选测量为饱和斜率 \(\iota=\log[L^{\mathrm{sat}}:L]/\mathrm{rk}\)，张量积下可加、在 `configGain` 中精确实例化、在限制下增大（不是谱点）；但「非平凡下界」只有超过无条件上界的超额形式才有内容（中国剩余定理基线），因此其成功条件与方向 C 重合。等待用户决定。
