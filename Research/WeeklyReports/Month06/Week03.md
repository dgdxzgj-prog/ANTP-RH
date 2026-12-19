# 第六个月第 3 周周报：自伴算术 Hamiltonian 与解析元形式的 KMS 条件

日期：2026-12-19（**提前启动**；名义周期 2027-05-04 – 05-10）。第 2 周独立审核评 A−、通过并批准启动第 3 周后，按用户指令「请根据评审意见并结合第六个月的计划开展第三周的研发」执行。  
任务单：`Research/MonthlyPlans/Month06_Week03.md`（版本 1.0）。第 2 周评审归档：`Audit/Month06_Week02.md`。  
状态：**独立审核 A−，通过**（用户粘贴，2026-12-19；归档 `Audit/Month06_Week03.md`），批准启动第 4 周。文档提交 `7a662e3` 的 CI [run 50442096600](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50442096600) success。第 3 周三个模块已冻结（`scripts/Month06Frozen.sha256`）。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `599b1586a91cec83d0fea86f47468003be81810c` |
| CI | [run 50441571621](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50441571621)，success，`headSha` 一致；Month 03 / 04 / 05 / 06 四个验证步骤均 success |
| 干净工作树日志 | `Research/WeeklyReports/Month06/Week03-verify.log`，首行 `commit: 599b158…`（跟踪文件无改动；未跟踪的只有 `Audit/week01_review_og.jpg`、第 2 周评审归档与本周任务单，后两者随文档提交） |
| 公理 | `scripts/Month06Axioms.lean`：234 个声明（第 1 周 76 + 第 2 周 74 + 第 3 周 84：`ArithmeticSelfAdjoint` 31、`BostConnesKMS` 52、`BostConnesZeta` 1），全部只依赖 `propext`、`Classical.choice`、`Quot.sound`；`scripts/Month06AxiomsAll.lean`：五个模块共 390 个常量（134 + 116 + 50 + 89 + 1），非标准公理 0 |
| 依赖审计（R11） | `scripts/Month06DependencyAudit.lean`：见 §2 R11 行 |
| `sorry` / `axiom` | 无（`verify_month06.sh` 检查） |
| 编译 | 三个新模块零警告（旧模块 `ArithmeticHamiltonian.lean` 的长行 / 数字投影警告是第五月冻结代码的，未改） |
| 回归 | 本地 `verify_month03.sh` – `verify_month06.sh` 全部通过；CI 依次运行四个步骤 |
| 第 2 周文档提交 CI（补记） | `e1bb632` 的 [run 50436841991](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50436841991) success，`headSha` 一致 |

## 2. 第 2 周审核意见的处理

