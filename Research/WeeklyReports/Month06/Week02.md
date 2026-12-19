# 第六个月第 2 周周报：时间演化与 KMS 态

日期：2026-12-19（**提前启动**；名义周期 2027-04-27 – 05-03）。第 1 周独立审核 A−、有条件通过并批准启动第 2 周后，按用户指令「请读取审核意见然后结合第六月的计划开展第2周的研发」执行。  
任务单：`Research/MonthlyPlans/Month06_Week02.md`（版本 1.0）。  
状态：**独立审核 A−，通过**（2026-12-19，评审归档 `Audit/Month06_Week02.md`；批准第 3 周）。本周成果按评审称为「\(\beta>1\) 的 Gibbs 型态，以及生成元和单项式上的 KMS 关系」（见 `Research/BostConnes.md` §7.4）。文档提交 `e1bb632`，CI run 50436841991 success。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `b37ae83e8ad85dea2ed9879657b3984f36b58652` |
| CI | [run 50436286733](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50436286733)，success，`headSha` 一致；Month 03 / 04 / 05 / 06 四个验证步骤均 success |
| 干净工作树日志 | `Research/WeeklyReports/Month06/Week02-verify.log`，首行 `commit: b37ae83…`（跟踪文件无改动；未跟踪的只有 `Audit/week01_review_og.jpg` 与本周任务单，任务单随文档提交） |
| 公理 | `scripts/Month06Axioms.lean`：150 个声明（第 1 周 76 + 第 2 周 74），全部只依赖 `propext`、`Classical.choice`、`Quot.sound`；`scripts/Month06AxiomsAll.lean`：`BostConnesAlgebra` 134 个常量、`BostConnesDynamics` 116 个常量，共 250 个，非标准公理 0 |
| 依赖闭包（新，R5） | `scripts/Month06DependencyAudit.lean`：第六月 250 个常量的类型与值的**传递**闭包共 4922 个常量，其中不含 `riemannZeta`、`completedRiemannZeta`、`LSeries*`、第五月 `ATNP.partitionFn` / `ATNP.gibbsState`，也不含 `ATNP.Weil.*` 模块中的任何常量。健全性检查：闭包确实包含 `Real`、`CauSeq`、`Complex.exp` 与第五月 `ATNP.diagUnitary`、`ATNP.arithEnergy`（遍历到 Mathlib 深层） |
| `BCRep` 字段（新，R5） | 同一脚本：`getStructureFields ATNP.BCRep` 与审定名单 `[e, μ, e_zero, e_add, adjoint_e, adjoint_μ_mul_μ, μ_mul, μ_mul_adjoint_comm, adjoint_μ_mul_e_mul_μ, μ_mul_e_mul_adjoint]` 完全一致（10 个） |
| `sorry` / `axiom` | 无（`verify_month06.sh` 检查） |
| 禁用引用 | `BostConnesAlgebra.lean` 的原检查保留；`BostConnesDynamics.lean` 不引用 \(\zeta\)、L 级数、零点、`spectrum`、`gibbsState`、`partitionFn`（脚本检查）；两个模块 docstring 的边界语句由脚本 `grep` 确认 |
| 回归 | 本地 `verify_month03.sh` – `verify_month06.sh` 全部通过；CI 依次运行四个步骤 |
| 第 1 周文档提交 CI（补记） | `68188c1` 的 [run 50304405938](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50304405938) success，`headSha` 一致 |

## 2. 第 1 周审核通过条件与建议的处理

