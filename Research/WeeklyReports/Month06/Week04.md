# 第六个月第 4 周周报：冻结、散射复核、有限维密度矩阵、截断对应、紧预解式

日期：2026-12-19（**提前启动**；名义周期 2027-05-11 – 05-19）。第 3 周独立审核评 A−、通过并批准启动第 4 周后，按用户指令「请根据评审结果并结合第六个月的计划开展第四周的研发」执行。  
任务单：`Research/MonthlyPlans/Month06_Week04.md`（版本 1.1）。第 3 周评审归档：`Audit/Month06_Week03.md`。月末审计：`Audit/Month06.md`。  
状态：**第 4 周独立评审 A−，通过；第六个月月末评审 A−，通过，批准月末验收。** 评审归档 `Audit/Month06_Week04.md`。文档提交 `effa3b4` 的 CI run [50447589628](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50447589628) success。第七个月尚未启动，等待用户批准。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `060631419c7c21fc8c5ab140c0be34180d086ef0` |
| CI | [run 50446913295](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50446913295)，success，`headSha` 一致；Month 03 / 04 / 05 / 06 四个验证步骤均 success |
| 干净工作树日志 | `Research/WeeklyReports/Month06/Week04-verify.log`，首行 `commit: 060631419c7c…`（跟踪文件无改动；未跟踪的只有 `Audit/week01_review_og.jpg`、第 3 周评审归档与本周任务单，后两者随文档提交） |
| 冻结清单 | `scripts/Month06Frozen.sha256`：第四月 8 个、第五月 6 个、第六月第 1–3 周 5 个 Lean 模块共 19 个文件，`sha256sum -c` 全部 OK（本地与 CI）；与 `599b158` 的 `git diff` 为空 |
| 公理 | `scripts/Month06Axioms.lean`：323 个声明（第 1–3 周 234 + 第 4 周 89：`ScatteringRouteAudit` 5、`DensityMatrix` 27、`BostConnesTruncation` 33、`ArithmeticResolvent` 24），全部只依赖 `propext`、`Classical.choice`、`Quot.sound`；`scripts/Month06AxiomsAll.lean`：九个模块共 523 个常量（第 4 周新增 7 + 31 + 55 + 40），非标准公理 0 |
| 依赖审计 | `scripts/Month06DependencyAudit.lean`：无 \(\zeta\) 组（七个模块，467 个常量）闭包 7224 个常量，禁用项 0，ATNP 模块白名单 12 个；截断组（`BostConnesTruncation`，55 个常量）闭包 5570 个常量，\(\zeta\) 类禁用项 0，第五月 Gibbs 数据出现（正对照）；`DensityMatrix` 闭包中其他 ATNP 模块常量 0；桥接隔离、`BCRep` / `StronglyContinuousUnitaryGroup` 字段不变 |
| `sorry` / `axiom` | 无（`verify_month06.sh` 检查） |
| 编译 | 四个新模块零警告 |
| 回归 | 本地 `verify_month03.sh` – `verify_month06.sh` 全部通过；CI 依次运行四个步骤 |
| 第 3 周文档提交 CI（补记） | `7a662e3` 的 [run 50442096600](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50442096600) success，`headSha` 一致 |

## 2. 第 3 周审核意见的处理

| 编号 | 审核意见 | 处理 |
|---|---|---|
| R12（P1） | 带域函数形式 KMS 未形式化 | 保留开放（P23）；文献等价出处见 R15 |
| R13（P1） | 紧预解式未证明 | **完成**：`ATNP/Physics/ArithmeticResolvent.lean :: ATNP.isCompactOperator_bcResolvent`（§3 W4-T5）。不陈述谱、离散性；不与 \(\zeta\) 关联 |
| R14（P1） | KMS 唯一性与分类 | 保留开放（P23）；本周不做 |
| R15（P2） | Bratteli–Robinson 精确出处 | `Research/BostConnes.md` §8.1：第 2 卷第 2 版（Springer 1997，ISBN 3-540-61443-5）§5.3.1（第 77 页起），Definition 5.3.1；带域形式等价见 Proposition 5.3.7。经二手来源核对，原书页面未直接核对（已写明） |
| 4.2 | 根入口拆分 | 未改 lake 目标（影响 CI 与全部历史 verify 脚本）；作为月末建议写入 `Audit/Month06.md` §9，待用户决定。声明层面的隔离由依赖审计保证 |
| 冻结 | 第 3 周三个模块冻结，保存审计结果 | W4-T0：SHA-256 清单；第 3 周审计结果的存档是 `Week03-verify.log`（提交 `7a662e3`） |

## 3. 任务完成情况

