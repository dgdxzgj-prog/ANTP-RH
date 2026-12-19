# 第七个月第 1 周周报：有限维算术张量模型

日期：2026-12-19（**提前启动**；名义周期 2027-05-20 – 05-26）。第七个月计划 v1.0 独立评审 A−、有条件通过；按用户指令「请根据审核意见修正第七个月的计划后启动第一周的研发」先修订计划为 v1.1，再执行第 1 周。  
任务单：`Research/MonthlyPlans/Month07_Week01.md`（版本 1.1）。计划评审归档：`Audit/Month07_Plan.md`。  
状态：**第 1 周完成，停止，等待独立审核。** 第 2 周未启动。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `827f80e6cbc9f49256f17677a8941835cd710c5b`（计划 v1.1、评审归档、Lean 模块、脚本、CI 步骤） |
| CI | [run 50457806820](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50457806820)，success，`headSha` 一致；Month 03 / 04 / 05 / 06 / 07 五个验证步骤均 success |
| 验证日志 | `Research/WeeklyReports/Month07/Week01-verify.log`：在该提交的独立 git worktree（`git status --porcelain` 为空，Mathlib 包与主仓库共享）上运行 `scripts/verify_month07.sh`，首行为 `commit: 827f80e…` |
| 计划 v1.0 提交的 CI（补记） | `35220f5`，[run 50452620630](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50452620630) success |
| 历史验证 | 本地在 `827f80e` 的工作区上运行 `verify_month03.sh`–`verify_month06.sh` 均 exit 0（根导入增加一行、根 docstring 增加一段，不影响历史检查） |
| 公理 | `scripts/Month07Axioms.lean` 列出 57 个声明：54 个只依赖标准三项的子集，3 个不依赖任何公理；`Month07AxiomsAll.lean` 扫描模块全部 77 个常量，非标准公理 0 |
| 依赖审计 | `Month07DependencyAudit.lean`：闭包 5412 个常量，禁用项 0（\(\zeta\)、L 级数、Euler 乘积模块、`partitionFn`、`gibbsState`、`ATNP.Weil`、任何 `BostConnes*` 模块）；闭包中的 ATNP 模块只有 `ArithmeticTensorModel` 与 `DensityMatrix`；正对照 `ZMod.prodEquivPi`、`ATNP.ptrace`、`ATNP.entropy` 在闭包中 |
| Lint | 新模块在 `lake build`（Mathlib 风格 linter）下零警告 |

## 2. 计划评审意见的处理（v1.0 → v1.1）

| 评审项 | 处理 | 位置 |
|---|---|---|
| 一.1 商映射 ≠ 部分迹 | 第 2 周第 3 项拆为命题 A（向量层函子性、CRT 相容 \(r=\mathrm{id}\otimes\langle\mathbf 1\rvert\)）与命题 B（共轭约化与部分迹的异同：对 \(\mathbb Z/c\) 因子对角的态相等；\(\lvert x\rangle\otimes\lvert\psi\rangle\)，\(\psi\perp\mathbf 1\) 时不同）；不预先假定相等 | 计划 §4 第 2 周；`Month07.md` |
| 一.2 \(\Delta I\ge0\) 单独证明 | 写明前提（合法约化态、乘积参考态、相对熵约定、支持条件）与四项验收 | 计划 §4 第 3 周；`Research/InformationGain.md` §2 |
| 一.3 维数障碍升为 P0 | 第 3 周 P0；§3 优先级表新增一行；路线不需要次可加性 | 计划 §3、§4 |
| 一.4 Frobenius 通道 | 第 3 周任务单须写明输入 / 输出空间、通道定义、\(m=q^r\) 的含义、对位点 / 维数的影响、归一化、是否增加 \(\Delta I\)；做不到则记录「没有合格的放大通道」 | 计划 §4 第 3 周 |
| 二 外部对照 | 六行对照表；映射问题列为长期问题；本地重建失败不否定外部证明 | 计划 X2、X3；`Research/External/OpenAIMath.md` |
| 三.1 冻结核对 | W1-T0，见 §3 | `scripts/Month07Frozen.sha256` |
| 三.2 对应表 | `Research/InformationGain.md` §2（前五项已填） | — |
| 三.3 正确性审查 | 本周报 §6 逐条审查 | — |
| 三.4 每周停止 | 本周结束即停止 | — |
| 四 优先级 | P0 / P1 / P2 按评审重排 | 计划 §3 |

