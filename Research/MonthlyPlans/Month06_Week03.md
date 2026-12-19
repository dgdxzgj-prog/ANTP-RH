# ATNP-RH 第六个月第 3 周任务单：无界算术 Hamiltonian 与标准 KMS 条件

版本 1.0 · 2026-12-19（第 2 周独立审核 A−、通过并批准启动第 3 周后执行）  
名义周期：2027-05-04 – 05-10  
状态：**已完成，等待独立审核**（代码 `599b158`，CI run 50441571621 success；周报 `Research/WeeklyReports/Month06/Week03.md`）。  
依据：[`第六个月开发计划.md`](../../第六个月开发计划.md) §4 第 3 周、§6 修正 3、4；第 2 周审核意见（归档于 [`Audit/Month06_Week02.md`](../../Audit/Month06_Week02.md)）。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。不修改第四、第五月冻结模块，不修改第 1、2 周已审定义。**完成后停止，等待独立审核。**

## 0. 第 2 周审核遗留项

| 编号 | 审核意见 | 本周处理 |
|---|---|---|
| R8（P0） | 标准 KMS 条件尚未完成 | W3-T4：单项式 \(\mu_ne(r)\mu_m^*\) 张成 `bcAlg`；每个 `bcAlg` 元素是 \(\sigma\) 的**整解析元**（\(t\mapsto\sigma_t(b)\) 延拓为 \(\mathbb C\to B(\mathcal H)\) 的整函数，延拓唯一）；在此稠密、\(\sigma\)-不变的解析星子代数上证明 \(\omega(a\,\sigma_{i\beta}(b))=\omega(ba)\)（Bratteli–Robinson 第 2 卷 KMS 定义的解析元形式，编号待核对） |
| R10（P0） | KMS 态与 C*-动力系统的对应 | W3-T4：C*-代数 \(\mathcal A=\overline{\texttt{bcAlg}}\)，\(\sigma_t\) 限制到 \(\mathcal A\) 为范数连续的自同构群（第 2 周已证的不变性与连续性打包），\(\omega_\beta\) 限制到 \(\mathcal A\) 是态；与 R8 分别验收 |
| R9（P1） | `BCRep.twist` 缺完整结构等式 | W3-T0：`BCRep.ext`、`BCRep.twist_zero`、`BCRep.twist_add`（结构等式） |
| R11（P2） | 依赖审计改为模块 / 命名空间 / 白名单组合 | W3-T6：`Month06DependencyAudit.lean` 增加 ATNP 模块白名单、Mathlib 禁用模块前缀、名称子串检查；\(\zeta\) 桥接模块隔离检查 |
| 措辞 | 第 2 周成果应称「β>1 的 Gibbs 型态，以及生成元和单项式上的 KMS 关系」 | 第 3 周文档按此区分三个层次；第 2 周周报不改（已审定），在 `Research/BostConnes.md` §7 中更正表述 |

## 1. 约定

- \(\mathcal H=\ell^2(\mathbb N^\times)\)，\(U_tf(n)=n^{it}f(n)\)（第五月 `diagUnitary`）。**\(U_t=e^{itH}\)**，\(H\varepsilon_n=(\log n)\varepsilon_n\)。第四月 `StronglyContinuousUnitaryGroup.generator` 的约定是 \(Gv=i\lim_{t\to0}(U_tv-v)/t\)（形式上 \(U_t=e^{-itG}\)），因此本群的第四月生成元应为 \(G=-H\)。两处约定显式换算，不隐式切换。
- 内积：Mathlib 约定对第一变元共轭线性。
- KMS 约定同第五月、第 2 周：\(\omega(AB)=\omega(B\,\sigma_{i\beta}(A))\)；解析元形式写作 \(\omega(a\,\sigma_{i\beta}(b))=\omega(ba)\)（同一恒等式，字母互换）。\(\sigma_{i\beta}(b)\) 定义为 \(t\mapsto\sigma_t(b)\) 的整延拓在 \(i\beta\) 的值，不再「按值给出」。

