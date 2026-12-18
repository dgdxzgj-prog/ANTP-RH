# 第五个月第 4 周周报：收敛、正则化、Archimedean 通道与月末审计

日期：2026-12-18（**提前启动**；计划周期 2027-04-11 – 04-19）。第 3 周审核评 A−、通过，并允许启动第 4 周。  
任务单：`Research/MonthlyPlans/Month05_Week04.md`。  
状态：**独立审核评 A−（研究成果通过；月度贡献按整体 B+ 评定）。第五个月月末最终评级 B+，正式通过，允许冻结**（见 `Audit/Month05.md` §8、§10）。第六个月未启动，先提交路线重设计计划。

本周成果是有限维散射矩阵模型的收敛 / 不收敛定理和一个 Archimedean 通道候选，不是 RH 的证明。散射模型没有导出 \(\zeta\) 或 \(\xi\)；本月与 \(\zeta\) 的严格连接只有第 2 周实轴 \(\beta>1\) 上的 Dirichlet 级数与 Euler 乘积。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `2e5226a0564b21aa51c97e3bf315d2802d8594a4` |
| CI | [run 50291989175](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50291989175)（`2e5226a`，success；日志含 `axioms OK (175 declarations, standard three only)` 与 `constants scanned: 342; with non-standard axioms: 0`） |
| 干净工作树日志 | `Research/WeeklyReports/Month05/Week04-verify.log`，首行 `commit: 2e5226a…` |
| 公理 | `scripts/Month05Axioms.lean`：175 个定理（W1 51 + W2 41 + W3 55 + W4 28），均只依赖三项标准公理 |
| 全常量扫描 | `scripts/Month05AxiomsAll.lean`：`BostConnes` 102、`ArithmeticHamiltonian` 91、`LocalScattering` 54、`PrimeScattering` 35、`GlobalScattering` 48、`ArchimedeanChannel` 12，共 342，非标准公理 0。**范围**：只覆盖第五月六个模块 |
| `sorry` / `axiom` | 无 |
| 脚本检查 | 四个散射模块不引用 `riemannZeta`、`completedRiemannZeta`、L 级数、零点、`spectrum`；`gaussianC`、`archZeta`、`archS` 的定义体中不出现 `Gamma`（`sed` 抽取，抽取结果非空才判定通过） |

## 2. 第 3 周审核遗留项

| 编号 | 处理 |
|---|---|
| R1 有限维散射矩阵模型，不是完整散射理论 | `LocalScattering.lean` docstring 写明：未构造散射对 \((H,H_0)\)、波算子、渐近完备性；`Research/PrimeScattering.md` 开头同样声明 |
| R2 方案 A 与 B 不能互相替代 | `PrimeScattering.lean`、`GlobalScattering.lean` docstring；`Research/PrimeScattering.md` §6 分开处理，不混用极限空间 |
| R3 \(\det=1\) 是研究障碍（P26） | P26 保持开放并更新；对数行列式路线对 Cayley 模型恒为 0（§6.3 路线 2） |
| R4 先研究原始乘积为什么不收敛 | §3 W4-T2 |
| R5 四条路线比较，定义 / 拓扑 / 唯一性 | `Research/PrimeScattering.md` §6.3 |
| R6 Gamma 因子独立推导 | §3 W4-T5；脚本检查 |
| R7 有限维酉性不当作极限酉性 | `tendsto_orderedProd_unitary` 中极限的酉性由 `isClosed_unitary` 证明，且只在极限存在时成立 |

## 3. 任务完成情况

| 编号 | 内容 | 结果 |
|---|---|---|
| W4-T1 | 有序乘积收敛 | `GlobalScattering.lean :: cauchySeq_orderedProd`（赋范环，部分积有界 + \(\sum\|a_n-1\|<\infty\) ⇒ Cauchy，不用交换性）、`tendsto_orderedProd_unitary`（固定 \(n\times n\)、\(L^2\) 算子范数：极限存在、酉、\(\det\) 收敛）。**只证了固定 \(t\) 的逐点版本**；计划中的「紧集一致」未做 |
| W4-T2 | 原始乘积为什么不收敛 | `localS_criticalLine`（显式形式）、`tendsto_localS_criticalLine`（\(S_p\to-I\)，\(t\ne0\)）、`not_tendsto_localSchemeA`（原始有序乘积对任何 \(L\) 都不收敛）。原因：\(\|K_p\|\sim\log p\)，Cayley 变换把大生成元送到 \(-I\) 附近 |
| W4-T3 | 归一化能否挽救 | `not_summable_localS_zero_one`（非对角元 \(2|t|/g\) 在素数上不可和，经 `cayleyDen_log_le` 与 Mathlib `not_summable_one_div_on_primes`）、`not_summable_diagonal_mul_localS`、`not_summable_norm_diagonal_mul_localS_sub_one`（任何对角酉归一化，含 \(-S_p\)，都使 \(\sum_p\|D_pS_p-I\|=\infty\)）。正面对照：`tendsto_orderedProd_cayleyS`（生成元可和时收敛） |
| W4-T4 | 四条路线比较、方案 B 障碍、标量对数展开 | `Research/PrimeScattering.md` §6.3、§6.4（文档；手算部分逐条标注） |
| W4-T5 | Archimedean 通道 | `ArchimedeanChannel.lean :: gaussianC`（**输入**）、`archZeta`（\(2\int_0^\infty x^{s-1}e^{-\pi x^2}dx\)，无 \(\Gamma\)）、`archZeta_eq_Gammaℝ`（\(\operatorname{Re}s>0\) 时算得 \(=\Gamma_{\mathbb R}(s)\)）、`archZeta_conj`（由积分）、`archS`、`norm_archS_criticalLine`、`archS_eq_Gammaℝ_div`、`norm_archS_mul_eulerRatioProduct` |
| W4-T6 | 月末审计 | `Audit/Month05.md` |
| W4-T7 | 工程 | 根导入六个模块；`verify_month05.sh` 覆盖六个模块；调研 `#check` 新增 19 项；公理清单 175 项 |