| 编号 | 审核意见 | 处理 |
|---|---|---|
| R1 / R3 | 保留正则表示与泛 C*-代数的边界；不把第 1 周说成已构造 Bost–Connes C*-代数 | 新模块 docstring 的 **Boundary** 段、`bcAlg` 的 docstring 都写「正则表示的像，不是泛代数」；脚本 `grep` 该语句。P22 保持开放 |
| R2 | 补 `BCRep.mu_one` 等基础接口定理 | `ATNP/Physics/BostConnesDynamics.lean :: ATNP.BCRep.μ_one`（由字段 \(\mu_1^*\mu_1=1\) 与 \(\mu_1\mu_1=\mu_1\) 推出，没有加字段）、`BCRep.e_mem_unitary`、`BCRep.μ_mul_adjoint_idem`、`BCRep.star_μ_mul_adjoint` |
| R4 | 第五月冻结与公理审计标准 | 第五月模块与第 1 周模块未改动；新代码只在新模块；审计沿用并扩展 |
| R5 | 依赖闭包检查、`BCRep` 字段完整性检查、定义与实现对应 | `scripts/Month06DependencyAudit.lean`（见 §1）；对应关系见 §4 与 `Research/Definitions/Month06_BostConnesAlgebra.md` 第 2 周节 |
| R6 | 有限维 / 无限维 / 强 / 范数 / 闭包分开 | 本周全部在 \(\ell^2(\mathbb N^\times)\) 上，没有有限截断；范数连续只对 `bcAlg` 的**范数闭包**证明；整体 \(B(\mathcal H)\) 上不声称范数连续（那是错的），也没有证强连续 |
| R7 | 记录对 `bcIso_mul_bcPhase_mul_adjoint` 的依赖 | 审计脚本按传递闭包列出：第六月常量中只有 `BCRep.regular`（第 1 周）与 `regular_twist_μ`（经 `BCRep.regular`）依赖它。本周 \(\sigma_t\)、闭包、KMS 的定理都**不**依赖它。`Research/ProofDependencies/Month06.md` 第 2 周节记录 |
| 第 3 周提醒 | \(Z(\beta)=\zeta(\beta)\) 的推导顺序要避免循环 | 本周 `bcPartition` 直接定义为 \(\sum_{n\ge1}n^{-\beta}\)，没有调用、也没有识别 \(\zeta\)；依赖闭包检查确认 |

## 3. 任务完成情况

文件均为 `ATNP/Physics/BostConnesDynamics.lean`（导入第 1 周模块与 Mathlib `Mathlib.Algebra.Star.UnitaryStarAlgAut`）。

| 编号 | 内容 | 结果（`文件路径 :: 声明名`） |
|---|---|---|
| W2-T0 | `BCRep` 基础定理 | 完成：`BCRep.μ_one`、`BCRep.e_mem_unitary`、`BCRep.μ_mul_adjoint_idem`、`BCRep.star_μ_mul_adjoint` |
| W2-T1 | \(\sigma_t\) 星代数自同构；群律；生成元 | 完成：`bcU t : unitary B(ℓ²)`（第五月 `diagUnitary t`，经 `Unitary.linearIsometryEquiv`，未重新定义）、`bcU_add`、`bcU_zero`、`star_bcU_apply`；`bcEvol t := Unitary.conjStarAlgAut ℂ _ (bcU t)`（\(a\mapsto U_taU_t^*\)）、`bcEvol_zero`、`bcEvol_add`、`norm_bcEvol`；`bcEvol_bcPhase`（\(\sigma_t(e(r))=e(r)\)）、`bcEvol_bcIso`（\(\sigma_t(\mu_n)=n^{it}\mu_n\)，\(n^{it}\) 即第五月 `phase arithEnergy t n`）、`bcEvol_bcIsoAdj`（\(\sigma_t(\mu_n^*)=n^{-it}\mu_n^*\)，记为 \(\overline{n^{it}}\)）；Check `bcEvol_bcIso_one` |
| W2-T2 | 抽象层关系保持（计分项） | 完成：`BCRep.twist t ρ`（\(e\) 不变，\(\mu_n\mapsto n^{it}\mu_n\)），**十个字段逐一证明**；`twist_e`、`twist_μ`、`twist_zero_μ`（\(t=0\) 恒等）、`twist_twist_μ`（\(\mathrm{tw}_t\circ\mathrm{tw}_s=\mathrm{tw}_{t+s}\)，在 \(\mu\) 上）、`regular_twist_μ`（正则表示上 \(\mathrm{tw}_t\) 与 \(\sigma_t\) 一致）。名称与任务单的差异见 §5 |
| W2-T3 | 保持生成的星子代数及闭包 | 完成：`bcGen`、`bcAlg := StarAlgebra.adjoin ℂ bcGen`、`bcEvol_mem_bcAlg`（`StarAlgHom.map_adjoin` + `adjoin_le`）、`isometry_bcEvol`、`bcEvol_mem_bcAlg_closure`（等距 ⇒ 连续 ⇒ `map_mem_closure`） |
| W2-T4 | 闭包上范数连续 | 完成：`continuous_bcEvol_bcPhase`、`continuous_bcEvol_bcIso`（第五月 `continuous_phase`）；`bcContSub`（使 \(t\mapsto\sigma_t(a)\) 范数连续的 \(a\) 构成星子代数）、`isClosed_bcContSub`（\(\sigma_t\) 等距 + 一致极限，`continuous_of_uniform_approx_of_continuous`）、`continuous_bcEvol_of_mem_closure` |
| W2-T5 | \(\beta>1\) 的 KMS 态 | 完成：`bcPartition`（级数和）、`bcPartition_pos`、`bcWeight`、`tsum_bcWeight`、`bcWeight_mul`；`kmsState hβ : B(ℓ²) →L[ℂ] ℂ`（`LinearMap.mkContinuous`，范数界 1）、`kmsState_one`、`kmsState_star_mul_self_nonneg`（\(\omega(a^*a)=Z^{-1}\sum n^{-\beta}\|a\varepsilon_n\|^2\ge0\)）、`kmsState_bcEvol`（\(\omega\circ\sigma_t=\omega\)）；KMS 关系 `kms_bcPhase`、`kms_bcIso`（\(\omega(\mu_mB)=m^{-\beta}\omega(B\mu_m)\)）、`kms_bcIsoAdj`（\(\omega(\mu_m^*B)=m^{\beta}\omega(B\mu_m^*)\)）、`kms_monomial`（\(\omega(xB)=n^{-\beta}m^{\beta}\omega(Bx)\)，\(x=\mu_ne(r)\mu_m^*\)），\(B\) 均为任意有界算子；Check `kmsState_bcIso_mul_adjoint`（\(\omega(\mu_n\mu_n^*)=n^{-\beta}\)） |
| W2-T6 | 工程 | 完成：根导入与 docstring；`verify_month06.sh`（新模块关键声明 25 条、禁用引用、边界语句、逐模块编译、依赖审计）；`Month06Axioms.lean`、`Month06AxiomsAll.lean`；新增 `Month06DependencyAudit.lean`；干净工作树日志 |
| W2-T7 | 文档 | 完成：`Research/BostConnes.md` §5、§6；Definitions / ProofDependencies 第 2 周节；P22、P23 更新 |

