# 年度报告：第一至第十二个月（第十二个月第四周）

| 项 | 内容 |
|---|---|
| 依据 | [`Research/MonthlyPlans/Month12.md`](MonthlyPlans/Month12.md) V1.0 §七；`研发方案V2.0.md` §四（年度结论四选一）、§五（Gate A–E）、§八（禁止的结论）；`研发方案.md` 第 704–738 行（L0–L4）；第三周审核 [`Audit/Month12_Week03.md`](../Audit/Month12_Week03.md) §六 |
| 底稿 | [`AnnualReview_Prep.md`](MonthlyPlans/Month12/AnnualReview_Prep.md)（含第四周修订）；第十一个月阶段总审 [`StageAudit.md`](MonthlyPlans/Month11/StageAudit.md) |
| 配套 | [`UnresolvedProblems.md`](UnresolvedProblems.md)（每个问题的唯一当前状态）；[`EngineeringAudit.md`](MonthlyPlans/Month12/EngineeringAudit.md)（本地构建、脚本运行、冻结与扫描） |
| 性质 | 项目方年度报告。**第四周审核（[`Audit/Month12_Week04.md`](../Audit/Month12_Week04.md)，B+，有条件通过；月度 B+）已裁定**：年度结论第 (4) 类采纳；Gate A 未通过（部分达到），Gate E 窄范围通过；P55 关闭，P56 部分关闭。本文按裁定修订，修订处标「审核裁定」 |
| 日期 | 2026-12-21（审核后修订 2026-12-22） |

**RH 未由本项目证明。** 「Z(β)=tr e^{-βH}=ζ(β) 不意味着谱含零点信息」：\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 只说明配分函数等于 \(\zeta\)，谱 \(\{\log n\}\) 不含零点信息。外部 `openai/math` 的内容凡未经本项目机械核对或独立数学验证，一律标「外部声称，本项目未复核」；外部 gain 是几何张量价格之差，不是 von Neumann 熵。

---

## 0. 结论摘要

1. **年度结论（审核采纳）：第 (4) 类——关键路线遇到障碍，需要重新设计。** 依据见 §5。
2. **Gate A–E（审核裁定）**：Gate E 窄范围通过，其余未通过或未到达——A 未通过（部分达到），B 未通过，C 未通过，D 未到达，E 窄范围通过（限定函数类上的正性成立，但素数项为 0，不是 RH 相关的有效正性突破）。见 §4。
3. **证明级别（审核认可）**：Lean 定理最高到 L2（局部验证）；手写证明最高到 L1（已审核、未形式化）；没有 L3。H1(\(\mathbb Q\)) 尚无第二位独立人类读者；`ATNP/Basic/Definitions.lean :: RHStatement` 未证，L4 没有。
4. **工程（审核：通过）**：在 `82662ea` 上移走项目 `.lake/build` 后重建 ATNP 模块，退出码 0（Mathlib 等依赖复用本机已有产物，不是全依赖冷启动构建）；7 个 verify 脚本与 19 个 Python 脚本全部实际运行；冻结哈希 29 + 4 + 8 全部 OK；项目扫描没有发现新增公理或占位证明（`sorry`、行首 `axiom` 声明、`native_decide` 为 0），定理依赖只涉及标准三公理或无公理。最终提交 `3e63ce4` 的 CI #113 success。工程合格**不提升**任何数学结论的级别。

## 1. 分级规则（本报告的用法）

| 级别 | 定义（`研发方案.md`） | 本报告的判据 |
|---|---|---|
| L0 研究猜想 | 尚未严格证明的想法 | 候选、猜测、数值观察、冻结问题 |
| L1 非形式化证明 | 完整数学论证，尚未转换为 Lean | 手写证明，且有审核归档记录其状态；只有项目自述、没有审核裁定的不算 |
| L2 Lean 局部验证 | 单个定理通过 Lean 检查 | 在根模块 `ATNP` 中、经本地构建与 CI、公理审计只出现标准三公理的定理 |
| L3 独立审计 | 依赖、假设、对象与结论已经独立检查 | 需要项目外的独立检查（第二位独立人类读者、独立复现）。项目内的月度审核与机械依赖审计**不算**。本年度没有成果满足 |
| L4 完整证明链 | 所有关键定理与最终目标都通过机器检查 | 最终目标 `ATNP/Basic/Definitions.lean :: RHStatement` 未证。**没有** |

不因工作量、CI 成功、形式化准备充分或审核评级高而上调级别。

