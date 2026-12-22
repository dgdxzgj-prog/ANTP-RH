# 年度验收准备（第十二个月第三周，接收第二、三周转入的 15%）

| 项 | 内容 |
|---|---|
| 依据 | [`Month12.md`](../Month12.md) V1.0 §七；第二周审核 [`Audit/Month12_Week02.md`](../../../Audit/Month12_Week02.md) §二 第 4 条（批准转入）；任务单 [`Week03_Tasks.md`](Week03_Tasks.md) T3 |
| 性质 | **准备材料**：取材位置、审计清单、初步分类。不给年度结论，不给 Gate 通过与否的年度判定，不写 `AnnualReview.md` 正文（第四周） |
| 日期 | 2026-12-21 |
| 第四周修订 | 第三周审核 [`Audit/Month12_Week03.md`](../../../Audit/Month12_Week03.md) §四：底稿通过，四项修订——(1) CI 同步到 `82662ea` / run 50775125652（§3.1）；(2) 来源清单纳入第三周材料（§2 第 12 月行）；(3) 冻结 ≠ 解决，P55/P56 核对审核归档，唯一状态见 [`UnresolvedProblems.md`](../../UnresolvedProblems.md)（§4）；(4) 脚本区分存在 / 语法检查 / 实际运行（§3.2）。原第三周文字保留，修订处标「第四周修订」 |

RH 未由本项目证明。

## 1. 分级标准与年度结论的取材位置

- L0–L4 分级定义：`研发方案.md` 第 704–728 行（L0 研究猜想 / L1 非形式化证明 / L2 Lean 局部验证 / L3 独立审计 / L4 完整证明链）。
- Gate A–E 定义与停止规则：`研发方案V2.0.md` §五。
- 年度结论四选一：`研发方案V2.0.md` §四；`Month12.md` §七 第 2 条。
- 最近一次全局盘点：[`Research/MonthlyPlans/Month11/StageAudit.md`](../Month11/StageAudit.md)（第十一个月阶段总审，路线 R1–R8 五栏表、机械事实附录）与 [`StageAudit_Declarations.md`](../Month11/StageAudit_Declarations.md)。年度报告以此为底稿，补第十一个月第二周之后与第十二个月的内容。

## 2. 各月成果的来源清单

Lean 定理与手写证明分表取材（`Month12.md` §七 第 1 条）。下表只列文件位置。

| 月 | 审核 / 月度归档 | Lean 侧取材 | 手写 / 外部侧取材 |
|---|---|---|---|
| 1–2 | `Audit/Month01.md`、`Month02.md` | `Audit/Axioms.md`、`Audit/Verification.md`；P1–P5 | `Research/Definitions.md` |
| 3 | `Audit/Month03.md` | `scripts/verify_month03.sh`、`Month03Axioms.lean` | `Research/WeilExplicitFormula.md`；P6、P10–P12 |
| 4 | `Audit/Month04.md` | `verify_month04.sh`、`Month04Axioms*.lean` | `Research/AdelicPrep/`；P13–P17 |
| 5 | `Audit/Month05.md` | `verify_month05.sh`、`Month05Axioms*.lean` | `Research/BostConnes.md`；P22–P28 |
| 6 | `Audit/Month06.md`、`Month06_Week02–04.md` | `verify_month06.sh`、`Month06DependencyAudit.lean`、`Month06Frozen.sha256` | `Research/PrimeScattering.md`；P8、P18–P21 |
| 7 | `Audit/Month07.md`、`Month07_Week01–04.md` | `verify_month07.sh`、`Month07Final.sha256`（29） | `Research/InformationGain.md`；P29–P33 |
| 8 | `Audit/Month08.md`、`Month08_Week01–04.md` | `verify_month08.sh`、`Month08Final.sha256`（4） | `Research/External/OpenAIMath/`（`IndependentVerification.md`、`GainComparison.md`、`PrimeExcess.md`）；P34–P51 |
| 9 | `Audit/Month09.md`、`Month09_Week01–04.md` | `verify_month09.sh`、`Month09Final.sha256`（8） | `Research/Definitions/Month09/`、`Research/WeeklyReports/Month09/`；P52–P60 |
| 10 | `Audit/Month10.md`、`Month10_Week01–04.md` | 无新增 Lean | `Research/WeeklyReports/Month10/`；`scripts/month10_*.py`；P61、P62 |
| 11 | `Audit/Month11.md`、`Month11_Week01–04.md` | 无新增 Lean | `StageAudit.md`、`Gate_M11.md`、`Month11_RoundStatement.md`、H1(\(\mathbb Q\)) 证明；P42、P46、P62 |
| 12 | `Audit/Month12_PlanReview.md`、`Month12_Week01–03.md`（第三周审核已归档；第四周与月末待审） | 无新增 Lean | `R8_Intake.md`、`R8_Reductions.md`、`RoundStatement_FormalizationPrep.md`、`H1_ReaderGuide.md`、`Progress_Week01–03.md`；第四周（**未审核，不得视为已验收**）：`Week04_Tasks.md`、`EngineeringAudit.md`、`Progress_Week04.md`、`Research/UnresolvedProblems.md`、`Research/AnnualReview.md`、`Audit/Month12.md`；P63（冻结） |