## 4. 关键证明要点

1. **\(\sigma_t\) 是自同构而不是只在生成元上的映射**：直接取 Mathlib 的 `Unitary.conjStarAlgAut`，群律由 `bcU_add`（第五月 `diagUnitary` 的相位加法）与 `map_mul` 得到，等距由 C*-范数对酉元的不变性（`CStarRing.norm_mem_unitary_mul`、`norm_mul_mem_unitary`）得到。
2. **生成元公式**：逐点计算 \((U_t\mu_nU_t^*f)(j)\)：在 \(j=nk\) 时得 \((nk)^{it}k^{-it}f(k)=n^{it}f(k)\)（`phase_arithEnergy_mul`），在 \(n\nmid j\) 时两边为 0；用 `linear_combination` 处理相位乘积。
3. **抽象 twist**：每个字段只需相位的三条事实：\(\overline{n^{it}}n^{it}=1\)、\(m^{it}n^{it}=(mn)^{it}\)、标量与算子乘法交换（`BCRep.smul_mul_mul_smul`）。互素交换与两条交叉关系中相位成对抵消，因此**不需要** \(e\) 的任何性质，也不用 `bcIso_mul_bcPhase_mul_adjoint`。
4. **KMS 重标号**：\(\omega(\mu_mB)\) 的被加函数在非 \(m\) 的倍数处为 0（`bcIsoAdj_basis_of_not_dvd` 的对偶），写成沿 \(k\mapsto mk\) 的零延拓后用 `tsum_extend_zero`，与第 1 周 \(\mu_n\) 的构造同一技巧。权重 \(\frac{(mk)^{-\beta}}{Z}=m^{-\beta}\frac{k^{-\beta}}{Z}\)（`bcWeight_mul`）。
5. **正性**：对角元 \(\langle\varepsilon_n,a^*a\varepsilon_n\rangle=\|a\varepsilon_n\|^2\)（`diag_eq_inner`、`adjoint_inner_right`），和式是实数的级数（`Complex.ofReal_tsum`）。

## 5. 与任务单的差异