## 2. Lean 成果（L2）

数据来自 `Experiments/Month11/stage_audit_decls.py` 本周重跑（与第十一个月 `StageAudit_Declarations.md` 数字一致；文本扫描，不是 Lean 解析器，只能称为机械统计）：58 个文件，1555 个顶层声明，其中 theorem/lemma 1231 个；41 个文件冻结。公理与依赖闭包证据见 `EngineeringAudit.md` §2、§5。

| 路线 | 文件数 | theorem/lemma | 代表性已证声明（`文件 :: 声明`） | 这些定理**不**说明的事 |
|---|---|---|---|---|
| R0 基础设施 | 3 | 15 | `ATNP/Basic/Definitions.lean :: RHStatement`（定义；**未证**） | — |
| R1 Weil 显式公式与二次型 | 15 | 287 | `ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrable`；`ATNP/Weil/RestrictedGram.lean :: weilGram_self_of_small_support`；`ATNP/Weil/GramExpansion.lean :: weilGram_sum_sum`、`posSemidef_weilGramMatrix_iff` | 有限维 Gram 正性不等于完整 Weil 正性；显式公式本身（P6）未证 |
| R2 阿代尔与缩放动力学 | 10 | 118 | `ATNP/Physics/Adeles.lean`（乘积公式等）；`ATNP/Physics/UnitaryDilation.lean`、`StrongContinuity.lean` | 没有零点入口；Stone 定理（P8）是未证 `Prop` |
| R3 Bost–Connes、Hamiltonian、散射 | 14 | 418 | `ATNP/Physics/ArithmeticHamiltonian.lean :: tendsto_partitionFn_riemannZeta`；`ATNP/Physics/ArithmeticSelfAdjoint.lean :: multOp_adjoint`；`ATNP/Physics/GlobalScattering.lean :: tendsto_orderedProd_unitary`；`ATNP/Physics/BostConnesTruncation.lean :: tendsto_truncError` | \(H=M_{\log n}\) 的谱是 \(\{\log n\}\)；配分函数等于 \(\zeta(\beta)\) 不意味着谱含零点信息 |
| R4 熵型张量模型 | 7 | 148 | `ATNP/Tensor/InformationLowerBound.lean :: not_sqrt_log_lower_bound`；`ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod`（**已证障碍**） | 障碍只针对本项目的 von Neumann 熵模型，不推出外部任何结论不成立 |
| R5 外部路线的有限模型 | 4 | 81 | `ATNP/NumberTheory/PrimeExcess.lean :: not_isBigO_of_psiExcess`；`thetaOscillation_of_landau`（**条件化于未证的 `LandauOscillationStatement`**）；`ATNP/Tensor/GainContradiction.lean :: gain_contradiction`（抽象形状） | 抽象矛盾定理没有具体上下界；展平秩有限模型不是 Strassen 谱点 |
| R6 Frobenius–Dwork 与子式整除 | 5 | 164 | `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_zmod_lt_iff_minorDvd`；`ATNP/Tensor/LocalGlobalGain.lean :: prod_le_natAbs_of_rank_drop`、`minorDvd_iflat₁_frobPair_iff`；`ATNP/Tensor/KroneckerRank.lean`（Kronecker 秩乘性、直和可加） | 主要是经典线性代数的形式化；Gate C 未通过 |
| R7、R8 | 0 | 0 | 无（按计划未写 Lean） | — |

**6 个未证 `Prop` 陈述**（只作为条件化定理的前提出现，任何地方都未被当作已证）：`ATNP/Basic/Definitions.lean :: RHStatement`；`ATNP/Weil/ExplicitFormula.lean :: ExplicitFormulaStatement`；`ATNP/Weil/WeilQuadraticForm.lean :: MultiplicityOneSubConjInvariant`；`ATNP/Weil/ZeroSymmetry.lean :: RiemannVonMangoldtStatement`；`ATNP/Physics/StoneGenerator.lean :: StoneGeneratorStatement`；`ATNP/NumberTheory/PrimeExcess.lean :: LandauOscillationStatement`。

第十、十一、十二个月没有新增 Lean。

## 3. 手写证明（L1；与 Lean 分表）

「审核状态」只取审核归档的裁定，不取进度文件的自述。全部**未形式化**。