| 编号 | 审核意见 | 处理 |
|---|---|---|
| R8（P0） | 在闭包代数上以标准定义意义证明 KMS 条件 | `ATNP/Physics/BostConnesKMS.lean`：单项式张成 `bcAlg`（`bcAlg_eq_bcMonoAlg`）；每个 `b ∈ bcAlg` 有 \(t\mapsto\sigma_t(b)\) 的**整解析延拓**（`exists_entireExt`），延拓唯一（`IsEntireExt.unique`，恒等定理）；\(\omega_\beta(a\,\sigma_{i\beta}(b))=\omega_\beta(ba)\)（`kms_entireExt`），\(a\) 为任意有界算子。打包为 `BCKMSCondition β ω`：存在 \(\sigma\)-不变、在 \(\mathcal A\) 中稠密、由整解析元组成的星子代数 \(M\)，KMS 等式对 \(a,b\in M\) 成立（实例取 \(M=\texttt{bcAlg}\)；在 \(B(\mathcal H)\) 层面 `kms_entireExt` 对任意有界 \(a\) 成立）（Bratteli–Robinson 第 2 卷以整解析元表述的 KMS 定义，编号待核对）。**带域函数形式在整个 \(\mathcal A\) 上的 KMS 条件没有证明**（§5 层次 (iii)） |
| R10（P0） | KMS 态与 C*-动力系统的对应；限制后的态满足标准 KMS 条件 | 同一模块：\(\mathcal A=\overline{\texttt{bcAlg}}\)（`bcCStarAlg`，闭，`isClosed_bcCStarAlg`）；\(\sigma\) 限制到 \(\mathcal A\)（`bcEvolA t : 𝒜 →⋆ₐ[ℂ] 𝒜`，`bcEvolA_zero`、`bcEvolA_add`、`norm_bcEvolA`、`continuous_bcEvolA`：范数连续）；\(\omega_\beta\) 限制到 \(\mathcal A\)（`kmsStateA`：`kmsStateA_one`、`kmsStateA_star_mul_self_nonneg`、`kmsStateA_bcEvolA`）；`bcKMSCondition_kmsStateA`、`isBCKMSState_kmsStateA`。R8 与 R10 分开陈述：R8 是 \(B(\mathcal H)\) 层面的 `kms_entireExt`，R10 是 \((\mathcal A,\sigma)\) 上的 `BCKMSCondition` |
| R9（P1） | `BCRep.twist` 的完整结构等式 | `BCRep.ext`（`e`、`μ` 相等则结构相等，证明字段由证明无关性）；`BCRep.twist_zero : ρ.twist 0 = ρ`、`BCRep.twist_add : ρ.twist (t + s) = (ρ.twist s).twist t`。第 1、2 周定义未改 |
| R11（P2） | 依赖审计改为模块 / 命名空间 / 白名单组合 | `scripts/Month06DependencyAudit.lean`：无 \(\zeta\) 的四个第六月模块（除桥接模块外）389 个常量的传递闭包 5568 个常量。检查：精确名称与前缀（`riemannZeta`、`LSeries`、`ATNP.partitionFn`、`ATNP.gibbsState`）；名称中大小写不敏感的子串 `zeta` / `lseries`；Mathlib 模块前缀 `NumberTheory.LSeries`、`Harmonic.ZetaAsymp`、`ZetaValues`、`EulerProduct`；`ATNP.Weil.*` 模块；**ATNP 模块白名单**（闭包中实际出现 7 个：`StoneGenerator`、`BostConnes`、`ArithmeticHamiltonian` 与四个第六月模块，打印并比对）；**桥接隔离**：闭包不含 `BostConnesZeta` 的常量，`bcPartition` 的闭包不含 `riemannZeta`，桥接定理的闭包含 `riemannZeta`（正对照）；`StronglyContinuousUnitaryGroup` 字段与第四月名单一致 |
| 措辞 | 第 2 周成果称「β>1 的 Gibbs 型态，以及生成元和单项式上的 KMS 关系」 | 第 2 周周报正文不改（已审定）；`Research/BostConnes.md` §7.4 按此更正，并与本周两层分开 |
| 自伴与 KMS 不合并 | 若不能同时完成，不为赶进度合并成未经充分证明的结论 | 两项都完成，但分别在两个模块、两组定理中陈述；本周**没有**把 \(H\) 的自伴性与 KMS 条件合成一个定理，也没有用 \(e^{i\beta H}\) 的函数演算去定义 \(\sigma_{i\beta}\)（§5） |

## 3. 任务完成情况

