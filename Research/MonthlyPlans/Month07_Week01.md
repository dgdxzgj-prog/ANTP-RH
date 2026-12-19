# ATNP-RH 第七个月第 1 周任务单：有限维算术张量模型

版本 1.1 · 2026年12月19日（计划独立评审 A−、有条件通过，按评审修订后用户批准启动；**提前启动** 2026-12-19；评审归档 `Audit/Month07_Plan.md`）  
周期：2027-05-20 – 05-26（名义）  
依据：[`第七个月开发计划.md`](../../第七个月开发计划.md)（版本 1.1）§0、§4 第 1 周、§6 修正 1、2、5、6、§12；建议 A 第一周任务与验收标准；建议 B（外部参考）。  
状态：已执行（代码 `827f80e`，CI run 50457806820 success），周报 `Research/WeeklyReports/Month07/Week01.md`；停止，等待独立审核。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。不修改冻结模块（第四月 8、第五月 6、第六月 9 + 第 4 周 4）。**完成后停止，等待独立审核。**

## 1. 数学对象与约定

- \(P_N\)：前 \(N\) 个素数；\(M_N=\prod_{p\in P_N}p\)（无平方因子）。
- 主模型（\(d_p=p\)）：\(\mathcal H_p=\mathbb C[\mathbb Z/p]=\)`ZMod p → ℂ`，基 \(|a\rangle\)。\(\mathcal H_N=\bigotimes_p\mathcal H_p\)，指标类型 `(p : P_N) → ZMod p`。
- CRT：`ZMod.prodEquivPi`，\(\mathbb Z/M_N\simeq\prod_p\mathbb Z/p\)，\(k\mapsto(k\bmod p)_p\)。诱导基到基的酉同构 \(U_N:\ell^2(\mathbb Z/M_N)\to\mathcal H_N\)。
- 对照模型（\(d_p=2\)）：指标 `P_N → Fin 2`，与第五月 `piTensor`、第六月 `reducedState` 同型。
- 手算核对（\(M=6=2\cdot3\)）：\(0\mapsto(0,0)\)、\(1\mapsto(1,1)\)、\(2\mapsto(0,2)\)、\(3\mapsto(1,0)\)、\(4\mapsto(0,1)\)、\(5\mapsto(1,2)\)。
  - 区间态 \(L=2\)：\(|0\rangle+|1\rangle\mapsto|0,0\rangle+|1,1\rangle\)，单点约化态 \(\tfrac12 I_2\)（非纯），纠缠。
  - 互素指示 \(\{1,5\}\)：\(|1\rangle+|5\rangle\mapsto|1\rangle\otimes(|1\rangle+|2\rangle)\)，乘积态。
  - 观察（待证）：\(\gcd(k,M)=1\iff\forall p,\ k\not\equiv0\pmod p\)，所以互素指示是各因子指示的张量积；一般地，**由各素数处条件的合取定义的集合给出乘积态**。

**边界**：全部为有限维；不陈述极限、无限张量积、与 \(\zeta\) 的任何关系。模型中不出现 \(\zeta\)、Euler 因子或 \(n^{-s}\) 权重。

## 2. 任务

模块：`ATNP/Tensor/ArithmeticTensorModel.lean`（导入 Mathlib、`ATNP.Tensor.DensityMatrix`，对照模型可导入 `ATNP.Physics.PrimeScattering`）。名称以实现为准。

