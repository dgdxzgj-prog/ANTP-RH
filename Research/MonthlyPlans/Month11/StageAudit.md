# 阶段总审：第三至第十个月（第十一个月第二周定稿）

| 项 | 内容 |
|---|---|
| 性质 | 定稿（取代 [`StageAudit_Draft.md`](StageAudit_Draft.md)，底稿保留作记录） |
| 依据 | [`Month11.md`](../Month11.md) §三 任务 2；月末审计 `Audit/Month03.md`–`Audit/Month10.md`；`Research/OpenProblems.md`；本周 [`Month11_MechanismAudit.md`](../../External/OpenAIMath/Month11_MechanismAudit.md) |
| 机械附录 | [`StageAudit_Declarations.md`](StageAudit_Declarations.md)：由 `Experiments/Month11/stage_audit_decls.py` 从 `ATNP/**/*.lean` 与三个冻结清单生成，列出全部 58 个文件、1555 个顶层声明 |
| 日期 | 2026-12-21 |

**边界.** 下面没有任何一项是 RH 的证明或证据。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。外部 gain 是几何张量价格之差，不是 von Neumann 熵。**RH 未由本项目证明。**

---

## 1. 机械事实（附录汇总）

| 路线 | 文件 | 冻结文件 | 顶层声明 | theorem/lemma | 未证 `Prop` 陈述 |
|---|---|---|---|---|---|
| R0 基础设施 | 3 | 0 | 23 | 15 | 1（`RHStatement`） |
| R1 Weil 显式公式与二次型 | 15 | 3 | 384 | 287 | 3 |
| R2 阿代尔与缩放动力学 | 10 | 8 | 151 | 118 | 1 |
| R3 Bost–Connes、Hamiltonian、散射 | 14 | 14 | 518 | 418 | 0 |
| R4 熵型张量模型 | 7 | 7 | 184 | 148 | 0 |
| R5 外部路线的有限模型 | 4 | 4 | 111 | 81 | 1 |
| R6 Frobenius–Dwork 与子式整除 | 5 | 5 | 184 | 164 | 0 |
| R7、R8 | 0 | — | — | — | — |
| 合计 | 58 | 41 | 1555 | 1231 | 6 |

- 冻结文件 41 = 29（`Month07Final`）+ 4（`Month08Final`）+ 8（`Month09Final`），全部在 `ATNP/` 中；本周 `sha256sum -c` 三个清单全部 OK（见 `Progress_Week02.md`）。
- 文本扫描：`sorry` 0 处，`axiom` 声明 0 个。各月的 `#print axioms` 审计见 `scripts/Month0{3..9}Axioms*.lean`（各月 CI 已跑）。
- **数字的性质（第二周审核后补记）.** 上表是**机械扫描统计**，不是 Lean 环境中经内核确认的声明总量：脚本是文本扫描，不是 Lean 语法解析器；`Prop` 陈述的分类依赖声明后六行的文本模式。第三周脚本改进：嵌套块注释用计深度的扫描器剔除（字符串字面量跳过）；`axiom` 改用与其他声明相同的正则计数（能识别 `private axiom` 等带修饰符的形式）；附录末尾写入生成时的 Git commit、脚本 SHA-256、58 个文件的路径与 SHA-256。改进后重新生成，**全部数字与逐条声明清单同第二周版本一致**；原因已核对：`ATNP/` 中没有嵌套块注释（58 个文件逐一计深度，最大深度 1），没有带修饰符的 `axiom`，两种注释剔除方式得到的文本逐行相同。与 Lean 语法解析或环境常量收集的对照本月没有做（审核同意本月不重建解析器）；工程证据仍以各月 `#print axioms` 审计与 CI 为主，本表只作盘点。
- 6 个未证 `Prop` 陈述：`ATNP/Basic/Definitions.lean :: RHStatement`；`ATNP/Weil/ExplicitFormula.lean :: ExplicitFormulaStatement`（P6）；`ATNP/Weil/WeilQuadraticForm.lean :: MultiplicityOneSubConjInvariant`；`ATNP/Weil/ZeroSymmetry.lean :: RiemannVonMangoldtStatement`；`ATNP/Physics/StoneGenerator.lean :: StoneGeneratorStatement`；`ATNP/NumberTheory/PrimeExcess.lean :: LandauOscillationStatement`（P41）。它们只作为条件化定理的前提出现，任何地方都没有被当作已证。
- 月末审计引用的模块与现存文件逐一比对：第三至第十个月审计引用的 `ATNP/*.lean` 全部存在，唯一例外 `ATNP/Core.lean`。它只在 `Audit/Month06.md`、`Month07.md`（R20）、`Month08.md` 中作为「根入口拆分」**方案**出现，待用户决定，从未创建。这不是文件缺失。

