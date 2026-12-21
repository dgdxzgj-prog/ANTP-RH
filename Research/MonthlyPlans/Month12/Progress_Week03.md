# 第十二个月第三周进度：K1 严格界、`RoundStatement` 有限路线与第 6、7 项、年度验收准备

| 项 | 内容 |
|---|---|
| 周期 | 计划 2027-02-03—02-09；实际 2026-12-21 执行（用户指令「请根据审核意见启动第三周的研究」），待审核 |
| 依据 | 第二周审核 [`Audit/Month12_Week02.md`](../../../Audit/Month12_Week02.md)（B+，有条件通过）；任务单 [`Week03_Tasks.md`](Week03_Tasks.md)（开工前写定，未改动） |
| 前置 | 第二周提交 `07636bc`，CI [run 50770998619](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50770998619) success（本周补记） |
| Lean | **无改动**。「Lean 目标」只以文字形式写在文档中，未编译。Mathlib 声明在仓库外临时文件 `#check` / `#print axioms`，不提交 |

RH 未由本项目证明。

## 1. 审核条件的落实（T1，先做）

| 审核要求 | 改在哪里 | 内容 |
|---|---|---|
| K1 严格数值界 | `R8_Reductions.md` §2 K1 引理 M 第 5′ 步（新增）；§2 表 K1 行；§13 (g) | (M5) 右端各项系数为正，只需对数的有理上界。\(\log\frac{1+u}{1-u}=2\sum u^{2k+1}/(2k+1)\)（Mathlib `Real.hasSum_log_sub_log_of_abs_lt_one`），前 \(K\) 项加余项 \(\frac{2u^{2K+1}}{(2K+1)(1-u^2)}\)，对 \(u=\frac13,\frac15,\frac19,\frac1{13},\frac1{21},\frac1{25}\) 各给有理上界；合成 \(\ell_2,\dots,\ell_{13}\)；得 \(c\le c^+=\frac{2120355253}{2145000000}\)，\(0.9886-c^+=\frac{191747}{2145000000}>0\)；窗口常数 \(\le\frac{7238960173}{2145000000}<3.38\)。只用有理数运算，可手工复核；脚本 (g) 用 `fractions.Fraction` 精确复算（机械复核，不替代论证）。原 50 位十进制计算降为交叉检查 |
| 命题 8 例子边界 | `R8_Reductions.md` §10「例（审核后补边界）」 | 写明 \(M\ge2\)、\(Q\ge2\)；\(n_0=0\) 时 \(\lvert a_0\rvert\le Q^{1/2}<Q\) 且 \(Q\mid a_0\) 故 \(a_0=0\)；\(\lvert n_0\rvert\ge1\) 时才取 \(\log\lvert n_0\rvert\) |
| 审核状态与外部输入边界同步 | `R8_Reductions.md` 表头「审核」行、§0「逐条审核状态」段；`PROJECT_STATUS.md` 第二、三周条目 | 「数学审核基本通过、少数条件待补」；两项待补已补、待复核；推论 5 依赖未复核的 RH 下 Schoenfeld 估计（外部文献输入）；注 6 的三项前提；命题 3 的 \(b_3\) 不显式、不当作已知数值 |

## 2. 任务完成情况