1. **名称**：任务单的 `BCRep.twist_zero`、`BCRep.twist_twist` 实现为 `BCRep.twist_zero_μ`、`BCRep.twist_twist_μ`：只在 \(\mu\) 上陈述（\(e\) 分量由 `twist_e` 为 `rfl`）。`BCRep` 没有 `ext` 定理（它含证明字段，等式需结构外延性），本周不加，以免改第 1 周定义。`regular_twist_μ` 在命名空间 `ATNP` 下，不在 `ATNP.BCRep` 下。
2. **新增**：`bcBasis`（\(\varepsilon_k\)）及其在 \(e(r)\)、\(\mu_n\)、\(\mu_n^*\)、\(U_t^*\) 下的像；`bcWeight`；`bcContSub`；`diag_eq_inner`；`summable_kms`。
3. **单项式 KMS** 原列为争取项，已完成。

## 6. 没有做、也不声称的内容

- **泛代数**：所有对象在 \(\ell^2(\mathbb N^\times)\) 的正则表示中；`bcAlg` 是正则表示的像生成的星子代数，不是泛 Bost–Connes C*-代数（P22 仍开放），忠实性仍未陈述。
- **KMS 分类**：只构造**一个** \(\beta>1\) 的 KMS 态（文献中对应 \(\hat{\mathbb Z}^\times\) 的单位元的那个极端态，文献，待核对）。没有唯一性、没有 \(\hat{\mathbb Z}^\times\) 参数化、没有 \(\beta\le1\) 的情形、没有 \(\beta=1\) 相变（P23 仍开放）。第五月有限维 Gibbs 态的唯一性没有被用来推断任何无限维结论。
- **KMS 条件的形式**：在生成元与单项式 \(x\) 上证明 \(\omega(xB)=c_x\,\omega(Bx)\)（\(B\) 任意）。没有证明单项式张成 `bcAlg` 的稠密子空间，没有对 \(\sigma_t\) 的解析延拓陈述 KMS 条件，也没有使用 TauCeti 的 `IsKMSState`。
- **连续性**：范数连续只在 `bcAlg` 的闭包上；在整个 \(B(\mathcal H)\) 上 \(\sigma_t\) 不是逐点范数连续，强连续性本周没有证明。
- **具体表示中的关系保持**：\(\mathrm{Ad}\,U_t\) 保持算子关系是自动的，不计分；计分的是 `BCRep.twist`。
- **\(\zeta\)**：\(Z(\beta)\) 是级数定义，本周没有把它与 \(\zeta(\beta)\) 等同，也没有 \(\zeta\)、零点、谱、RH 的任何陈述。\(Z(\beta)=\zeta(\beta)\) 及其推导顺序是第 3 周的事项。
- 没有无界 Hamiltonian、生成元或自伴性的陈述（第 3 周）。

## 7. 自评

建议 **A−**（待审核）。依据：任务单 P0（T0、T1、T2、T3、T6）与 P1（T4、T5、T7）全部完成，含争取项（闭包上范数连续、单项式 KMS）；审核 R1–R7 逐项落实，新增的依赖闭包审计让「不经 \(\zeta\)」成为可检查的事实。削弱因素：(i) \(\sigma_t=\mathrm{Ad}\,U_t\)、等距、闭包不变都是标准论证；(ii) KMS 只有一个态，条件只在单项式上，离分类（P23）还很远；(iii) 仍只在正则表示中，泛代数（P22）未动。

## 8. 台账

- `Research/BostConnes.md` §5、§6（新）；`Research/Definitions/Month06_BostConnesAlgebra.md`、`Research/ProofDependencies/Month06.md` 第 2 周节；`Research/Definitions.md`、`Research/ProofDependencies.md` 索引行。
- `Research/OpenProblems.md`：P22、P23 更新（均仍开放）。
- `PROJECT_STATUS.md`（第 1 周审核结果、第 1 周文档 CI 补记、第 2 周条目、验证入口）、`RESEARCH_LOG.md`、`process.md`；第 1 周周报状态行；任务单状态行。

## 9. 下一步

停止，等待独立审核。第 3 周（无界 \(H=\log n\)、定义域、对称与自伴、第五月酉群的生成元；\(Z(\beta)=\zeta(\beta)\) 的非循环推导顺序）在审核通过后再启动。