## 2. 路线图（五栏）

栏目：(1) 完整手写证明；(2) Lean（`文件 :: 声明`，完整清单见附录）；(3) 只有数值或计算实验支持；(4) 停止的路线及失败原因；(5) 重启所需的新数学输入。

### R1. Weil 显式公式与二次型（第三个月；第九、十个月主线 B）

| 栏 | 内容 |
|---|---|
| (1) | 加法坐标下的显式 Hermitian 形式（`Research/WeeklyReports/Month10/TrackB-Week01.md` 命题 2.1）；小支撑正性定理 3.2（\(\ell\le0.08\)：\(W(g)\ge0.068\|g\|^2\)；\(\ell\le0.085\) 为正）、推论 3.3；\(W\) 与 Yoshida \(\langle\ ,\ \rangle\) 的逐项对应（`Research/External/Yoshida/Verification.md` §1–2） |
| (2) | 15 个文件（附录 R1）。代表：`ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrable`；`ATNP/Weil/RestrictedGram.lean :: weilGram_self_of_small_support`；`ATNP/Weil/GramExpansion.lean :: weilGram_sum_sum`、`posSemidef_weilGramMatrix_iff`；`ZeroSum.lean`、`ZeroSumConvergence.lean`、`ZeroSymmetry.lean`（零点和的截断与收敛，条件化于计数界）。未证：`ExplicitFormulaStatement`（P6）、`RiemannVonMangoldtStatement` |
| (3) | `scripts/month10_trackB_p62.py`（阶梯函数下 \(\ell\le0.5\) 为正，不是证明）；`scripts/explicit_formula_numeric_check.py`（Bombieri 归一化） |
| (4) | P62 支线收尾（第一周审核）：文献已给出回答（Yoshida 1992 Theorem 1；最后的有限维矩阵检验本项目未复现）；本项目独立部分是显式常数。小支撑族不含素数信息；\(\log2\) 以外含素数项，属另一问题 |
| (5) | 一个把素数项带入、且不等价于 RH 的可证正性陈述。没有候选 |

### R2. 阿代尔与缩放动力学（第四个月）

| 栏 | 内容 |
|---|---|
| (1) | 与 Lean 同步 |
| (2) | 10 个文件（附录 R2）：`Padic.lean`、`Adeles.lean`（乘积公式）、`AdelicMeasure.lean`、`UnitaryDilation.lean`、`StrongContinuity.lean`、`StoneGenerator.lean`（`StoneGeneratorStatement` 未证）、`MellinDynamics.lean`、`AdelicScaling.lean`、`HilbertSpace.lean`、`UnitaryFlow.lean` |
| (3) | 无 |
| (4) | 未作为独立路线停止；本身没有零点入口 |
| (5) | 只能作为工具；无独立重启理由 |

### R3. Bost–Connes、算术 Hamiltonian 与散射（第五、六个月）