模块名：计划原定 `ScatteringDeterminant.lean`。本周的正则化行列式结论是障碍报告（没有代码），所以模块按内容命名为 `ArchimedeanChannel.lean`（任务单 §1 已说明）。

## 4. 主要发现

1. **原始局部乘积不收敛，且原因清楚**（Lean）：\(S_p\to-I\)；沿素数子列 \(P_{q-1}^*P_q=S_q\)，若收敛则 \(S_q\to I\)，矛盾。
2. **归一化不能廉价地挽救**：对角归一化不绝对收敛（Lean）；与 \(t\) 无关的一般酉归一化在两个不同 \(t\) 上不可能都绝对收敛（手算）；依赖 \(t\) 的归一化没有唯一性（\(U_p=S_p^{-1}\) 使一切平凡）。条件收敛未判定（P27）。
3. **四条路线中只采用 Archimedean 因子**。对数行列式：Cayley 模型恒为 0；标量模型的 \(k=1,2\) 项在临界线上不绝对可和（手算，用到素数定理），自然的抵消项需要素数 zeta 函数的延拓，而它的奇点来自 \(\zeta\) 的零点与极点（文献，待核对）——采用它就等于把 \(\zeta\) 写回模型。正则化乘积：方案 A 维数固定，问题在极限而非行列式。
4. **方案 B**：von Neumann 无限张量积的充分条件对 \(\pm S_p\) 和任意参考向量都不成立（手算：\(\operatorname{Re}(1-\langle\xi,-S_p\xi\rangle)=2/g\)）。这是一种构造的障碍，不是不存在性定理（P28）。
5. **\(\Gamma_{\mathbb R}\) 是计算结果，Gaussian 是输入**。换测试函数会改变局部积分；Gaussian 的 Fourier 自对偶性是 Tate 的选择，不是本项目导出的唯一选择。
6. **阶段性关键问题**：对本月的模型，「不预先写入 \(\xi\) 而导出谱行列式」的答案是否定的。按研发方案，这条路线需要重新设计；这是对本月模型的结论，不是不可能性定理。

## 5. 没有做、也不声称的内容

- 没有导出 \(\zeta\)、\(\xi\)；`archS · eulerRatioProduct` 的模 1（有限 \(N\)）不涉及与完备 zeta 函数的任何等式，\(N\to\infty\) 未讨论。
- \(\det\equiv1\) 的 Cayley 模型不被包装为导出了任何 \(L\) 函数。
- 有限维部分积的酉性不代替极限酉性；极限酉性只对可和情形（`tendsto_orderedProd_unitary`）成立。
- 没有紧集一致收敛、条件收敛、迹类、Fredholm 行列式、无限张量积。
- 没有零点、谱、RH、Weil 正性、显式公式的任何陈述。
- 「手算」与「文献」部分（§6.3、§6.4 中标注的）未形式化。

## 6. 台账

- `Research/PrimeScattering.md` §6（新增）。
- `Research/OpenProblems.md`：P26 更新（仍开放）；新增 P27（条件收敛 / 有原则的正则化）、P28（方案 B 无限张量积）。
- `Research/Definitions/Month05_BostConnes.md`、`Research/ProofDependencies/Month05.md`：第 4 周节。
- `Audit/Month05.md`（月末审计，新建）。
- `RESEARCH_LOG.md`、`process.md`、`PROJECT_STATUS.md`；第 3 周周报状态更新为「A−，通过」。

## 7. 下一步

停止，等待独立审核（第 4 周与月末审计）。第六个月不自动启动；月末审计 §8 建议第六月重新设计路线，由审核决定。