| 编号 | 内容 | 结果（`文件路径 :: 声明名`） |
|---|---|---|
| W3-T0 | R9 结构等式 | 完成：`ATNP/Physics/BostConnesKMS.lean :: ATNP.BCRep.ext`、`ATNP.BCRep.twist_zero`、`ATNP.BCRep.twist_add` |
| W3-T1 | 最大乘法算子、稠密、对称、自伴 | 完成：`ATNP/Physics/ArithmeticSelfAdjoint.lean :: ATNP.multDomain`、`multOp`（`L2PNat →ₗ.[ℂ] L2PNat`）、`bcBasis_mem_multDomain`、`dense_multDomain`、`multOp_isFormalAdjoint`、`multOp_adjoint`（\((M_w)^\dagger=M_w\)）、`isSelfAdjoint_multOp`、`bcHam`（\(w=\) 第五月 `arithEnergy`）、`isSelfAdjoint_bcHam`。与 TauCeti `TauCeti/MeasureTheory/Function/Lp/MaximalMultiplication/Basic.lean :: MeasureTheory.Lp.isSelfAdjoint_maximalMultiplication` 结论相同，**不计原创** |
| W3-T2 | 生成元 \(=-H\)；Stone 接口实例 | 完成：`bcUnitaryGroup`（第五月 `diagUnitary` 打包为第四月 `StronglyContinuousUnitaryGroup`，未重新定义）、`tendsto_diffQuot_bcUnitaryGroup`（\(f\in D(H)\) 时差商在 \(\ell^2\) 中收敛到 \(iHf\)）、`mem_multDomain_of_tendsto`（反向：差商收敛则 \(f\in D(H)\)）、`generator_bcUnitaryGroup : bcUnitaryGroup.generator = -bcHam`（`LinearPMap` 等式：定义域与作用都相等）、`stoneGeneratorStatement_bcUnitaryGroup`（第四月接口第一个被证明的实例） |
| W3-T3 | 谱接口（只做能证明的部分） | 完成：`bcBasis_mem_bcHam_domain`、`bcHam_basis`（\(H\varepsilon_n=\log n\,\varepsilon_n\)）、`hasEigenvalue_bcHam_iff`（\(c\) 是本征值 \(\iff\exists n,\ c=\log n\)）、`bcWeight_eq_exp`（第 2 周权重 \(=e^{-\beta\log n}/Z(\beta)\)）。完整谱、预解式、紧预解式**未做** |
| W3-T4 | R8、R10 | 完成（解析元形式，见 §2）：`bcMono`、`bcMono_mul`、`adjoint_bcMono`、`bcAlg_eq_bcMonoAlg`、`mem_bcAlg_iff`、`IsEntireExt`、`IsEntireExt.unique`、`isEntireExt_bcMono`、`exists_entireExt`、`entireExt_mem_bcAlg`、`kms_entireExt`、`bcCStarAlg`、`bcEvolA`、`kmsStateA`、`BCKMSCondition`、`bcKMSCondition_kmsStateA`、`IsBCKMSState`、`isBCKMSState_kmsStateA` |
| W3-T5 | \(Z(\beta)=\zeta(\beta)\)，独立、非循环 | 完成：`ATNP/Physics/BostConnesZeta.lean :: ATNP.ofReal_bcPartition_eq_riemannZeta`（实 \(\beta>1\)）。顺序：第 2 周 `bcPartition` 定义为 \(\sum n^{-\beta}\)（不含 \(\zeta\)）⇒ 本模块用 Mathlib `zeta_eq_tsum_one_div_nat_add_one_cpow` 对接。只有根模块导入它（脚本 `grep` + 审计正反对照） |
| W3-T6 | 工程 | 完成：根导入与 docstring；`verify_month06.sh`（新关键声明 37 条、两个新模块的禁用引用、桥接模块不被 `ATNP/` 导入、边界语句 7 条、逐模块编译、全常量扫描五个模块、审计新输出）；`Month06Axioms.lean`、`Month06AxiomsAll.lean`；依赖审计（R11）；干净工作树日志 |
| W3-T7 | 文档 | 完成：`Research/BostConnes.md` §7；Definitions / ProofDependencies 第 3 周节；P8、P18、P22、P23、P24 更新 |

## 4. 关键证明要点