| 栏 | 内容 |
|---|---|
| (1) | 与 Lean 同步 |
| (2) | 14 个文件，全部冻结（附录 R3）。代表：`ArithmeticHamiltonian.lean`（\(Z_N(\beta)\to\zeta(\beta)\)）、`ArithmeticSelfAdjoint.lean`（\(H=M_{\log n}\) 自伴）、`GlobalScattering.lean :: tendsto_orderedProd_unitary`、`ArithmeticResolvent.lean`、`BostConnes*.lean`（7 个）、`ScatteringRouteAudit.lean` |
| (3) | 无关键数值 |
| (4) | 散射路线第六个月暂停（`ScatteringRouteAudit.lean`）：Cayley 模型原始乘积不收敛、对角归一化不绝对收敛。\(H=M_{\log n}\) 的谱是 \(\{\log n\}\)；配分函数等于 \(\zeta(\beta)\) 不意味着谱含零点信息 |
| (5) | 一个谱与零点相关、且不把零点放进定义的算子构造。没有 |

### R4. 熵型张量模型（第七个月）

| 栏 | 内容 |
|---|---|
| (1) | 与 Lean 同步 |
| (2) | 7 个文件，全部冻结。代表：`ArithmeticTensorModel.lean`（CRT 张量同构）、`InformationLowerBound.lean :: not_sqrt_log_lower_bound`、`MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod` |
| (3) | 第七个月独立反例搜索（`Audit/Month07.md` §6） |
| (4) | **已证障碍**：von Neumann 熵模型中 \(\sqrt{\log m}\) 型下界不可能 |
| (5) | 一个不受有界维数障碍约束的测量；熵本身已排除 |

### R5. 外部路线的有限模型（第八个月；第十一个月第二周扩充）

| 栏 | 内容 |
|---|---|
| (1) | \(K=\mathbb Q\)：块引理 3.3、命题 E′、S（`PrimeExcess.md`，第八个月复审 A−）；**本周新增** H1(\(\mathbb Q\)) 的手写证明与 `RoundStatement` 的证明要点（`Month11_MechanismAudit.md` §4.2、§4.3，待审核）。合起来，\(\mathbb Q\) 上「非临界零点 ⇒ `BandExcess`」只剩 `RoundStatement` 的细节缺口 |
| (2) | 4 个文件，全部冻结：`ATNP/NumberTheory/PrimeExcess.lean :: not_isBigO_of_psiExcess`、`thetaOscillation_of_landau`（条件化于未证 `LandauOscillationStatement`）；`ATNP/Tensor/GainContradiction.lean :: gain_contradiction`；`ArithmeticGain.lean`；`ArithmeticTensorSpectrum.lean`（展平秩有限模型；不是 Strassen 谱点） |
| (3) | 无关键数值 |
| (4) | `ArithmeticGain`、`GainContradiction` 第九个月起不再扩展：抽象框架本身不提供上界或下界 |
| (5) | 零点端已基本闭合（\(\mathbb Q\)）；比较端（GB-3、GB-4）需要价格的存在性与乘积公式、Dwork 局部整除、几何下界，本项目都没有 |

### R6. Frobenius–Dwork 与子式整除（第九个月主线 A）

| 栏 | 内容 |
|---|---|
| (1) | 精度增长的高度代价（`Audit/Month09.md` §1 障碍 2）；Hadamard 幂反例（有限样本） |
| (2) | 5 个文件，全部冻结。代表：`ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_zmod_lt_iff_minorDvd`；`ATNP/Tensor/LocalGlobalGain.lean :: prod_le_natAbs_of_rank_drop`、`minorDvd_iflat₁_frobPair_iff`；`KroneckerRank.lean`；`ATNP/NumberTheory/FrobeniusStructure.lean`、`DworkDivisibility.lean` |
| (3) | `scripts/month09_postreview_checks.py` 检查 1（\(\mathbb F_p\) 秩亏量不是 Frobenius 特有） |
| (4) | **Gate C 未通过**：没有一条定理同时满足 C6 测量、经过 Frobenius/Dwork 且不可被初等性质替换 |
| (5) | P61：能看见 \(p^k\) 精度的张量测量（受高度代价约束）。没有候选 |

