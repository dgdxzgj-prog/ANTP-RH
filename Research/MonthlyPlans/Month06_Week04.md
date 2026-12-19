# ATNP-RH 第六个月第 4 周任务单：冻结、散射复核、有限维密度矩阵、截断对应、月末审计

版本 1.1 · 2026-12-19（第 3 周独立审核 A−、通过并批准启动第 4 周后执行；1.1 只补执行状态与名称更正）  
**状态：已执行**（代码 `0606314`，CI run 50446913295 success；周报 `Research/WeeklyReports/Month06/Week04.md`）。T0–T7 全部完成（T5 争取项完成）。  
名义周期：2027-05-11 – 05-19  
依据：[`第六个月开发计划.md`](../../第六个月开发计划.md) §4 第 4 周、§6 修正 5；第 3 周审核意见（归档于 [`Audit/Month06_Week03.md`](../../Audit/Month06_Week03.md)）§五。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。不修改第四、第五月冻结模块与第六月第 1–3 周模块。**本周不引入新的大型数学理论**（审核 §五）：以连接、验证、收敛为主。**完成后停止，等待独立审核与月末评审。**

## 0. 第 3 周审核遗留项

| 编号 | 审核意见 | 本周处理 |
|---|---|---|
| R12（P1） | 带域函数形式 KMS 条件未形式化 | 保留开放（P23 记录）；本周不做。`Research/BostConnes.md` 写明 (ii) ⇔ (iii) 的文献出处（见 R15） |
| R13（P1） | 紧预解式未证明 | **争取项** W4-T5：\((H-i)^{-1}\) 作为有界对角算子（\(|\log n-i|^{-1}\le1\)），与 \(H-i\) 在 \(D(H)\) 上互逆；系数 \(\to0\) ⇒ 紧（有限秩截断的范数极限）。若不能在本周以可审查的规模完成，保留开放，不写部分结论为「已证」 |
| R14（P1） | KMS 唯一性与分类 | 保留开放（P23）；本周不做 |
| R15（P2） | Bratteli–Robinson 文献定位 | `Research/BostConnes.md` §8：卷、版次、出版年、节与页码、定义 / 命题编号；注明核对来源（二手来源，原书页面未直接核对的部分写明） |
| 4.2 | 根入口拆分（核心入口 / 完整研究入口） | 本周不改 lake 目标（影响 CI 与全部历史 verify 脚本，需用户决定）；记录为月末建议。依赖审计已在声明层面保证核心模块不依赖桥接模块 |

## 1. 约定

- 有限维部分迹 \(\operatorname{Tr}_B\) 于 `Matrix (m × n) (m × n) ℂ`，\((\operatorname{Tr}_BY)_{ij}=\sum_kY_{(i,k),(j,k)}\)（TauCeti `TauCeti/LinearAlgebra/Matrix/Trace/Partial.lean :: Matrix.partialTraceRight` 约定，按其路线自证，不计原创）。
- 熵 \(S(\rho)=\sum_i\eta(\lambda_i)\)，\(\eta=\) `Real.negMulLog`，\(\lambda_i\) 为 Hermite 矩阵的特征值（`Matrix.IsHermitian.eigenvalues`）。与 TauCeti `vonNeumannEntropy`（经 `cfc`）在 Hermite 矩阵上相等（`IsHermitian.vonNeumannEntropy_eq_sum_negMulLog`），本项目不依赖 TauCeti。
- 截断：\(\omega_{\beta,N}(a)=Z_N(\beta)^{-1}\sum_{n\le N}n^{-\beta}\langle\varepsilon_n,a\varepsilon_n\rangle\)，\(Z_N(\beta)=\sum_{n\le N}n^{-\beta}\)，\(a\in B(\ell^2(\mathbb N^\times))\)。

## 2. 任务

