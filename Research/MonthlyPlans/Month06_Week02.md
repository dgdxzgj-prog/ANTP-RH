# ATNP-RH 第六个月第 2 周任务单：时间演化与 KMS 态

版本 1.0 · 2026-12-19（第 1 周独立审核评 A−、有条件通过并批准启动第 2 周后执行）  
名义周期：2027-04-27 – 05-03  
依据：[`第六个月开发计划.md`](../../第六个月开发计划.md) §4 第 2 周、§6 修正 2、8；第 1 周审核意见（用户粘贴，2026-12-18）。  
状态：**已完成，等待独立审核**（代码 `b37ae83`，CI run 50436286733 success；周报 `Research/WeeklyReports/Month06/Week02.md`）。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。不修改第五月冻结模块，不修改第 1 周已审定义。**完成后停止，等待独立审核。**

## 0. 第 1 周审核的通过条件与遗留项

| 编号 | 审核意见 | 本周处理 |
|---|---|---|
| R1 | 保留正则表示与泛 C*-代数的边界说明 | 新模块 docstring、周报、`Research/BostConnes.md` §5 统一写「正则表示的像」；P22 保持开放 |
| R2 | 补 `BCRep.mu_one` 等基础接口定理 | W2-T0：`BCRep.μ_one`（由 \(\mu_1^*\mu_1=1\) 与 \(\mu_1^2=\mu_1\) 推出）、`BCRep.e_mem_unitary`、`BCRep.μ_mul_adjoint_idem`、`BCRep.star_μ_mul_adjoint` |
| R3 | 不把第 1 周描述为已构造 Bost–Connes C*-代数 | 同 R1 |
| R4 | 保持第五月冻结与公理审计标准 | 新代码放新模块 `BostConnesDynamics.lean`；沿用 `verify_month06.sh` |
| R5 | 验证脚本增加依赖闭包检查、`BCRep` 字段完整性检查 | W2-T6：`scripts/Month06DependencyAudit.lean`（第六月全部常量的**传递**依赖闭包中不含 \(\zeta\)、零点、Gibbs、配分函数等常量；`BCRep` 字段名单与预期完全一致） |
| R6 | 有限维 / 无限维 / 强收敛 / 范数收敛 / 范数闭包分开 | 本周全部在 \(\ell^2(\mathbb N^\times)\) 上，不用有限截断；范数连续只对生成的 C*-子代数陈述 |
| R7 | `bcIso_mul_bcPhase_mul_adjoint` 作为核心依赖，使用处记录 | `Research/ProofDependencies/Month06.md` 第 2 周节逐条标出 |

## 1. 数学对象与约定

- \(U_t\)：第五月 `diagUnitary t`，\(U_t\varepsilon_k=k^{it}\varepsilon_k\)（`phase arithEnergy t k` \(=e^{it\log k}\)）。作为 \(B(\mathcal H)\) 的酉元 `bcU t`。
- \(\sigma_t(a)=U_taU_t^*\)：Mathlib `conjStarAlgAut`，是 \(B(\mathcal H)\) 的星代数自同构。
- 预期：\(\sigma_t(e(r))=e(r)\)，\(\sigma_t(\mu_n)=n^{it}\mu_n\)，\(\sigma_t(\mu_n^*)=n^{-it}\mu_n^*\)。手算：\((U_t\mu_nU_{-t}f)(nk)=(nk)^{it}k^{-it}f(k)=n^{it}f(k)\)。
- KMS（实 \(\beta>1\)）：\(Z(\beta)=\sum_{n\in\mathbb N^+}n^{-\beta}\)（**直接定义为该级数的和**，不调用 \(\zeta\)；它等于 \(\zeta(\beta)\) 是第五月已证事实，本周不使用），\(\omega_\beta(a)=Z(\beta)^{-1}\sum_nn^{-\beta}\langle\varepsilon_n,a\varepsilon_n\rangle\)。
- KMS 条件采用第五月约定 \(\omega(AB)=\omega(B\sigma_{i\beta}(A))\)，\(\sigma_{i\beta}\) **只在生成元上**按值给出（计划 §6 修正 8）：\(\sigma_{i\beta}(e(r))=e(r)\)，\(\sigma_{i\beta}(\mu_n)=n^{-\beta}\mu_n\)，\(\sigma_{i\beta}(\mu_n^*)=n^{\beta}\mu_n^*\)。手算：\(\omega(\mu_nB)=Z^{-1}\sum_k(nk)^{-\beta}\langle\varepsilon_k,B\varepsilon_{nk}\rangle=n^{-\beta}\omega(B\mu_n)\)。
- 检查：\(\omega_\beta(\mu_n\mu_n^*)=n^{-\beta}\)（\(=\omega_\beta(\pi(\pi_n))\)，文献中的 Bost–Connes 公式）。

## 2. 任务