### R7. 饱和斜率与算术超额（第十个月方向 B）

| 栏 | 内容 |
|---|---|
| (1) | `Research/Definitions/Month10_SaturatedSlope.md` 定理 2.1–7.2；`Month10_B1_Excess.md` 命题 1.1–1.3、定理 2.2、3.1、3.2、4.1 |
| (2) | 无（按红线未启动） |
| (3) | `scripts/month10_b0_checks.py`、`month10_b1_checks.py` |
| (4) | **方向 B 停止**（`Audit/Month10.md` §2）：见 §4.4 |
| (5) | 独立的算术来源；找到机制前不扩大候选族 |

### R8. 零点入口框架（第十个月方向 C，未启动）

| 栏 | 内容 |
|---|---|
| (1) | `Research/Definitions/Month10_DirectionC_Gate.md` 命题 4.1、推论 4.2 |
| (2) | 无 |
| (3) | `scripts/month10_w3_c_checks.py` |
| (4) | 未启动：缺少把零点偏离转化为算术约束的机制 |
| (5) | **本周 A1 的回答**：外部超额正是推论 4.2 要求的 \(\mu=0\)、无穷多尺度、低阶偏差（同类）。机制已在外部路线中找到（价格 + 乘积公式激活），但它不是本项目的东西；本项目若要重启方向 C，需要一个不经外部价格、直接把带状素数超额变成非零代数整数局部整除的构造。没有候选 |

## 3. 与外部命题清单的对照

关系：**同类**（同一数学对象或同一机制）/ **不同类**（同名或形似，但对象或方向不同）/ **无关**。外部状态见 [`ClaimInventory.md`](../../External/OpenAIMath/ClaimInventory.md)；下表「本项目状态」只写本项目做到的级别。

| 外部命题 | 本项目路线 | 关系 | 本项目状态 |
|---|---|---|---|
| CMP-1 主定理（ERH） | — | 无关（本项目不声称） | 外部声称，本项目未复核 |
| CMP-2 比较定理 | R5 `GainContradiction.lean :: gain_contradiction` | 同类（抽象形状「频繁 ∧ 最终 ⇒ 矛盾」） | 抽象形状 Lean 已证；外部实例未复核 |
| PE-1 素数超额引理 | R5 | 同类 | \(\mathbb Q\)：①②③ 手写（§4 of 审计；② 有细节缺口）；一般数域未做 |
| PE-2 正则尺度与超额定义 | R5 | 同类 | 定义已读、量词机械核对（`PrimeExcess.md` §3.1、§3.10） |
| PE-3 Gaussian 显式公式 | R5 | 同类 | **\(\mathbb Q\)：手写证明（本周，待审核）** |
| PE-4 加权超额（选择零点） | R5 | 同类 | \(\mathbb Q\)：手写（块引理、E′、S，复审 A−；本周复核） |
| PE-5 舍入 | R5 | 同类 | 证明要点（本周，待审核）；缺口见审计 §4.3 R6 |
| PE-6 Frobenius 级数的极点（Galois 闭包） | — | 无关（本项目只做 \(\mathbb Q\)） | 未做 |
| TS-1 价格公理 | R7（饱和斜率 \(\iota\)） | **不同类**：\(\iota\) 在保秩整数限制下不减，单调方向与价格相反（§4.1） | 外部公理已读；消融追踪（审计 §3） |
| TS-2 价格存在性与乘积公式 | R2 `Adeles.lean`（阿代尔乘积公式） | 不同类（同名「乘积公式」，R2 是数的乘积公式，TS-2 是张量价格的） | 外部声称，未复核 |
| TS-3 价格与 Strassen 谱点 | R5 `ArithmeticTensorSpectrum.lean` | 不同类（展平秩有限模型，不是谱点） | 外部声称，未复核 |
| TS-4 增益 | R4 熵模型 | **不同类**：外部 gain 是几何价格之差，不是 von Neumann 熵（§4.2） | 定义已读 |
| LD-1 Dwork 斜率 | R6 `DworkDivisibility.lean` | 同类（局部整性），但 R6 的 Dwork 引理无用途（P57） | 外部声称，未复核 |
| LD-2 局部整除 → 上界 | R6 `LocalGlobalGain.lean :: prod_le_natAbs_of_rank_drop` | 同类（局部整除乘积 \(\le\) 整数绝对值） | 本项目只有整数矩阵的初等版本 |
| LD-3 定性 Chebotarev | — | 无关（\(\mathbb Q\) 上平凡） | 外部声称 |
| GB-1 Admissible 配置 | — | 无关 | 定义已读 |
| GB-2 高度预算中的 \(\sqrt{\log m}\) | R4 `MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod` | 不同类（同一量级出现在不同对象上，§4.2） | 说明性 |
| GB-3 算术上界 | R8（推论 4.2 的 \(\mu=0\) 框架） | **同类**（Liouville 型「高度 vs 局部整除」，主项精确相消，审计 §2） | 激活点机械核对；上界本身未复核 |
| GB-4 几何构造下界 | — | 无关 | 外部声称，未复核；不用乘积公式（审计 §3） |
| DP-1 数字素数存在 | R6 `FrobeniusStructure.lean :: exists_auxPrimes`（辅助素数） | 不同类（R6 只是 \(p\equiv1\bmod k\) 的存在） | \(\mathbb Q\) 情形平凡 |

