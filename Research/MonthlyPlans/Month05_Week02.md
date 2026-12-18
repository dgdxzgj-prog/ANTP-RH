# ATNP-RH 第五个月第 2 周任务单：截断 Hamiltonian、配分函数与 Euler 乘积

版本 1.0 · 2026年12月18日（第 1 周审核评 A−、通过，并建议启动第 2 周；**提前启动**）  
周期：2027-03-28 – 04-03  
依据：[`第五个月开发计划.md`](../../第五个月开发计划.md) §5 第 2 周；第 1 周审核意见（用户粘贴）。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。**完成后停止，等待独立审核。**

## 0. 第 1 周审核遗留项

| 编号 | 审核意见 | 处理 |
|---|---|---|
| R1（P1） | `heckeProj` 只是群代数中的代数幂等元；没有星运算、Hilbert 空间表示，不能称为正交投影 | 在 `BostConnes.lean` 的 docstring 与 `Research/BostConnes.md`、定义表中写明；不改数学代码 |
| R2（P1） | 有限支撑上的平方和保持 ≠ \(\ell^2(\mathbb N^\times)\) 上的酉性 | 文档写明；本周任务 W2-T7 在完整 \(\ell^2\) 上构造对角酉群 |
| R3（P2） | 时间演化的连续性 | W2-T8：\(\ell^2\) 上强连续 |
| R4 | 全常量扫描 102 项只覆盖第五月新模块，不代表整个仓库 | 周报与审计中写明范围 |
| R5 | W1-T9 文献页码 / 定理编号待核对 | 保持「待核对」标记；不作为引用依据 |

## 1. 任务

Lean 模块：`ATNP/Physics/ArithmeticHamiltonian.lean`（导入 `BostConnes`）。

| 编号 | 内容 | 预期声明（名称以实现为准） | 优先级 |
|---|---|---|---|
| W2-T1 | 截断空间 \(\mathcal H_N=\mathbb C^N\)（基 \(e_1,\dots,e_N\)），对角能量矩阵 \(H_N=\operatorname{diag}(\log1,\dots,\log N)\)；\(e^{-\beta H_N}=\operatorname{diag}(n^{-\beta})\) | `truncEnergy`、`exp_neg_smul_truncEnergy` | P0 |
| W2-T2 | 有限配分函数 \(Z_N(\beta)=\sum_{n\le N}n^{-\beta}=\operatorname{tr}e^{-\beta H_N}\)；关于 \(N\) 单调；\(Z_N>0\)（\(N\ge1\)） | `partitionFn`、`trace_exp_neg_smul_truncEnergy`、`partitionFn_mono` | P0 |
| W2-T3 | \(\beta>1\)：\(Z_N(\beta)\to\zeta(\beta)\)（实变量，经 Mathlib `zeta_eq_tsum_one_div_nat_add_one_cpow`；不涉及解析延拓） | `tendsto_partitionFn_riemannZeta` | P0 |
| W2-T4 | 有限 Euler 乘积：有限素数集 \(P\)、\(\beta>0\)：\(\prod_{p\in P}(1-p^{-\beta})^{-1}=\sum_{n\ P\text{-分解}}n^{-\beta}\)（绝对收敛） | `hasSum_factoredNumbers_eulerFactor` | P0 |
| W2-T5 | 截断比较：\(\beta>0\) 时 \(Z_N(\beta)\le\prod_{p\le N}(1-p^{-\beta})^{-1}\)；\(\beta>1\) 时右边 \(\le\zeta(\beta)\) | `partitionFn_le_eulerProduct`、`eulerProduct_le_zeta` | P0 |
| W2-T6 | 无限层：引用 Mathlib `riemannZeta_eulerProduct_tprod` / `riemannZeta_eulerProduct`，写明前提 \(\operatorname{Re}s>1\) | 文档 + 调研 `#check` | P0 |
| W2-T7 | 有限维 Gibbs 态 \(\omega_{\beta,N}(A)=\operatorname{tr}(e^{-\beta H_N}A)/Z_N\)：线性、\(\omega(1)=1\)、\(\omega(A^*A)\ge0\)；有限维 KMS 恒等式 \(\omega(AB)=\omega(B\,\sigma_{i\beta}(A))\)（\(\sigma_{i\beta}\) 以矩阵元显式给出） | `gibbsState`、`gibbsState_one`、`gibbsState_conjTranspose_mul_self_nonneg`、`gibbsState_kms` | P1 |
| W2-T8 | （R2）\(\ell^2(\mathbb N^\times)\) 上对角酉群 \(U_t e_n=n^{it}e_n\)：保范、群律、与有限支撑演化相容 | `diagUnitary` | P1 |
| W2-T9 | （R3）强连续：\(t\mapsto U_tf\) 在 \(\ell^2\) 中连续（控制收敛） | `continuous_diagUnitary_apply` | P1 |
| W2-T10 | KMS 文献审计：BC 的 KMS 分类、相变；与 TauCeti `IsKMSState` 的定义对照 | `Research/BostConnes.md` §2 | P1 |
| W2-T11 | 工程：导入、`verify_month05.sh`、公理清单、全常量扫描（两个模块）、CI、日志、周报、台账 | — | P0 |

## 2. 边界

- \(Z(\beta)=\zeta(\beta)\) 只在实轴 \(\beta>1\)；与 \(\zeta\) 的零点、谱无关。
- \(H_N\) 是有限矩阵；\(\ell^2\) 上只构造有界的酉群 \(U_t\)，**不**构造无界算子 \(H\)、其定义域或 \(U_t=e^{itH}\)。
- 有限维 KMS 恒等式不是 Bost–Connes KMS 态的分类；W2-T10 只是文献审计。