## 3. W1-T0 冻结核对（先于一切修改）

23 个文件逐个核对路径与 SHA-256：19 个与 `scripts/Month06Frozen.sha256`（建立于 `599b158`）一致；4 个第六月第 4 周文件自 `0606314` 起未变。合并清单 `scripts/Month07Frozen.sha256`；`verify_month07.sh` 检查行数为 23 且 `sha256sum -c` 全部 OK；`git diff HEAD` 对这 23 个文件为空。

| 文件 | 最后修改提交 | 来源清单 |
|---|---|---|
| `ATNP/Physics/Padic.lean`、`Adeles.lean`、`AdelicMeasure.lean`、`UnitaryDilation.lean` | `9f20d55` | 第六月清单（`599b158`） |
| `ATNP/Physics/StrongContinuity.lean`、`StoneGenerator.lean` | `f0c4675` | 同上 |
| `ATNP/Physics/MellinDynamics.lean`、`AdelicScaling.lean` | `6a84b98` | 同上 |
| `ATNP/Physics/BostConnes.lean` | `3516762` | 同上 |
| `ATNP/Physics/ArithmeticHamiltonian.lean` | `3b73d0c` | 同上 |
| `ATNP/Physics/LocalScattering.lean`、`PrimeScattering.lean`、`GlobalScattering.lean`、`ArchimedeanChannel.lean` | `2e5226a` | 同上 |
| `ATNP/Physics/BostConnesAlgebra.lean` | `3ddb0eb` | 同上 |
| `ATNP/Physics/BostConnesDynamics.lean` | `b37ae83` | 同上 |
| `ATNP/Physics/ArithmeticSelfAdjoint.lean`、`BostConnesKMS.lean`、`BostConnesZeta.lean` | `599b158` | 同上 |
| `ATNP/Physics/ScatteringRouteAudit.lean`、`ATNP/Tensor/DensityMatrix.lean`、`ATNP/Physics/BostConnesTruncation.lean`、`ATNP/Physics/ArithmeticResolvent.lean` | `0606314` | 第六月第 4 周（`1b2aba9e…`、`64e9a2cc…`、`ffd708bd…`、`7ca0dd01…`） |

完整 SHA-256 见清单文件。调研脚本 `scripts/Month07MathlibSurvey.lean` 在本周 verify 中重新编译通过。

## 4. 任务完成情况

新模块 `ATNP/Tensor/ArithmeticTensorModel.lean`（531 行；41 个定理、15 个定义、3 个实例；只导入 `ATNP.Tensor.DensityMatrix` 与 Mathlib）。

