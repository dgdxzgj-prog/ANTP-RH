# ATNP-RH 第五个月第 3 周任务单：有限素数散射网络

版本 1.0 · 2026年12月18日（第 2 周审核评 A−、通过，并允许启动第 3 周；**提前启动**）  
周期：2027-04-04 – 04-10  
依据：[`第五个月开发计划.md`](../../第五个月开发计划.md) §5 第 3 周、§6 修正 1–4；第 2 周审核意见（用户粘贴）。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。**完成后停止，等待独立审核。**

## 0. 第 2 周审核遗留项

| 编号 | 审核意见 | 处理 |
|---|---|---|
| R1（P1） | 实时间演化 `truncEvolution` 与 \(e^{itH_N}Ae^{-itH_N}\) 的等式只在注释中；实参数下的星运算保持未证 | W3-T1：作为 Lean 定理证明（对一切复 \(z\)），并证明 \(\sigma_t(A^*)=\sigma_t(A)^*\)（\(t\) 实） |
| R2（P1） | 有限维 KMS 恒等式 ≠ 完整 KMS 态理论；建立 FiniteDimensionalKMS 与 BostConnesKMS 的研究边界 | W3-T2：`Research/BostConnes.md` 新增 §3 边界表；Lean 中证明有限维 KMS 态的唯一性（线性泛函 + \(\omega(1)=1\) + KMS 恒等式 ⇒ Gibbs 态），仍只针对 \(N\times N\) 矩阵 |
| R3（P2） | 无界 Hamiltonian 仍是开放问题 | 保持 P24，不在本周处理 |
| R4 | 全常量扫描只覆盖第五月模块 | 周报写明范围 |

## 1. 任务

Lean 模块：`ATNP/Physics/LocalScattering.lean`（导入 `BostConnes`）、`ATNP/Physics/PrimeScattering.lean`（导入 `LocalScattering`）；R1、R2 的定理加在 `ArithmeticHamiltonian.lean` 的矩阵节。

| 编号 | 内容 | 预期声明（名称以实现为准） | 优先级 |
|---|---|---|---|
| W3-T1 | （R1）\(\sigma_z(A)=e^{izH_N}Ae^{-izH_N}\)；实 \(t\)：\(\sigma_t(A^*)=\sigma_t(A)^*\) | `truncEvolution_eq_conj`、`truncEvolution_real_eq_conj`、`truncEvolution_conjTranspose` | P1 |
| W3-T2 | （R2）有限维 KMS 态唯一性；边界文档 | `eq_gibbsState_of_kms`；`Research/BostConnes.md` §3 | P1 |
| W3-T3 | 临界线 \(s=\tfrac12+it\)，\(1-s=\bar s\) | `criticalLine`、`one_sub_criticalLine` | P0 |
| W3-T4 | 标量通道：\(S_p(s)=\dfrac{1-p^{-s}}{1-p^{-(1-s)}}\)，临界线上模为 1。**§6 修正 4：这是 \(\zeta\) 的局部 Euler 因子之比，是输入，必须标注** | `eulerRatio`、`norm_eulerRatio_criticalLine` | P1 |
| W3-T5 | 不含 Euler 因子的非平凡局部矩阵：由能量 \(E(p)=\log p\) 构造 Hermite 矩阵 \(K_p\)，Cayley 型 \(S_p(s)=(1-zK_p)^{-1}(1+zK_p)\)，\(z=s-\tfrac12\)；临界线上酉（**定理**）；函数方程 \(S_p(1-s)S_p(s)=1\) | `cayleyS`、`localGen`、`localS`、`localS_mem_unitary`、`localS_one_sub_mul` | P1 |
| W3-T6 | 交换性：不同素数的局部矩阵一般不交换（给出证明），因此全局乘积必须有序 | `localS_mul_ne` | P1 |
| W3-T7 | 方案 A：同一空间上的有序乘积 \(S_N=S_\infty S_{p_1}\cdots S_{p_k}\)（\(p_1<\dots<p_k\le N\)）；幺正；\(\det S_N=\det S_\infty\prod\det S_p\)；交换条件下可重排；具体模型中顺序确实有关 | `primesUpTo`、`schemeA`、`schemeA_mem_unitary`、`det_schemeA`、`schemeA_perm`、`localSchemeA_three_ne_reverse` | P1 |
| W3-T8 | 方案 B：张量积 \(\bigotimes_pS_p\)；幺正；行列式带指数（两因子用 `Matrix.det_kronecker`） | `piTensor`、`piTensor_mem_unitary`、`schemeB` | P1 |
| W3-T9 | 行列式与局部因子：分别对两个具体模型陈述（Cayley 模型 \(\det=1\)；标量模型 \(\det\) 就是输入的 Euler 比） | `det_localS`、`det_localSchemeA`、`det_localS_kronecker`、`norm_eulerRatioProduct_criticalLine` | P1 |
| W3-T10 | 比较报告与独立性审计 | `Research/PrimeScattering.md` | P1 |
| W3-T11 | 工程：导入、`verify_month05.sh`（新增：散射模块不得引用 \(\zeta\)/零点/谱）、公理清单、全常量扫描（四个模块）、CI、日志、周报、台账 | — | P0 |

## 2. 边界

- 不把 \(\zeta\)、\(\xi\) 写进散射矩阵的定义。标量通道输入了局部 Euler 因子，标注为输入；Cayley 通道只用 \(\log p\)。
- 只做有限维、有限个素数；无穷乘积、收敛、正则化行列式、Gamma 因子是第 4 周。
- \(S_\infty\) 本周是自由参数，不给具体构造。
- 不讨论零点、谱，不涉及 RH。