| 编号 | 内容 | 结果（`文件路径 :: 声明名`） |
|---|---|---|
| W4-T0 | 冻结清单 | 完成：`scripts/Month06Frozen.sha256`，`verify_month06.sh` 第二步 `sha256sum -c` |
| W4-T1 | P25；P26–P28 复核 | P25 完成：`ATNP/Physics/ScatteringRouteAudit.lean :: ATNP.det_piTensor`（及 `card_subtype_ne_fun`、`reindex_piTensor_update`、`det_piTensor_update`）；推论 `det_localSchemeB`（Cayley 方案 B 的 \(\det\equiv1\)）。复核：`Research/PrimeScattering.md` §7（局部通道定义、有界性、组合条件、合格条件与失败模式）。**结论：没有合格候选，散射路线暂停** |
| W4-T2 | 有限维密度矩阵 | 完成：`ATNP/Tensor/DensityMatrix.lean :: ATNP.IsDensityMatrix`、`ptrace`、`trace_ptrace`、`posSemidef_ptrace`、`ptrace_kronecker`、`IsDensityMatrix.ptrace`、`IsDensityMatrix.kronecker`、`pureState`、`isDensityMatrix_pureState`、`pureState_mul_self`、`reducedState`、`IsDensityMatrix.reducedState`、`entropy`、`entropy_nonneg`、`eigenvalues_sq_of_idempotent`、`entropy_eq_zero_of_idempotent`、`entropy_pureState`、`map_eigenvalues_diagonal`、`entropy_diagonal`、`maxMixed`、`entropy_maxMixed`。部分迹按 TauCeti `partialTraceRight` 路线自证，**不计原创**；次可加、强次可加、凹性、\(S\le\log d\) 只引用 TauCeti |
| W4-T3 | 有限截断与无限维 | 完成：`ATNP/Physics/BostConnesTruncation.lean :: ATNP.truncWeight`、`truncState`、`truncState_one`、`truncState_star_mul_self_nonneg`、`truncState_bcEvol`、`compress`、`gibbsState_compress`、`gibbsDensity`、`isDensityMatrix_gibbsDensity`、`truncState_eq_trace`、`entropy_gibbsDensity`、`norm_truncState_sub_kmsState_apply_le`、`norm_truncState_sub_kmsState_le`、`tendsto_partitionFn_bcPartition`、`tendsto_truncError`、`tendsto_truncState_apply`、`not_kms_truncState` |
| W4-T4 | 月末审计 | 完成：`Audit/Month06.md` |
| W4-T5 | R13 争取项 | 完成：`ATNP/Physics/ArithmeticResolvent.lean :: ATNP.diagOp`、`norm_diagOp_le`、`resolventCoeff`、`bcResolvent`、`bcResolvent_mem_domain`、`bcHam_bcResolvent`、`bcResolvent_bcHam`、`finSupp`、`isCompactOperator_diagOp_trunc`、`norm_bcResolvent_sub_trunc_le`、`isCompactOperator_bcResolvent` |
| W4-T6 | 工程 | 完成：根导入与 docstring 段落；`verify_month06.sh`（冻结清单、新关键声明 37 条、三个新模块禁用引用、截断模块只允许第五月 Gibbs 数据、`DensityMatrix` 只导入 Mathlib、边界语句 8 条、逐模块编译、全常量扫描九个模块、审计新输出 4 项）；`Month06Axioms` / `Month06AxiomsAll`；依赖审计第 6、7 项 |
| W4-T7 | 文档 | 完成：`Research/BostConnes.md` §8；`Research/PrimeScattering.md` §7；Definitions / ProofDependencies 第 4 周节；P23–P28 更新 |

## 4. 关键证明要点

1. **P25**：\(\iota\to n\) 经 `Equiv.funSplitAt a` 拆为 \(n\times(\{q\ne a\}\to n)\)；单点张量积在此重排下等于 \(S_a\otimes_k1\)（`Fintype.prod_eq_mul_prod_subtype_ne`），补集维数 \(n^{|\iota|-1}\)（`Fintype.card_fun`、`card_subtype_compl`）。
2. **对角矩阵的熵**：特征值多重集等于对角元多重集——`IsHermitian.roots_charpoly_eq_eigenvalues` 与 `charpoly_diagonal`、`Polynomial.roots_prod` 给出复数多重集相等，再用 `RCLike.ofReal` 单射还原到实数。这解决了任务单 §5 列为风险的「对角矩阵特征值」问题，`entropy_gibbsDensity` 因而是关于 `entropy` 本身的定理，不是另立的对角公式。
3. **截断误差**：\(|p^{(N)}_n-p_n|=(p^{(N)}_n-p_n)+2\cdot\mathbf 1_{n>N}p_n\)（\(n\le N\) 时 \(p^{(N)}_n\ge p_n\) 因 \(Z_N\le Z\)），求和得 \(2(1-Z_N/Z)\)。\(Z_N\le Z\) 由 \(Z_N/Z=\sum_{n\le N}p_n\le1\)。
4. **\(Z_N\to Z\)** 直接由级数部分和（`tsum_pnat_eq_tsum_succ`、`HasSum.tendsto_sum_nat`），不经第五月 `tendsto_partitionFn_riemannZeta`（依赖审计确认其不在闭包中）。
5. **截断不是 KMS**：\(m=N+1\) 不整除任何 \(n\le N\)，故 \(\mu_m^*\varepsilon_n=0\)，\(\omega_N(\mu_m\mu_m^*)=0\)；而 \(\mu_m^*\mu_m=1\)。比任务单的 \(N=1\) 反例更一般（对一切 \(N\ge1\)、一切 \(\beta\)）。
6. **紧预解式**：\(|\log n-i|\ge1\) 与 \(\ge|\log n|\)（实部、虚部估计）给出 \(\lVert R\rVert\le1\) 与 \(HR\) 有界；有限秩截断的像在有限维子空间 `finSupp N` 中（经 `restrictFin` 单射到 \(\mathbb C^N\)），有限维子空间局部紧 ⇒ 紧（Mathlib `isCompactOperator_of_locallyCompactSpace_dom`；该名称的 `dom` / `rng` 与 docstring 相反，以签名为准）；\(\lVert R-R_N\rVert\le1/\log(N+1)\to0\)，`isCompactOperator_of_tendsto`。