## 2. 任务

| 编号 | 内容 | 预期 Lean 声明（名称以实现为准） | 优先级 |
|---|---|---|---|
| W3-T0 | R9：`BCRep` 结构等式 | `BCRep.ext`、`BCRep.twist_zero`、`BCRep.twist_add` | P1 |
| W3-T1 | 实乘子 \(\lambda:\mathbb N^+\to\mathbb R\) 的最大乘法算子：定义域、良定义、基向量与有限支撑在定义域中、定义域稠密、对称、**自伴**。\(H\) 取 \(\lambda=\log\)（第五月 `arithEnergy`） | `multDomain`、`multOp`、`bcBasis_mem_multDomain`、`dense_multDomain`、`multOp_isFormalAdjoint`、`multOp_adjoint`、`isSelfAdjoint_multOp`、`bcHam`、`isSelfAdjoint_bcHam` | P0 |
| W3-T2 | 第五月酉群打包为第四月 `StronglyContinuousUnitaryGroup`；第四月生成元 \(=-H\)（定义域相等 + 作用相等）；`StoneGeneratorStatement` 对该群成立（第四月接口第一个被证明的实例） | `bcUnitaryGroup`、`tendsto_diffQuot_bcUnitaryGroup`、`generator_bcUnitaryGroup`、`stoneGeneratorStatement_bcUnitaryGroup` | P0 |
| W3-T3 | 谱接口（只做能证明的部分）：\(H\varepsilon_n=\log n\,\varepsilon_n\)；\(H\) 的**本征值集合**恰为 \(\{\log n\}\)；Gibbs 权重 \(n^{-\beta}=e^{-\beta\log n}\)。完整谱、紧预解式不做（写入「未做」） | `bcHam_basis`、`hasEigenvalue_bcHam_iff`、`bcWeight_eq_exp` | P1 |
| W3-T4 | R8 / R10：单项式；\(\mathrm{span}\{\mu_ne(r)\mu_m^*\}=\) `bcAlg`；整解析延拓及唯一性；\(\sigma_{i\beta}\) 在 `bcAlg` 上的值；解析元形式 KMS 条件；限制到 \(\mathcal A\) 的 C*-动力系统与态 | `bcMono`、`bcMono_mul`、`star_bcMono`、`mem_bcAlg_iff_mem_span`、`IsEntireExt`、`IsEntireExt.unique`、`exists_entireExt`、`kms_entireExt`、`BCKMSCondition`、`bcKMSCondition_kmsState`、`bcCStarAlg`、`kmsStateA` | P0 |
| W3-T5 | \(Z(\beta)=\zeta(\beta)\)：**独立模块**，在第 2 周级数定义之后、通过 Mathlib 的 Dirichlet 级数表示 `zeta_eq_tsum_one_div_nat_cpow` 证明；其他第六月模块不导入它（审计检查） | `ofReal_bcPartition_eq_riemannZeta` | P1 |
| W3-T6 | 工程：根导入；`verify_month06.sh`；`Month06Axioms` / `Month06AxiomsAll`；依赖审计按 R11 加强；干净工作树日志 | — | P0 |
| W3-T7 | 文档：`Research/BostConnes.md` §7（Hamiltonian、标准 KMS 条件、\(\zeta\) 桥接与推导顺序）；Definitions / ProofDependencies 第 3 周节；P23、P24 更新；周报、台账 | — | P1 |

## 3. 证明路线