| 结果 | 位置 | 审核状态 | 备注 |
|---|---|---|---|
| 块引理 3.3、命题 E′、命题 S（PE-4a，\(K=\mathbb Q\)） | `Research/External/OpenAIMath/PrimeExcess.md` | 第八个月复审 A−；第十一个月复核（`Audit/Month11.md` §3） | 常数不有效（P51）；外部 PE-4 的 \(\mathbb Q\) 情形重建：验证，不是创新 |
| H1(\(\mathbb Q\))：非临界零点 ⇒ Gaussian 显式公式下界（PE-4b） | `Research/External/OpenAIMath/Month11_MechanismAudit.md` §4.2；`Month11_H1Review.md` | 第十一个月第三周审核通过；一次独立 AI 逐项审核；**无第二位独立人类读者**（第十二个月 M12-06：未取得） | P42 数学部分关闭；阅读指南 `H1_ReaderGuide.md` 已备 |
| `RoundStatement`：`Smoothed` ⇒ `BandExcess`（PE-4c） | `Research/External/OpenAIMath/Month11_RoundStatement.md` | 第十一个月第三周原则上通过，第四周补量词说明 | P46 一环关闭；第十二个月第二、三周通过有限计数形式化路线（**设计，不是 Lean 结果**），见 `RoundStatement_FormalizationPrep.md` |
| 饱和斜率 \(\iota\) 理论（B-0） | `Research/Definitions/Month10_SaturatedSlope.md` 定理 2.1–7.2 | 第十个月审核：B-0 理论整理通过 | \(\iota\) 不是谱点，单调方向与外部价格相反 |
| B-1 否定性结果 | `Research/Definitions/Month10_B1_Excess.md` 命题 1.1–1.3、定理 2.2、3.1、3.2、4.1 | 第十个月审核：B-1 未通过，失败报告达到验收要求 | 方向 B 停止的数学原因 |
| 方向 C 框架 | `Research/Definitions/Month10_DirectionC_Gate.md` 命题 4.1（修订后）、推论 4.2 | 第十个月审核 | 方向 C 未启动 |
| 小支撑族正性（P62） | `Research/WeeklyReports/Month10/TrackB-Week01.md`、`TrackB-Week04.md`；`Research/External/Yoshida/Verification.md` | 第十个月「部分达到」；第十一个月月末关闭支线；第十二个月第四周审核：作为 Gate E 窄范围通过的依据 | \(\ell\le0.08\)：\(W(g)\ge0.068\lVert g\rVert^2\)；\(\ell\le0.085\) 初等下界为正。**素数项为 0**，不是完整 Weil 正性；Yoshida 1992 Theorem 1 的矩阵检验本项目未复现 |
| 精度增长的高度代价 | `Audit/Month09.md` §1 障碍 2 | 第九个月审核 | Gate C 未通过的依据之一 |
| R8 入口与归约：引理 1、推论 2′、命题 4、命题 7(a)(b)、命题 9 | `Research/MonthlyPlans/Month12/R8_Intake.md`、`R8_Reductions.md` | 第十二个月第一、二周审核：通过（命题 9 适用范围有限） | 搜索结果与数学结果分开记录 |
| 命题 2（短 \(H\) 上 `BandExcess` 无条件构造） | `R8_Reductions.md`（K1 引理 M 第 5′ 步） | 第三周审核：**关闭** | 有理上界 \(c^+=\frac{2120355253}{2145000000}<0.9886\)；假设与参数范围保留 |
| 命题 3（\(d\ne1\) 无条件成立） | `R8_Reductions.md` | 第二周审核：通过，门槛 \(b_3(q,J)\) 不显式可接受 | 不得当作已知数值使用 |
| 命题 8（Siegel 型抽屉） | `R8_Reductions.md` | 第三周审核：**关闭** | 不意味着 Siegel 路线解决 R8；非零性机制仍缺失 |
| 推论 5（RH 下长 \(H\) 上 `BandExcess` 不成立） | `R8_Reductions.md` | 第二周审核：**条件性通过** | 以 RH 为**假设**；von Koch 型估计取自 Schoenfeld 1976 Theorem 10——外部文献输入，本项目未复核 |
| 注 6（R8 渐近目标与 RH 的强度关系） | `R8_Reductions.md` | 第二周审核：通过 | 在 H1(\(\mathbb Q\))、命题 S、`RoundStatement` 三份手写证明的前提下，R8 渐近目标与 RH 等价。**强度定位，不是 RH 证明**；说明 R8 本身是 RH 强度的问题 |

第一至第七个月的手写论证与 Lean 同步（见 `StageAudit.md` §2 各路线第 (1) 栏），不单列。

