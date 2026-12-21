# 第十一个月停止报告（定稿）

| 项 | 内容 |
|---|---|
| 状态 | **定稿**（第四周，2026-12-21；第三周底稿经审核 `Audit/Month11_Week03.md` 通过后修订）。最终结论以审核为准 |
| 依据 | [`Month11.md`](Month11.md) V1.1「Gate 不通过」条款；第二周审核 [`Audit/Month11_Week02.md`](../../Audit/Month11_Week02.md) §五 任务三；第三周审核 [`Audit/Month11_Week03.md`](../../Audit/Month11_Week03.md)；任务单 [`Month11/Week03_Tasks.md`](Month11/Week03_Tasks.md) T3、[`Month11/Week04_Tasks.md`](Month11/Week04_Tasks.md) T3 |
| 输入 | [`StageAudit.md`](Month11/StageAudit.md)（R0–R8 五栏）；[`Month11_MechanismAudit.md`](../External/OpenAIMath/Month11_MechanismAudit.md)（A1–A4）；[`Month11_H1Review.md`](../External/OpenAIMath/Month11_H1Review.md)；[`Month11_RoundStatement.md`](../External/OpenAIMath/Month11_RoundStatement.md)；[`Gate_M11.md`](Month11/Gate_M11.md)；[`R8A_MainTerm.md`](Month11/R8A_MainTerm.md) |

**边界.** 这是停止报告，不是新路线。外部 gain 是几何张量价格之差，不是 von Neumann 熵。不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

## 1. 成果分类（五类）

一项成果可以属于多类。「手写」指本项目写出的完整证明，括号内注明审核状态；「已审核、未形式化」的手写证明与 Lean 定理分表列出，不混列。Lean 声明均在冻结文件中，计数见 `StageAudit_Declarations.md`（机械扫描统计）。

### 1.1 已有独立数学成果（手写证明）

| 成果 | 依据 | 审核状态 |
|---|---|---|
| 小支撑 Weil 正性的显式常数：\(\ell\le0.08\) 时 \(W(g)\ge0.068\|g\|^2\)；\(\ell\le0.085\) 为正 | `Research/WeeklyReports/Month10/TrackB-Week01.md` 定理 3.2 | 第十个月 A−；机制与 Yoshida Lemma 2 相同，独立部分是显式常数 |
| 饱和斜率 \(\iota\)：张量积可加、直和平均、限制下不减、\(g_2\le0\)、`configGain` 等式 | `Research/Definitions/Month10_SaturatedSlope.md` 定理 2.1–7.2 | 第十个月 A− |
| B-1 框架：成功 ⇔ \(\neg\mathcal H\)；无条件对象无 \(\mathcal H\) 入口；Artin–Hasse 级数非有理 | `Research/Definitions/Month10_B1_Excess.md` 命题 1.1–1.3、定理 2.2 | 第十个月 A− |
| 只经 \(\psi(n)\)、边际线性的乘积公式论证对 RH 无区分力 | `Research/Definitions/Month10_DirectionC_Gate.md` 命题 4.1、推论 4.2 | 第十个月 A−（第 4 周修订后） |
| \(\mathbb Q\) 上非临界零点 ⇒ 有限零点集贡献在一族伸缩区间上的正下界（块引理 3.3、命题 E′、S） | `Research/External/OpenAIMath/PrimeExcess.md`；`Month11_MechanismAudit.md` §4.1 | 第八个月复审 A−；第十一个月第二周复核通过 |
| H1(\(\mathbb Q\))：Gaussian 显式公式下界 | `Month11_MechanismAudit.md` §4.2；逐项审核 `Month11_H1Review.md` | **已审核、未形式化**（第三周审核通过，P42 数学部分关闭）：在 \(K=\mathbb Q\)、指定单一素数权重及 Gaussian 测试函数的范围内的手写证明，经一次独立 AI 逐项审核；无第二位独立人类读者 |
| `RoundStatement`（`Smoothed` ⇒ `BandExcess`） | `Month11_RoundStatement.md`（§4 第 8 步为第四周补的量词说明） | **已审核、未形式化**（第三周审核原则上通过；量词说明补齐后 P46 对应一环关闭）；有限参数抽查不是证明 |
| A1 的校准推论：Gaussian 光滑层次的超额在 RH 下不出现、¬RH 下在一切大尺度出现 | `Month11_MechanismAudit.md` §1.2 | 第二周审核通过（限于 Gaussian 光滑层次） |
| 精度增长的高度代价（Frobenius–Dwork 方向） | `Audit/Month09.md` §1 障碍 2 | 第九个月 |

### 1.2 已有 Lean 形式化成果

