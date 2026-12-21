# 第十二个月第二周进度：审核后修订、`R8_Reductions.md`、`RoundStatement` 准备（第二部分）

| 项 | 内容 |
|---|---|
| 周期 | 计划 2027-01-27—02-02；实际 2026-12-21 执行（用户指令「请根据审核意见启动下一周的研发」），待审核 |
| 依据 | 第一周审核 [`Audit/Month12_Week01.md`](../../../Audit/Month12_Week01.md)（B+，有条件通过；Gate M12-E 批准无候选通过）；任务单 [`Week02_Tasks.md`](Week02_Tasks.md)（开工前写定，未改动） |
| 前置 | 第一周提交 `3fc5a59`，CI [run 50765208224](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50765208224) success（本周补记） |
| Lean | **无改动**（D3）。Mathlib 声明用仓库外临时文件 `#check`，不提交 |

RH 未由本项目证明。

## 1. 开工前五项修订（审核要求，T0）

| # | 审核要求 | 改在哪里 |
|---|---|---|
| 1 | 命题 7(a)：「次数互异 ⇒ 商为首项系数之积」不对 | `R8_Intake.md` §3 表「非零性」行改为：次数**恰为** \(0,\dots,D-1\) 时商为首项系数之积；一般互异次数时商通常是非常数对称多项式，\(\Delta\ne0\) 时只有 \(\lvert S(x)\rvert\ge1\)。`R8_Reductions.md` §9.1 第 3、4 条给出证明与反例 \(\varphi_1=1,\varphi_2=x^2\)（商 \(x_1+x_2\)），段末「审核后改正」；脚本 (c) 核对反例 |
| 2 | 注 6 写明 R8 的渐近量词 | `R8_Intake.md` §0 第 5 条、§2.6「审核后改正（量词）」：只得到 RH ⟺ \(\exists J_0\,\forall J\ge J_0\,T(J)\)（审核原文照录）；`R8_Reductions.md` §8 给出完整论证，并说明固定 \(J\) 不行的原因（命题 S 的门槛 \(J_1\) 依赖于零点 \(\rho_0\)） |
| 3 | Mertens 常数、素数定理、von Koch 补出处 | `R8_Reductions.md` §2 集中列 K1–K7，分三档。K1 Mertens 型估计改为**自包含证明**（引理 M：\(\log x-1-c\le S(x)\le\log x+\log4\)，\(c<0.9886\)；用 Legendre 公式与 Mathlib `Chebyshev.theta_le_log4_mul_x`）；K2 素数定理改用 **Mathlib 定理** `Chebyshev.tendsto_theta_div_atTop`（只依赖标准公理）+ 自包含的一致窗口估计 K2′；K3 von Koch 型估计（RH 下）记为**外部文献，本项目未复核**：Schoenfeld (1976) Theorem 10（未逐页核对），只用于以 RH 为假设的推论 5。`R8_Intake.md` 命题 2、命题 3、推论 5 处加指引 |
| 4 | 广义 Vandermonde 的局部赋值限定 | `R8_Intake.md` §3 表「归约」行；`R8_Reductions.md` §9.2「限定（审核后）」：\(v_{p_i}(\Delta)=k_1+v_{p_i}(V(p))+v_{p_i}(s)\)，行因子只保证 \(v_{p_i}\ge k_1\)；其他节点之差的偶然整除另行分析，不算作行因子付费 |
| 5 | 补记 `3fc5a59` 的 CI | [run 50765208224](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50765208224) success：本文件表头与 §5、`Audit/Month12_Week01.md` §九、`PROJECT_STATUS.md` |

另按审核：归档 `Audit/Month12_Week01.md`（要点，非逐字）；S-2 改记为「未解决的数学障碍」（`R8_Intake.md` §0 表、§4 末段，`R8_Reductions.md` §10）；Gate 在 `R8_Intake.md` 标为已批准；中等长度 \(H\) 登记为 `Research/OpenProblems.md` **P63（冻结）**。

## 2. 任务完成情况

