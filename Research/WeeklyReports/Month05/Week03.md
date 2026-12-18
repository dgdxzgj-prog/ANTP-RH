# 第五个月第 3 周周报：有限素数散射网络

日期：2026-12-18（**提前启动**；计划周期 2027-04-04 – 04-10）。第 2 周审核评 A−、通过，并允许启动第 3 周。  
任务单：`Research/MonthlyPlans/Month05_Week03.md`。  
状态：**独立审核评 A−，通过。** 审核遗留 R1（有限维散射矩阵模型，非完整散射理论）、R2（方案 A/B 不可互替）、R3（\(\det=1\) 为研究障碍，P26）及第 4 周约束在第 4 周处理，见 `Week04.md` §2。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `3b73d0c1f4e6f70f4c17aa01b9211af93891a370` |
| CI | [run 50285609524](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50285609524)（`3b73d0c`，success） |
| 干净工作树日志 | `Research/WeeklyReports/Month05/Week03-verify.log`，首行 `commit: 3b73d0c…` |
| 公理 | `scripts/Month05Axioms.lean`：147 个定理（第 1 周 51 + 第 2 周 41 + 第 3 周 55），均只依赖三项标准公理 |
| 全常量扫描 | `scripts/Month05AxiomsAll.lean`：`BostConnes` 102、`ArithmeticHamiltonian` 91、`LocalScattering` 54、`PrimeScattering` 35，共 282 个常量，非标准公理 0。**范围**：只覆盖第五月四个模块，不代表整个仓库的历史模块 |
| `sorry` / `axiom` | 无 |
| 脚本检查 | 新增：`LocalScattering.lean`、`PrimeScattering.lean` 不引用 `riemannZeta`、`completedRiemannZeta`、L 级数、零点、`spectrum` |

## 2. 第 2 周审核遗留项

| 编号 | 处理 |
|---|---|
| R1（P1）实时间演化与共轭表示 | `ArithmeticHamiltonian.lean :: truncEvolution_eq_conj`：对一切复 \(z\)，\(\sigma_z(A)=e^{izH_N}Ae^{-izH_N}\)（矩阵指数，Mathlib `Matrix.exp_diagonal`）；实情形 `truncEvolution_real_eq_conj`；`truncEvolution_conjTranspose`：实 \(t\) 时 \(\sigma_t(A^*)=\sigma_t(A)^*\) |
| R2（P1）有限维 KMS 与完整 KMS 的区分 | `Research/BostConnes.md` §3 边界表（代数、演化、解析延拓、KMS 条件、态、相变逐项对照）。Lean：`eq_gibbsState_of_kms`——线性泛函 \(\omega\)、\(\omega(1)=1\)、满足 KMS 恒等式 ⇒ \(\omega=\omega_{\beta,N}\)（正性是结论）。仍只针对 \(N\times N\) 矩阵；TauCeti 有一般 Hermite 情形的同类结果，本项目对对角 \(H_N\) 独立证明，不计为原创。**有限维唯一性对一切 \(\beta\) 成立，没有相变**，不能据此谈 Bost–Connes 的相变 |
| R3（P2）无界 Hamiltonian | 保持 P24，本周未处理 |
| R4 扫描范围 | 见上表 |

## 3. 任务完成情况

