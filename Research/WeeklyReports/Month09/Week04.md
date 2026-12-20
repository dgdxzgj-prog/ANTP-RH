# 第九个月第 4 周周报：局部到全局与月末验收（Gate C）

**日期。** 实际执行 2026-12-20；名义周期 2027-08-09 至 08-17（提前执行）。Git 提交时间为实际执行时间。

第 3 周审核：B+，有条件通过，无需返工 Lean，先修订两处数学表述（已完成）；审核意见归档于 [`Audit/Month09_Week03.md`](../../../Audit/Month09_Week03.md)。任务单：[`Month09_Week04.md`](../../MonthlyPlans/Month09_Week04.md)。月末审计：[`Audit/Month09.md`](../../../Audit/Month09.md)。状态：**已审核：A−，通过；第九个月按阶段性完成归档，Gate C 未通过**（[`Audit/Month09_Week04.md`](../../../Audit/Month09_Week04.md)）。第十个月暂停启动，等待 P61 方向决策（[`Month10_Proposal.md`](../../MonthlyPlans/Month10_Proposal.md)）。

29 + 4 个冻结模块未动；`ATNP/Weil/*` 已有文件只导入；已审核的 `MulConvolution`、`TensorMultiplicity`、`RestrictedGram` 未改动（本周新建模块）。外部 `openai/math` 本周未使用。

**一句话.** 张量积与直和下的展平秩与模 \(p\) 下降已精确刻画（Lean），子式整除在 Kronecker 积下有上界、1 阶精确与反例（Lean），精确公式手写；Frobenius 迭代使展平子式的 \(p\)-进精度精确增加 \(r\)（Lean），但在该族（`frobPair`）上域上的展平秩对迭代不变（Lean；一般族的情形见 §3 审核后修订）；主线 B 证明了 Gram 展开等式（P59）。**Gate C 判定：未通过。**

## 1. 交付