| 编号 | 内容 | 预期 Lean 声明 | 优先级 |
|---|---|---|---|
| W1-T0 | **先于一切修改**：逐个核对 23 个冻结文件的路径、SHA-256 与来源提交（19 个对应 `599b158`，4 个对应 `0606314`），写入 `scripts/Month07Frozen.sha256` 与周报；复核调研脚本 | `scripts/Month07Frozen.sha256` | P0 |
| W1-T1 | 局部空间与维数：`localDim p = p`；`Fintype.card ((p : P) → ZMod p) = ∏ p`；对照模型 `card (P → Fin 2) = 2^N` | `primeSites`、`card_siteIndex`、`card_siteIndex_qubit` | P0 |
| W1-T2 | CRT 酉同构：基向量映射；保内积；Check：\(M=6\) 的六个基向量 | `crtEquiv`、`crtUnitary`、`crtUnitary_basis` | P0 |
| W1-T3 | 态：乘积态 `productState`（各因子单位向量）及归一化；**定理**：由逐素数条件之合取定义的集合 \(A=\{k:\forall p,\ k\bmod p\in A_p\}\) 的均匀叠加经 CRT 是乘积态；推论：互素指示态是乘积态 | `productState`、`norm_productState`、`crt_indicator_conj`、`coprimeState_isProduct` | P0 |
| W1-T4 | 纠缠态：区间态 \(\sum_{k<L}|k\rangle\)（至少 \(M=6,L=2\) 实例严格证明不是乘积态：单点约化态非纯）；GHZ 对照 | `intervalState`、`not_isProduct_intervalState_six`、`ghzState` | P0 |
| W1-T5 | 约化态：依赖类型指标上的 `reducedStateDep`；保迹、保半正定；在同维情形与第六月 `reducedState` 一致；乘积态的单点约化态为纯态（熵 0，用 `entropy_pureState`） | `reducedStateDep`、`reducedStateDep_eq_reducedState`、`entropy_reduced_productState` | P1 |
| W1-T6 | 支线 X：`Research/External/OpenAIMath.md`——X1 导入图与定义清单；X2 概念对照表；X3 本地重建可行性（限时 2 小时）；X4 供决策 D1 的摘要 | — | P1 |
| W1-T7 | R20：`ATNP/Core.lean` 方案（导入清单、`lakefile` 目标、CI 与历史 verify 脚本的影响）；只出方案，不实施 | 周报附录 | P2 |
| W1-T8 | 工程：根导入；`scripts/verify_month07.sh` 初版（冻结、禁用 grep、`sorry`/`axiom`、逐模块编译）；`Month07Axioms.lean`；依赖审计（新模块不依赖 \(\zeta\)、`ATNP.Weil`、`BostConnes*`）；干净工作树日志 | — | P0 |
| W1-T9a | `Research/InformationGain.md`：「数学对象 / Lean 定义 / 验证状态」对应表（局部 Hilbert 空间、CRT 张量同构、乘积态、纠缠态、约化密度矩阵、信息增益、维数障碍），本周填前五项 | — | P1 |
| W1-T9 | 文档：周报 `Research/WeeklyReports/Month07/Week01.md`；实验目录 `Research/Experiments/Month07/Week01/`（\(M=6,30\) 的数值核对脚本与输出，只作核对）；定义清单（来自 Mathlib / TauCeti / 第六月 / 本周新增） | — | P1 |

## 3. 验收

- 至少一个具体、非平凡的有限维算术张量模型（主模型），对照模型同时可用。
- 所有局部空间的维数与基底明确；维数定理通过。
- 所构造态的归一化定理通过。
- 乘积态与纠缠态各至少一个可比较实例，纠缠由严格证明给出。
- 每个定义注明来源（Mathlib / TauCeti / 第六月 / 本周新增）；不以结构体字段假定目标性质。
- 周报对每个核心定理逐条做正确性审查：定义与数学对象一致；假设是否过强；结论是否被定义或结构体字段直接假定；是否只是重述标准定理；是否有隐含类型转换错误（`#print axioms` 不能代替此项）。
- 支线 X 报告完成（六行对照表；本地重建失败不否定外部证明）；其中对外部工作的一切陈述带「外部声称、本项目未复核」标注。

## 4. 风险

- 依赖类型指标的 `reindex` 与部分迹：先在对照模型完成，再迁移；必要时经 CRT 改用单一 `ZMod M` 指标。
- 「合取集合 ⇒ 乘积态」若在形式化中过于平凡，降为 Check，周报说明。
- 本地重建 `openai/math` 内存不足：记录并以第三方报告为准，不影响主线。