| 编号 | 内容 | 结果 |
|---|---|---|
| W3-T1 | R1 | 见 §2 |
| W3-T2 | R2 | 见 §2 |
| W3-T3 | 临界线 | `LocalScattering.lean :: criticalLine`、`one_sub_criticalLine`（\(1-s=\bar s\)）、`criticalLine_sub_half`、`criticalLine_re` |
| W3-T4 | 标量通道（**输入 Euler 因子**） | `eulerRatio`、`localEulerFactorInv_conj`、`localEulerFactorInv_ne_zero`、`norm_eulerRatio_criticalLine`（临界线上模 1）。docstring 与文档均标注「input」 |
| W3-T5 | 不含 Euler 因子的局部矩阵 | 一般结构 `cayleyS`：`cayleyS_cayley`（\(=(1-zK)^{-1}(1+zK)\)）、`cayleyS_neg_mul`（\(S(-z)S(z)=I\)）、`cayleyS_conjTranspose`（\(S(z)^*=S(\bar z)\)）、`cayleyS_mem_unitary`。具体：`localGen p` \(=\begin{pmatrix}\log p&1\\1&-\log p\end{pmatrix}\)（对角元是第 1 周的 `arithEnergy`，`localGen_apply_zero_zero`），`localS`：`localS_mem_unitary`（临界线上酉，**定理**）、`localS_one_sub_mul`（\(S_p(1-s)S_p(s)=I\)）、`localS_conjTranspose`、`localS_half` |
| W3-T6 | 交换性 | `localS_mul_ne`：\(p\ne q\)、\(s\ne\tfrac12\) 时 \(S_pS_q\ne S_qS_p\)（交换子为 \(b_pb_q[K_p,K_q]\)，其 \((0,1)\) 元 \(=2(\log p-\log q)\ne0\)） |
| W3-T7 | 方案 A | `PrimeScattering.lean :: primesUpTo`（递增，`primesUpTo_pairwise_lt`；Check `primesUpTo_five`）、`schemeA`、`schemeA_mem_unitary`、`det_schemeA`（\(\det S_\infty\prod\det S_p\)）、`schemeA_perm`（因子两两交换时可任意重排）；具体 `localSchemeA_three`（\(=S_2S_3\)）、`localSchemeA_three_ne_reverse`（\(S_3S_2\ne S_2S_3\)，临界线上 \(t\ne0\)） |
| W3-T8 | 方案 B | `piTensor`、`piTensor_mul`、`piTensor_one`、`piTensor_conjTranspose`、`piTensor_mem_unitary`、`schemeB`、`schemeB_mem_unitary`。行列式：两因子用 Mathlib `Matrix.det_kronecker`（带指数）；任意有限族的公式**未证**（P25） |
| W3-T9 | 行列式与局部因子 | Cayley：`det_localS`（\(\det S_p=1\)）、`det_localSchemeA`（\(=1\)，一切 \(N\)）、`det_localS_kronecker`（两素数，\(=1\)）。标量：`eulerRatioProduct`、`norm_eulerRatioProduct_criticalLine` |
| W3-T10 | 比较报告、独立性审计 | `Research/PrimeScattering.md` |
| W3-T11 | 工程 | 根导入；`verify_month05.sh` 覆盖四个模块；调研 `#check` 新增 20 项 |

## 4. 主要发现

1. **两个具体模型的行列式都不「推导」出任何东西。** Cayley 通道 \(\det\equiv1\)，素数信息只在非对角相位里；标量通道的行列式就是输入的 Euler 比。第五月的阶段性关键问题（能否不预先写入 \(\xi\) 而得到谱行列式）在有限层面得到一个负面观察，登记为 P26。这不是不可能性定理。
2. **方案 A 必须有序。** Lean 证明了不同素数的 Cayley 通道不交换，且 \(N=3\) 时两种顺序的乘积确实不同。
3. **第 4 周的预警（手算，未形式化）。** Cayley 通道 \(p\to\infty\) 时 \(S_p\to-I\)，\(\|S_p-I\|\not\to0\)，计划中的收敛条件 \(\sum_p\sup_K\|S_p-I\|<\infty\) 不满足；标量通道在临界线上 \(|S_p-1|\sim2p^{-1/2}|\sin(t\log p)|\)，也不绝对可和。

## 5. 没有做、也不声称的内容

- 不把 \(\zeta\)、\(\xi\) 写进散射矩阵；标量通道输入了局部 Euler 因子并标注；`eulerRatioProduct` 与 \(\zeta\) 的关系没有任何陈述。
- Cayley 通道的对称中心 \(s=\tfrac12\) 是通过参数化 \(z=s-\tfrac12\) **人为放进去的**，函数方程 \(S_p(1-s)S_p(s)=I\) 来自 \(z\mapsto-z\)，不是推导结果。耦合常数 1 与维数 2 是建模选择。
- 只有有限维、有限个素数；没有无穷乘积、收敛、极限算子、正则化行列式、Gamma 因子（第 4 周）。\(S_\infty\) 是自由参数。
- 方案 B 的一般行列式公式未证（P25）；无限张量积未涉及。
- 没有零点、谱、RH 的任何陈述。

## 6. 台账

- `Research/PrimeScattering.md`（新建）。
- `Research/BostConnes.md`：§2.2 表格更新；新增 §3（有限维 KMS 与 Bost–Connes KMS 的边界）。
- `Research/Definitions/Month05_BostConnes.md`、`Research/ProofDependencies/Month05.md`：第 3 周节。
- `Research/OpenProblems.md`：新增 P25（方案 B 一般行列式）、P26（不输入 Euler 因子而行列式携带算术信息的通道）。
- `RESEARCH_LOG.md`、`process.md`、`PROJECT_STATUS.md`；第 2 周周报状态更新为「A−，通过」。

## 7. 下一步

停止，等待独立审核。第 4 周（收敛、正则化、Gamma 因子与月末审计）在审核通过后再启动；§4 第 3 点的预警应作为第 4 周的输入。