| 编号 | 内容 | 预期 Lean 声明（名称以实现为准） | 优先级 |
|---|---|---|---|
| W4-T0 | 冻结：第四、第五月模块与第六月第 1–3 周模块的 SHA-256 清单，`verify_month06.sh` 用 `sha256sum -c` 检查（CI 的浅克隆也可用）；第 3 周公理 / 依赖审计结果以 `Week03-verify.log`（提交 `7a662e3` 中）为存档 | `scripts/Month06Frozen.sha256` | P0 |
| W4-T1 | 散射复核。P25（Lean）：\(\det\bigotimes_{p\in\iota}S_p=\prod_p(\det S_p)^{n^{|\iota|-1}}\)；推论：Cayley 通道的方案 B 行列式 \(\equiv1\)。P26–P28：`Research/PrimeScattering.md` §7 复核——局部通道定义、算子有界性（有限维，全部有界；酉）、局部与全局组合条件、可行与失败条件；允许结论「没有合格候选，散射路线暂停」 | `ATNP/Physics/ScatteringRouteAudit.lean`：`det_piTensor`、`det_localSchemeB` | P1（P25 为 A− 条目） |
| W4-T2 | 有限维密度矩阵：定义（半正定、迹 1）；部分迹：保迹、保半正定、\(\operatorname{Tr}_B(\rho\otimes\sigma)=(\operatorname{tr}\sigma)\rho\)；乘积态、纯态 \(\lvert\psi\rangle\langle\psi\rvert\) 及其约化态；素数子集 \(A\) 的约化态（`ι → n` 与 \((A\to n)\times(A^c\to n)\) 的等价）；熵：\(S\ge0\)、纯态 \(S=0\)、\(S(I/d)=\log d\)；有限维 Gibbs 密度矩阵 \(\rho_{\beta,N}=\mathrm{diag}(n^{-\beta}/Z_N)\) 是密度矩阵，\(S(\rho_{\beta,N})=\beta\langle\log n\rangle_{\beta,N}+\log Z_N\)。次可加、强次可加、凹性、\(S\le\log d\) **只引用 TauCeti，不重证** | `ATNP/Tensor/DensityMatrix.lean`：`IsDensityMatrix`、`ptrace`、`trace_ptrace`、`PosSemidef.ptrace`、`ptrace_kronecker`、`IsDensityMatrix.kronecker`、`pureState`、`isDensityMatrix_pureState`、`reducedState`、`entropy`、`entropy_nonneg`、`entropy_eq_zero_of_idempotent`、`entropy_pureState`、`entropy_maxMixed`、`gibbsDensity`、`isDensityMatrix_gibbsDensity`、`entropy_gibbsDensity` | P1 |
| W4-T3 | 有限截断与无限维：\(\omega_{\beta,N}\) 是 \(B(\mathcal H)\) 上的态、\(\sigma_t\)-不变；\(\omega_{\beta,N}(a)=\operatorname{tr}(\rho_{\beta,N}\,P_NaP_N)\)（\(N\times N\) 压缩）；误差 \(\|\omega_{\beta,N}-\omega_\beta\|\le 2(Z-Z_N)/Z\)，故范数收敛；**反例**：\(\omega_{\beta,N}\) 不满足 KMS 关系（\(N=1\)，\(\mu_2\mu_2^*\)）。有限维熵不解释为无限维熵（不陈述极限） | `ATNP/Physics/BostConnesTruncation.lean`：`truncState`、`truncState_one`、`truncState_star_mul_self_nonneg`、`truncState_bcEvol`、`truncState_eq_trace_gibbsDensity`、`norm_truncState_sub_kmsState_le`、`tendsto_truncState`、`not_kms_truncState` | P1 |
| W4-T4 | 月末审计 `Audit/Month06.md`：全模块构建、逐模块编译、`#print axioms`、全常量扫描、依赖闭包、冻结清单、开放问题逐项、第七月衔接建议 | — | 必需 |
| W4-T5 | R13 争取项（见 §0） | `bcResolvent`、`bcResolvent_mul`、`isCompactOperator_bcResolvent` | 争取 |
| W4-T6 | 工程：根导入；`verify_month06.sh`；`Month06Axioms` / `Month06AxiomsAll`；依赖审计（新模块：无 \(\zeta\)；`DensityMatrix` 不依赖 `BostConnes*`）；干净工作树日志 | — | P0 |
| W4-T7 | 文档：`Research/BostConnes.md` §8（R15、截断）；`Research/PrimeScattering.md` §7；`Research/Definitions/Month06_*`、`ProofDependencies/Month06.md` 第 4 周节；P23、P24、P25–P28 更新；周报、台账 | — | P1 |

## 3. 证明路线

