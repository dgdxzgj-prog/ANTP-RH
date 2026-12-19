# ANTP-RH 第八个月研发计划

**OpenAI 算术张量证明路线独立复现与可行性验证**

| 项 | 内容 |
|---|---|
| 计划版本 | V1.0 |
| 制定日期 | 2026-12-19 |
| 所属总方案 | [`研发方案V2.0.md`](../../研发方案V2.0.md) §4「第八个月」（主线 A + 支线 X） |
| 计划周期 | 2027-06-19 至 2027-07-18（名义周期，接第七个月名义周期 2027-05-20 – 06-18；实际启动以用户批准为准，提前执行在周报中注明） |
| Git 分支 | `master` |
| 工具链 | Lean `v4.37.0` / Mathlib `v4.37.0`，未经用户确认不升级 |
| 依据 | 用户第八个月意见（2026-12-19 粘贴）；V2.0 §4、§5（Gate A–E）、§2.6（ζ 依赖三层隔离）、§10（技术修正）；第七个月月末审计 [`Audit/Month07.md`](../../Audit/Month07.md) |
| 状态 | **计划已写，第八个月未启动。** 启动前提：第七个月月末最终验收、V2.0 冻结、本计划批准。批准后只执行第 1 周；第 1 周经审核通过后才启动第 2 周 |

---

## 〇、与 V2.0 及仓库现状的对照（制定时机械核对）

本计划以用户意见为主体。下列各项是制定时对照 V2.0 与仓库现状后作出的补充或调整，不改变用户意见的方向。

