# ATNP-RH 第五个月第 4 周任务单（按第 3 周审核修订）：收敛、正则化、Archimedean 通道与月末审计

版本 1.0 · 2026年12月18日（第 3 周审核评 A−、通过，并允许启动第 4 周；**提前启动**）  
周期：2027-04-11 – 04-19  
依据：[`第五个月开发计划.md`](../../第五个月开发计划.md) §5 第 4 周、§8；第 3 周审核意见（用户粘贴）。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。**完成后停止，等待独立审核。**

## 0. 第 3 周审核意见与本周约束

| 编号 | 审核意见 | 处理 |
|---|---|---|
| R1（P1） | 当前是有限维散射矩阵模型，不是完整散射理论（无散射对、波算子、渐近完备性） | 模块 docstring 与文档统一称「有限维散射矩阵模型」；`LocalScattering.lean` 说明中写明未构造的对象 |
| R2（P1） | 方案 A 与方案 B 不能互相替代 | `PrimeScattering.lean` docstring 与 `Research/PrimeScattering.md` 写明；极限分别处理 |
| R3（P1） | \(\det=1\) 是明确的研究障碍（P26） | P26 保持开放；本周的对数行列式分析单独写明 Cayley 模型无可正则化的内容 |
| R4 | 收敛预警正式纳入任务；先研究原始乘积为什么不收敛，再决定是否正则化 | W4-T2、W4-T3 |
| R5 | 比较四条路线：归一化乘积、对数行列式、正则化乘积、Archimedean 因子；每种正则化给出定义、收敛拓扑、唯一性条件；不得为得到 \(\xi\) 反向设计 | W4-T4 |
| R6 | Gamma 因子必须独立推导，不能写入定义 | W4-T5；脚本检查定义中不出现 `Gamma` |
| R7 | 不得把有限维酉性当作无限维极限酉性 | 极限酉性只在极限存在时、由酉群闭性证明 |

## 1. 任务

Lean 模块：`ATNP/Physics/GlobalScattering.lean`（导入 `PrimeScattering`）、`ATNP/Physics/ArchimedeanChannel.lean`（导入 `PrimeScattering`）。计划原定名 `ScatteringDeterminant.lean`：本周正则化行列式的结论是障碍报告（没有代码），故改名为按内容命名的 `ArchimedeanChannel.lean`。

| 编号 | 内容 | 预期声明（名称以实现为准） | 优先级 |
|---|---|---|---|
| W4-T1 | 有序乘积收敛定理（自证，不用交换性）：赋范环中部分积有界且 \(\sum\|a_n-1\|<\infty\) ⇒ Cauchy；固定维数酉矩阵、\(L^2\) 算子范数：极限存在、酉、\(\det\) 收敛 | `cauchySeq_orderedProd`、`tendsto_orderedProd_unitary` | P2（A− 条件） |
| W4-T2 | 原始乘积为什么不收敛：Cayley 通道 \(S_p(\tfrac12+it)\to-I\)；原始有序乘积无极限（\(t\ne0\)） | `tendsto_localS_criticalLine`、`not_tendsto_localSchemeA` | P2 |
| W4-T3 | 归一化能否挽救：非对角元在素数上不可和；任何对角酉归一化（含 \(S_p\mapsto-S_p\)）下 \(\sum_p\|D_pS_p-I\|=\infty\)。正面对照：生成元可和的 Cayley 通道收敛 | `not_summable_localS_zero_one`、`not_summable_norm_diagonal_mul_localS_sub_one`、`tendsto_orderedProd_cayleyS` | P2 |
| W4-T4 | 四条路线比较（文档）：定义、拓扑、唯一性条件、为何本周不采用；方案 B 极限的障碍报告；标量通道对数展开 | `Research/PrimeScattering.md` §6 | P2 |
| W4-T5 | Archimedean 通道：Gaussian 局部 zeta 积分（Gaussian 为输入），计算得 \(\Gamma_{\mathbb R}(s)\)；共轭对称来自积分；\(S_\infty\) 临界线上模 1 | `archZeta`、`archZeta_eq_Gammaℝ`、`archZeta_conj`、`norm_archS_criticalLine` | P2 |
| W4-T6 | 月末审计 `Audit/Month05.md`（全常量扫描、四周证据、对照 §3、§8） | — | 必需 |
| W4-T7 | 工程：导入、`verify_month05.sh`、公理清单、全常量扫描（六个模块）、CI、日志、周报、台账 | — | P0 |

## 2. 验收标准（纳入审核建议）

- 原始乘积不收敛须有 Lean 定理，或明确标注为手算。
- P25（方案 B 一般行列式）、P26（不输入 Euler 因子而行列式携带算术信息）在月末审计中给出状态，不得因本周工作而改写为已解决。
- 正则化若不采用，写明原因；若采用，给出定义、拓扑、唯一性条件。
- Archimedean 定义中不出现 \(\Gamma\)；Gaussian 的选取写为输入。

## 3. 边界

- 不把 \(\zeta\)、\(\xi\) 写进任何定义；不为得到 \(\xi\) 设计正则化。
- 有限维部分积的酉性不代替极限的酉性。
- 不讨论零点、谱；不涉及 RH。