| 任务 | 状态 | 交付物 |
|---|---|---|
| T1 审核条件 | **完成（待复核）** | 见 §1 |
| T2 `RoundStatement` 第 6、7 项与有限路线 | **完成（待审核）** | [`RoundStatement_FormalizationPrep.md`](../../External/OpenAIMath/RoundStatement_FormalizationPrep.md) §6.1–6.5、§7 |
| T3 年度验收准备 | **完成（准备材料）** | [`AnnualReview_Prep.md`](AnnualReview_Prep.md) |
| T4 工程 | **完成** | 本文件；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md`；冻结清单核对；提交与 CI |

## 3. 主要结果

### 3.1 有限计数路线的等价性（§6.2）

结论：**有限版本不改变概率模型、不改变任何参数、不引入新的误差项，(P) 各条不变。**逐项：
- **F-0 概率模型**：\(P(a)=\prod_j\pi_j(a_j)\)，\(\pi_j\) 照第 2 步，逐点等于测度路线中 `Measure.pi` 的单点质量；权重是实数，不是均匀计数。
- **F-1 独立性**：以乘积分解恒等式（`Finset.prod_univ_sum`）表达；测度证明只在指数矩分解与边缘期望两处用到独立性，二者都是该恒等式的特例。
- **F-2 单变量 Hoeffding 引理**（缺口 G8）：建议 HL-a——陈述为有限和，证明内部把权重作为 `PMF` 并调用 Mathlib `ProbabilityTheory.mgf_le_of_mem_Icc_of_integral_eq_zero`（仓库外 `#print axioms`：三项标准公理），再用 `PMF.integral_eq_sum` 化为有限和；备选 HL-b 完全不用测度（凸性 + Taylor）。参数 \(M^2/4\) 与 §5.4 相同。
- **F-3 尾界**：Chernoff 型有限和推导得 \(\exp(-2\varepsilon^2/(nM^2))\)，与 Mathlib 测度版在参数 \(nM^2/4\) 下的界相同，代入后即 \(e^{-b^{92}/2}\)。
- **F-4 并集界与存在性**：有限和 + `Finset.exists_lt_of_sum_lt`。
- **F-5 引理 D**：按审核五项前提逐条对照。结论逐字相同，找到的 \(\eta\) 是 \(I\) 中的精确点；网格间距 \(h=(\lvert I\rvert-\Lambda^+)/(T_0+1)\) 由 (F9′) 的余量**定义**，不新增参数条件；网格只用于找一个好点，不近似任何连续量，所以没有 Lipschitz 误差。
- **F-6 网**：每个长 \(\delta'\) 的闭小段选一点；覆盖半径 \(\delta'\)、点数 \(\le\frac{2\log b}{\delta'}+1\) 均与原证明相同；写出了连续参数 \(\tau\) 到网点的显式映射（含 \(\tau=\log b\) 的端点情形）；第 7 步的误差项与 (F12) 不变。

### 3.2 引理表、模块与风险（§6.3–6.5）

- 「引理—假设—结论—Lean 目标—依赖」表 19 条（RS-Dist 改为 RS-FinProb，新增 RS-HL，RS-H 改为有限形式），拓扑序无循环。**如实登记**：辅助定义（`ParamConds`、`cell`、`Score` 等）只有数学定义，未写成类型精确的定义；本表不是「每条引理已有可直接编译的完整陈述」。
- 模块拆分 9 个（拟用 `ATNP/Round/`，未创建），粗估 2300–4750 行（未用历史数据校准，不是承诺）；G1–G8 的处理方案；风险 K-1–K-9。
- §7 不做事项。

### 3.3 年度验收准备

`AnnualReview_Prep.md`：L0–L4、Gate A–E、四选一结论的定义位置；第一至第十二个月来源清单；工程审计清单（CI 现状、本地 `lake build` 方案、19 个 Python 脚本与 7 个 verify 脚本的存在与语法检查，**未运行**）；`OpenProblems.md` 开放条目的初步分类（项目方，第四周逐条复核；P55、P56 状态待确认）；Gate A–E 的已有月度判定位置（不给年度判定）。

## 4. 证据类型（分列）

| 类型 | 内容 |
|---|---|
| 手写证明（待复核 / 待审核） | 引理 M 第 5′ 步（有理上界）；命题 8 例的边界；§6.2 有限路线 F-0–F-6 |
| 有理数精确计算（机械复核） | `r8_reductions_check.py` (g)：`fractions.Fraction`，无舍入；全脚本 (a)–(g) 0 失败 |
| 本项目机械核对 | 仓库外 `#check` / `#print axioms`：`Real.hasSum_log_sub_log_of_abs_lt_one`、`ProbabilityTheory.mgf_le_of_mem_Icc_of_integral_eq_zero`（均三项标准公理）、`taylor_mean_remainder_lagrange`、`Finset.prod_univ_sum`、`Finset.exists_lt_of_sum_lt`、`convexOn_exp`、`PMF.integral_eq_sum`、`Real.exp_sum` 等；脚本 `py_compile` |
| 外部文献，本项目未复核 | 推论 5 所用 Schoenfeld (1976) Theorem 10（未变） |
| 外部声称，本项目未复核 | 外部 `openai/math` 的数学结论；外部 gain 是几何张量价格之差，不是 von Neumann 熵 |

## 5. 工程

| 提交 | 内容 | CI |
|---|---|---|
| `07636bc` | 第二周交付物 | [run 50770998619](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50770998619) success（本周补记） |
| 本周提交 | 第三周交付物 | 提交后由下一次提交补记 |

冻结清单 29 + 4 + 8 `sha256sum -c` 全部 OK。未提交 `Audit/week01_review_og.jpg` 与任何 PDF。

## 6. 与计划的偏差

- 日期压缩：计划 2027-02-03—02-09，实际 2026-12-21。
- 按审核，第三周原计划的 R8 部分（R8-B、反向审计，仅在 Gate 有候选时）不适用；`R8_Reductions.md` 只做审核条件，其余 15% 转入年度验收准备。
- 无其他偏差。未启动 R8 新候选，未研究 P63，无 Lean。

## 7. 需要审核决定的事项

1. K1 第 5′ 步与命题 8 例的边界是否满足条件；满足则 `R8_Reductions.md` 的命题 2、命题 8 可否关闭（推论 5 仍为条件性）。
2. 有限路线等价性论证（§6.2）是否通过；F-2 采用 HL-a（测度只在单条引理证明内部）是否符合「有限计数为主线」的决定，还是须走 HL-b。
3. 引理表的完整度是否足以作为下一阶段申请形式化的依据，还是须先把辅助定义写成类型精确的形式。
4. `AnnualReview_Prep.md` §4 的初步分类与 §3 的脚本处理方式是否作为第四周的工作底稿。

不声称 RH、Weil 正性或「谱 = 零点」；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