| 路线 | 代表声明（`文件 :: 声明`） | 性质 |
|---|---|---|
| R1 | `ATNP/Weil/GramExpansion.lean :: posSemidef_weilGramMatrix_iff`；`ATNP/Weil/RestrictedGram.lean :: weilGram_self_of_small_support` | 无条件；不含零点信息 |
| R2 | `ATNP/Physics/Adeles.lean`（数的乘积公式）等 10 个文件 | 工具 |
| R3 | `ATNP/Physics/ArithmeticSelfAdjoint.lean`（\(H=M_{\log n}\) 自伴）；`ATNP/Physics/ScatteringRouteAudit.lean` | 谱为 \(\{\log n\}\)；散射停止的依据 |
| R4 | `ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod` | 已证障碍 |
| R5 | `ATNP/NumberTheory/PrimeExcess.lean :: not_isBigO_of_psiExcess`；`ATNP/Tensor/GainContradiction.lean :: gain_contradiction` | 条件化 / 抽象形状 |
| R6 | `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_zmod_lt_iff_minorDvd`；`ATNP/Tensor/LocalGlobalGain.lean :: prod_le_natAbs_of_rank_drop` | 初等局部—整体不等式 |

六个未证 `Prop` 陈述（`RHStatement` 等）只作前提，从未被当作已证（`StageAudit.md` §1）。

### 1.3 仅有实验支持

| 内容 | 依据 |
|---|---|
| 阶梯函数下 \(\ell\le0.5\) 的 Weil 正性 | `scripts/month10_trackB_p62.py` |
| Smith 形核对 7920 例 | `scripts/month09_smith_check.py` |
| B-0、B-1、方向 C 的数值核对 | `scripts/month10_b0_checks.py`、`month10_b1_checks.py`、`month10_w3_c_checks.py` |
| `RoundStatement` 参数条件的数值抽查 | `Experiments/Month11/round_params_check.py` |
| R8-A 三条引理的数值核对 | `Experiments/Month11/r8a_vandermonde_check.py` |
| Yoshida Theorem 1 最后的矩阵检验 | 外部计算机辅助结果，原文无数值与误差控制，**本项目未复现** |

### 1.4 已证明存在障碍

| 障碍 | 依据 | 证据形式 |
|---|---|---|
| 熵模型中 \(\sqrt{\log m}\) 型下界不可能 | `ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod` | Lean |
| 饱和斜率的超额恒不为正（\(g_2^S\le g_2\le0\)） | `Month10_SaturatedSlope.md` §8 | 手写 |
| 算术 Hamiltonian 的谱不含零点信息 | `ArithmeticSelfAdjoint.lean`；R3 | Lean + 手写 |
| Cayley 散射模型的乘积不收敛 | `ScatteringRouteAudit.lean` | Lean |
| 只经 \(\psi\) 的线性边际论证无 RH 区分力 | 命题 4.1、推论 4.2 | 手写 |
| 整数节点 Vandermonde 的统一抽屉计数方案：统一局部下界比 \(\log|\Delta|\) 至少小 \(\frac{D^2}2(2J+89)\log b\)（含误差项） | `Month11/R8A_MainTerm.md` 命题 4、4′ | 手写；第四周审核有条件通过，**只针对统一抽屉下界**，不排除特殊节点选择 |
| Frobenius–Dwork 方向：Gate C 未通过 | `Audit/Month09.md` | 审计结论（非定理） |

### 1.5 仍缺乏数学入口

| 问题 | 缺什么 |
|---|---|
| 把素数项带入且不等价于 RH 的可证 Weil 正性陈述（R1） | 没有候选陈述 |
| 谱与零点相关、不把零点放进定义的算子（R3） | 没有构造 |
| 能看见 \(p^k\) 精度的张量测量（R6，P61） | 没有候选 |
| 价格型泛函给出可证正半定的核（G-α） | 没有对象定义 |
| **不经外部价格，由带状素数超额直接得到「高度 < 局部整除」的非零整数对象**（R8、G-δ） | 当前仍缺乏具体数学入口，研究暂停；F1 的通用抽屉计数方案已停止，第二族未构造、未检验（§3；第四周审核决定）。不是「两个族均失败」，也不是「已证明不存在数学入口」 |

## 2. 链条状态（两段分列）

**第一段：非临界零点 ⇒ Gaussian 素数超额 ⇒ `BandExcess`（\(K=\mathbb Q\)）.**

| 环 | 状态 | 证据 |
|---|---|---|
| 非临界零点 ⇒ H1(\(\mathbb Q\)) | 手写证明，**已审核、未形式化**（第三周审核通过） | `Month11_H1Review.md` |
| ⇒ 一族伸缩上的正超额 ⇒ `Smoothed` | 手写，第八个月复审 A−，第十一个月复核 | `PrimeExcess.md`；审计 §4.1 |
| `Smoothed` ⇒ `BandExcess` | 手写证明，**已审核、未形式化**（第三周审核原则上通过，第四周补量词说明） | `Month11_RoundStatement.md` |
| `BandExcess` ⇒ `Excess` | 打包，机械核对 | 审计 §4.4 |

第一段在 \(\mathbb Q\) 上已是**本项目独立的手写证明**（各环均经审核，均未形式化）。它是对外部路线零点端的重建：证明结构、参数与外部相同（验证，不是创新）。一般数域（PE-6、Chebotarev）未做。

**第二段：素数超额 ⇒ 几何价格激活与最终矛盾.**