| 任务（审核顺序） | 交付 | 内容 |
|---|---|---|
| 0. 两处表述修订 | `TensorMultiplicity.md` §2、§4；`Week03.md` §2 | 「子式权重的整除谓词表达」；整数限制只保持固定阶数的整除条件 |
| 1. 子式权重推进到张量积 | `ATNP/Tensor/KroneckerRank.lean`（430 行，35 个命名声明，59 个常量）；`TensorMultiplicity.md` §11 | §2 |
| 2. Frobenius / Dwork 与子式权重 | `ATNP/Tensor/LocalGlobalGain.lean`（211 行，15 个命名声明，20 个常量）；`TensorMultiplicity.md` §12 | §3 |
| 3. 主线 B：P59 | `ATNP/Weil/GramExpansion.lean`（280 行，37 个命名声明，41 个常量）；[`TrackB-Week04.md`](TrackB-Week04.md) | §4 |
| 3′. 主线 C | [`TrackC-Week04.md`](TrackC-Week04.md) | §4 |
| W09-17、W09-18、Gate 判定 | [`Audit/Month09.md`](../../../Audit/Month09.md) | §5 |
| 工程 | verify、公理、依赖审计脚本；`ATNP.lean`；`scripts/Month09Final.sha256`；`scripts/month09_smith_check.py` | §6 |
| 台账 | `OpenProblems.md`（P37、P56、P57、P58、P59 更新；P60–P62 新增）；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` | — |

## 2. 任务 1：子式权重与张量积（P37 展平部分、P58）

| 结论 | 声明（`ATNP/Tensor/KroneckerRank.lean ::`） | 类型 |
|---|---|---|
| \(\mathrm{rank}(A\otimes B)=\mathrm{rank}A\,\mathrm{rank}B\)；分块对角秩可加（任意域） | `rank_kronecker`、`rank_fromBlocks_zero` | 精确 |
| 三个展平秩对整数张量积可乘、对直和可加（任意域） | `flatRank₁/₂/₃_castT_iTensorProd`、`flatRank₁/₂/₃_castT_iTensorSum` | 精确 |
| \(T\otimes S\) 模 \(p\) 下降 \(\iff\) 两因子 \(\mathbb Q\) 秩为正且至少一个下降 | `flatRank₁_iTensorProd_drop_iff`、`minorDvd_iflat₁_iTensorProd_iff` | 精确 |
| 亏量 \((\rho-\sigma)\rho'+\sigma(\rho'-\sigma')\) | `flatRank₁_iTensorProd_deficiency` | 精确 |
| 零秩因子遮蔽一切下降；\(T\otimes0=0\) | `flatRank₁_iTensorProd_not_drop_of_rank_zero`、`iTensorProd_zero_right` | 退化情形 |
| \(T\oplus S\) 下降 \(\iff\) 某直和项下降 | `flatRank₁_iTensorSum_drop_iff`、`minorDvd_iflat₁_iTensorSum_iff` | 精确 |
| 乘积型子式 \(=\det(M_{fg})^s\det(N_{f'g'})^r\) | `det_kronecker_submatrix` | 恒等式 |
| \(w^{(rs)}(M\otimes N)\le s\,w^{(r)}(M)+r\,w^{(s)}(N)\) | `MinorDvd.dvd_of_kronecker` | 上界 |
| 1 阶：\(w^{(1)}(M\otimes N)=w^{(1)}(M)+w^{(1)}(N)\) | `MinorDvd.kronecker_one` + `MinorDvd.dvd_of_kronecker` | 精确 |
| 模 \(p\) 1 级下界（任意尺寸） | `MinorDvd.kronecker_left` | 下界 |
| 幺模不变 | `minorDvd_mul_mul_iff` | 不变量 |
| 朴素公式 \(w^{(rs)}=s\,w^{(r)}+r\,w^{(s)}\) **为假**（\(M=\mathrm{diag}(1,p)\)，\(N=I_2\)，\(r=2,s=1\)） | `minorDvd_two_diag`、`not_minorDvd_two_diag_kronecker_one` | 反例 |

**精确公式（手写，P60）.** \(w_p^{(t)}(M\otimes N)\) 等于 \(\{a_i+b_j\}\) 中最小 \(t\) 个之和（\(a,b\) 为 \(\mathbb Z_{(p)}\) 上 Smith 指数）。满秩处朴素公式成立；反例只在 \(s<\rho'\) 出现。数值核对 7920 例 0 不符（`scripts/month09_smith_check.py`，不是证明）。Mathlib 只有模层面的 Smith 标准形，矩阵形式未形式化。

**审核问题的回答.** 张量积后的测量变化：展平秩**精确**（乘法），模 \(p\) 下降的**发生条件精确**，下降量精确（亏量公式）；高精度子式权重只有**可靠的上界**（乘积型子式）与 1 阶精确，一般精确公式手写。这些都是乘法性的推论，不产生新的 \(p\)-进信息。

## 3. 任务 2：Frobenius / Dwork 与子式权重（候选 3）

| 结论 | 声明（`ATNP/Tensor/LocalGlobalGain.lean ::`） |
|---|---|
| 精度表述：`MinorDvd N t M` ⇔ \(M\bmod N\) 的 \(t\) 阶子式全为 0 | `minorDvd_natCast_iff` |
| **Frobenius ⇒ 子式整除**：\(p^j\mid u-v\)（\(j\ge1\)）⇒ 行为 \(u^{p^r},v^{p^r}\) 的张量第一展平的 \(2\times2\) 子式全被 \(p^{j+r}\) 整除 | `minorDvd_two_of_rows`、`minorDvd_iflat₁_frobTensor` |
| **精确**（\(p\) 奇，\(p^j\,\|\,a-b\)，\(p\nmid a\)）：子式全被 \(p^k\) 整除 \(\iff k\le j+r\) | `minorDvd_iflat₁_frobPair_iff`、`frobPair_precision_iff` |
| **域秩盲**：\(\mathbb Q\) 秩恒为 2，\(\mathbb F_p\) 秩恒为 1（一切 \(r\)） | `flatRank₁_castT_rat_frobPair`、`flatRank₁_castT_zmod_frobPair` |
| 张量积存活 \(\iff\mathrm{rk}_{\mathbb Q}S>0\) | `minorDvd_iflat₁_iTensorProd_frobPair` |
| 全局累计（只用互素） | `prod_pow_le_natAbs_of_minorDvd`、`prod_le_natAbs_of_rank_drop` |

**对审核问题的回答**（「能否从第 2 周的 Dwork 整除信息构造张量，使关键子式获得额外 \(p\)-进赋值」）：

- **能**，但只对第 2 周的同余增长 / 升幂部分：`frobPair` 的关键子式精确获得额外赋值 \(r\)。
- **Dwork 部分不能**：Artin–Hasse 系数与 Dwork 引理不进入（P57，所需系数范围连续两周为空；依赖审计负对照机械确认）。
- 在 `frobPair` 族上，额外赋值**不改变任何 C6 测量**（域秩盲，Lean 定理，只对该族成立）。**审核后修订：** 一般族上模 \(p\) 亏量可以随迭代增长（Hadamard 幂 \((1+x_iy_j)^{p^r}\) 的 \(\mathbb Q\) 秩为 \(p^r+1\)，\(\mathbb F_p\) 秩为 2），但非 \(p\) 幂指数 \(k\equiv1\pmod{p-1}\) 表现相同，所以这不是 Frobenius 特有的效应（有限样本，`scripts/month09_postreview_checks.py`；`Audit/Month09.md` §1 障碍 1）；它只改变精度，而精度增加的代价是元素高度指数增长（手写，`Audit/Month09.md` §1 障碍 2）。
- 因此按审核要求，**不拼接成 Gate C 的证明**：候选 1、2（测量约束，无 Frobenius）与候选 3（Frobenius，无 C6 测量变化）如实分开记录。

**P57.** 不进入第 4 周依赖链；所需系数范围：空集。证据：`scripts/Month09DependencyAudit.lean`「LocalGlobalGain bridge」负对照（`ahCoeff` / `IsPIntegral` / `DivWeightGE` 常量 0 个）。

## 4. 任务 3：主线 B、C

**主线 B（`TrackB-Week04.md`）.** 先证展开等式再谈正性：`explicitFormulaRHS` 线性（极点项、素数项为有限和、阿基米德项可积）；`mulConv` 双线性；`invol` 共轭线性 ⇒ 半双线性 `weilGramₛₗ` 与 \(W(\sum c_ig_i,\sum c_jg_j)=\sum c_i\overline{c_j}W(g_i,g_j)\)（`weilGram_sum_sum`，**P59 解决**）。Gram 矩阵 Hermitian、二次型等于 \(W\)、PSD ⇔ 跨度上 \(W\ge0\)（改写，不是证明）。不使用、不假设显式公式。**没有受限正性定理**；小支撑族上的开放条件与到完整 Weil 正性的五步逻辑距离见该文 §3–§4。

**主线 C（`TrackC-Week04.md`）.** 不增加新算子。\(H\) 的谱：点谱 \(\{\log n\}\)、单重、基态唯一（Lean），离散（紧预解式，Lean）；谱是由 \(\{\log p\}\) 自由生成的加法半群（Lean `arithEnergy_mul` + 手写）；Weyl 律 \(N(\Lambda)=\lfloor e^\Lambda\rfloor\) 与零点计数 \(T\log T\) 不同，故谱**可证明地不是**零点纵坐标（手写）；谱 \(\zeta\) 函数处处发散，无谱行列式。素数信息全部是构造时输入的。素数散射继续暂停。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。

## 5. 月末：Gate 判定与 W09-17（详见 `Audit/Month09.md`）

| Gate | 判定 |
|---|---|
| A 素数超额 | 未通过（连续两月，无新输入 → 按 V2.0 §五建议转向，由用户决定） |
| B 张量谱测量 | 未通过（有新输入：P37 展平部分；仍是普通秩） |
| **C Frobenius / Dwork** | **未通过** |
| D 独立上下界 | 未到达 |
| E Weil 正性与谱连接 | 未通过（非主验收） |

**W09-17.** 第八个月 `UpperBound` / `LowerBound` 是同一 `adm`、实值 `normalizedGain` 上的量词结构。本月结果是整数 / 秩 / 精度陈述：候选 2 形似上界，`frobPair` 的精度形似下界，但二者在同一对象上按高度归一化后不相容于「增益」（精度 / 高度 → 0）；与价格 \(j,h\)、输出数 \(n\) 之间没有映射。不强行构造。Gate D 未到达。

**阶段结论（计划 §十二）.** 当前选择的 Frobenius–Dwork 机制不足以支持这条路线，需要重新设计。不提前启动第十个月的完整上下界证明，不继续堆积形式化代码，暂停扩展抽象增益代码。重新设计的选项登记为 P61，不启动。

## 6. 工程与审计

| 检查 | 结果 |
|---|---|
| `lake build` | 成功；三个新模块风格 linter 零警告（构建警告只在冻结的 `ArithmeticHamiltonian.lean`，既有） |
| 导入 | `KroneckerRank`：恰好 `ATNP.Tensor.TensorMultiplicity` + `Mathlib.LinearAlgebra.Matrix.Kronecker`；`LocalGlobalGain`：恰好 `ATNP.NumberTheory.DworkDivisibility` + `ATNP.Tensor.KroneckerRank`；`GramExpansion`：恰好 `ATNP.Weil.RestrictedGram` + `Mathlib.LinearAlgebra.Matrix.PosDef` |
| 公理 | `Month09Axioms.lean` 266 条 `#print axioms`；八个第九月模块全部常量（54 + 88 + 40 + 73 + 36 + 59 + 20 + 41 = 411）只依赖 `propext`、`Classical.choice`、`Quot.sound` |
| 三层依赖 | KroneckerRank 层：`ATNP` 模块只有 `ArithmeticTensorSpectrum`、`TensorMultiplicity` 与本模块，无数论层、无 \(\zeta\)。桥接层：闭包中 `ATNP` 模块恰为 `DworkDivisibility`、`ArithmeticTensorSpectrum`、`KroneckerRank`、`LocalGlobalGain`、`TensorMultiplicity`（无 `PrimeExcess`、无 `FrobeniusStructure`、无 `ArithmeticGain`），\(\zeta\)/L 常量 0；正对照（同余增长、LTE、`rank_map_zmod_lt_iff`、`minorDvd_iflat₁_iTensorProd_iff`、`Finset.prod_dvd_of_coprime`）在闭包中；**负对照**：Artin–Hasse / \(p\)-整性常量 0。Gram 展开层：白名单外 `ATNP` 模块 0，\(\zeta\) 类常量 0 |
| 禁用构造与引用 | 无 `sorry`、`axiom`、`native_decide`、`admit`、`structure`、`class`；代码部分（文档串之后）：`KroneckerRank` 无 `NumberTheory`/`Frobenius`/`Dwork`/`ahCoeff`/`DivWeightGE`；`LocalGlobalGain` 无 `PrimeExcess`/`zeta`/`Weil`/`ArithmeticGain`/`normalizedGain`/`entropy`；`GramExpansion` 无 `ExplicitFormulaStatement`/`RiemannHypothesis`/`weilQuadraticForm`/`PosDef` |
| 冻结清单 | `Month07Final.sha256`（29）、`Month08Final.sha256`（4）校验通过；新建 `Month09Final.sha256`（8）并在 verify 中校验 |
| 旧月份 | `verify_month03.sh` 至 `verify_month08.sh` 全部 exit 0 |
| `verify_month09.sh` | exit 0 |
| CI、独立 worktree | 见 §10 补记 |