**汇总.** 同类 9 条（CMP-2、PE-1–5、LD-1、LD-2、GB-3）；不同类 6 条（TS-1–4、GB-2、DP-1）；无关 5 条（CMP-1、PE-6、LD-3、GB-1、GB-4）。同类的 9 条中，本项目能独立做到手写证明的只有零点端（PE-1 的 \(\mathbb Q\) 情形、PE-3、PE-4、PE-5 要点）；比较端（GB-3）只做到机制识别，LD-1、LD-2 只有初等版本。

**第三周更新（待审核）.** PE-3（\(\mathbb Q\)）经逐项审核（`Month11_H1Review.md`）；PE-5 的缺口补齐，`RoundStatement` 手写证明完整（`Month11_RoundStatement.md`）。R5 第 (1) 栏「只剩 `RoundStatement` 的细节缺口」相应更新为「待审核」。成果的五类归档见停止报告底稿 `Research/MonthlyPlans/Month11_Conclusion.md`。

## 4. 特别检查（计划 §三 任务 2）

### 4.1 饱和斜率 \(\iota\) 与外部价格的单调方向

- \(\iota\) 在保秩整数限制 \(S=AMB\) 下**不减**：\(G(M)\mid G(S)\)，\(\iota(S)\ge\iota(M)\)（`Month10_SaturatedSlope.md` 定理 5.1）。Strassen 谱点与外部价格在限制下**不增**（`mono_kernel`：纯核、系数 \(v\le1\) 的局部映射下价格不增）。方向相反，\(\iota\) 不是谱点（推论 5.2）。
- 本周补充（A3）：外部价格还要求直和取 LogSumExp（`direct`）与乘积公式（GB-3 才用）。\(\iota\) 既不满足 `mono_kernel` 的方向，也没有乘积公式。所以 R7 不能作为外部价格的替代，二者的关系是「不同类」。

### 4.2 熵模型中的 \(\sqrt{\log m}\) 障碍

- 已证（Lean）：`ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod`：在本项目的 von Neumann 熵张量模型中，\(\sqrt{\log m}\) 型下界不可能（有界维数障碍）。
- 外部 GB-2 的 \(\sqrt{\log m}\) 是高度预算中的误差项 \(C\sqrt{\log m}\)（审计 §2.2 的 \(h\)），被 excess 提供的余量 \(b=m^{1/J}\) 压过。它与熵模型的障碍**不矛盾、不同类**：外部 gain 是几何价格之差，不是熵；本项目的障碍不推出外部的任何结论不成立。