**L0（猜想、候选与冻结项）**：不在此重复，以 [`UnresolvedProblems.md`](UnresolvedProblems.md) 为准；其中 P63（中等长度 \(H\)）**冻结，不是解决**；R8 记为「数学入口仍然缺失」。

**外部材料**：本项目对 `openai/math` 的工作按三级记录（外部声明已读 / 本项目机械核对 / 独立数学验证），汇总见 `StageAudit.md` §3。达到「独立数学验证」的只有 \(K=\mathbb Q\) 上的零点端（上表前三行，L1）；比较端（GB-3、GB-4、TS-2、LD-1、LD-2）为「外部声称，本项目未复核」或只做到机制识别。外部代码可以编译，不意味着本项目完成了独立证明。

## 4. Gate A–E 年度状态（审核裁定）

最终状态以第四周审核（`Audit/Month12_Week04.md` §三）为准：**Gate E 窄范围通过，其余未通过或未到达。** 下表「年度状态」列为审核裁定；项目方原建议（A、E 均记「未通过」）保留在本节末尾作记录。

| Gate | 必须证明（V2.0 §五） | 月度记录 | 年度状态（审核裁定） | 依据 |
|---|---|---|---|---|
| A 素数超额 | 非临界零点在明确条件下推出可利用的素数计数异常（稳定、足够强） | 第八月未通过（`Audit/Month08.md` §4）；第九月未通过，连续两月（`Audit/Month09.md` §7 判定表、§8 第 4 条）；第十月暂停（`Audit/Month10.md` 第 102 行）；第十一月零点端 \(\mathbb Q\) 手写重建，未作 Gate 裁定 | **未通过（部分达到）** | 见下方「Gate A」 |
| B 张量谱测量 | 测量具有张量积、直和、局部映射单调性等所需性质 | 第八、九月未通过（`Audit/Month08.md` §4、`Month09.md` §7） | **未通过** | 第九月后无新输入；展平秩的乘法性与直和可加已在 Lean 中（经典事实的形式化），测量仍是普通秩；Strassen 谱（P39）未定义 |
| C Frobenius / Dwork | 局部同余与整除权重实际产生全局测量的增益或约束 | 第九月未通过（`Audit/Month09.md` §1） | **未通过** | 第十月方向 B 停止、方向 C 未启动；第十一、十二月未研究；P61 开放 |
| D 独立上下界 | 上下界作用于同一对象、参数与量词相容、下界不依赖待排除的结论 | 第八、九月未到达（`Audit/Month08.md` §4、`Month09.md` §2、§7） | **未到达** | 始终没有具体的上界或下界；抽象接口不能组合为矛盾 |
| E Weil 正性与谱连接 | Weil 正性有独立于 RH 的来源（限定函数类上），或算术谱系统严格产生所需 \(\Xi\) | 第八月未到达；第九月未通过（首次实质尝试，`Audit/Month09.md` §7）；第十、十一月 P62 支线 | **窄范围通过** | 见下方「Gate E」；不是 RH 相关的有效正性突破。第二支（算术谱系统产生 \(\Xi\)）：主线 C 结论否定，de Branges 接口按计划审核 D1 未做（未到达） |

**Gate A：未通过（部分达到）（审核裁定）.** 已在 \(K=\mathbb Q\) 上完成非临界零点推出 Gaussian `BandExcess` 的 L1 手写证明链（PE-4a、H1(\(\mathbb Q\))、`RoundStatement`，均已审核）；但「可利用」的后续算术接口尚未由本项目独立建立，且 H1 尚无第二位独立人类读者。具体地：
- 超额本身有明确的形式、参数与手写证明；这部分是 Gate A 的真实成果。手写证明对 Gate A 的贡献不因没有 Lean 形式化而被否认：Gate A 的定义不要求先形式化；V2.0 §10.2 说的是 Lean 中的显式公式只能条件化，不禁止独立手写证明。
- 「可利用」未建立：外部机制审计找到了超额在 `Seed.lean` 中的使用位置，但 GB-3、GB-4 的数学正确性仍是「外部声称，本项目未复核」；本项目没有自己的后续算术对象来消费这个超额（R8 入口缺失，Gate D 未到达）。
- 这条链是外部路线在 \(\mathbb Q\) 上的重建（`Audit/Month11.md` §4：验证，不是创新），一般数域未做。