| 编号 | 事项 | 处理 |
|---|---|---|
| C1 | 外部版本 | 2026-12-19 `git ls-remote https://github.com/openai/math HEAD` 返回 `d8a83e95f2784780115951f4e26343f0de305676`（提交日期 2026-12-14），与第七个月锁定的只读副本一致。第 1 周 W08-01 须在开工当天重新核对；若上游已前进，记录新 SHA，并说明审计依据的是哪一个 |
| C2 | 论文版本 | 只读副本 `preprints/` 下与本路线直接相关的候选目录（每个含 `paper.pdf`、`README.md`、`build/`）：`The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026`、`Arithmetic-tensor-geometry-December-11-2026`、`Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026`、`Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026`、`Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026`。哪些真正位于主定理依赖链上，由第 1 周确定；不预先认定 |
| C3 | 外部主定理 | 外部 Lean 主定理是 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Main.lean :: dedekindZeta_criticalLine`（所有数域的 Dedekind ζ），由 `critical_line_of_comparison` 从 `PrimeTarget`、`HasDigitPrimes`、`ArithmeticBound`、`GainLowerBound` 得到（第七个月机械核对）。用户意见中的「非临界零点 → 素数超额」是单一 ζ 的表述；外部论证是否必须经过一般数域与 Chebotarev，列入 W08-04 专项问题 |
| C4 | V2.0 第 1 周专项问题 | 用户意见未列出 V2.0 §4 第 1 周的三个专项问题，本计划并入 W08-04 第 8–10 项：(i) \(K=\mathbb Q\) 能否单独成立；(ii) `ArithmeticBound`（存在一对价格）与 `GainLowerBound`（对任意一对价格）的量词结构是否作用于同一对象；(iii) 外部「价格」公理与 Strassen 谱点（取对数）的精确关系 |
| C5 | 开放问题台账 | 用户意见建议新建 `Research/UnresolvedProblems.md`。项目已有统一台账 [`Research/OpenProblems.md`](../OpenProblems.md)（P1–P33）。为避免两份台账不一致，本月新问题续编 P34 起登记在 `OpenProblems.md`，不新建文件。如用户坚持单列，再迁移 |
| C6 | ζ 依赖分层 | 按 V2.0 §2.6：`ATNP/Tensor/*`（含 `ArithmeticTensorSpectrum`、`ArithmeticGain`、`GainContradiction`）不得依赖 ζ、L 级数、`ATNP.Weil`、`BostConnesZeta`；`ATNP/NumberTheory/PrimeExcess.lean` 属数论层，可依赖 ζ，引用 ζ 的声明单列。依赖审计逐层检查 |
| C7 | 显式公式 | Mathlib v4.37.0 无带零点的显式公式；本项目 `ATNP/Weil/ExplicitFormula.lean :: ExplicitFormulaStatement` 是未证 `Prop`（P6），Riemann–von Mangoldt 也未证（P11）。第 3 周凡依赖它们的步骤一律条件化；只引用，不修改第三个月模块 |
| C8 | Mathlib 缺口 | V2.0 §10.2：Mathlib v4.37.0 无张量秩、边界秩、渐近谱、Chebotarev、Dwork / Artin–Hasse。第 2 周的定义须自建，并逐条与文献核对 |
| C9 | `Overview.md` 迁移 | 第 1 周用 `git mv Research/External/OpenAIMath.md Research/External/OpenAIMath/Overview.md` 迁移以保留历史；当前引用旧路径的文件（`PROJECT_STATUS.md`、`研发方案V2.0.md`、`第七个月开发计划.md`、`Research/InformationGain.md`、`Research/MonthlyPlans/Month07*.md`、`Audit/Month07.md`、`Research/WeeklyReports/Month07/Week01.md`）中，非冻结、非历史归档的文件更新链接；已审核的历史报告与审计只加注不改写 |
| C10 | 月末审计 | V2.0 要求 `Audit/Month08.md`。用户验收表 M08-12「Month08 月末审计」即此文件 |

---

## 一、本月研究定位

### 1.1 核心目标

第八个月是 V2.0 的第一个月。本月不以证明黎曼猜想为目标，而是对 `openai/math` 中的算术张量证明路线开展独立研究与可行性验证。外部结论一律记为「外部声称，本项目未复核」（机械核对的文件事实除外）；不复制外部代码，不导入外部项目（其工具链为 Lean `v4.34.1`）。

重点回答四个问题：

1. 外部证明究竟依赖哪些关键数学定理？
2. Strassen 张量谱测量如何把算术结构转化为可比较的数值？
3. 非临界零点如何通过显式公式产生可利用的素数计数异常？
4. 如何把算术上界和几何下界组织成一个严格的矛盾定理？

本月结束时必须明确判断：

- 哪些数学内容已经理解；
- 哪些内容已经独立形式化；
- 哪些内容只完成了论文层面的复现；
- 哪些关键引理仍然缺失；
- 这条路线是否值得进入第九个月的 Frobenius / Dwork 研究。

### 1.2 本月研究范围

本月集中于主线 A：

\[
\text{非临界零点}\longrightarrow\text{素数超额}\longrightarrow\text{算术张量测量}\longrightarrow\text{增益上下界}.
\]

本月不深入开展：完整 Dwork 级数形式化；一般数域 Chebotarev 定理形式化；完整张量多重性构造；完整 RH 证明；de Branges 构造；阿代尔全局散射算子构造（散射路线按 R19 保持暂停）。这些留给后续阶段，并按 Gate 决定是否进入。

### 1.3 与第七个月成果的关系

第七个月已证的量子信息结果全部保留，作为支线 Q：

\[
\Delta I(\rho)=\sum_oS(\rho_o)-S(\rho)\ge0,\qquad \Delta I(\rho)\le\sum_o\log d_o .
\]

（`ATNP/Tensor/InformationGain.lean :: multiInfo_nonneg`，`ATNP/Tensor/InformationLowerBound.lean :: multiInfo_le_sum_log_card`。）

本月的张量谱测量必须使用独立定义，不得直接等同于 von Neumann 熵；外部「增益」是几何张量价格，二者之间不假设任何映射。原主模型的 \(\sqrt{\log}\) 增长目标继续关闭（`ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod`），不得通过修改原有定理或放松条件来规避已证障碍。`scripts/Month07Final.sha256` 中的 29 个模块继续冻结。

---

## 二、第一周：外部证明结构与关键命题审计（不写 Lean 代码）

时间：2027-06-19 至 2027-06-25。第 1 周是后三周的前置条件。

### 2.1 研究目标

完整梳理外部证明架构，从最终定理反向追踪到基础数学命题，建立依赖关系。本周只做数学研究与审计，不新增 Lean 模块。

### 2.2 具体任务

**W08-01 固定外部研究版本。**

1. 重新核对上游 `openai/math` 的 HEAD；记录仓库地址、分支、commit SHA（见 C1）。
2. 固定相关论文：目录名、文件、SHA-256、`README.md` 中的日期与说明（见 C2）。
3. 记录外部 Lean 版本、Mathlib 版本与外部依赖（`lean-toolchain`、`lake-manifest.json`）。
4. 建立论文章节、Lean 文件与说明文字之间的对应表。

要求：不以 `main` 分支作为长期审计依据；论文版本与代码版本分别记录；外部代码不进入本仓库，只读副本留在 `/tmp`。

交付：`Research/External/OpenAIMath/Overview.md`（由现有 `Research/External/OpenAIMath.md` 迁移并扩充，见 C9）。

**W08-02 建立最终定理依赖图。**

从 `dedekindZeta_criticalLine` 反向追踪，重点覆盖：

1. 非临界零点与素数超额（`PrimeTarget` 及其来源）；
2. 数字素数与相关辅助构造（`HasDigitPrimes`）；
3. 算术张量谱测量（价格 / 谱点）；
4. Frobenius 与 Dwork 局部整除；
5. 算术上界（`ArithmeticBound`）；
6. 几何或谱下界（`GainLowerBound`）；
7. 增益比较（`critical_line_of_comparison`）；
8. 最终矛盾与临界线结论。

逻辑图骨架：

\[
\begin{aligned}
&\text{假设非临界零点}\\
&\Downarrow\\
&\text{Prime Excess}\\
&\Downarrow\\
&\text{Arithmetic Tensor Construction}\\
&\Downarrow\\
&\text{Local Divisibility}\\
&\Downarrow\\
&\text{Gain Upper / Lower Bounds}\\
&\Downarrow\\
&\text{Contradiction}.
\end{aligned}
\]

每个箭头必须落到具体的数学定理（论文编号）与 Lean 声明（`文件路径 :: 声明名`），不能只写概念名称。论文侧与 Lean 侧分别建图，再标注对应是否已核对。

交付：`Research/External/OpenAIMath/ProofArchitecture.md`。

**W08-03 建立关键命题清单。**

| 字段 | 内容 |
|---|---|
| 命题编号 | 唯一编号 |
| 原始来源 | 论文章节或 Lean 文件 :: 声明名 |
| 数学定义 | 完整定义 |
| 前提 | 全部假设 |
| 结论 | 精确数学结论 |
| 依赖 | 所需引理 |
| 形式化状态 | 外部已形式化 / 外部未形式化 / 待确认 |
| 独立验证状态 | 已验证 / 部分验证 / 未验证 |
| ANTP-RH 状态 | 已完成 / 可复现 / 待研究 / 暂不采用 |

至少四类：素数超额命题；张量谱测量命题；局部整除命题；增益上下界命题。「外部已形式化」只表示外部 Lean 中存在对应声明，不表示本项目已复核其证明。

交付：`Research/External/OpenAIMath/ClaimInventory.md`。

**W08-04 识别证明中的关键风险。**

1. 素数超额是否需要额外的均匀性条件；
2. 参数选择是否依赖尚未证明的假设；
3. 张量测量是否针对同一个张量对象；
4. 局部域之间的比较是否有严格依据；
5. 上下界是否使用一致的归一化；
6. 最终矛盾是否存在循环依赖；
7. 论文表述与 Lean 定理是否存在不完全一致之处；
8. （V2.0 专项 i）论证是否必须经过一般数域与 Chebotarev；\(K=\mathbb Q\) 能否单独成立；
9. （V2.0 专项 ii）`ArithmeticBound`（存在一对价格）与 `GainLowerBound`（对任意一对价格）的量词结构是否作用于同一对象（预备 Gate D）；
10. （V2.0 专项 iii）外部价格公理与 Strassen 谱点（取对数）的精确关系。

交付：`Research/External/OpenAIMath/IndependentVerification.md`。

### 2.3 第一周验收标准

- 外部版本与依赖固定（SHA、论文文件哈希、工具链）；
- 主要证明模块的依赖图完成，箭头落到具体定理；
- 关键命题清单形成，至少覆盖四类；
- 论文与 Lean 形式化的对应关系明确；
- 关键风险清单至少一份，含专项 8–10 的答案或「未能回答」及原因；
- 周报 `Research/WeeklyReports/Month08/Week01.md`。

不得只依据 README 或摘要判断。本周不要求任何新的 RH 相关定理。**如果关键定义或证明条件尚未理解，先解决，不进入第 2 周的形式化；需要时第 1 周延长，并在周报中说明。**

---

## 三、第二周：Strassen 张量谱测量基础研究

时间：2027-06-26 至 2027-07-02。启动前写任务单 `Research/MonthlyPlans/Month08_Week02.md`，固定形式化范围。

### 3.1 研究目标

建立与第七个月量子信息熵完全独立的张量谱测量体系。核心问题：能否定义一种测量，使其具有张量积可乘（取对数后可加）、直和可加、局部线性映射（限制）下单调等性质？

### 3.2 具体任务

**W08-05 张量对象和基本运算。** 明确张量所在空间、阶数、各因子维数、张量积、直和、局部线性映射（限制预序 \(S\le T\)）与张量在不同域上的表示。必须区分：矩阵秩；张量秩；边界秩；渐近张量秩；Strassen 谱点。不得用普通矩阵秩代替一般张量谱测量。

**W08-06 Strassen 谱点定义。** 研究：张量半环中的对象与态射（限制）；谱点（从张量半环到 \(\mathbb R_{\ge0}\) 的单调半环同态，归一化于单位张量）的定义；张量积与直和下的行为；局部映射单调性；不同底域上的差异（V2.0 §4：有理数域与有限域）。交付 `Research/External/OpenAIMath/TensorSpectrum.md`。

**W08-07 本项目最小张量测量模型。** 从小维数开始：二阶张量；三阶张量；简单张量；单位张量 \(\langle r\rangle\)；若干可计算的非简单张量。每个对象写明定义、张量积、相关映射、测量值与可证明的结构性质。候选（第 2 周任务单决定是否采用）：限制预序与单位张量；三个展平秩（flattening rank）作为具体测量。展平秩是谱点的经典例子，但它只是渐近谱中的个别点，不是整个渐近谱；采用时必须如此标注。**若尚不能完整实现 Strassen 谱点，不得把临时定义命名为完整的 Strassen 谱。**

**W08-08 Lean 最小形式化。** 新增 `ATNP/Tensor/ArithmeticTensorSpectrum.lean`（张量层，不依赖 ζ）。第一阶段只做：基本张量对象；张量积与线性映射接口；数学条件已明确的测量定义；至少两个非平凡结构性质；小维数实例或反例。不得把未证的核心性质引入为公理，也不得用结构体字段把它们「假设」成已有性质而在文档中称为已证。

### 3.3 第二周验收标准

Strassen 谱测量的数学定义说明；与普通张量秩的区别；本项目测量模型；可编译的 Lean 文件；至少两个非平凡结构定理；低维反例与未解决问题（登记 `OpenProblems.md`）。完整谱理论超出本周范围时，只完成严格定义的有限子模型，并清楚标记研究边界（对应 Gate B）。

---

## 四、第三周：非临界零点与素数超额

时间：2027-07-03 至 2027-07-09。启动前写任务单 `Month08_Week03.md`。

### 4.1 研究目标

研究：若存在零点 \(\rho=\beta+i\gamma\)，\(\beta>\tfrac12\)，能否在明确条件下推出可利用的素数计数异常。重点不是证明存在振荡项，而是分析它能否产生足够强、足够稳定、与后续张量构造参数相容的素数超额（对应 Gate A）。若第 1 周结论是外部论证必须经过 Dedekind ζ 或 Chebotarev，本周先陈述 \(K=\mathbb Q\) 版本能否成立，再决定范围。

### 4.2 具体任务

**W08-09 明确素数计数函数。** 例如 \(\psi(x)=\sum_{n\le x}\Lambda(n)\)，或平滑加权计数。明确：是否含素数幂；是否平滑；是否在区间上积分；是否用短区间；误差项定义；参数增长范围。不同计数函数之间不得直接交换结论。

**W08-10 分析显式公式中的零点贡献。** 研究 \(x^\rho/\rho\) 或其平滑版本：\(\beta\) 的影响；\(\gamma\) 的振荡；其他零点的贡献；主项与误差项；平滑函数选择；是否存在保证超额的参数区间。必须处理振荡项变号的问题；不能仅凭 \(\beta>1/2\) 断言任意给定尺度下都有正超额。经典的 Landau 型振荡定理（\(\psi(x)-x=\Omega_\pm(x^{\beta-\varepsilon})\)）只保证无穷多个 \(x\)，不保证指定尺度；本周核对其精确陈述、证明所需工具与 Mathlib 现状，作为候选工具，不预设可用。

**W08-11 素数超额的可利用形式。** 目标是形如 \(E(X)\ge c\,F(X)-R(X)\) 的明确下界：\(E\) 是严格定义的素数超额，\(F\) 是零点贡献的主导尺度，\(R\) 是明确控制的误差，\(c\) 与参数范围给出条件。研究：选区间能否规避振荡抵消；是否需要对多个区间求和；是否需要辅助素数；是否需要零点隔离条件；能否得到统一常数。

**W08-12 素数超额形式化接口。** 新增 `ATNP/NumberTheory/PrimeExcess.lean`（数论层）。素数超额以**未证 `Prop`** 陈述（与 `ExplicitFormulaStatement` 同样的做法），只证明不依赖显式公式的部分（如从超额推出计数下界的初等步骤）。文件与文档必须区分：已完成的解析数学证明；已完成的抽象 Lean 接口；仍依赖外部引理的条件化命题。

交付：`Research/External/OpenAIMath/PrimeExcess.md`、`ATNP/NumberTheory/PrimeExcess.lean`。

### 4.3 第三周验收标准

必须明确回答：

1. 非临界零点能否导出所需的素数超额？
2. 所需平滑权重与区间选择是什么？
3. 误差项能否严格控制？
4. 参数能否与后续张量构造兼容？
5. 是否存在零点振荡造成的障碍？

至少形成一个条件完整的数学命题。若得不到足够强的素数超额，如实记录；不得以形式化接口代替解析数论证明。

---

## 五、第四周：抽象算术增益与矛盾定理

时间：2027-07-10 至 2027-07-18。启动前写任务单 `Month08_Week04.md`。

### 5.1 研究目标

建立独立于具体外部构造的抽象增益比较框架：\(G(T)\le U(T)\)，\(G(T)\ge L(T)\)；当 \(L(T)>U(T)\) 时导出矛盾。本周只建立数学接口和抽象定理，不假定具体算术上界或几何下界成立。

### 5.2 具体任务

**W08-13 定义统一的增益对象。** 研究接口的示意形式

\[
G(T)=J(T^+\bmod q)-H(T)-B(T).
\]

正式定义以第 1 周确认的外部数学定义为准，不照抄符号。必须明确：\(T\) 的类型；\(T^+\) 的构造；\(q\) 的条件；\(H\)、\(J\) 的定义域与值域；\(B\) 的成本含义；\(G\) 的参数与归一化。\(G\) 与第七个月的 \(\Delta I\) 不得混同。

**W08-14 抽象上下界接口。** 上界 \(G(T)\le U(T)\)、下界 \(G(T)\ge L(T)\) 分别列出：所需假设；参数范围；非零性条件；常数条件；是否需要局部域信息；是否需要张量独立性；**量词结构**（上界是否「存在一对价格」、下界是否「对任意一对价格」，以及二者如何在同一对象上相遇，见 W08-04 第 9 项）。上下界不得建立在不同的张量对象上。

**W08-15 形式化矛盾比较定理。** 新增 `ATNP/Tensor/ArithmeticGain.lean`、`ATNP/Tensor/GainContradiction.lean`（张量层，不依赖 ζ）。至少形式化：若 \(G(T)\le U(T)\)、\(L(T)\le G(T)\) 且 \(U(T)<L(T)\)，则矛盾；以及带量词结构的版本。上下界以结构化假设（显式参数）出现，不作为公理。该定理不是研究创新点，只是后续证明的可靠接口。

**W08-16 反例和条件审查。** 检查：\(G(T)\) 是否可能为负；上下界是否在相同参数范围成立；空张量或退化张量；\(q\) 是否必须为素数；零测量或测量不定义的情形；下界是否暗中使用目标结论；参数增长条件是否相容。可做独立数值反例搜索（标准库，按陈述重写，不复用旧脚本）。

交付：`Research/WeeklyReports/Month08/Week04.md`、`Audit/Month08.md`（月末审计）。

### 5.3 第四周验收标准

明确的增益定义或有边界的抽象接口；上下界的独立假设列表；Lean 抽象矛盾定理；反例与边界条件检查；第八个月阶段评估。若本月未建立具体算术上界或下界，不影响抽象矛盾定理通过验收，但必须明确标记为未完成（对应 Gate D 的「未到达」）。

---

## 六、本月文件结构

```text
Research/
├── External/
│   └── OpenAIMath/
│       ├── Overview.md                 (W1，由 OpenAIMath.md 迁移)
│       ├── ProofArchitecture.md        (W1)
│       ├── ClaimInventory.md           (W1)
│       ├── IndependentVerification.md  (W1)
│       ├── TensorSpectrum.md           (W2)
│       └── PrimeExcess.md              (W3)
├── MonthlyPlans/
│   ├── Month08.md                      (本文件)
│   └── Month08_Week0{2,3,4}.md         (各周启动前)
├── WeeklyReports/
│   └── Month08/Week01.md … Week04.md
└── OpenProblems.md                     (续编 P34 起；见 C5)

ATNP/
├── Tensor/
│   ├── ArithmeticTensorSpectrum.lean   (W2)
│   ├── ArithmeticGain.lean             (W4)
│   └── GainContradiction.lean          (W4)
└── NumberTheory/
    └── PrimeExcess.lean                (W3)

Audit/Month08.md                        (W4 月末)
```

文件按实际进度建立，不预建空文件或只有占位定义的模块。V2.0 §2.4 中的 `FrobeniusDwork.md`、`DifferencesFromANTP.md` 不在本月范围。

---

## 七、工程和审计要求

### 7.1 工具链

Lean `v4.37.0`；Mathlib `v4.37.0`；Lake；GitHub Actions。未经用户确认不升级。

### 7.2 证明要求

- 不允许 `sorry`；不允许 `native_decide`（`decide` 可用）；
- 不新增公理，不以公理假设 RH 或代替关键数学证明；
- 不把外部项目定理标记为本项目原创成果；
- 不用普通张量秩（或矩阵秩、展平秩）冒充 Strassen 张量谱；
- 不用抽象矛盾定理冒充已完成的具体上下界；
- 不用形式化接口冒充完整的解析数论证明；
- 不修改冻结模块（`scripts/Month07Final.sha256` 的 29 个模块）；第三个月 `ATNP/Weil/*` 等既有模块只引用，不修改。

### 7.3 依赖审计

对新增模块：

1. `lake build`；
2. 关键定理 `#print`；
3. 公理检查（`#print axioms`，不代替逐条五问审查）；
4. 证明体依赖闭包扫描——继续使用第七个月修正后的方法，读取 `.thmInfo` 的证明体，不退回只扫 `ConstantInfo.value?` 的旧方案；
5. 禁用依赖扫描，按 C6 分层：张量层闭包不得含 `riemannZeta`、L 级数、`ATNP.Weil`、`BostConnesZeta`；数论层引用 ζ 的声明单列；
6. `sorry`、`axiom`、`native_decide` 检查；
7. 冻结清单哈希复核；
8. Git commit、SHA、CI run，以及在该提交的独立 worktree 上生成、首行为 `commit: <sha>` 的干净树日志。

计划新增 `scripts/verify_month08.sh` 及对应的 Axioms / DependencyAudit 文件（第 2 周首次出现 Lean 模块时建立），月末生成本月冻结清单。R20（`ATNP/Core.lean`）仍待用户决定，本月不擅自实施。

---

## 八、本月最终验收表

| 编号 | 验收项目 | 必须提交的证据 |
|---|---|---|
| M08-01 | 外部版本固定 | commit SHA、论文文件与哈希、依赖记录 |
| M08-02 | 证明架构 | 完整依赖图（论文侧 + Lean 侧） |
| M08-03 | 关键命题清单 | 定义、前提、结论、状态 |
| M08-04 | 张量谱基础 | 严格数学定义和结构性质 |
| M08-05 | 张量谱 Lean 模型 | 可编译的形式化文件与审计日志 |
| M08-06 | 素数超额研究 | 条件完整的解析数论命题 |
| M08-07 | 素数超额 Lean 接口 | 已证与待证部分明确区分 |
| M08-08 | 增益定义 | 同一对象、统一参数 |
| M08-09 | 抽象上下界接口 | 完整假设列表与量词结构 |
| M08-10 | 矛盾比较定理 | 无新增公理的 Lean 证明 |
| M08-11 | 工程审计 | 构建、公理、依赖闭包、分层检查报告 |
| M08-12 | 路线可行性 | `Audit/Month08.md` 月末审计 |

没有提交证据的项目不标记为通过。

---

## 九、本月结束后的决策

月末审计须对本月涉及的 Gate 给出「通过 / 未通过 / 未到达」（V2.0 §5），并作出以下三项判断。

**D8-A 张量谱路线（Gate B）。** 是否已理解并建立可独立复现的张量谱测量？通过：进入第九个月局部整除研究。部分通过：缩小定义范围，继续研究。未通过：暂停相关代码扩展，继续理论审查。

**D8-B 素数超额路线（Gate A）。** 是否已得到严格且足够强的素数超额命题？通过：进入后续算术张量构造。部分通过：明确缺失的误差控制与参数条件。未通过：暂停依赖该结论的张量构造，保留条件化陈述。

**D8-C 增益比较路线（预备 Gate D）。** 是否已确定同一数学对象上的上下界接口？通过：第九个月研究 Frobenius / Dwork 如何影响该对象。部分通过：保留抽象接口，继续寻找具体构造。未通过：重新设计增益对象，不继续堆积形式化代码。

V2.0 月末停止规则适用：同一 Gate 连续两个月未通过且无新的数学输入时，资源转向其他主线。

---

## 十、本月最终目标

1. 真正理解外部算术张量证明的主要数学结构；
2. 建立独立的张量谱基础模型；
3. 明确非临界零点与素数超额之间的严格联系；
4. 建立抽象算术增益比较定理；
5. 明确第九个月是否具备继续研究 Frobenius / Dwork 的数学条件。

本月不以 Lean 文件数量、代码行数或编译任务数量作为主要成绩。本月要回答的是：

\[
\boxed{\text{是否已经找到一个可独立定义、可严格测量、可建立上下界的算术张量对象？}}
\]

答案是否定的，就及时调整路线，而不是继续扩大项目规模。

**三条执行约束。**

1. **先审计，后复现。** 第 1 周没有完成证明依赖图，就不开始张量谱代码。
2. **解析数论与 Lean 分开验收。** 第 3 周即使建立了 Lean 接口，也不代表已证明素数超额。
3. **抽象矛盾与具体矛盾分开。** 第 4 周的比较定理只是逻辑框架；真正的难点是为同一个 \(G(T)\) 构造有效的上界和下界。

## 十一、边界声明

- 黎曼猜想仍未由本项目证明。本月任何结果都不构成 RH、Weil 正性或显式公式的证明，不声称「谱 = 零点」。
- \(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- 外部 `openai/math` 的结论（包括 Dedekind ζ 的扩展 RH）是外部声称，本项目未复核。
- 每周结束停止，等待独立审核；第 1 周审核通过后才启动第 2 周。