### 4.3 Weil 正性与算术张量价格的类型差异

- 价格取值于 \(\mathbb R\cup\{\bot\}\)，张量积可加、直和取 LogSumExp（热带 / 对数半环型）；Weil 形式是复 Hilbert 空间上的 Hermitian 形式（`Month11_Proposal.md` §3.3 障碍 1）。
- 本周补充：外部矛盾经过「素数超额 + 乘积公式激活」（审计 §2），**不经过任何二次型的正定性**。Weil 正性等价于 RH，「价格 ⇒ Weil 正性」若成立本身就是 RH 的另一证明。结论：两者之间没有可用的对接；方向三（价格与 Weil 正性的连接）没有具体映射，Gate 中不作为候选（`Gate_M11.md`）。

### 4.4 第十个月 B-1 停止的数学原因

（`Audit/Month10.md` §2，手写，第十个月审核确认）

1. 无条件上界：\(0\le\iota\le h+\tfrac12\log n\)，即 \(g_2\le0\)，Hadamard 矩阵取等；\(g_2^S\le g_2\)。所以 \(g_2^S>0\) 的反证路线在任何整数矩阵上都不可能成功。
2. 「\(\mathcal H\Rightarrow\exists M,\ g_2^S(M)>0\)」的正确证明会使 \(\neg\mathcal H\) 成为定理（命题 1.1）。
3. P0 秩入口：\(E_p\) 非有理，Hankel 秩无界，假设已证为真，入口关闭（定理 2.2）。
4. 归纳：饱和斜率把局部整除与 Hadamard 高度放在同一张恒不为正的账上，不提供额外的小性来源。
- 本周对照：外部 GB-3 的激活之所以能成功，是因为主项精确相消（\(\mu=0\)）后，低阶的素数超额 \(b\) 压过误差项 \(C\sqrt{\log m}+8\log m\)（审计 §2.2）。B-1 的账没有这样一个由零点提供的正余量，这正是它失败的结构原因。

### 4.5 Lean 模块：保留与不能作为入口

| 类别 | 模块 | 理由 |
|---|---|---|
| 保留（基础设施，可复用） | R0 全部；R1 `ExplicitFormula.lean`、`GramExpansion.lean`、`RestrictedGram.lean`、`MulConvolution.lean`；R2 全部；R5 `PrimeExcess.lean` | 定义与无条件引理正确、已冻结；可作为工具 |
| 保留（已证障碍，作为红线依据） | R4 `MainModelObstruction.lean`、`InformationLowerBound.lean`；R3 `ScatteringRouteAudit.lean` | 记录了「为什么不行」，防止重走 |
| 不能作为新路线的数学入口 | R3 `ArithmeticHamiltonian.lean`、`ArithmeticSelfAdjoint.lean`（谱是 \(\{\log n\}\)，不含零点信息）；R5 `GainContradiction.lean`、`ArithmeticGain.lean`（抽象框架，不提供上下界）；R5 `ArithmeticTensorSpectrum.lean`（不是谱点）；R6 `DworkDivisibility.lean`（Dwork 引理无用途，P57） | 第五至第九个月审计结论；本周没有新证据改变 |
| 冻结，不修改 | 41 个冻结文件 | 冻结清单 |

## 5. 底稿「第二周待补」的落实

| 底稿待补项 | 落实 |
|---|---|
| 1. 完整 `文件 :: 声明` 清单 | 附录 `StageAudit_Declarations.md`（机械生成，58 文件 / 1555 声明） |
| 2. 与外部命题逐条对照 | §3（20 条） |
| 3. 五项特别检查 | §4.1–§4.5 |
| 4. 第三至第六个月条目补全并核对 | 附录按路线列出全部文件；§1 记录月末审计引用模块与现存文件的逐一比对（唯一例外 `ATNP/Core.lean` 是未实施的方案） |

RH 未由本项目证明。
