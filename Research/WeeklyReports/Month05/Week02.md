# 第五个月第 2 周周报：截断 Hamiltonian、配分函数与 Euler 乘积

日期：2026-12-18（**提前启动**；计划周期 2027-03-28 – 04-03）。第 1 周审核评 A−、通过，并建议启动第 2 周。  
任务单：`Research/MonthlyPlans/Month05_Week02.md`。  
状态：**独立审核评 A−（数学 A−，Lean A，工程 A，研究边界 A−），通过。** 审核遗留 P1（实时间共轭表示与星保持；有限维 KMS 与 Bost–Connes KMS 的边界）在第 3 周处理，见 `Week03.md` §2；P2（无界 \(H\)）保持 P24。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `3516762fc5e4e9af20c785f2d4d1a0ebf5843a96` |
| CI | [run 50273110755](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50273110755)（`3516762`，success） |
| 干净工作树日志 | `Research/WeeklyReports/Month05/Week02-verify.log`，首行 `commit: 3516762…` |
| 公理 | `scripts/Month05Axioms.lean`：92 个定理（第 1 周 51 + 第 2 周 41），均只依赖三项标准公理 |
| 全常量扫描 | `scripts/Month05AxiomsAll.lean`：`BostConnes` 102 个、`ArithmeticHamiltonian` 75 个，共 177 个常量，非标准公理 0。**范围**：只覆盖第五月两个新模块，不代表整个仓库的历史模块（第 1 周审核 R4）；第四月八个模块的全常量扫描见 `scripts/Month04AxiomsAll.lean` |
| `sorry` / `axiom` | 无 |
| 脚本检查 | `BostConnes.lean` 不引用 \(\zeta\)；`ArithmeticHamiltonian.lean` 不引用零点 / 谱相关名称 |

## 2. 第 1 周审核遗留项

| 编号 | 处理 |
|---|---|
| R1（P1）`heckeProj` 只是代数幂等元 | `BostConnes.lean` 模块 docstring 与 `heckeProj` docstring 写明「algebraic idempotent … not an orthogonal projection」；`Research/BostConnes.md` §1.1、定义表同步。数学代码未改 |
| R2（P1）有限支撑保范 ≠ \(\ell^2\) 酉性 | `diagEvolution_norm` docstring 写明；本周 `diagUnitary` 在整个 \(\ell^2(\mathbb N^\times)\) 上构造酉群（W2-T8） |
| R3（P2）连续性 | `continuous_diagUnitary_apply`：\(t\mapsto U_tf\) 在 \(\ell^2\) 中连续（W2-T9） |
| R4 全常量扫描范围 | 见上表 |
| R5 文献编号待核对 | 保持标记 |

## 3. 任务完成情况（文件均为 `ATNP/Physics/ArithmeticHamiltonian.lean`）