- **P25**：\(T_s=\bigotimes_p(S_p\text{ 若 }p\in s\text{，否则 }1)\)，对 `Finset` 归纳：\(T_{s\cup\{a\}}=T_s\cdot\bigotimes_p(\text{update }1\ a\ S_a)\)（`piTensor_mul`）。单点算子经 `Equiv.piSplitAt a` 重排为 \(S_a\otimes_k1\)（`piTensor_one` 用于补集指标），`det_kronecker` 得 \((\det S_a)^{n^{|\iota|-1}}\)。
- **部分迹保半正定**：\(\operatorname{Tr}_BY=\sum_kY[(\cdot,k),(\cdot,k)]\)，每项是压缩（`PosSemidef.submatrix`），和为半正定（`posSemidef_sum`）。TauCeti 路线。
- **熵**：特征值 \(\in[0,1]\)（半正定 + 和为迹 1）⇒ \(\eta(\lambda)\ge0\)。幂等 Hermite：\(\rho v_i=\lambda_iv_i\) 且 \(\rho^2=\rho\) ⇒ \(\lambda_i^2=\lambda_i\) ⇒ \(\eta(\lambda_i)=0\)。\(I/d\)：每个特征值为 \(1/d\)。Gibbs：对角矩阵的特征值是对角元的一个排列——改用 \(S=-\sum p\log p\) 的显式形式，需要「对角矩阵的熵 = 对角元的 \(\eta\) 之和」（特征值多重集等于对角元多重集；若 Mathlib 无现成引理，改为把熵定义在对角情形单独陈述，并在文档中说明）。
- **截断误差**：\(|\omega_N(a)-\omega(a)|\le\sum_n|p_n^{(N)}-p_n|\,\|a\|\)，\(\sum_n|p^{(N)}_n-p_n|=2(Z-Z_N)/Z\)。
- **截断不满足 KMS**：\(N=1\) 时 \(\omega_1(\mu_2\mu_2^*)=0\)，而 KMS 要求 \(=2^{-\beta}\omega_1(\mu_2^*\mu_2)=2^{-\beta}\ne0\)。

## 4. 验收

- T0、T6 必需；T1 的 P25、T2、T3 为 P1；T4 月末审计必需；T5 争取。
- 不声称：无限张量积；无限维熵或其极限；信息增益下界；KMS 分类；带域 KMS；紧预解式（除非 T5 完成）；任何 \(\zeta\) 零点、谱、RH 结论。
- 新模块独立编译；`#print axioms` 只含三项标准公理；全常量扫描非标准公理 0；冻结清单通过；第三至第五月回归通过。

## 5. 风险

| 风险 | 处理 |
|---|---|
| 对角矩阵特征值与对角元的对应在 Mathlib 中不直接 | Gibbs 熵改用对角形式陈述（见 §3），不硬凑 |
| `Equiv.piSplitAt` 重排后的乘积拆分 | `Fintype.prod_eq_mul_prod_compl` / 子类型乘积；补集部分用 `piTensor_one` |
| 熵部分重复 TauCeti | 只证 §2 列出的四条，深层性质引用 |
| R13 规模超出 | 保留开放，不合并为未证结论 |

## 6. 执行后的名称与位置更正（版本 1.1）

| 任务单 | 实际 |
|---|---|
| `PosSemidef.ptrace` | `posSemidef_ptrace` |
| `gibbsDensity`、`isDensityMatrix_gibbsDensity`、`entropy_gibbsDensity` 在 `DensityMatrix.lean` | 在 `BostConnesTruncation.lean`（`DensityMatrix` 只依赖 Mathlib） |
| `truncState_eq_trace_gibbsDensity` | `truncState_eq_trace` |
| `tendsto_truncState`（范数收敛） | `norm_truncState_sub_kmsState_le` + `tendsto_truncError`（误差界 \(	o0\)）+ `tendsto_truncState_apply`（逐点）；泛函空间中的 `Tendsto` 未陈述（实例合一超时） |
| 误差界 \(2(Z-Z_N)/Z\) | 同值，写作 \(2(1-Z_N/Z)\) |
| `not_kms_truncState`（\(N=1\)，\(\mu_2\)） | 对一切 \(N\ge1\)、一切 \(eta\)，取 \(\mu_{N+1}\) |
| `bcResolvent_mul` | `bcHam_bcResolvent`、`bcResolvent_bcHam`；文件 `ArithmeticResolvent.lean` |
| `Equiv.piSplitAt`（§3） | `Equiv.funSplitAt` |