1. **自伴**：\(M_w\subseteq M_w^\dagger\) 由对称与稠密（`IsFormalAdjoint.le_adjoint`）。反向：对 \(g\in D(M_w^\dagger)\) 用 `adjoint_isFormalAdjoint` 与基向量 \(\varepsilon_n\in D(M_w)\) 得 \((M_w^\dagger g)(n)=w_n g(n)\)；\(M_w^\dagger g\in\ell^2\) 给出 \(g\in D(M_w)\)；两者定义域相等后用 `eq_of_le_of_domain_eq`。稠密：\(f=\sum f_n\varepsilon_n\)（`lp.hasSum_single`），部分和在定义域中。
2. **生成元**：\(\|\frac{U_tf-f}{t}-iHf\|^2=\sum_n|\frac{n^{it}-1}{t}-i\log n|^2|f_n|^2\)。逐项趋于 0（相位导数 `hasDerivAt_phase`）；控制函数 \((2|\log n||f_n|)^2\)，由 \(|e^{ix}-1|\le|x|\)（`Real.norm_exp_I_mul_ofReal_sub_one_le`）得 \(|\frac{n^{it}-1}{t}|\le|\log n|\)；级数控制收敛 `tendsto_tsum_of_dominated_convergence`。反向用坐标连续（`lp.norm_apply_le_norm`）。第四月约定 \(Gv=i\lim\frac{U_tv-v}{t}=i\cdot iHv=-Hv\)。
3. **单项式乘积**：\(e(r)\mu_c=\mu_ce(cr)\)、\(\mu_b^*e(s)=e(bs)\mu_b^*\)、\(\mu_{gb'}^*\mu_{gc'}=\mu_{c'}\mu_{b'}^*\)（\(\gcd(b',c')=1\)，第 1 周 `bcIso_mul_adjoint_comm`；gcd 分解用 `Nat.exists_coprime` 后提升到 `ℕ+`）。所以单项式的张成是星子代数，等于 `bcAlg`（双向包含，`Submodule.span_induction`）。
4. **解析延拓**：单项式 \(F(z)=e^{iz(\log n-\log m)}\mu_ne(r)\mu_m^*\)（`isEntireExt_bcMono`），再按线性推广到张成。唯一性：两个整延拓在实轴上相等，实轴在 0 处有聚点（`tendsto_ofReal_nhdsNE`），恒等定理 `AnalyticOnNhd.eq_of_frequently_eq`。
5. **KMS**：单项式上 \(\omega(a\,\sigma_{i\beta}(x))=n^{-\beta}m^{\beta}\omega(ax)=\omega(xa)\)（第 2 周 `kms_monomial`；`monoCoef_mul_I`），按线性推广到张成；整延拓唯一保证 \(\sigma_{i\beta}(b)\) 与选取无关。

## 5. 三个层次（任务单 §4 验收要求）

| 层次 | 内容 | 状态 |
|---|---|---|
| (i) 第 2 周 | \(\beta>1\) 的 Gibbs 型态 \(\omega_\beta\)，以及生成元和单项式上的 KMS 关系 \(\omega(xB)=c_x\omega(Bx)\)（\(\sigma_{i\beta}\) 按值给出） | 已审定，未改 |
| (ii) 本周 | 解析元形式：\(\sigma_{i\beta}(b)\) 定义为整延拓在 \(i\beta\) 的值（唯一），等式在稠密、\(\sigma\)-不变的整解析星子代数上成立；C*-动力系统 \((\mathcal A,\sigma)\) 与限制态 | 已证：`kms_entireExt`（R8）、`BCKMSCondition` / `isBCKMSState_kmsStateA`（R10） |
| (iii) 未做 | 带域函数形式：对一切 \(a,b\in\mathcal A\) 存在带域 \(0\le\operatorname{Im}z\le\beta\) 上的有界连续、内部全纯函数 \(F_{a,b}\)，边值为 \(\omega(a\sigma_t(b))\)、\(\omega(\sigma_t(b)a)\) | **未形式化，不声称**。(ii) ⇔ (iii) 是文献结果（Bratteli–Robinson 第 2 卷，编号待核对） |

\(H\) 的自伴性（`ArithmeticSelfAdjoint`）与 KMS 条件（`BostConnesKMS`）在两个模块中分别证明。`BostConnesKMS` 不导入 `ArithmeticSelfAdjoint`：\(\sigma_z\) 由单项式上的显式公式延拓，**不是** \(e^{izH}\cdot e^{-izH}\) 的函数演算（Mathlib 没有无界算子的函数演算）。

## 6. 与任务单的差异

