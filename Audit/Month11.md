# Month 11 · 月末审计

**日期.** 实际执行 2026-12-21；第十一个月计划周期 2026-12-21 至 2027-01-19，四周与月末审计均在 2026-12-21 执行（§7）。

依据：[`Research/MonthlyPlans/Month11.md`](../Research/MonthlyPlans/Month11.md) V1.1 §五、§七、§八；任务单 [`Week02_Tasks.md`](../Research/MonthlyPlans/Month11/Week02_Tasks.md)、[`Week03_Tasks.md`](../Research/MonthlyPlans/Month11/Week03_Tasks.md)、[`Week04_Tasks.md`](../Research/MonthlyPlans/Month11/Week04_Tasks.md)。进度：[`Progress_Week01`](../Research/MonthlyPlans/Month11/Progress_Week01.md)–[`Progress_Week04`](../Research/MonthlyPlans/Month11/Progress_Week04.md)。审核归档：[`Month11_Week01.md`](Month11_Week01.md)、[`Month11_Week02.md`](Month11_Week02.md)、[`Month11_Week03.md`](Month11_Week03.md)（均 A−，有条件通过）、[`Month11_Week04.md`](Month11_Week04.md)（B+，有条件通过）。停止报告：[`Month11_Conclusion.md`](../Research/MonthlyPlans/Month11_Conclusion.md)（定稿）。

**月度等级（审核，2026-12-21）：B+**——研究过程、审计质量与工程交付的等级，不是数学突破等级。见 §10。

**结论一句话.** 本月把外部算术张量几何路线的「零点端」在 \(K=\mathbb Q\) 上独立重建为手写证明：非临界零点 ⇒ H1(\(\mathbb Q\)) Gaussian 显式公式下界（P42 数学部分关闭）⇒ 伸缩族上的正超额与 `Smoothed`（第八个月）⇒ `BandExcess`（`RoundStatement`，P46 对应一环关闭）。这些证明**已审核、未形式化**，是验证而不是创新。「素数超额 ⇒ 几何价格激活与最终矛盾」一段本项目没有独立成果。Gate M11-G 不通过，第三、四周转为审计收尾与停止报告；审核采用的唯一候选问题 R8：F1 的通用抽屉计数方案停止（不排除特殊节点选择），第二族未构造、未检验，R8 暂停。P62 研发支线正式关闭。本月没有 Lean 改动。RH 未由本项目证明。

---

## 1. 最终验收表（计划 §七）

| 编号 | 项目 | 结果 | 依据 |
|---|---|---|---|
| M11-01 | 零点入口审计（A1、A2） | **通过**（第二周审核）。A1：超额相对主项为 \(X^{-1/2+51\kappa_J}\)，线性主项精确相消，与第十个月推论 4.2 的 \(\mu=0\) 框架同类；边界：只证明 Gaussian 光滑层次的校准性质。A2：使用点 `Activation/High/Seed.lean :: seed_surplus` 的 `enough` 字段；「余量 \(\asymp\log m/m\) 已够用」是推断 | `Research/External/OpenAIMath/Month11_MechanismAudit.md` §1、§2 |
| M11-02 | 公理消融（A3） | **有条件通过**（第二周审核）。乘积公式是 GB-3 与 GB-4 唯一可靠的区别；用语区分「import 闭包可达 / 证明项中实际调用 / 逻辑上不可删除」；文本 BFS 不是完整的消融证明 | 同上 §3（§3.3 三级用语） |
| M11-03 | 独立数学验证（第三级） | **通过，但手写、未形式化**：PE-4a（第八个月复审 A−，本月复核）；PE-4b = H1(\(\mathbb Q\))，第三周审核通过；PE-4c = `RoundStatement`，第三周审核原则上通过，第四周补量词说明。均为手写、**已审核、未形式化** | `Month11_H1Review.md`；`Month11_RoundStatement.md`；§3 |
| M11-04 | 阶段总审 | **通过**（第二周审核）。第三至第十个月五栏路线图，`文件 :: 声明` 引用，与外部命题清单对照；声明扫描是机械统计（58 个文件、1555 个顶层声明、0 `sorry`、0 `axiom`），不是内核确认的总量 | `Research/MonthlyPlans/Month11/StageAudit.md`；`StageAudit_Declarations.md` |
| M11-05 | Gate | **通过**（判定明确）：M11-G **不通过**，四个候选逐条判定；审核同意 | `Research/MonthlyPlans/Month11/Gate_M11.md` |
| M11-06 | P62（Y1–Y4） | **有条件通过**（月末审核；支线正式关闭）：Y1–Y3 原文核查通过；Y4 有条件通过——最后的 10×10 / 200×200 矩阵检验原文无数值与误差控制，本项目未复现，不能写成「本项目独立验证了 Yoshida Theorem 1」 | `Research/External/Yoshida/Verification.md` |
| M11-07 | 新机制 / 停止报告 | **通过**（按「Gate 不通过：停止报告」）：五类成果、两段链条、R8 候选及 R8-A 结果；R8 状态已按审核修订 | `Month11_Conclusion.md`；`Research/MonthlyPlans/Month11/R8A_MainTerm.md` |
| M11-08 | 工程 | **有条件通过**（月末审核）：`5369ad1` 的 CI 已补（run 50747269649 success）；本次修订提交的 CI 在提交后报告、下一次提交补记，补齐前不推定成功。冻结清单核对不能替代 CI。无 `.lean` 改动 | §6 |

