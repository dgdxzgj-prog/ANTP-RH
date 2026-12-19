# 第八个月第 1 周周报：外部证明结构与关键命题审计

**日期（按第 1 周审核四.1 澄清）。**

- 实际执行日期：2026-12-19。
- 原计划周期：第八个月 2027-06-19 至 2027-07-18，本周名义为 2027-06-19 至 06-25。
- 本周属提前启动的研究任务；后续周次是否同步提前，由用户另行决定。
- Git 提交时间为实际执行时间，不代表计划周期。

用户指示「请启动第八个月第一周的研发任务」，视为批准 `Research/MonthlyPlans/Month08.md`（V1.0）并启动本周。  
任务单：`Research/MonthlyPlans/Month08_Week01.md`。  
状态：**独立审核 A−，有条件通过**（归档 `Audit/Month08_Week01.md`）。条件是第 2 周先完成「价格 → Strassen 谱点」的 Lean 定位与核对，已完成，见 `Week02_Precheck.md`。

本周不写 Lean 代码，不新增 `ATNP/` 模块，29 个冻结模块未动。外部材料只读使用 `openai/math @ d8a83e95`，不复制、不导入。外部数学结论一律为「外部声称，本项目未复核」。

## 1. 交付

| 任务 | 交付 | 内容 |
|---|---|---|
| W08-01 版本与依赖 | [`Research/External/OpenAIMath/Overview.md`](../../External/OpenAIMath/Overview.md)（由 `OpenAIMath.md` 经 `git mv` 迁移，原路径留重定向说明） | §M8：上游 SHA、工具链、Mathlib 版本、主定理实际导入的外部包；6 篇被引论文的 `paper.pdf` SHA-256 与角色；规模修正；论文 ↔ Lean 顶层对应表；引用约定 |
| W08-02 依赖图 | [`ProofArchitecture.md`](../../External/OpenAIMath/ProofArchitecture.md) | 比较定理逐步量词表；四条分支（PE / DP / AB / GL）的 Lean 依赖树，箭头落到声明；各入口闭包规模；论文各部分职责；ζ 隔离检查；两分支耦合点；未读部分清单 |
| W08-03 关键命题 | [`ClaimInventory.md`](../../External/OpenAIMath/ClaimInventory.md) | 20 条命题（CMP 2、PE 6、TS 4、LD 3、GB 4、DP 1），每条按计划九个字段记录 |
| W08-04 风险审查 | [`IndependentVerification.md`](../../External/OpenAIMath/IndependentVerification.md) | 计划 10 项（含 V2.0 专项 i–iii）加 1 项补充；论文与 Lean 的 9 处差异；第 2 周进入条件 |
| 台账 | `Research/OpenProblems.md` P34–P36；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` | — |

链接更新（计划 §〇 C9）：`研发方案V2.0.md`、`Research/InformationGain.md` 改指新路径。已审核的历史报告与审计（第七个月周报、`Audit/Month07.md`、第七个月计划）不改写，由旧路径的重定向说明承接。

## 2. 主要发现

### 2.1 结构：两条独立分支在比较定理处汇合

计划 §2.2 的草图是线性链：零点 → 超额 → 张量构造 → 局部整除 → 上下界 → 矛盾。实际结构不是这样（`ProofArchitecture.md` §一）：

- **上界分支**（`ArithmeticBound`）：素数超额作为前提，用到 Chebotarev、Dwork 局部整除、价格存在与乘积公式。
- **下界分支**（`GainLowerBound`）：纯几何构造，**不用**素数超额、Dwork、Chebotarev、ζ。
- 两者只在 `ERH/Comparison/CriticalLine.lean :: critical_line_of_comparison` 处汇合。这一步是约 15 行的量词与滤子论证。
- **ζ 只经由 `PrimeTarget` 进入**（机械：两个界、价格存在、数字素数的导入闭包中没有文件提到 `riemannZeta` / `dedekindZeta`）。外部路线因此天然满足 V2.0 §2.6 的三层隔离。

两分支的唯一数值耦合是：超额权重 \(\frac{p-1}{p^2}\log p\) 与 Dwork 局部降低单位 `LocalData.beta = c·(p−1)/p²·log p` 同形（`ProofArchitecture.md` §五）。

### 2.2 规模修正

V2.0 §1.2 与第七个月 X4 所说的「约 7.8 万行」是 ERH **目录**的规模（910 个文件）。主定理的实际导入闭包是：

- **1080 个文件，199518 行**；
- 约四成在 ERH 目录外，主要是 `Transcendence/Arith`、`Transcendence/Tensor`、`Schanuel` 等张量与超越数论库；
- 外部导入只有 Mathlib 与 Lean 核心。

闭包文本扫描没有发现 `axiom`、`sorry`、`native_decide`。这是文本扫描，不是内核检查。

### 2.3 V2.0 三个专项问题

| 专项 | 回答 | 依据 |
|---|---|---|
| (i) \(K=\mathbb Q\) 能否单独成立 | **只在超额一侧成立。** 零点 → 超额一侧可只用 \(\mathbb Q\)：Galois 群平凡；Chebotarev 退化为 Mertens 型下界与 Bertrand 型存在性；数字素数平凡。上界一侧**不能**避开数域：论文第 1001 行「Even for RH, the local arguments require us to adjoin roots to the coefficient field」；Lean 的 `LocalData` 需要 \(\pi^{p-1}=-p\)；价格取在 \(\overline{\mathbb Q}\) 上 | 阅读 + 机械 |
| (ii) 量词结构 | **相容，作用于同一对象。** 上界给出 \((H,J)\)；下界对任意 \((H,J)\) 给出 \(C\)；上界对任意 \(C\) 给出 \(B\)。本周进一步核对：上界内部的 `estimate` 对**任意**满足乘积公式的 \(H\) 与其任意约化 \(J\) 成立，且 \(B=5\) 不依赖 \(C\)。抽象形式草稿见 `IndependentVerification.md` §9 | 机械 |
| (iii) 价格与 Strassen 谱点 | 对位点集 \(S\)（宽度 \(W(S)>0\)）与几何价格 \(p\)，\(\exp(p/W(S))\) 是谱点（论文第 2333–2340 行）。逐条对应：张量积可加 ↔ 乘法；`soft` 直和律 ↔ 直和可加；局部映射不增 ↔ 限制单调；零与单位。即**价格是对数尺度的谱点，\(W(S)\) 是换底因子**。Lean 中该命题的形式化位置**待确认** | 阅读 |

### 2.4 论文与 Lean 的差异

共 9 处（`IndependentVerification.md` §7），都不削弱比较定理。最重要的两处：

1. Lean 上界只证 `gain ≤ 5`，论文证 \(e\le o(1)\)。
2. Lean 下界只证「可任意大」，不给论文的 \(\frac{\Delta\log q}{100}\lfloor\sqrt{\log m}\rfloor\) 增长率；但适用于任意一对冷价格，而论文要求 \(J\) 与 \(H\) 相伴。

因此，「Lean 已形式化论文全部定理」的说法不准确：Lean 形式化的是足以推出矛盾的较弱版本。

## 3. 没有理解或没有读的部分

| 内容 | 规模 / 位置 | 是否阻塞第 2 周 |
|---|---|---|
| 上界的七条定律（Mask、Envelope、Sensors、Gain、Extraction、LowSensors、High）的证明 | 论文 Part III；Lean 约 2.5 万行 | 否（第九个月范围） |
| 下界构造（Clock / Resonance / Reflection） | 论文 Parts IV–VI；Lean 约 2.4 万行 | 否 |
| 局部比较：单一 \(H\) 与乘积公式的使用；`Price.Height.exists_price` 与 `[ACH]` Theorem A.1 的对应 | P35 | 否 |
| 上界内部的均匀性 | P34 | 否 |
| `Admissible` 的 tag 测试与虚谱代数的数学意义 | P36 | 否（影响第 4 周：admissible 只能作为不透明集合使用） |
| Lean 中「价格 ⇒ 谱点」的定理位置 | TS-3 | 否，作为第 2 周 W08-06 的第一项任务 |

没有一条命题达到「本项目已验证」（`ClaimInventory.md` 汇总）。

## 4. 第一周验收（计划 §2.3）

| 验收项 | 结果 |
|---|---|
| 外部版本与依赖固定（SHA、论文文件哈希、工具链） | 完成（`Overview.md` §M8.1–M8.2） |
| 主要证明模块依赖图，箭头落到具体定理 | 完成（`ProofArchitecture.md` §二）；文件级闭包，不是声明级 |
| 关键命题清单，至少覆盖四类 | 完成：六类，共 20 条 |
| 论文与 Lean 的对应关系明确 | 顶层完成（`Overview.md` §M8.4）；逐条见 `ClaimInventory.md`；两处「待确认」（TS-2、TS-3） |
| 关键风险清单，含专项 8–10 的答案或「未能回答」及原因 | 完成；专项三项都有回答，其中 (iii) 的 Lean 定位未完成 |
| 周报 | 本文件 |

## 5. 是否具备进入第 2 周的条件

计划要求：关键定义或证明条件未理解时，不进入第 2 周的形式化。第 2 周（Strassen 张量谱基础）需要以下定义：张量、限制预序、单位张量、张量积与直和、谱点公理，以及价格公理与谱点的对应。前五项已理解；价格公理与谱点的对应在论文层面已理解（`IndependentVerification.md` §10 表）。

未理解的部分都不在第 2 周范围内。**本周判断：第 2 周的前提已满足；是否启动由用户审核决定。** 若启动，第 2 周任务单的第一项建议为：

- 在外部 Lean 中定位「价格 ⇒ `Scaled`」的定理；
- 核对冷价格下 `mono_kernel` 与一般局部映射单调性的关系（§10 未回答第 3 条）。

## 6. 没有做、也不声称的内容

- 不写 Lean，不新增模块，不修改冻结模块；不构建外部仓库，不做外部证明的内核检查。
- 不复核外部证明；所有外部数学结论为「外部声称，本项目未复核」。「外部 Lean 有陈述与证明」只指文件中存在声明与证明文本。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵；与第七个月 \(\Delta I\)、\(e\) 不假定任何映射。
- 不声称 RH、Weil 正性、显式公式或「谱 = 零点」，也不声称 Spec(H) 含 \(\zeta\) 零点信息。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

## 7. 自评

**A−（待用户审核）。**

做得好的方面：

- 依赖图按机械事实建立，修正了计划中的线性链草图与 V2.0 的规模数字；
- 三个专项问题都给出有依据的回答；
- 核对 `arithmeticBound` 的证明后，把量词结论细化到「对任意相伴价格对成立」。

不足：

- 依赖图只到文件级；
- 上下界证明本体（约 5 万行）没有读，tag 测试没有理解；
- 价格 → 谱点在 Lean 中的位置没有定位；
- 全部命题停留在「陈述已读」。

## 8. 下一步

**停止，等待用户审核 Week01.md 与 `Research/External/OpenAIMath/` 下的四份材料。** 审核通过后再写第 2 周任务单 `Research/MonthlyPlans/Month08_Week02.md` 并启动第 2 周。

仍待用户决定的事项：

- 计划 §〇 C5：开放问题是否单列 `UnresolvedProblems.md`。本周按计划续编 P34–P36。
- 第七个月月末最终验收。
- R20。