模块：`ATNP/Physics/BostConnesDynamics.lean`（导入 `BostConnesAlgebra`）。名称以实现为准。

| 编号 | 内容 | 预期 Lean 声明 | 优先级 |
|---|---|---|---|
| W2-T0 | 审核遗留 R2：`BCRep` 基础定理 | `BCRep.μ_one`、`BCRep.e_mem_unitary`、`BCRep.μ_mul_adjoint_idem`、`BCRep.star_μ_mul_adjoint` | P0 |
| W2-T1 | \(\sigma_t\) 是星代数自同构；群律；生成元上的作用 | `bcU`、`bcEvol`、`bcEvol_zero`、`bcEvol_add`、`norm_bcEvol`、`bcEvol_bcPhase`、`bcEvol_bcIso`、`bcEvol_bcIsoAdj`；Check `bcEvol_bcIso_one`（\(t\) 任意，\(\sigma_t(\mu_1)=\mu_1\)） | P0 |
| W2-T2 | 抽象层关系保持（计分项）：`BCRep` 在 \(\mu_n\mapsto n^{it}\mu_n\) 下封闭；群作用律；正则表示上与 \(\sigma_t\) 一致 | `BCRep.twist`、`BCRep.twist_zero`、`BCRep.twist_twist`、`BCRep.regular_twist_μ` | P0 |
| W2-T3 | \(\sigma_t\) 保持生成的星子代数及其范数闭包 | `bcGen`、`bcAlg`、`bcEvol_mem_bcAlg`、`bcEvol_mem_bcAlg_closure` | P0 |
| W2-T4 | 闭包上 \(t\mapsto\sigma_t(a)\) 范数连续（生成元：\(\|\sigma_t(\mu_n)-\mu_n\|\to0\)；\(\sigma_t\) 等距 + 一致逼近） | `continuous_bcEvol_bcIso`、`continuous_bcEvol_of_mem_closure` | P1 |
| W2-T5 | \(\beta>1\) 的 KMS 态：收敛、线性有界、\(\omega(1)=1\)、\(\omega(a^*a)\ge0\)、\(\sigma_t\)-不变；生成元上的 KMS 条件；推广到单项式 \(\mu_ne(r)\mu_m^*\)；Check \(\omega(\mu_n\mu_n^*)=n^{-\beta}\) | `bcPartition`、`kmsState`、`kmsState_one`、`kmsState_star_mul_self_nonneg`、`kmsState_bcEvol`、`kms_bcPhase`、`kms_bcIso`、`kms_bcIsoAdj`、`kms_monomial`、`kmsState_bcIso_mul_adjoint` | P1 |
| W2-T6 | 工程：根导入、`verify_month06.sh` 更新、`Month06Axioms.lean`、`Month06AxiomsAll.lean`（加入新模块）、**新增** `scripts/Month06DependencyAudit.lean`（R5）、干净工作树日志、周报、台账 | — | P0 |
| W2-T7 | 文档：`Research/BostConnes.md` §5（动力学与 KMS，边界）、§6（KMS 分类与相变：文献，出处待核对）；Definitions / ProofDependencies 第 2 周节 | — | P1 |

## 3. 验收

- W2-T0、T1、T2、T3、T6 完成（计划 §5 的 B / B+ 中本周部分）；T4、T5 争取完成（B+ 的 KMS 态与 A− 的闭包连续、单项式 KMS）。
- 区分：(i) 具体表示中 \(\sigma_t=\mathrm{Ad}\,U_t\) 自动保持关系（**不计分**）；(ii) 抽象 `BCRep.twist`（计分）。
- 只构造**一个** KMS 态（文献中对应 \(\hat{\mathbb Z}^\times\) 的单位元），不陈述分类、唯一性或相变；不用第五月有限维唯一性推断任何无限维结论。
- \(Z(\beta)\) 不经 \(\zeta\) 定义；依赖闭包检查确认第六月模块不依赖 `riemannZeta`。
- 新模块独立编译；根模块编译；`#print axioms` 只含三项标准公理；全常量扫描非标准公理 0；第三至第五月回归通过。

## 4. 风险

| 风险 | 处理 |
|---|---|
| \(\sigma_t\) 在整个 \(B(\mathcal H)\) 上不是逐点范数连续 | 只在生成的 C*-子代数的闭包上陈述；整体只有逐点强连续（不证，也不声称范数连续） |
| \(\omega_\beta(\mu_nB)\) 的重标号 | 与第 1 周同样用 `tsum_extend_zero`（被加函数在非 \(n\) 的倍数处为 0） |
| 把 \(Z(\beta)=\zeta(\beta)\) 当作推导结果 | 本周不出现 \(\zeta\)；文档只引用第五月实轴结论 |
| 依赖闭包计算量大 | 只在第六月常量上做一次传递闭包，记录闭包大小 |