## 2. Gate、停止报告与 R8

- **Gate M11-G 不通过.** 候选 G-α（价格型泛函的正半定核）、G-β（块引理 3.3 的有效化，P51）、G-γ（`RoundStatement` 的独立完整证明，作为审计补完处理）、G-δ（不经价格的 Liouville 型激活，即 R8 的前身）均不同时满足七条（`Gate_M11.md`）。
- **停止报告定稿**（`Month11_Conclusion.md`）：五类成果分表；链条两段分列，第一段在 \(\mathbb Q\) 上各环均为已审核的手写证明，第二段本项目无独立成果。
- **R8（审核采用为唯一候选，不作为完整新路线）.** R8-A 停止的是 F1 的**通用抽屉计数方案**：统一抽屉下界在 core 上非零的门槛是 \(D>\min P(s)\ge X/b^2\)（不是实际整除为正的必要条件），此时主项系数差 \(\ge(2J+90)\log b\)（命题 4，形式比较），含误差项的完整差 \(\ge\frac{D^2}2(2J+89)\log b\)（命题 4′）。特殊节点选择**未被排除**。**R8 状态（审核决定）**：当前仍缺乏具体数学入口，研究暂停；F1 的通用抽屉计数方案已停止，第二族未构造、未检验。

## 3. 手写证明：已审核、未形式化（不与 Lean 定理混列）

| 证明 | 范围 | 审核 | 形式化 |
|---|---|---|---|
| H1(\(\mathbb Q\))（`Month11_MechanismAudit.md` §4.2 + `Month11_H1Review.md`） | \(K=\mathbb Q\)、指定单一素数权重、Gaussian 测试函数；非临界零点对应显式公式下界 | 第三周审核通过；一次独立 AI 逐项审核；无第二位独立人类读者 | 未形式化 |
| `RoundStatement`（`Month11_RoundStatement.md`） | `Smoothed` ⇒ `BandExcess`，纯组合 / 概率引理 | 第三周审核原则上通过；第四周补量词说明（§4 第 8 步） | 未形式化 |

「独立」指相对外部证明的独立手写重建。二者都不是对外部一般数域 `Explicit`、`Round/Statement.lean`、`Round/Mesh.lean` 的复核。

**本月 Lean**：无新模块、无 `.lean` 改动。已有 Lean 成果见 `Month11_Conclusion.md` §1.2，本月未增加。

## 4. 反向审计（计划 §五 任务 1，用于两份手写证明与 R8-A）