- **自伴**（T1）：\(H\subseteq H^*\) 由对称 + 稠密（`IsFormalAdjoint.le_adjoint`）。反向：若 \(g\in D(H^*)\)，取 \(f=\varepsilon_n\in D(H)\) 得 \((H^*g)(n)=\lambda_n g(n)\)，而 \(H^*g\in\ell^2\)，故 \(g\in D(H)\)。与 TauCeti `TauCeti/MeasureTheory/Function/Lp/MaximalMultiplication/Basic.lean :: MeasureTheory.Lp.isSelfAdjoint_maximalMultiplication` 结论相同（TauCeti 对一般测度用截断集；离散情形改用基向量），**不计为原创**。
- **生成元**（T2）：\(f\in D(H)\) 时 \(\|(U_tf-f)/t-iHf\|^2=\sum_n|\frac{n^{it}-1}{t}-i\log n|^2|f_n|^2\to0\)，由 \(|\frac{e^{ixt}-1}{t}-ix|\le2|x|\) 与级数的控制收敛（`tendsto_tsum_of_dominated_convergence`）。反向：若差商在 \(\ell^2\) 中收敛到 \(w\)，坐标连续给出 \(w_n=i\log n\,f_n\)，故 \(f\in D(H)\)。
- **单项式乘法封闭**（T4）：\(e(r)\mu_c=\mu_ce(cr)\)，\(\mu_b^*e(s)=e(bs)\mu_b^*\)，\(\mu_{gb'}^*\mu_{gc'}=\mu_{b'}^*\mu_{c'}=\mu_{c'}\mu_{b'}^*\)（\(\gcd(b',c')=1\)，第 1 周 `bcIso_mul_adjoint_comm`）。故 \((\mu_ae(r)\mu_b^*)(\mu_ce(s)\mu_d^*)=\mu_{ac'}e(c'r+b's)\mu_{db'}^*\)。
- **解析延拓**（T4）：单项式 \(\sigma_z(x)=e^{iz(\log n-\log m)}x\)；唯一性用恒等定理（`AnalyticOnNhd.eq_of_frequently_eq`，实轴在 0 处聚点）。KMS：\(\omega(x\,a)=n^{-\beta}m^{\beta}\omega(a\,x)\)（第 2 周 `kms_monomial`）\(=\omega(a\,\sigma_{i\beta}(x))\)，再按线性推广到 span。

## 4. 验收

- T1、T2（含自伴与生成元 \(=-H\)）与 T4（R8、R10 分别）为 P0；T0、T3、T5 为 P1；T6 必需。
- 区分并分别陈述：(i) 第 2 周的 Gibbs 型态与生成元 / 单项式 KMS 关系；(ii) 本周的解析元形式 KMS 条件（稠密解析子代数上）；(iii) 带域函数形式在整个 \(\mathcal A\) 上的 KMS 条件——(iii) 与 (ii) 的等价是文献结果，本周**不**形式化、不声称。
- 不声称：Stone 定理（一般形式）；\(e^{itH}\) 作为函数演算；\(H\) 的谱等于 \(\{\log n\}\)（只证本征值集合）；紧预解式；KMS 唯一性、分类、相变；泛代数。
- \(\zeta\) 只出现在桥接模块；其余第六月模块的依赖闭包不含 \(\zeta\)（审计）。
- 新模块独立编译；`#print axioms` 只含三项标准公理；全常量扫描非标准公理 0；第三至第五月回归通过。

## 5. 风险

| 风险 | 处理 |
|---|---|
| 控制收敛在 `lp` 范数下的表述繁琐 | 先证 \(\|\cdot\|^2=\sum\) 的形式，再对 \(\sum\) 用 `tendsto_tsum_of_dominated_convergence` |
| `LinearPMap` 伴随的定义域刻画 | 用 `mem_adjoint_domain_iff` / `adjoint_apply_eq`（需稠密） |
| 恒等定理的「聚点」条件 | 实轴经 `ofReal` 映 \(\mathcal N_{\ne}(0)\) 到 \(\mathcal N_{\ne}(0)\) |
| 单项式乘法的 gcd 分解在 `ℕ+` 上 | 用 `Nat.exists_coprime` 后提升到 `ℕ+` |
| 若 T4 只能完成一部分 | 按 (i)/(ii)/(iii) 分层报告，不合并为未证结论 |