| 环 | 状态 | 证据 |
|---|---|---|
| `Excess` 的唯一使用点 | 定位到 `Activation/High/Seed.lean :: seed_surplus` 的 `enough` 字段 | 审计 §2（机械核对 + 手写解释） |
| 激活机制 | Liouville / 乘积公式型：主项精确相消，低阶超额补足高度预算与局部整除预算之间的缺口 | 审计 §2.2（手写解释，不是外部证明的复核） |
| 价格的存在性与乘积公式（TS-2）、Dwork 局部整除（LD-1、LD-2）、几何下界（GB-4） | **外部声称，本项目未复核**；本项目没有独立对应物 | 审计 §3；`StageAudit.md` §3 |

第二段是当前真正的核心难题（第二周审核 §五）。本项目在这一段没有独立成果。

## 3. 下一阶段的研究问题：R8（审核采用为唯一候选）

**问题.** 在 \(K=\mathbb Q\) 上，能否不借助外部价格体系，由带状素数超额直接构造一个非零整数对象 \(N\)，使其阿基米德高度上界小于它在 core 素数上的局部整除量？（对 \(\mathbb Q\)，乘积公式就是 \(\log|N|=\sum_pv_p(N)\log p\)，所以这样的 \(N\) 不存在，矛盾即来自于此。）

**为什么只能是多维对象.** 外部的权重是 \(m\,w(p)\approx m/p\)，而 \(p\asymp X\gg m\)，单个整数的赋值 \(v_p(N)\in\mathbb Z\) 无法实现这种分数量级；只有行列式、插值行列式一类的多维对象才能在平均意义上实现。这与第十个月方向 C（插值行列式 / 乘积公式）同一方向（`Month10_DirectionC_Gate.md`）。

**审核决定（第三周）.** 采用为下一阶段唯一候选，不作为完整的新路线。拆为：
- **R8-A**：一个具体插值行列式族，阿基米德高度主项与 core 局部整除主项是否精确相消（\(\mu=0\)）；
- **R8-B**（仅当 R8-A 通过）：高度误差项在 \(X^{-1/2+o(1)}\) 尺度上是否吞没超额。

**停止条件.** (1) 主项不精确相消 → 该族停止；(2) 误差超过超额尺度 → 停止；(3) 两个族都停止 → 记为「仍缺乏数学入口」。第四周审核决定不尝试第二族，因此不按 (3) 记录，而记为 R8 暂停（见下）。

**R8-A 结果（第四周，[`Month11/R8A_MainTerm.md`](Month11/R8A_MainTerm.md)，手写；第四周审核有条件通过，限于通用抽屉计数方案）.**

| 族 | 结果 | 依据 |
|---|---|---|
| F1 的统一抽屉计数方案：整数节点 Vandermonde \(\prod_{i<j}(x_j-x_i)\)（含以 band 中素数为节点），局部下界取抽屉计数对一切节点都保证的 \(m_p(D)\) | **停止（条件 1）**：统一下界在 core 上非零需 \(D>\min P(s)\ge X/b^2\)（统一保证的门槛，不是实际整除为正的必要条件）；此时主项系数差 \(\ge(2J+90)\log b\)（命题 4），含误差项的完整差 \(\ge\frac{D^2}2(2J+89)\log b\)（命题 4′） | 引理 1（超阶乘下界）、引理 2 与 §4（抽屉、统一下界）、引理 3（Chebyshev，Mathlib `primorial_le_four_pow`）、命题 4、4′ |
| F1 的特殊节点选择 | **未排除**：\(D\le p\) 时特殊节点也可能模 \(p\) 碰撞；本报告不声称一切整数节点选择都已被排除 | `R8A_MainTerm.md` §0、§8 |
| F1′：等差节点 \(x_i=iP\) | 主项相消，但由构造付费，超额不进入任何一侧（第十个月命题 1.2 情形） | `R8A_MainTerm.md` §5.2 |
| 连续节点、局部取一切素数 | 乘积公式恒等相消；素数只以 \(\Lambda\) 的线性和进入（命题 4.1 形状） | §5.3 |

**R8 当前状态（第四周审核决定）.** 当前仍缺乏具体数学入口，研究暂停；F1 的通用抽屉计数方案已停止，第二族未构造、未检验。不写「两个族均失败」，不写「已证明不存在数学入口」。第二族至少要：阿基米德上界来自解析小性（Schwarz 引理型），超额进入非零性或局部下界且该侧不能无条件证明，core 素数承担主项的固定比例（`R8A_MainTerm.md` §6）；这三条是筛选要求，不是候选对象。下一阶段出现具体候选时，按这三条提交独立任务单；没有具体对象就不继续投入。

这不是证明路线；它只是把第二段中本项目唯一可以独立检验的一个子问题写成可判定的形式。

## 4. 定稿说明

1. H1(\(\mathbb Q\)) 与 `RoundStatement` 的审核结论已写入 §1.1、§2，均为「已审核、未形式化」。
2. 月末验收 M11-01 至 M11-08 与计划周期 / 实际日期 / 验证时间压缩，见 [`Audit/Month11.md`](../../Audit/Month11.md)。
3. 不启动 Lean，不启动新路线。

RH 未由本项目证明。