| 检查 | H1(\(\mathbb Q\)) | `RoundStatement` | R8-A（F1 统一抽屉方案） |
|---|---|---|---|
| 假设是否充分 | 是：参数条件集中为一张表（`Month11_H1Review.md` §1），\(T_0\) 显式 | 是：(P) 对 \(b\ge b_0(q,J)\) 成立，量词逐层写明（§4 第 8 步） | 是：族与比较规则在计算前写定（`Week04_Tasks.md` T2） |
| 隐藏的 RH 假设 | 无。前提是存在非临界零点 \(\rho\)（显式写出），结论是下界 | 无。不涉及 \(\zeta\) | 无 |
| 外部未核验结论 | 无。经典输入 C1–C6 有 Mathlib 对应或已改为 Mathlib 声明加初等论证；教材只作参考 | 无。Hoeffding 不等式是经典输入（未重证）；外部 `Fits` 只用于对照 | 无。Chebyshev 上界用 Mathlib `primorial_le_four_pow` |
| 循环论证 | 无：不使用 `PrimeExcess`、`BandExcess` | 无：不使用零点端结论 | 无 |
| 有限推无限 | 有限零点集 \(S\) 来自「紧集与零点集之交有限」（Mathlib）；\(T\to\infty\) 由显式门槛处理 | 引理 D 对有限个区间；网有限；第 7 步从网点推到一切 \(s\in H\)，误差显式 | 不适用（无条件不等式对一切 \(D\)、一切节点） |
| 数值当定理 | 无 | `round_params_check.py` 不是证明；(P) 由 §6 的对数比较推出 | `r8a_vandermonde_check.py` 不是证明 |
| 与文献重复 | 是：这是外部 `Explicit` 在 \(\mathbb Q\) 的重建，方法为经典显式公式技术；验证，不是创新 | 是：外部 `RoundStatement` 的重建；验证，不是创新 | 结论（整数 Vandermonde 无小性来源）在超越数论中属常识性观察；本文只做定量记录 |
| 剩余风险 | 单一审核者（AI），无第二位人类读者；\(C_1\) 未给数值（只影响 \(T_0\)） | 同左；(F9′) 的指数曾写错并已更正 | 第四周审核指出初版两处过强：把 \(D>\min P(s)\) 写成必要条件；只比较主项系数而未控制误差项。已改（§0 限定、命题 4′）；停止只针对统一抽屉方案，特殊节点未排除 |

## 5. 计划 §八 六问

1. **外部路线的关键机制是什么？** 零点端：非临界零点经 Gaussian 显式公式给出低阶素数超额（线性主项精确相消后，相对尺度 \(X^{-1/2+o(1)}\)），再经舍入得到 `BandExcess`。比较端：超额只在 `seed_surplus` 的 `enough` 一处实质使用，补足高度预算与局部整除预算精确相消后的缺口（Liouville / 乘积公式型；A2，其中「余量够用」是推断）；乘积公式是 GB-3 区别于 GB-4 的唯一可靠公理（A3）。比较端的定理本身外部声称，本项目未复核。
2. **与第十个月方向 C 的 Ω 型偏差框架是否有实质联系？** 有，同类：\(\mu=0\)、起作用的是低阶偏差，且在无穷多个尺度上出现（A1）。外部另外使用了对数窗口上的加权素数和、伸缩区间一致性与舍入后的碎片化集合，不是只经 \(\psi\) 的线性边际，因而不落入命题 4.1 的形状。
3. **哪些外部关键命题已被本项目独立验证？** \(K=\mathbb Q\) 上的零点端：PE-4a、H1(\(\mathbb Q\))、`RoundStatement`（手写，已审核、未形式化）；`BandExcess` ⇒ `Excess` 是打包（机械核对）。TS-2、LD-1、LD-2、GB-3、GB-4、PE-6（一般数域）：外部声称，本项目未复核。
4. **Yoshida 的固定支撑正性是否已覆盖 P62？** **P62 研发支线正式关闭**（月末审核）。外部文献已给出回答（Yoshida 1992 Theorem 1，陈述及适用范围已核对：\(k=\mathbb Q\)、\(a=(\log2)/2\)）；证明最后的有限维矩阵检验缺乏原文数值及误差控制，本项目未复现，因此未完成独立验证。本项目独立的定量结果为 \(\ell\le0.085\)，其中 \(\ell\le0.08\) 时 \(W(g)\ge0.068\|g\|^2\)（与 Yoshida Lemma 2 机制相同，独立部分是显式常数）。不宣称独立验证 Yoshida Theorem 1，也不将固定支撑正性视为 RH 证明。
5. **是否找到值得继续投入的新数学入口？** 没有。Gate 不通过；R8 是审核采用的唯一候选问题，当前仍缺乏具体数学入口，研究暂停：F1 的通用抽屉计数方案已停止，第二族未构造、未检验。这不是「已证明不存在入口」。
6. **继续 / 暂缓 / 停止 / 待证.**