## 7. 第 4 周验收（计划 §5.4）

| 验收项 | 结果 |
|---|---|
| 至少一条非平凡的「局部整除 ⇒ 张量测量」严格定理，才允许 Gate C 通过 | 有严格定理（候选 1、2），但局部整除不来自 Frobenius / Dwork；候选 3 经过 Frobenius 但结论不是 C6 测量。**Gate C 不通过** |
| 参数范围与非零性条件明确 | 达到（任务单 §2；`Audit/Month09.md` §3 五问审查） |
| 局部到全局的组合不依赖未证的独立性 | 达到：`prod_pow_le_natAbs_of_minorDvd` 只用互素 |
| 失败路线保留反例与停止理由 | 达到：域秩盲、零秩遮蔽、朴素公式反例（Lean）；高度代价、Dwork 无用途（文档） |
| 条件化定理不标为无条件定理 | 达到：精确性定理的条件（\(p\) 奇等）写在 `section` 变量与文档中 |

## 8. 新开放问题

- **P60** Kronecker 积与直和的子式权重精确公式（Smith 指数最小和）的形式化；矩阵形式的 Smith 标准形。
- **P61** Gate C 的重新设计：能看见 \(p^k\) 精度的张量测量是否存在、是否值得重审 C6；Dwork 引理进入张量子式的构造；或放弃 Frobenius 放大。
- **P62** 小支撑族（\(\mathrm{supp}\,g\subset[a,b]\)，\(b<2a\)）上极点项 + 阿基米德项的 Hermitian 核的半正定性；文献结果的规范核对。