第四周须逐月核对：手写证明的审核状态以对应 `Audit/` 文件为准，不以进度文件的自述为准。

## 3. 工程全量审计清单（`Month12.md` §七 第 4 条）

### 3.1 全仓构建

- **执行方案**：第四周在本地对当时的 HEAD 运行 `lake build`，记录退出码、`lean --version`、`lake-manifest.json` 中的 mathlib 提交、Git commit，并与该提交的 CI run 对照。
- **现状（取证位置）**：CI 工作流 `.github/workflows/lean_action_ci.yml` 每次推送运行 `leanprover/lean-action@v1`（默认含 `lake build`）与 `scripts/verify_month03.sh`–`verify_month09.sh`。最近一次：`07636bc` 的 run 50770998619 success。CI 成功是构建证据，不是本地全量构建记录的替代，两者分列。
- **第四周修订（CI 同步）**：最新 CI 为 `82662ea` 的 [run 50775125652](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50775125652) success（09:57:22Z–10:03:03Z，约 5 分 41 秒）。上一条 `07636bc` / run 50770998619 及更早的 run 作为历史记录保留。
- **第四周修订（本地构建已执行）**：在 `82662ea` 工作树（无 `.lean` 改动）上清除项目构建产物后重建，退出码 0，59 个 ATNP 模块重编，Mathlib 用本地已有产物。详见 [`EngineeringAudit.md`](EngineeringAudit.md) §1。

### 3.2 脚本清单

本周只确认存在与语法（`python3 -m py_compile`，全部通过）；**未运行**，运行与结果记录在第四周。

| 月 | 脚本 | 用途（据文件名与所属文档） | 第四周处理 |
|---|---|---|---|
| 3–9 | `scripts/verify_month03.sh`–`verify_month09.sh` | 根模块、源文件、公理审计（CI 同步运行） | 本地运行 |
| 6–9 | `scripts/Month0{6..9}DependencyAudit.lean`、`Month0{3..9}Axioms*.lean` | 依赖闭包与 `#print axioms` | 由 verify 脚本调用的随之运行；其余单独 `lake env lean` |
| 7 | `Research/Experiments/Month07/Week01–04/*.py`（4 个） | 熵模型数值 | 计划未列入；第四周决定运行或记录不适用原因 |
| 8 | `Research/Experiments/Month08/Week04/block_lemma_check.py` | 块引理数值 | 同上 |
| 9 | `scripts/month09_postreview_checks.py`、`month09_smith_check.py` | 第九个月核对 | 运行 |
| 10 | `scripts/month10_b0_checks.py`、`month10_b1_checks.py`、`month10_trackB_p62.py`、`month10_w3_c_checks.py` | 第十个月方向 B、P62 | 运行 |
| 11 | `Experiments/Month11/r8a_vandermonde_check.py`、`round_params_check.py`、`stage_audit_decls.py`、`yoshida_constants.py` | R8-A、(P) 参数、全仓扫描、Yoshida 常数 | 运行；`stage_audit_decls.py` 用于 `sorry` / `axiom` / `native_decide` 扫描 |
| 12 | `Experiments/Month12/r8_intake_check.py`、`r8_reductions_check.py` | 本月 | 运行 |
| 其他 | `scripts/explicit_formula_numeric_check.py`、`Experiments/FiniteNetworks/compute_entropy.py` | 早期数值 | 第四周确认是否仍有验收用途 |

**第四周修订（三态区分）.** 上表「第三周」状态只是**存在 + 语法检查**，不是运行。第四周状态（详见 [`EngineeringAudit.md`](EngineeringAudit.md) §0、§2、§3）：

| 类别 | 存在 | 语法检查 | 实际运行（本地） | CI |
|---|---|---|---|---|
| 7 个 verify 脚本 | 是 | — | 全部运行，退出码 0 | 每次推送运行 |
| 19 个 Python 脚本 | 是 | 第三周全部通过 | 全部运行到结束；12 个自带判定且通过，7 个只打印数值（无判定）；`yoshida_constants.py` 首次因环境缺 `mpmath` 失败，补环境后重跑成功 | 只有 `explicit_formula_numeric_check.py` 经 `verify_month03.sh` 在 CI 中运行 |

`py_compile` 通过不是数值实验通过；「无判定」的脚本跑完不等于数值被核对过。

### 3.3 冻结清单与扫描