| 编号 | 内容 | 结果 |
|---|---|---|
| W2-T1 | \(H_N=\operatorname{diag}(\log1,\dots,\log N)\)；\(e^{-\beta H_N}=\operatorname{diag}(n^{-\beta})\) | `truncLevel`、`truncEnergy`、`gibbsWeight`、`exp_neg_smul_truncEnergy`（Mathlib `Matrix.exp_diagonal`） |
| W2-T2 | \(Z_N(\beta)=\sum_{n\le N}n^{-\beta}=\operatorname{tr}e^{-\beta H_N}\)，单调，正 | `partitionFn`、`trace_exp_neg_smul_truncEnergy`、`partitionFn_mono`、`partitionFn_pos`；Checks `partitionFn_one`、`partitionFn_zero_left` |
| W2-T3 | \(\beta>1\)：\(Z_N(\beta)\to\zeta(\beta)\) | `tendsto_partitionFn_riemannZeta`（实 \(\beta\)，复值极限；经 `zeta_eq_tsum_one_div_nat_add_one_cpow`） |
| W2-T4 | 有限素数集 \(P\)，\(\beta>0\)：\(\sum_{n\ P\text{-分解}}n^{-\beta}=\prod_{p\in P}(1-p^{-\beta})^{-1}\) | `hasSum_factoredNumbers_eulerFactor`（`HasSum`，绝对收敛来自 Mathlib `EulerProduct.summable_and_hasSum_factoredNumbers_prod_filter_prime_geometric`；本项目的工作是给出 \(n\mapsto n^{-\beta}\) 的完全积性同态 `rpowNegHom` 与 \(|p^{-\beta}|<1\)）。注意：\(0<\beta\le1\) 时有限乘积也成立，只是 \(N\to\infty\) 发散 |
| W2-T5 | \(Z_N(\beta)\le\prod_{p\le N}(1-p^{-\beta})^{-1}\)（\(\beta>0\)）；\(\prod_{p<N}(\cdot)\le\sum n^{-\beta}\)（\(\beta>1\)），且 \(\sum n^{-\beta}=\zeta(\beta)\) | `partitionFn_le_eulerProduct`、`eulerProduct_le_tsum`、`ofReal_tsum_rpow_neg`；辅助 `hasSum_smoothNumbers_eulerFactor`、`partitionFn_eq_sum_Ico`、`hasSum_rpow_neg` |
| W2-T6 | 无限层 | `tendsto_eulerProduct_riemannZeta`：Mathlib `riemannZeta_eulerProduct`（前提 \(\operatorname{Re}s>1\)）在实 \(\beta>1\) 处的读法，**不是新证明**。另：`riemannZeta_eulerProduct_tprod` 已在调研 `#check` |
| W2-T7 | 有限维 Gibbs 态与 KMS 恒等式 | `gibbsState`、`gibbsState_eq_trace`（\(=\operatorname{tr}(e^{-\beta H_N}A)/Z_N\)）、`gibbsState_add`、`gibbsState_smul`、`gibbsState_one`、`gibbsState_conjTranspose_mul_self_nonneg`（`ComplexOrder` 下 \(\ge0\)）；`truncEvolution`（\(\sigma_z\)，复参数）、`truncEvolution_zero`、`truncEvolution_add`、`truncEvolution_mul`、`gibbsState_truncEvolution`；`exp_truncEvolution_I_mul`（\(z=i\beta\) 时因子为 \(w_j/w_k\)）、**`gibbsState_kms`**：\(\omega(AB)=\omega(B\,\sigma_{i\beta}(A))\)；Check `gibbsState_zero`（\(\beta=0\) 为归一化迹） |
| W2-T8 | \(\ell^2(\mathbb N^\times)\) 对角酉群 | `L2PNat`、`diagUnitary : L2PNat ≃ₗᵢ[ℂ] L2PNat`、`diagUnitary_apply`、`diagUnitary_add`、`diagUnitary_zero`、`diagUnitary_apply_eq_diagEvolution`（与第 1 周有限支撑演化逐点一致） |
| W2-T9 | 强连续 | `continuous_diagUnitary_apply`（\(\|U_tf-U_{t_0}f\|^2=\sum|e^{itE_n}-e^{it_0E_n}|^2|f_n|^2\)，控制函数 \(4|f_n|^2\)，Mathlib `tendsto_tsum_of_dominated_convergence`） |
| W2-T10 | KMS 文献审计 | `Research/BostConnes.md` §2（定义、TauCeti 对照、BC 分类表、形式化障碍） |
| W2-T11 | 工程 | 根导入；`verify_month05.sh` 覆盖两个模块（关键声明、逐模块编译、零点 / 谱名称检查、92 项公理、全常量扫描）；调研 `#check` 新增 16 项 |

## 4. 没有做、也不声称的内容

- \(\zeta(\beta)\) 只在实轴 \(\beta>1\) 出现；没有任何关于零点、临界线、谱的陈述。\(Z(\beta)=\zeta(\beta)\) 反映的是 \(H\) 的谱 \(\{\log n\}\)，不是 \(\zeta\) 的零点。
- 无界 Hamiltonian \(H\)、其定义域、自伴性、\(U_t=e^{itH}\) 未构造（新开放问题 P24）。`diagUnitary` 是有界酉群。
- `gibbsState_kms` 是 \(N\times N\) 矩阵上的代数恒等式；没有 KMS 态的唯一性（TauCeti 有 `isKMSState_iff_eq_gibbsState`，本项目不依赖），更不是 Bost–Connes KMS 分类。
- `truncEvolution` 对实 \(t\) 等于 \(e^{itH_N}Ae^{-itH_N}\)：这一等式只在文档中说明，没有作为 Lean 定理。
- 无限 Euler 乘积是 Mathlib 的定理，本周只做读法转换。

## 5. 台账

- `Research/Definitions/Month05_BostConnes.md`（第 2 周节）、`Research/ProofDependencies/Month05.md`（第 2 周节）。
- `Research/OpenProblems.md`：新增 P24（无界算术 Hamiltonian）。
- `Research/BostConnes.md`：§1 按 R1、R2 修订；新增 §2。
- `RESEARCH_LOG.md`、`process.md`、`PROJECT_STATUS.md`；第 1 周周报状态更新为「A−，通过」。

## 6. 下一步

停止，等待独立审核。第 3 周（有限素数散射网络）在审核通过后再启动。