| 路线 | 决定建议 | 依据 |
|---|---|---|
| R8（由带状超额直接构造「高度 < 局部整除」的整数对象） | **暂停**（审核决定）：不尝试第二族，不扩大候选搜索；出现满足三条判据的具体候选再提交独立任务单 | `R8A_MainTerm.md` §6 |
| 两份已审核手写证明的 Lean 形式化 | **暂缓**（审核：本月不批准）：`RoundStatement` 可作为下一阶段优先形式化候选，先冻结陈述、整理依赖；H1(\(\mathbb Q\)) 先取得第二位独立人类读者的审阅 | `Audit/Month11_Week04.md` §五 |
| 新的 Weil 正性模型、熵型张量模型、有限矩阵模型 | **停止**（第二周审核的战略判断） | `Audit/Month11_Week02.md` §五 |
| P62 支线 | **停止**：研发支线正式关闭（月末审核），保留 Yoshida 原文矩阵检验未复现的限制 | `Audit/Month11_Week04.md` §四 |
| 外部比较端（TS-2、LD、GB-3/4）的复核 | **暂缓**：方向二只做过范围评估，不重建约 241 个文件的依赖闭包 | 计划 §四 方向二 |
| R1–R6 已停止路线 | **停止**，重启条件见 `StageAudit.md` | `StageAudit.md` |

## 6. 工程与冻结核对

| 提交 | 内容 | CI |
|---|---|---|
| `5272956` | 第十一个月提案 | [run 50705957727](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50705957727) success |
| `c6b9da6` | 提案 §9（Yoshida 文献核查后调整） | [run 50717302794](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50717302794) success |
| `4e17efd` | 计划 V1.0 | [run 50719443392](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50719443392) success |
| `662f720` | 第一周 | [run 50721396421](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50721396421) success |
| `8421642` | 第一周审核归档与补正 | [run 50724033044](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50724033044) success |
| `47b9ce1` | 第二周 | [run 50726129091](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50726129091) success |
| `4f02bb1` | 第二周审核归档与第三周 | [run 50742873142](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50742873142)（#105）success |
| `5369ad1` | 第三周审核归档、第四周与月末审计 | [run 50747269649](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50747269649) success（审核后补记） |
| `7dff501` | 第四周审核归档与 R8-A 边界补正 | [run 50753779858](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50753779858) success（下一次提交补记）。M11-08 所缺的最终提交 CI 证据至此补齐 |

- 冻结清单：`scripts/Month07Final.sha256`（29）、`Month08Final.sha256`（4）、`Month09Final.sha256`（8），本周 `sha256sum -c` 41 项全部 OK。本月无 `.lean` 改动；`ATNP/Weil/*` 未动。
- CI 运行第三至第九个月验证脚本；冻结清单哈希核对是另一项证据，不代替 CI。
- **未提交材料（可追溯性限制，登记）**：
  - `Audit/week01_review_og.jpg` 未提交：审核过程的原始图像材料不能在仓库中复核。
  - Yoshida 原文 PDF 未提交（版权；`.gitignore` 忽略 `*.pdf`）：外部文献原始材料没有随项目归档，后续读者须自行取得原文。
  - 审核归档 `Month11_Week03.md`、`Month11_Week04.md` 记录结论与决定要点，不是审核原文的逐字副本。
- 本月 Python 脚本：`Experiments/Month11/stage_audit_decls.py`（声明扫描，机械统计）、`round_params_check.py`、`r8a_vandermonde_check.py`（数值核对，不是证明）。