- `sha256sum -c scripts/Month07Final.sha256`（29）、`Month08Final.sha256`（4）、`Month09Final.sha256`（8）。本周已运行，全部 OK。
- 机械扫描无异常不等于依赖闭包安全；闭包证据以各月 `#print axioms` 与依赖审计脚本为准，**分列报告**。

## 4. `OpenProblems.md` 开放条目的初步分类（供 `UnresolvedProblems.md`）

**初步，项目方分类，第四周逐条复核。**分类依据是各条目最后一次状态记录；一条可有次要类别。不改 `OpenProblems.md` 的历史记录。

| 类别 | 条目 |
|---|---|
| 缺数学入口（没有可写出的候选对象或机制） | P12（Weil 正性；与 RH 强度相当）、P26、P27、P28（散射路线，暂停）、P32、P33、P47、P48、P49（增益路线）、P61（Gate C 重设计）、P9（Berry–Keating 谱与零点无已知联系）；另：R8 状态「数学入口仍然缺失」（不在 `OpenProblems.md` 中编号） |
| 缺证明（数学陈述明确，本项目无证明） | P10（反演与像空间）、P29、P30、P31、P38（下界 3）、P51（多 \(\lambda\) 有效常数）、P60（Smith 形一半）、P63（冻结）、P37 余项（与 `Restricts` 相容） |
| 缺形式化（经典结果或已有手写证明，Lean / Mathlib 缺） | P6（显式公式）、P7（\(\Xi\) 实值）、P11（RvM）、P8、P18–P21（Stone 与生成元）、P13–P17（阿代尔构造与测度）、P22–P24（Bost–Connes C*-代数、KMS、完整谱）、P39（未定义）、P41（Landau）、P45、P52–P54、P57（Dwork，手写完整）、P58（长方形 Cauchy–Binet）、P44（块引理）、P42 与 P46（手写已审核，未形式化；`RoundStatement` 准备见本月） |
| 缺文献核对 / 外部未复核 | P4、P23（文献记录）、P34、P35、P36、P40、P38（文献未核对） |
| 已关闭 / 已回答（不进入未解决清单，只在年度报告中引用） | P1、P2、P3、P5、P25、P43、P59、P62；部分关闭：P37（展平部分）、P42（数学部分）、P46（一环）、P50（定义与量词部分） |
| 状态待确认 | P55、P56（最后记录为「可关闭（待审核确认）」，第四周查对应审核归档确认） |

**第四周修订（冻结 ≠ 解决；唯一状态）.**
- 上表「缺证明」行中的 P63 应读作**冻结**：本月不研究，**不是已解决**，也不是已有证明待形式化。
- P55、P56：查 `Audit/Month09_Week03.md`（§二只写「结构任务通过」）与 `Audit/Month09_Week04.md`（无对 P55、P56 的裁定），两者都没有关闭。当前唯一状态记为「开放（关闭建议待确认）」，请审核裁定。
- 上表允许一条多类；年度报告只用 [`Research/UnresolvedProblems.md`](../../UnresolvedProblems.md) 给出的**唯一当前状态**。两者冲突时以后者为准。
- **第四周审核裁定（[`Audit/Month12_Week04.md`](../../../Audit/Month12_Week04.md) §四）**：P55 关闭；P56 部分关闭（剩余归 P58、P60）。上一条「开放（关闭建议待确认）」由此取代。

## 5. Gate A–E 的取证位置（不给年度判定）

| Gate | 已有月度判定的位置 |
|---|---|
| A 素数超额 | `Audit/Month08.md` §4（未通过）；`Audit/Month09.md` §8 第 4 条（连续两月未通过）；`Audit/Month10.md` 第 102 行表（暂停）；第十一个月 P42、P46 的手写重建（`Audit/Month11.md`） |
| B 张量谱测量 | `Audit/Month08.md` §4（未通过；D8-A 部分通过）；P37、P39 |
| C Frobenius / Dwork | `Audit/Month09.md` §1（未通过）；P61 |
| D 独立上下界 | `Audit/Month08.md` §4（未到达）；P47–P49 |
| E Weil 正性与谱连接 | `Audit/Month08.md` §4（未到达）；P12、P62（关闭的支线，不构成 Weil 正性） |

第四周按 `Month12.md` §七 第 1 条逐项给「通过 / 未通过 / 未到达」，依据只取上表位置与第十二个月的新材料。

## 6. 第四周待办（预排，不在本周执行）

1. 本地 `lake build` 与 §3 脚本运行，结果分列。
2. `Research/AnnualReview.md`：L0–L4 分表、Gate A–E、四选一年度结论（写明依据，不降低证明标准）。
3. `Research/UnresolvedProblems.md`：以 §4 为底稿逐条复核。
4. `Audit/Month12.md` 与月末验收 M12-01–08。
5. 下一阶段建议：只给有具体对象的方向；无对象的写「暂停」与重启所需数学输入。

不声称 RH、Weil 正性或「谱 = 零点」；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