## 5. 与任务单的差异

1. **名称**：`PosSemidef.ptrace` → `posSemidef_ptrace`（`ATNP` 命名空间下点记法不可用）；`truncState_eq_trace_gibbsDensity` → `truncState_eq_trace`；`tendsto_truncState` → `tendsto_truncState_apply`（逐点）；`bcResolvent_mul` → `bcHam_bcResolvent` / `bcResolvent_bcHam`（两侧分开）。
2. **文件**：`gibbsDensity`、`isDensityMatrix_gibbsDensity`、`entropy_gibbsDensity` 放在 `BostConnesTruncation.lean` 而不是 `DensityMatrix.lean`，使 `DensityMatrix` 只依赖 Mathlib（审计第 7 项）。预解式单独成文件 `ArithmeticResolvent.lean`（第 3 周模块冻结）。
3. **范数收敛的陈述方式**：任务单写「故范数收敛」。Lean 中已证算子范数误差界 `norm_truncState_sub_kmsState_le` 与界 \(\to0\)（`tendsto_truncError`），但把二者合成泛函空间 `(B(ℓ²) →L[ℂ] ℂ)` 上的 `Tendsto` 时，两个范数实例的合一超时（`whnf` 心跳上限）。因此只陈述逐点收敛 `tendsto_truncState_apply`；「一致于有界集」由误差界体现，不另立定理。
4. **新增**：`tsum_ite_le`、`partitionFn_eq_tsum`、`bcEvol_diag`、`truncState_eq_sum`、`summable_ite_bcWeight`、`tsum_tail_bcWeight`、`abs_truncWeight_sub_bcWeight`、`tsum_abs_truncWeight_sub_bcWeight`、`partitionFn_le_bcPartition`、`truncState_bcIso_mul_adjoint`；`memℓp_mul_of_bounded`、`norm_diag_mul_le`、`norm_truncCoeff_le`、`restrictFin`、`finiteDimensional_finSupp`。

## 6. 没有做、也不声称的内容

- **无限维熵**：没有 \(\omega_\beta\) 的熵，没有 \(\lim_NS(\rho_N)\)；\(S(\rho_N)\) 只是 \(N\) 维密度矩阵的熵。没有信息增益下界。
- **无限张量积**：没有；`reducedState` 只对有限位点集。
- **KMS**：带域形式（R12）、唯一性与分类（R14）、相变未做；有限截断不是 KMS（已证反例），有限维结论不给出分类。
- **谱**：紧预解式不等于谱已算出；\(\sigma(H)\)、离散性、重数未形式化。紧预解式、\(Z(\beta)=\zeta(\beta)\)、\(H\varepsilon_n=\log n\,\varepsilon_n\) 都**不**意味着 \(\operatorname{Spec}(H)\) 含有 \(\zeta\) 非平凡零点的信息。
- **散射**：没有新局部通道；P26–P28 开放，路线暂停。
- 没有 RH、Weil 正性、显式公式、「谱 = 零点」。

## 7. 自评

建议 **A−**（待审核）。依据：P0（T0、T6）、P1（T1 的 P25、T2、T3）、必需项 T4 完成，争取项 T5（R13）完成；本周以连接与收敛为主，没有引入新的大型理论。削弱因素：(i) 部分迹、乘法算子类结果是标准内容（TauCeti 路线，不计原创）；(ii) 范数收敛只以「误差界 + 逐点收敛」形式陈述；(iii) R12、R14 未做；(iv) 散射路线的结论是否定的。

## 8. 台账

- `Audit/Month06_Week03.md`（第 3 周评审归档）、任务单 `Research/MonthlyPlans/Month06_Week04.md`（版本 1.1：状态与名称更正）。
- `Research/BostConnes.md` §8（新）、`Research/PrimeScattering.md` §7（新）；`Research/Definitions/Month06_BostConnesAlgebra.md`、`Research/ProofDependencies/Month06.md` 第 4 周节；`Research/Definitions.md`、`Research/ProofDependencies.md` 索引行。
- `Research/OpenProblems.md`：P23、P24（紧预解式已证，谱仍开放）、P25（关闭）、P26–P28（复核，暂停）。
- `Audit/Month06.md`（月末审计）；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md`；第 3 周周报状态行。

## 9. 下一步

停止，等待第 4 周独立审核与第六个月月末评审。第七个月不启动。（更新：两项评审均为 A−、通过；第七个月仍未启动，等待用户批准。）