| 编号 | 内容 | 结果 |
|---|---|---|
| W1-T0 | 冻结核对 | 完成（§3） |
| W1-T1 | 局部空间与维数 | `SiteIdx`、`card_siteIdx`（\(\prod a_i\)）；主模型 `PrimeSites n`、`primeMod`、`prod_primeMod`、`card_siteIdx_primeMod`（\(=n\#\)）；对照模型 `qubitMod`、`card_siteIdx_qubitMod`（\(2^{\lvert\iota\rvert}\)） |
| W1-T2 | CRT 酉同构 | `crtEquiv`（Mathlib `ZMod.prodEquivPi`）、`crtEquiv_apply_val`（分量为 \(k\bmod a_i\)）、`crtVec`、`crtVec_single`（基到基）、`dotProduct_crtVec`（保内积）、`primeCrtEquiv`；Check \(M=6\)：`crtEquiv_sixMod_table`（\(0,\dots,5\mapsto(0,0),(1,1),(0,2),(1,0),(0,1),(1,2)\)，`decide`） |
| W1-T3 | 乘积态 | `prodVec`、`IsProductVec`、`dotProduct_prodVec(_self)`（归一化）；`crtVec_indicator_conj`（合取集合）、`crtVec_unitIndicator`、`isProductVec_unitIndicator`、`crtVec_coprimeIndicator_primeMod`（\(\gcd(k,n\#)=1\) 的指示 = \(\bigotimes_p\mathbf 1_{u\ne0}\)） |
| W1-T4 | 纠缠态 | `ghzVec`、`crtVec_zeroOne`（\((\lvert0\rangle+\lvert1\rangle)/\sqrt2\mapsto\) GHZ）、`dotProduct_ghzVec`、`not_isProductVec_ghzVec`、`not_isProductVec_ghzVec_primeMod`（\(n\ge3\)，含 \(M=6\)） |
| W1-T5 | 约化态 | `reducedStateDep`、`reducedStateDep_apply`、`IsDensityMatrix.reducedStateDep`、`reducedStateDep_const` / `reducedStateDep_qubitMod`（与第六月 `reducedState` 定义相等，`rfl`）、`reducedStateDep_pureState_prodVec`、`entropy_reducedStateDep_prodVec`（0）、`reducedStateDep_pureState_ghzVec`、`entropy_reducedStateDep_ghzVec`、`entropy_reducedStateDep_ghzVec_primeMod`（\(\log2\)） |
| W1-T6 | 支线 X | `Research/External/OpenAIMath.md`（X1 导入图与定义清单、X2 六行对照、X3 本地重建、X4 D1 摘要），见 §8 |
| W1-T7 | R20 `ATNP/Core.lean` 方案 | 附录 A（只出方案，不实施） |
| W1-T8 | 工程 | 根导入、`verify_month07.sh`、`Month07Axioms` / `AxiomsAll` / `DependencyAudit`、CI 步骤、干净工作树日志 |
| W1-T9a | 对应表 | `Research/InformationGain.md`（前五项已填，后两项写明前提） |
| W1-T9 | 实验与定义清单 | `Research/Experiments/Month07/Week01/crt_tensor_check.py` 与 `output.txt`（\(M=6,30\)；只作核对）；定义来源见 §5 |

## 5. 定义来源清单

| 来源 | 内容 |
|---|---|
| Mathlib | CRT `ZMod.prodEquivPi`、`ZMod.castHom`、`Nat.primesLE`、`primorial`、`Equiv.piEquivPiSubtypeProd`、`Fintype.card_pi`、`ZMod.isUnit_iff_coprime`、\(\mathbb Z/p\) 的域结构 |
| 第六月（冻结，`ATNP/Tensor/DensityMatrix.lean`） | `IsDensityMatrix`、`pureState`、`ptrace`（TauCeti 同约定，不计原创）、`reducedState`、`entropy`、`entropy_pureState`、`entropy_diagonal` |
| TauCeti | 本周未直接使用 |
| 本周新增 | `prodVec`、`IsProductVec`、交换恒等式、`reducedStateDep`、`prodVecOn`、`SiteIdx`、`crtEquiv`（Mathlib 的薄包装）、`crtVec`、`ghzVec`、`halfHalf`、`PrimeSites`、`primeMod`、`sixMod`、`qubitMod` 及 §4 中全部定理 |

模块中没有 `structure` / `class`（verify 检查），没有以结构体字段假定目标性质。

## 6. 正确性审查（逐条；`#print axioms` 不代替此项）

每条回答五个问题：定义与数学对象一致吗？假设是否过强？结论是否被定义直接假定？是否只是重述标准定理？是否有隐含类型转换错误？

1. **`card_siteIdx` / `card_siteIdx_primeMod` / `card_siteIdx_qubitMod`。** 一致（\(\dim=\prod a_i\)）。假设只有 \(a_i\ne0\)（`ZMod 0 = ℤ` 无限，必需）。`prod_primeMod` 把 \(\prod_{p\in\texttt{primesLE }n}p\) 与 `primorial n` 等同，二者定义上都是对 \(\{p\le n\text{ 素数}\}\) 的乘积（由定义展开得到，非假定）。属标准事实，Check 级。无类型转换问题。
2. **`crtEquiv`、`crtEquiv_apply_val`、`crtVec_single`、`dotProduct_crtVec`。** `crtEquiv` 就是 Mathlib 的 CRT，不计原创。`crtEquiv_apply_val` 的右端 `(k.val : ZMod (a i))` 是 \(k\) 的代表元 \(0\le k<M\) 再模 \(a_i\)，与 \(k\bmod a_i\) 一致（由 `ZMod.cast_eq_val`，要求 \(M\ne0\)，已由实例给出）。`crtVec a h ψ = ψ ∘ U⁻¹` 是向量的推前 \(U\psi\)，基到基与保内积是双射换元，标准。假设「两两互素」是 CRT 的必要条件。
3. **`crtVec_indicator_conj`。** 一致：\(\mathbf 1_{\{k:\forall i,\ k\bmod a_i\in A_i\}}\) 经 CRT 为 \(\prod_i\mathbf 1_{A_i}(x_i)\)。**评估：这一结论在形式化中几乎是定义展开**（合取的指示 = 指示之积，`Finset.prod_boole`），按任务单风险条款降为 Check 级，不作为「算术与纠缠联系」的实质定理计分。实质内容在于：乘性 / 逐素数的条件经 CRT 恰好变成逐位点条件。
4. **`crtVec_unitIndicator`、`crtVec_coprimeIndicator_primeMod`。** 一致：\(\gcd(k,M)=1\iff k\) 是 \(\mathbb Z/M\) 的单位 \(\iff\) 每个分量是单位（`isUnit_map_iff`、`Pi.isUnit_iff`）\(\iff\)（素数时）每个分量 \(\ne0\)。用到的是 Mathlib 的标准事实，不新。`.val` 的转换：`ZMod.isUnit_iff_coprime` 与 `ZMod.natCast_zmod_val` 组合，类型正确。
5. **`not_isProductVec_ghzVec`。** `IsProductVec` 是存在性定义（\(\exists\varphi,\ \psi=\otimes\varphi\)），结论不被定义假定。证明：乘积向量满足交换恒等式 \(\psi(x)\psi(y)=\psi(x[i\leftarrow y_i])\psi(y[i\leftarrow x_i])\)；取 \(x=0,y=1\)，左端 \(=\tfrac12\ne0\)，右端两个指标既不是 \(0\) 也不是 \(1\)（用到另一位点 \(j\) 的 \(0\ne1\)），故 \(=0\)，矛盾。假设 \(i\ne j\)、\(a_i,a_j>1\) 是必要的（只有一个非平凡位点时 GHZ 是乘积）。不要求互素：这是关于张量向量本身的事实；算术内容在 `crtVec_zeroOne`（CRT 是环同构，保 \(0\) 和 \(1\)）。
6. **`reducedStateDep` 及一致性。** 定义：把指标经 `Equiv.piEquivPiSubtypeProd` 重排为 \((A\text{ 内},A\text{ 外})\) 后取第六月 `ptrace`。`reducedStateDep_const` 是 `rfl`：常维情形下**定义相等**于第六月 `reducedState`，说明这是推广而不是另一个对象。`IsDensityMatrix.reducedStateDep` 用重排保迹保半正定与第六月 `IsDensityMatrix.ptrace`，没有新假设。
7. **`reducedStateDep_pureState_prodVec` / `entropy_reducedStateDep_prodVec`。** 一致：归一化乘积向量的边缘是 \(A\) 上的纯乘积态。假设「每个因子归一」略强于「整体归一」，但对乘积向量二者只差各因子的标量重分配，不影响结论的适用面。熵 0 来自第六月 `entropy_pureState`。`entropy` 依赖 Hermitian 证明参数 `hρ`；由证明无关性，任一证明给出同一值，不构成隐藏假设。
8. **`reducedStateDep_pureState_ghzVec` / `entropy_reducedStateDep_ghzVec` / `_primeMod`。** 一致：\(\rho_A=\tfrac12(\lvert0\rangle\langle0\rvert+\lvert1\rangle\langle1\rvert)\)。假设 `hrest`（补集上 \(0\ne1\)）是必要的：补集平凡时边缘就是纯 GHZ。熵定理另加 `hA`（\(A\) 上 \(0\ne1\)）：\(A\) 平凡时 \(\rho_A=(1)\)，熵 0。主模型版本只要求 \(p\in A\)、\(q\notin A\)，覆盖所有两侧非空的二分。熵值经第六月 `entropy_diagonal` 计算（对角实矩阵），没有数值成分。
9. **`crtEquiv_sixMod_table`。** 由 `decide` 在内核中计算；只核对 \(M=6\) 的六个像，是 Check。注意该核对用位点 `Fin 2`、模 `![2, 3]`，而非 `PrimeSites 3`（后者的位点是子类型，计算表不便陈述）；二者同构，但本周没有形式化这个同构。
10. **`reducedStateDep_qubitMod`。** `rfl`，对照模型与第六月同型，确认对照模型可直接复用第六月接口。

结论：没有发现定义与数学对象不一致、结论被定义假定或类型转换错误。实质性的新内容是交换恒等式反证、依赖类型约化态与 GHZ 边缘计算；乘积态方向（第 3、4 条）是标准事实的直接组合，按 Check 级计。

## 7. 与任务单的差异

1. 名称：`productState` → `prodVec`，`norm_productState` → `dotProduct_prodVec_self`，`crtUnitary` → `crtVec`，`crt_indicator_conj` → `crtVec_indicator_conj`，`coprimeState_isProduct` → `isProductVec_unitIndicator` / `crtVec_coprimeIndicator_primeMod`，`ghzState` → `ghzVec`，`reducedStateDep_eq_reducedState` → `reducedStateDep_const`，`entropy_reduced_productState` → `entropy_reducedStateDep_prodVec`，`card_siteIndex(_qubit)` → `card_siteIdx(_qubitMod)`。
2. 素数集合：计划写「前 \(N\) 个素数」，实现为 \(p\le n\)（`Nat.primesLE`），取 \(n=p_N\) 即同一集合；好处是 \(M=n\#\) 与 Mathlib `primorial` 直接相等。
3. 区间态：只形式化 \(L=2\)（即 \(\lvert0\rangle+\lvert1\rangle\)，经 CRT 为 GHZ），没有一般 `intervalState` 定义。任务单的 `not_isProduct_intervalState_six` 由 `not_isProductVec_ghzVec_primeMod`（取 \(n=3\)，\(M=6\)）覆盖，且「单点约化态非纯」由熵 \(\log2>0\) 给出。一般 \(L\ge3\) 的非乘积性未证（数值见实验输出），列入待办。
4. 对照模型没有导入 `ATNP.Physics.PrimeScattering`（不需要；`qubitMod` 直接与第六月 `reducedState` 同型），新模块只依赖 `DensityMatrix` 与 Mathlib。
5. 增加了任务单之外的 `crtEquiv_apply_val`、`crtVec_coprimeIndicator_primeMod`、`entropy_reducedStateDep_ghzVec_primeMod`（任意两侧非空二分）。

## 8. 支线 X（外部声称，本项目未复核）

- X1：`Main.lean` 的主定理由四个已证命题经 `critical_line_of_comparison` 得到；四个命题的定义与证明位置、`DigitPrime` / `View` / `ColdPrice` / `Low` / `gain` / `Admissible` / `UnboundedGain` 的结构已列出；`Main` 在仓库内的导入闭包为 1080 个 `OAI.*` 模块，外部只依赖 Mathlib 与 Lean 核心。
- X2：六行对照表。要点：外部的 gain 是满足一组公理的**价格**泛函（结构体字段刻画，主定理对某一对 / 任意一对价格陈述），张量系数在数域整数环；本项目的量是 von Neumann 熵，态在复 Hilbert 空间。二者的映射不预先认定。
- X3：本机（6 核、7 GB 内存 + 11 GB swap）在 `/tmp` 只读副本中重建 `OAI.NumberTheory.ExtendedRiemannHypothesis.Main` **成功**：`lake update` 12 分钟、缓存 2 分钟、构建 56 分钟（合计约 70 分钟，在 2 小时上限内），无 `sorry` 警告；本地 `#print axioms` 显示 `riemannHypothesis` 与 `dedekindZeta_criticalLine` 只依赖三项标准公理，`riemannHypothesis` 的类型是 Mathlib 的 `RiemannHypothesis`。这只机械复现了第三方报告中的构建与公理两项，不是论证复核（未运行 `leanchecker`、比较器，未核对论文与 Lean 的对应）；引用口径仍是「外部声称，本项目未复核其论证」，本项目自身不声称 RH。
- X4：D1 的三个选项与本周结论（第七个月主线不因外部工作改动）见 `Research/External/OpenAIMath.md` §X4。

## 9. 没有做、也不声称的内容

- 没有 \(\Delta I\)、相对熵、\(e(T)\)、维数障碍、整除图或商映射（第 2、3 周）。
- 没有一般区间态的纠缠证明；没有「加性数据一般给纠缠态」的一般定理（只有 \(L=2\) 实例）。
- 不涉及 \(\zeta\)、Euler 因子、零点、无限张量积或极限；不声称 RH、Weil 正性、显式公式或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- 不复核、不复制、不导入 `openai/math`。

## 10. 自评

**A−（待独立审核）。** 理由：P0 项（冻结核对、维数、CRT 酉同构、乘积态与纠缠态的严格可比实例、依赖类型约化态及与第六月的一致性）全部完成，零 `sorry`、零非标准公理、零 lint 警告，依赖审计带正对照；正确性审查逐条完成。不评 A 的原因：乘积态方向主要是标准事实的组合（Check 级）；区间态只做了 \(L=2\)；\(M=6\) 核对用了与主模型同构但不同的位点类型。

## 11. 台账

`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` 已更新（含计划 v1.0 提交 `35220f5` 的 CI run 50452620630）。`Research/OpenProblems.md` 本周无变化。

## 12. 下一步

**停止，等待第 1 周独立审核。** 第 2 周（整除图、命题 A / B）在审核通过并获批准后再启动。

## 附录 A. R20：`ATNP/Core.lean` 方案（只出方案，不实施）

**目标。** 提供一个不导入 \(\zeta\) 相关模块的根入口，供第七月以后的工作导入，减少编译量并在导入层面隔离 \(\zeta\)。

**导入清单（候选）。** `ATNP.Basic.LeanBasics`；`ATNP.Physics.*` 中除 `BostConnesZeta` 外的 23 个模块；`ATNP.Tensor.*`。排除：`ATNP.Analysis.*`（`ZetaBasics`、`CompletedZeta`）、`ATNP.Basic.Definitions`、`ATNP.Basic.RHStatement`、`ATNP.Weil.*`、`ATNP.Physics.BostConnesZeta`。本周用源文件 `import` 行统计核对：所选模块的 ATNP 导入闭包都不含被排除模块。

**限制（必须写入 `Core.lean` 的 docstring）。** 冻结模块 `ArithmeticHamiltonian`（第五月）含 `tendsto_partitionFn_riemannZeta` 等两条以 Mathlib `riemannZeta` 为结论的定理，`HilbertSpace` 在 docstring 中提及 `riemannZeta`。因此 `Core` 的**导入闭包**仍含 Mathlib 的 \(\zeta\) 常量；「无 \(\zeta\)」只能在**常量依赖闭包**层面对选定声明陈述（与第六、七月依赖审计相同的方法），不能在文件层面陈述。拆分 `ArithmeticHamiltonian` 会违反冻结，不采用。

**对 `lakefile`、CI 与历史脚本的影响。** `lakefile.toml` 的 `lean_lib ATNP` 以 `ATNP` 为根，`Core.lean` 作为库内模块自动纳入，无需新增目标；`defaultTargets` 不变。`ATNP.lean` 保持导入全部模块（历史 verify 脚本 grep 根导入行，不能删）。CI 可增加一步 `lake env lean ATNP/Core.lean` 与一个针对 `Core` 闭包的依赖审计（复用 `Month07DependencyAudit` 的方法，白名单为上表）。历史 verify 脚本无需改动。

**实施条件。** 用户同意后在独立提交中实施，不与数学模型混合。