## 7. 计划周期、实际日期与验证时间

| 周 | 计划周期 | 实际执行 | 审核 |
|---|---|---|---|
| 第一周 | 2026-12-21—12-27 | 2026-12-21 | A−，有条件通过 |
| 第二周 | 2026-12-28—2027-01-03 | 2026-12-21 | A−；Gate 不通过（同意） |
| 第三周 | 2027-01-04—01-10 | 2026-12-21 | A−，有条件通过 |
| 第四周与月末 | 2027-01-11—01-19 | 2026-12-21 | B+，有条件通过；月度 B+ |

- **提前完成的原因**：每次审核后按用户指令当日启动下一周。
- **验证时间是否压缩：是.** 手写证明的复查由作者本人完成，审核是一次独立 AI 逐项审核，没有第二位独立人类读者；没有给证明留出隔周复读的时间。所以两份证明记为「已审核、未形式化」，不写成「已被确认无误」。提前完成不是降低审核要求的理由（第二周审核 §四）。

## 8. 边界核对

- 不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- 外部 `openai/math`：外部声称，本项目未复核（本项目机械核对的文件事实除外）；不复制、不导入；外部 gain 是几何张量价格之差，不是 von Neumann 熵。
- 外部文献状态分三级：外部声明已读 / 本项目机械核对 / 独立数学验证。本月达到第三级的只有 \(\mathbb Q\) 上零点端三项（手写）。
- 「非临界零点 ⇒ `BandExcess`」是有条件的单向推导，不是 RH 的证明，也不是 RH 的证据。

## 9. 自评

本月的数学价值在于：(i) \(\mathbb Q\) 上零点端的完整手写重建，各环均经审核，把此前条件化的 P42、P46 关闭到可核查的状态；(ii) 外部比较端机制的定位（单一使用点、乘积公式）与公理消融；(iii) 一个范围明确的局部否定结论（F1 的统一抽屉计数方案不相消，含误差项；特殊节点未排除），并把 R8 写成有停止条件的可判定问题。没有新的算术结果，没有新的 Lean 定理；零点端是验证，不是创新。项目方自评 **B+**（关键审计与阶段总审完成，机制缺口明确，停止结论有依据；独立验证达到第三级但不构成新的数学结果，未达 A）。最终等级以审核为准（审核：B+，见 §10）。

## 10. 审核后归档（2026-12-21）

审核结论（[`Month11_Week04.md`](Month11_Week04.md)）：**第四周 B+，有条件通过；第十一个月月度等级 B+.** 本月完成了有价值的研究收敛：外部零点端关键环节在 \(\mathbb Q\) 上的手写重建，识别了比较端真正缺失的机制，通过 Gate 决策停止了缺乏证据的路线。本项目仍未独立建立「带状素数超额 → 高度与局部整除之间的矛盾」这一核心比较机制。

| 审核要求 | 落实 |
|---|---|
| R8-A 必要条件（问题 A） | `R8A_MainTerm.md` §0、§4：\(D>\min P(s)\) 改述为统一抽屉下界的门槛；特殊节点（如 \(x_1=0,x_2=p\)）可在 \(D\le p\) 时碰撞 |
| R8-A 误差项（问题 B） | 命题 4 降格为形式主项系数比较；新增命题 4′（统一抽屉下界含误差项的完整比较） |
| R8 状态 | 「当前仍缺乏具体数学入口，研究暂停；F1 的通用抽屉计数方案已停止，第二族未构造、未检验」（§2、§5） |
| M11 裁定 | §1 按审核修订：M11-03 注明手写未形式化，M11-06、M11-08 有条件通过 |
| P62 | 正式关闭（§5 第 4 问；`OpenProblems.md`） |
| Lean | 本月不批准；`RoundStatement` 为下一阶段优先候选，H1 等第二位人类读者（§5 第 6 问） |
| 未提交材料 | §6 登记 |
| 工程证据 | `5369ad1` → run 50747269649 success；本次修订提交的 CI 下一次补记 |

下一步：制定第十二个月计划前，不开启新模型、不扩大候选族。

RH 未由本项目证明。