| 任务 | 状态 | 交付物 |
|---|---|---|
| T0 五项修订 | **完成** | 见 §1 |
| T1 `R8_Reductions.md` | **完成（待审核）**；§0 无「不完整」项 | [`R8_Reductions.md`](R8_Reductions.md)；数值核对 `Experiments/Month12/r8_reductions_check.py` |
| T2 `RoundStatement` 准备第 3、4 条 | **完成**；第 6、7 条按计划留到第三周 | [`RoundStatement_FormalizationPrep.md`](../../External/OpenAIMath/RoundStatement_FormalizationPrep.md) §3、§4 |
| T3 工程 | **完成** | 本文件；`OpenProblems.md` P63；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md`；冻结清单核对；提交与 CI |

## 3. 主要结果

### 3.1 `R8_Reductions.md`（手写证明，待审核）

按任务单的完整性规则（全部假设、每步依据、参数门槛三项俱全），§0 所列 12 条结论均写全：

- **引理 1**（素数位置模 \(B\) 分离）、**命题 2 / 推论 2′**（短 \(H\) 无条件成立；门槛显式：\(b\ge b_2=\max(q,e^{(B+1)/(2\kappa)+2})\)，\(J\ge2\)，条件 (C1)–(C7) 逐条验证）；窗口常数由引理 M 给出 \(1+c+\log4<3.38\)。
- **命题 3**（\(d\ne1\)）：显式余项 \(r(b)=2\beta_0+(2+B)\eta(X/b)+(2B+2)b/X\)，\(\eta(y)=\sup_{t\ge y}\lvert\theta(t)/t-1\rvert\)；一致性来自 \(\eta\) 单调且趋于 0；门槛 \(b_3(q,J)\) 存在但不显式（素数定理无显式余项）。
- **命题 4**（平均恒等式）、**推论 5**（以 RH 为假设；\(C_1=1+\frac1{2\pi}\)，\(b\ge2\)）、**注 6**（量词已改正）。
- **命题 7(a)(b)、8、9**：7(b) 用 K4（Rolle 型 Descartes 引理）与 K5（交错多项式被 \(V\) 整除）证明商为非零整数，**去掉了对 Schur 多项式恒等式的依赖**；命题 8 附 Siegel 型存在性的自包含证明（K6，抽屉原理）。

**与第一周的差异**（`R8_Reductions.md` §14）：两处改正（7(a) 表述、注 6 量词，均为审核指出）；7(b) 局部结论收窄；其余为补出处、显式化与去掉外部依赖。写证明时**没有发现第一周其余结论的错误**。

### 3.2 `RoundStatement` 准备（第 3、4 条）

- §3 Mathlib 依赖表：逐步对应声明，缺口 G1–G8。主要缺口：G1（十二条参数比较须逐条取对数）、G4（band 数据结构）、G5（测度路线：单坐标积分化为有限和）、G7（`BandExcess` 用有限和，须证与外部 `tsum` 一致）、G8（有限路线：Hoeffding 引理须自证或从测度版转回）。
- §4 中间引理清单 RS-P … RS-Main 共 18 条，拓扑序无循环，覆盖 `Month12.md` §五 第 4 条七项。RS-D、RS-Net 给出不用测度的有限替代写法，是形式化时的等价改写建议，**不改已审核手写证明**；是否采用在第三周 §6 决定。

## 4. 证据类型（分列）

| 类型 | 内容 |
|---|---|
| 手写证明（待审核） | `R8_Reductions.md` 引理 1、引理 M、K2′、K4–K7、命题 2–4、推论 2′、推论 5（以 RH 为假设）、注 6、命题 7–9 |
| Mathlib 定理（本项目机械核对类型与公理） | `Chebyshev.tendsto_theta_div_atTop`、`Chebyshev.theta_le_log4_mul_x`、`Nat.factorization_factorial`、`Nat.factorization_lcmUpto`、`exists_deriv_eq_zero`、`Fintype.exists_ne_map_eq_of_card_lt`；`RoundStatement` §3 列出的声明（仓库外 `#check`，mathlib `b19a33db`） |
| 数值核对（不是证明） | `r8_reductions_check.py` (a)–(f)，0 失败，约 3 秒。其中 (a) 是引理 M 证明所用的有限计算（50 位十进制），其余为样本 |
| 外部文献，本项目未复核 | K3：Schoenfeld (1976) Theorem 10（RH 下 \(\lvert\psi(x)-x\rvert<\frac1{8\pi}\sqrt x\log^2x\)，\(x\ge73.2\)），只用于推论 5 |
| 外部声称，本项目未复核 | 外部 `openai/math` 的 GB-3、GB-4 及其余数学结论；外部 gain 是几何张量价格之差，不是 von Neumann 熵 |

## 5. 工程

| 提交 | 内容 | CI |
|---|---|---|
| `3fc5a59` | 第一周交付物 | [run 50765208224](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50765208224) success（本周补记） |
| 本周提交 | 第二周交付物 | 提交后由下一次提交补记 |

冻结清单：`scripts/Month07Final.sha256`（29）、`Month08Final.sha256`（4）、`Month09Final.sha256`（8）`sha256sum -c` 全部 OK。未提交 `Audit/week01_review_og.jpg` 与任何 PDF。

## 6. 与计划的偏差

- 日期压缩：计划周期 2027-01-27—02-02，实际 2026-12-21 按用户指令执行。
- 时间分配：审核给第二、三周各 15% 于 `R8_Reductions.md`。本周已完成全文；第三周该部分只处理审核意见，其余时间转入年度验收准备（由审核确认）。
- 无其他偏差。中等长度 \(H\) 未研究；来源池未扩大；无 Lean。

## 7. 需要审核决定的事项

1. `R8_Reductions.md` 各条是否作为「完整手写证明」通过；命题 3 门槛非显式是否可接受。
2. 引理 M 替代文献 Mertens 常数后，命题 2 的门槛改为 \(b_2=\max(q,e^{(B+1)/(2\kappa)+2})\)，是否认可。
3. `RoundStatement` 形式化：测度路线与有限路线的取舍（第三周 §6 将给出建议）；RS-D、RS-Net 有限替代是否允许采用。
4. 第三周 `R8_Reductions.md` 的 15% 是否可转入年度验收准备。

不声称 RH、Weil 正性或「谱 = 零点」；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