**Gate E：窄范围通过（审核裁定）.** 按 V2.0 §五 已写定的条件「Weil 正性有独立于 RH 的来源（限定函数类上即可）」，以及 §2.2「中间验收只能是限定函数类上的正性……并逐条写明与完整正性的差距」，P62 的项目自身手写结果——\(\ell\le0.08\) 时 \(W(g)\ge0.068\lVert g\rVert^2\)，\(\ell\le0.085\) 时手写下界仍为正——构成独立于 RH 的、限定函数类上的 Weil 形式正性来源。这一结论来自本项目的手写证明，不依赖 Yoshida 矩阵计算的复现。与完整 Weil 正性的差距（适用范围限制，不是排除理由）：
- 该小支撑族上素数项恒为 0，不提供素数信息；
- 不推出完整 Weil 正性，不推出 RH；
- Yoshida 1992 Theorem 1 的有限矩阵计算本项目未复现；
- 结果为手写（L1），未形式化。

**不能称为 RH 相关的有效正性突破.** 若希望 Gate E 要求函数类保留非零素数项，应在下一版研发方案中写入 Gate 定义，不在结果出现后追溯性地增加条件。

**项目方原建议（记录，已被审核裁定取代）.** 项目方曾建议 A、E 均记「未通过」：A 的理由之一是「Lean 中只能条件化」，审核指出这不能用来否认手写证明的贡献；E 的理由是「素数项为 0，不是所需来源」，审核指出这是在结果出现后追加 Gate 定义中没有的条件。

## 5. 年度结论（四选一，审核采纳）

**选 (4)：关键路线遇到障碍，需要重新设计。**

每条主线都有记录在案、并有证据支持的障碍：

| 路线 | 障碍 | 证据级别 |
|---|---|---|
| R3 算术谱 | 谱为 \(\{\log n\}\)，不含零点信息 | L2（Lean 定理）+ 审核结论 |
| R4 熵型张量 | \(\sqrt{\log m}\) 型下界不可能 | L2（`not_sqrt_log_lower_bound_primeMod`） |
| R6 Frobenius 放大 | Gate C 未通过；精度增长有高度代价；`frobPair` 族域秩对迭代不变 | L2 + L1 |
| R7 饱和斜率 | \(g_2\le0\) 恒成立，反证路线在任何整数矩阵上都不能成功 | L1（第十个月审核） |
| R8 零点入口 | 三类经典小性来源都没有给出对象（Gate M12-E 无候选）；在三份手写证明的前提下，R8 渐近目标与 RH 等价 | L1 |
| R1 Weil 正性 | 只有素数项为 0 的小支撑族；带素数项的正性与 RH 强度相当 | L1 + 文献 |

Gate 状态（§4，审核裁定）：只有 Gate E 窄范围通过，其余未通过或未到达。Gate E 的窄范围通过**不改变**第 (4) 类结论：小支撑正性没有素数信息；Gate A 只完成零点端手写链；Gate B、C 没有建立所需的测量机制；Gate D 没有同一对象上的独立上下界；R8 的数学入口仍然缺失。

**为什么不是其他三项：**
- **(1) 已形成部分严格证明链**：V2.0 §九 的目标链是「非临界零点 ⇒ 素数超额 ⇒ 算术张量约束 ⇒ 独立上下界冲突」。本项目只有第一个箭头在 \(K=\mathbb Q\) 上有手写证明（L1，外部路线的重建，未形式化，无第二位人类读者）；后面的箭头没有任何本项目结果，注 6 还表明接下去的一步是 RH 强度的。一个 L1 箭头加上缺失的入口，不构成「部分严格证明链」。
- **(2) 已形成条件化结论**：Lean 中有条件化定理（如 `thetaOscillation_of_landau`），但没有一条以显式前提推出临界线结论的条件化定理；V2.0 第十个月计划的 `ConditionalCriticalLine.lean` 未创建。注 6 是一个条件下的**等价**（强度定位），它说明的是障碍，不是向 RH 推进的条件化结论。
- **(3) 新的数学定理，尚未连接 RH**：部分符合。本年度有新的、规模不大的定理（熵模型障碍定理，L2；饱和斜率理论与 R8 命题 2、3、4、8，L1），但多数 Lean 成果是经典事实的形式化，而新定理的主要作用正是确认路线受阻。选 (3) 会掩盖「所有主线都已停止或暂停」这一年度最重要的事实。

这一结论不因工程审计全部通过、`RoundStatement` 形式化准备充分或月度评级而改变。

## 6. 工程证据（摘要）

详见 [`EngineeringAudit.md`](MonthlyPlans/Month12/EngineeringAudit.md)。下表把本地结果与 CI 分开列出。