1. **名称**：`star_bcMono` → `adjoint_bcMono`（\(B(\mathcal H)\) 上星即伴随，与第 1 周 `adjoint_bcIso` 的命名一致）；`mem_bcAlg_iff_mem_span` → `mem_bcAlg_iff`；`bcKMSCondition_kmsState` → `bcKMSCondition_kmsStateA`（条件是对 \(\mathcal A\) 上泛函陈述的）。任务单写的 Mathlib 名 `zeta_eq_tsum_one_div_nat_cpow` 实际使用 `zeta_eq_tsum_one_div_nat_add_one_cpow`（下标从 0 起，\(\sum_{n\ge0}(n+1)^{-s}\)，再经 `tsum_pnat_eq_tsum_succ` 对到 `ℕ+`）。
2. **文件**：任务单未定文件名；实际三个新模块 `ArithmeticSelfAdjoint.lean`、`BostConnesKMS.lean`、`BostConnesZeta.lean`。R9 的结构等式放在 `BostConnesKMS.lean`（第 2 周模块不改）。
3. **新增**：`multOp_neg`、`inner_diagUnitary`、`norm_slope_phase_sub_le`、`tendsto_lp_zero`、`bcHamDeriv`；`adjoint_mul'`、`bcPhase_mul_bcIso`、`adjoint_bcIso_mul_bcPhase`、`adjoint_bcIso_mul_bcIso_gcd`、`bcMono_mul_of_coprime`、`monoCoef`、`exists_entireExt_kms`（存在性与 KMS 同时归纳）、`IsBCKMSState`（态 + `BCKMSCondition`，因为 `BCKMSCondition` 本身对 \(\omega=0\) 也成立）。

## 7. 没有做、也不声称的内容

- **Stone 定理**：一般形式没有证明；`StoneGeneratorStatement` 只对 `bcUnitaryGroup` 一个群成立，`dilationGroup`、`translationGroup` 仍开放（P18）。\(e^{itH}\) 不是由函数演算定义的：「\(U_t=e^{itH}\)」只在「第四月生成元 \(=-H\)」的意义下成立。
- **谱**：只证明本征值集合 \(=\{\log n\}\)。\(H\) 的谱（闭包 \(\{\log n\}\) 是否就是谱）、预解式、紧预解式都没有（\(\log n\to\infty\) 但没有形式化紧预解式；任务单列为 P1 的「紧预解式」未完成）。
- **KMS**：层次 (iii) 未做；没有唯一性、分类、\(\hat{\mathbb Z}^\times\) 参数化、\(\beta\le1\)、相变（P23 开放）。`BCKMSCondition` 是本项目对 Bratteli–Robinson 解析元定义的特例化写法，没有与 TauCeti `IsKMSState` 对接。
- **泛代数**：\(\mathcal A\) 是正则表示的像的闭包，不是泛 Bost–Connes C*-代数（P22 开放）。
- **\(\zeta\)**：只有实 \(\beta>1\) 上 \(Z(\beta)=\zeta(\beta)\)；没有解析延拓、零点或谱陈述；没有「谱 = 零点」或任何 RH 相关结论。配分函数不是零点谱。

## 8. 自评

建议 **A−**（待审核）。依据：P0（T1 自伴、T2 生成元 \(=-H\)、T4 的 R8 与 R10）、P1（T0、T3 的可证部分、T5）、T6、T7 完成；第四月 Stone 接口有了第一个被证明的实例；KMS 条件从「按值」推进到解析元形式并落到 C*-动力系统上。削弱因素：(i) 乘法算子自伴是标准结果（TauCeti 已有一般形式，不计原创）；(ii) KMS 只到解析元形式，带域形式与分类未做；(iii) 紧预解式未完成；(iv) 仍只在正则表示中。

## 9. 台账

- `Audit/Month06_Week02.md`（第 2 周评审归档）、任务单 `Research/MonthlyPlans/Month06_Week03.md`（状态行）。
- `Research/BostConnes.md` §7（新）；`Research/Definitions/Month06_BostConnesAlgebra.md`、`Research/ProofDependencies/Month06.md` 第 3 周节；`Research/Definitions.md`、`Research/ProofDependencies.md` 索引行。
- `Research/OpenProblems.md`：P8、P18、P22、P23、P24 更新（P24 的自伴与生成元部分已解决，谱部分仍开放；其余仍开放）。
- `PROJECT_STATUS.md`（第 2 周审核结果、第 2 周文档 CI 补记、第 3 周条目、验证入口）、`RESEARCH_LOG.md`、`process.md`；第 2 周周报状态行。

## 10. 下一步

停止，等待独立审核。第 4 周（散射复核 P25–P28、有限维密度矩阵 / 部分迹 / 熵最小接口、月末审计）在审核通过后再启动。
