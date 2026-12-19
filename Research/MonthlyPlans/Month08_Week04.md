# 第八个月第 4 周任务单：抽象算术增益与矛盾定理

依据：[`Month08.md`](Month08.md) §五；第 3 周审核 B+、有条件通过（[`Audit/Month08_Week03.md`](../../Audit/Month08_Week03.md)）。

**日期。**

- 实际执行日期：2026-12-19。
- 原计划周期：2027-07-10 至 2027-07-18（第八个月 2027-06-19 至 2027-07-18）。
- 本周与前三周一样提前启动。Git 提交时间是实际执行时间。

## 0. 审核条件的对应

第 3 周审核（审核八）的必查清单，以及审核四对第 4 周方向的要求：

| 审核要求 | 本周处理 |
|---|---|
| 八.1 修正正密度证明 | 在 `PrimeExcess.md` 中重写。新的块引理 3.3（§3.3）固定 \(T\)、变化 \(u\)，常数对振幅比例与相位一致；原命题 E 撤回（§3.7），由条件化的命题 E′ 取代（§3.4） |
| 八.2 命题 E 的参数量词 | 命题 E′ 写出完整的量词次序：\(\delta\)、\(\rho_0\)、\(E_0=E_c(\rho_0)\)、\(c\)、\(S\)、\(L_1,\tau,\ell\)、\(T\)，并给出误差约束 \(E_0>-\tfrac12+5\delta\)（§3.4） |
| 八.3 正则区间族 | 命题 S（§3.5）给出区间数、对数长度和 `Smoothed` 的条件，条件化于 H1(ℚ)。**不声称已复现外部 `Selects`**：从 `Smoothed` 到 `BandExcess` 还需要外部 `RoundStatement`（未复核） |
| 八.4 Landau 与 Gaussian 分开 | `PrimeExcess.md` §2.5 分列：Landau 路线只给频繁振荡（文献）；Gaussian 路线条件化于 H1(ℚ) |
| 八.5 命题 E 暂不接入 Lean | 本周 Lean 只有张量层的抽象接口，不含任何素数、零点或 ζ。命题 E′ 与命题 S 都不作为增益下界或上界的输入 |
| 四 抽象接口与矛盾逻辑为主 | 本周交付的是逻辑接口与条件审查；具体算术上界或下界在 Gate D 中标「未到达」 |
| 四 桥梁不成立时调整路线 | 月末审计 D8-C 写明桥梁（素数超额 ⇒ 增益上界）的现状和路线判断 |
| 三 审计边界 | 周报与月末审计写明：构建、公理与 CI 的成功是本项目自己的工程证据，审核者未独立重跑 |

## 1. 范围

- 增益对象以第 1 周机械核对过的外部定义为准（`ClaimInventory.md` 增益条目；`IndependentVerification.md` §3、§5），只取其**形状**：\(G=(J(T^+)-H(T)-B)/n\)。不复制外部代码，不导入；外部的价格公理（`ColdPrice` 的结构体字段）本周不形式化。
- 本周的 \(G\) 与第七个月的 \(\Delta I\)、\(e\) 不是同一个对象，二者之间不假定任何映射。外部 gain 是几何张量价格之差，不是 von Neumann 熵。
- 不构造任何价格、任何张量、任何具体上界或下界。

## 2. 任务

| 任务 | 内容 | 交付 |
|---|---|---|
| W08-13 | 统一增益对象：\(T\) 的类型、\(T^+\) 的构造、\(q\) 的条件、\(H/J\) 的定义域与值域、\(B\) 的成本含义、归一化、\(n=0\) 的约定 | `Research/External/OpenAIMath/GainComparison.md` §1 |
| W08-14 | 上下界接口：各自的假设清单、参数范围、量词结构，以及与外部 `critical_line_of_comparison` 的逐步对应 | 同上 §2–§3 |
| W08-15 | `ATNP/Tensor/ArithmeticGain.lean`、`ATNP/Tensor/GainContradiction.lean`（张量层，只导入 Mathlib 与前者） | 见 §3 |
| W08-16 | 条件审查：\(G\) 可为负、\(n=0\)、退化张量、\(q\) 的条件、量词次序、下界是否暗用目标结论、参数相容性；块引理的数值合理性检查（可选，标准库） | `GainComparison.md` §4；`Research/Experiments/Month08/Week04/` |
| 工程 | `verify_month08.sh`、`Month08Axioms.lean`、`Month08AxiomsAll.lean`、`Month08DependencyAudit.lean` 扩充；增益层审计（不含 ζ；`GainContradiction` 在 ATNP 内只允许导入 `ArithmeticGain`）；`scripts/Month08Week03.sha256`；月末冻结清单 `scripts/Month08Final.sha256` | `Week04-verify.log` |
| 周报与月末审计 | `Research/WeeklyReports/Month08/Week04.md`；`Audit/Month08.md` | — |

## 3. 形式化范围（固定）

**定义**：`normalizedGain`、`configGain`；`UpperBound`、`LowerBound`；审查用的弱化接口 `SwappedLowerBound`、`FrequentLowerBound`、`UnconditionalUpperBound`；审查模型 `reviewGain`。

**必做定理**：

1. 逐点矛盾：\(g\le U\)、\(L\le g\)、\(U<L\) ⇒ 矛盾。
2. 量词版本：`UpperBound`、`LowerBound` 与频繁超额 ⇒ 矛盾；等价地，两个界推出超额最终不成立。
3. `configGain` 上的同一陈述（价格对 \(x=(H,J)\)）。
4. 条件审查的具体实例：交换下界中 \(c\) 与 \(R\) 的次序、下界只频繁成立、上下界用不同的可容许集，这三种弱化下三个假设可以同时成立；不用超额的上界与下界不相容；没有超额时两个界可以同时成立。
5. 归一化的基本性质：\(n=0\) 时为 0；与上下界的乘法等价（\(n>0\)）；负值的刻画；对 \(B\) 的单调性；平移与缩放。

**不做**：价格公理；张量构造；任何具体上界或下界；素数超额、零点、ζ；命题 E′、命题 S、引理 3.2、引理 3.3 的形式化（P44）。

## 4. 验收

见 `Month08.md` §5.3。另加：`lake build` 通过；新模块零警告；新声明只依赖标准三公理；增益层闭包不含 ζ、L 级数、`ATNP.Weil`、`ATNP.Physics`、`BostConnes*`、`ATNP.NumberTheory`；verify 脚本在独立 worktree 上首行为 `commit: <sha>`；CI 成功。**抽象矛盾不代替具体矛盾**：Lean 中没有任何定理断言某个具体增益的上界或下界。