| 项 | 本地（本周实际运行） | CI |
|---|---|---|
| `lake build` | `82662ea`，Lean 4.37.0（8ace68f），mathlib `b19a33db`；移走项目 `.lake/build` 后重建 59 个 ATNP 模块，退出码 0，8095 个任务，7 条 linter 风格警告。Mathlib 等依赖复用本机已有产物，**不是全依赖冷启动构建**。`3e63ce4` 未改 Lean 文件，本地构建覆盖相同 Lean 源码 | `82662ea`：run 50775125652 success；最终提交 `3e63ce4`：[run 50832573112](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50832573112)（#113）success，约 6 分 04 秒——针对最终提交的独立证据 |
| verify 03–09 | 7 个全部退出码 0；定理依赖只涉及标准三公理（`propext`、`Classical.choice`、`Quot.sound`）或无公理；白名单外模块 0 | 每次推送运行 |
| Python 脚本 | 19 个全部运行到结束；12 个自检通过，7 个只打印数值；1 个补环境依赖后重跑 | 只有显式公式数值检查（经 `verify_month03.sh`） |
| 冻结哈希 | 29 + 4 + 8 全部 OK | — |
| 扫描 | `sorry` / 行首 `axiom` 声明 / `native_decide` 均为 0：项目扫描没有发现新增公理或占位证明（不等于「所有定理都不依赖任何公理」） | — |

## 7. 下一阶段（审核：只批准两件事）

**批准（都不改变与 RH 的距离）：**
1. **`RoundStatement` 的 Lean 形式化**：按第三周审核顺序——类型冻结（`Band`、`ParamConds`、`PeriodicSubprob`、`cell`、`Score`、有限权重）→ 最小编译 Gate → 有限权重和归一化与乘积分解恒等式 → Hoeffding 引理（RS-HL，HL-a 三个实施条件）→ 有限网端点覆盖 → 最后才是 RS-D、RS-Union、RS-Main。不得按 2300–4750 行估算全面铺开；不得把完成这一形式化说成 RH 的实质性推进。成功后 P46 一环从 L1 升到 L2，仅此而已。
2. **H1(\(\mathbb Q\)) 的第二位独立人类读者**：阅读指南已备，读者由用户安排。取得审阅之前 H1 维持 L1，不升 L3。

**项目暂停（2026-12-22，用户决定）**：ANTP-RH 暂时搁置，以上两项**延期**（未开始，不是放弃），重启时按原顺序执行。封存状态见 [`Audit/Month12.md`](../Audit/Month12.md) §10。

P55、P56 已由第四周审核裁定（P55 关闭；P56 部分关闭，剩余并入 P58、P60），见 `UnresolvedProblems.md`。

**暂停（没有对象；重启所需输入见 [`UnresolvedProblems.md`](UnresolvedProblems.md) §3）：**
- R8 / 方向 C：把带状素数超额变成非零整数局部整除、且阿基米德高度更小的具体对象（满足 E1–E7）。
- Gate C / P61、P32、P33：能看见 \(p^k\) 精度、不受有界维数障碍约束的张量测量。
- Gate B / P39：Strassen 谱点的定义与可计算性质。
- Gate D / P47–P50：具体价格对、算术上界与构造下界。
- R1 / P12（带素数项的 Weil 正性；Gate E 的窄范围通过不覆盖这一部分）：含素数项、且不等价于 RH 的可证正性陈述。
- R3 主线 C / P9、P22–P24：谱与零点相关、且不把零点放进定义的算子。
- 方向 B：独立的算术小性来源。
- de Branges 接口：独立构造的 canonical system，以及严格推出 \(A=\Xi\) 的论证。
- P63：冻结，解除需审核决定。

**不建议**：在没有新数学输入的情况下扩大 Lean 代码规模、重新包装已停止的形状，或把 `RoundStatement` 的形式化当成 RH 进展。

## 8. 边界

- 不声称 RH、Weil 正性、显式公式或「谱 = 零点」。
- 「Z(β)=tr e^{-βH}=ζ(β) 不意味着谱含零点信息」。
- 条件化定理不写成无条件定理；推论 5 以 RH 为假设，不是 RH 的证据；注 6 是强度定位。
- 外部 `openai/math` 的内容未复制、未导入；未复核的内容标「外部声称，本项目未复核」。外部 gain 是几何张量价格之差，不是 von Neumann 熵。
- 数值脚本是检验，不是证明。

**RH 未由本项目证明。**