P37 展平部分解决（Strassen 部分保留，并入 P39）；P58 直和 / 张量积的模 \(p\) 部分与上界解决，精确公式移入 P60；P59 解决；P57 状态不变（第 4 周所需范围为空）。

## 9. 没有做、也不声称的内容

- 不声称 Gate C 通过；不声称 Frobenius 或 Dwork 产生了 C6 测量的约束；不把精度增长解释为信息增益。
- 不声称展平秩或子式权重是 Strassen 谱点、渐近量或熵；外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假定任何映射。
- 不声称 Weil 正性或显式公式；`ExplicitFormulaStatement` 未证、未假设；Gram 矩阵正半定未陈述。
- 不声称「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
- P42、P46 不关闭；外部声称，本项目未复核。
- 审计边界：审核者没有重跑 Lean。

## 10. 补记（提交后）

代码提交 `e5c98f3` 的 CI [run 50593863775](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50593863775) success（含 Month 03–09 七个 verify 步骤：Month 03–08 在本机同步运行全部 exit 0，Month 09 见下）；独立 worktree 日志 [`Week04-verify.log`](Week04-verify.log)（首行 `commit: e5c98f3…`，在该提交的独立 git worktree 上复制 `.lake/packages` 后 `lake build` 8095 jobs 成功，再运行 `verify_month09.sh` exit 0、依赖审计 OK）。本补记提交只改文档与日志。

## 11. 下一步

**停止，等待用户审核（月末）。** 不启动第十个月；第十个月计划须在用户审核本月判定、并对 Gate A 转向与 P61 的重新设计选项作出决定后再写。

**审核后（A−，通过）.** 审核意见与处理记录见 [`Audit/Month09_Week04.md`](../../../Audit/Month09_Week04.md)；本报告 §1 一句话与 §3 的域秩表述已收窄到 `frobPair` 族。第十个月方向建议（决策文档，不是计划）见 [`Month10_Proposal.md`](../../MonthlyPlans/Month10_Proposal.md)；仍不启动第十个月，等待用户就 P61 作出决定。
