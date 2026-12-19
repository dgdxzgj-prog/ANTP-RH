# 有限素数散射网络：模型、比较与独立性审计（第五月第 3–4 周）

§1–5 为第 3 周（有限维散射矩阵模型）；§6 为第 4 周（无穷乘积、正则化路线比较、Archimedean 通道）。本文所有对象都是**局部散射模型 / 有限维散射矩阵**：没有散射对 \((H,H_0)\)、波算子或渐近完备性。

Lean：`ATNP/Physics/LocalScattering.lean`、`ATNP/Physics/PrimeScattering.lean`（代码提交 `3b73d0c`）。  
记号：\(s=\tfrac12+z\)；临界线为 \(z\in i\mathbb R\)，即 `criticalLine t` \(=\tfrac12+it\)。在临界线上 \(1-s=\bar s\)（`one_sub_criticalLine`）。

## 1. 局部通道

### 1.1 标量通道（**输入了 Euler 因子**）

\[
S_p^{\mathrm{E}}(s)=\frac{1-p^{-s}}{1-p^{-(1-s)}}=\frac{\zeta_p(1-s)}{\zeta_p(s)},\qquad \zeta_p(s)=(1-p^{-s})^{-1}.
\]

- 定理：\(p>1\)、\(\operatorname{Re}s>0\) 时 \(1-p^{-s}\ne0\)（`localEulerFactorInv_ne_zero`）；\(1-p^{-\bar s}=\overline{1-p^{-s}}\)（`localEulerFactorInv_conj`，Mathlib `Complex.cpow_conj`）；故临界线上 \(|S_p^{\mathrm E}|=1\)（`norm_eulerRatio_criticalLine`）。
- 证明只用到「\(f(\bar s)=\overline{f(s)}\) 且 \(1-s=\bar s\)」，不用 \(\zeta\) 的任何性质。
- **独立性**：这个通道就是 \(\zeta\) 的局部 Euler 因子之比（第五月计划 §6 修正 4）。它的有限乘积 `eulerRatioProduct` \(=\prod_{p\le N}\zeta_p(1-s)/\zeta_p(s)\) 是**按构造**放进去的，不能称为「从模型推导出 \(\zeta\)」。本项目没有陈述它与 \(\zeta\) 的任何等式。

### 1.2 矩阵通道（**不含 Euler 因子**）

一般结构（`cayleyS`）：Hermite 矩阵 \(K\)、\(K^2=c\,I\)（\(c\ge0\) 实），
\[
S(z)=(1-z^2c)^{-1}\big((1+z^2c)I+2zK\big)=(1-zK)^{-1}(1+zK)\quad(\texttt{cayleyS\_cayley}).
\]

| 性质 | Lean | 条件 |
|---|---|---|
| 函数方程 \(S(-z)S(z)=I\) | `cayleyS_neg_mul` | \(1-z^2c\ne0\) |
| 反射 \(S(z)^*=S(\bar z)\) | `cayleyS_conjTranspose` | \(K^*=K\) |
| \(z=it\) 时酉 | `cayleyS_mem_unitary` | \(c\ge0\)，\(K^*=K\)，\(K^2=c\) |
| \(S(0)=I\) | `cayleyS_zero` | — |

具体选择：\(K_p=\begin{pmatrix}\log p&1\\1&-\log p\end{pmatrix}\)（`localGen`），\(c_p=(\log p)^2+1\)，\(S_p(s)=S(s-\tfrac12)\)（`localS`）。

| 性质 | Lean |
|---|---|
| \(K_p\) 的对角元就是第 1 周的能量 \(E(p)\) | `localGen_apply_zero_zero` |
| 临界线上 \(S_p\) 酉 | `localS_mem_unitary` |
| \(S_p(1-s)S_p(s)=I\)；\(S_p(s)^*=S_p(\bar s)\)；\(S_p(\tfrac12)=I\) | `localS_one_sub_mul`、`localS_conjTranspose`、`localS_half` |
| \(\det S_p(s)=1\)（只要 \(1-(s-\tfrac12)^2c_p\ne0\)） | `det_localS` |
| \(p\ne q\)、\(s\ne\tfrac12\) 时 \(S_pS_q\ne S_qS_p\) | `localS_mul_ne` |

## 2. 全局组合

| | 方案 A（同一空间，有序乘积） | 方案 B（张量积） |
|---|---|---|
| 定义 | `schemeA` \(S_\infty S_{p_1}\cdots S_{p_k}\)，\(p_1<\dots<p_k\le N\)（`primesUpTo`） | `piTensor` / `schemeB`：\((\bigotimes_pS_p)_{x,y}=\prod_pS_p(x_p,y_p)\)，空间 \((\mathbb C^n)^{\otimes k}\) |
| 幺正 | `schemeA_mem_unitary`（酉群是子幺半群） | `piTensor_mem_unitary`（由 `piTensor_mul`、`piTensor_one`、`piTensor_conjTranspose`） |
| 行列式 | \(\det S_N=\det S_\infty\prod_p\det S_p\)（`det_schemeA`） | 两因子：\(\det(A\otimes B)=\det A^{n}\det B^{n}\)（Mathlib `Matrix.det_kronecker`）；任意有限族的公式**未证**（P25）。**第六月 W4：已证**（`ATNP/Physics/ScatteringRouteAudit.lean :: det_piTensor`，§7.1） |
| 顺序 | 只有在因子两两交换时可以重排（`schemeA_perm`）；Cayley 模型中 \(S_3S_2\ne S_2S_3\)（`localSchemeA_three_ne_reverse`），顺序确实有关 | 张量因子作用在不同位置上，顺序只是指标的重新排列（未形式化） |
| 维数 | 固定 \(n\) | 随 \(N\) 增长；无限张量积缺失（第 4 周障碍报告） |

具体模型（\(S_\infty=I\)）：`localSchemeA_mem_unitary`、`det_localSchemeA`（\(=1\)）、`localSchemeB_mem_unitary`、`det_localS_kronecker`（两素数，\(=1\)）；标量：`norm_eulerRatioProduct_criticalLine`。

## 3. 行列式与局部因子的关系（审核建议第 6 项）

- **Cayley 模型**：\(\det S_p\equiv1\)，所以方案 A 的 \(\det S_N\equiv1\)，方案 B 的两素数行列式也是 1。**行列式不携带任何算术信息**；素数信息只在非对角的相位结构里（这也是 \(S_p\) 之间不交换的原因）。
- **标量模型**：\(\det\) 就是 \(S_p^{\mathrm E}\) 本身，所以 \(\prod_p\det S_p\) 就是输入的 Euler 比的乘积。
- 结论：在本周两个模型中，「行列式给出 \(\zeta\) 型局部因子」当且仅当这些因子事先被放进了通道。这正是第五月的阶段性关键问题——能否不预先写入 \(\xi\) 而得到谱行列式——在有限层面的一个负面观察；它不是不可能性定理，只说明这两个模型不提供这样的推导。

## 4. 独立性审计（第五月计划 §5 第 3 周、§6 修正 4）

| 输入 | 标量通道 | Cayley 通道 |
|---|---|---|
| \(\zeta\)、\(\xi\)、L 函数（Lean 名称） | 无（脚本检查） | 无（脚本检查） |
| 局部 Euler 因子 \(1-p^{-s}\) | **有**（定义的一部分） | 无 |
| \(p^{-s}\) 型幂 | 有 | 无；\(S_p\) 的矩阵元是 \(s\) 的有理函数 |
| 能量 \(E(p)=\log p\) | 无 | 有（第 1 周） |
| 对称中心 \(s=\tfrac12\) | 由 \(1-s=\bar s\) 引入 | 由参数化 \(z=s-\tfrac12\) **人为引入**：函数方程 \(S(1-s)S(s)=1\) 来自 \(z\mapsto-z\)，不是推导出来的 |
| 其他人为选择 | — | 耦合常数 1（\(K_p\) 的非对角元）；\(2\times2\) 维数 |

## 5. 观察（手算，未形式化，留给第 4 周）

- Cayley 模型：固定 \(z\ne0\)，\(p\to\infty\) 时 \(c_p\to\infty\)，\(S_p\to-I\)。因此 \(\|S_p-I\|\not\to0\)，第五月计划 §5 第 4 周的条件 \(\sum_p\sup_K\|S_p-I\|<\infty\) **不满足**，有序无穷乘积不会收敛。第 4 周应如实报告，或修改模型（例如令耦合随 \(p\) 衰减），修改本身也须写入独立性审计。
- 标量模型：临界线上 \(|S_p^{\mathrm E}-1|\) 约为 \(2p^{-1/2}|\sin(t\log p)|\)，\(\sum_p p^{-1/2}\) 发散；绝对收敛判据在临界线上也不适用。

（第 4 周：Cayley 模型的这一观察已成为 Lean 定理，见 §6.2。）

## 6. 第 4 周：无穷乘积、正则化与 Archimedean 通道

Lean：`ATNP/Physics/GlobalScattering.lean`、`ATNP/Physics/ArchimedeanChannel.lean`（代码提交 `2e5226a`）。按审核要求，**方案 A 与方案 B 分开处理，不混用它们的极限空间**：方案 A 的极限在固定的 \(M_n(\mathbb C)\) 中取；方案 B 的空间 \((\mathbb C^2)^{\otimes k}\) 随 \(N\) 增长，没有共同的极限空间，§6.4 单独讨论。

标记约定：**[Lean]** 为本仓库已证定理；**[手算]** 为未形式化的推导；**[文献]** 为引用、待核对。

### 6.1 方案 A 的收敛定理 [Lean]

| 内容 | 声明 | 拓扑 / 条件 |
|---|---|---|
| 有序乘积 \(P_n=a_0a_1\cdots a_{n-1}\)（左到右） | `GlobalScattering.lean :: orderedProd` | — |
| 部分积有界、\(\sum\|a_n-1\|<\infty\) ⇒ Cauchy | `cauchySeq_orderedProd` | 任意赋范环；**不用交换性**（Mathlib 的 `multipliable_one_add_of_summable` 要求交换） |
| 酉矩阵：极限存在、极限酉、\(\det P_n\to\det L\) | `tendsto_orderedProd_unitary` | 固定 \(n\times n\)，\(L^2\) 算子范数（固定有限维上所有范数等价）。极限的酉性由酉群闭（`isClosed_unitary`）得到，**只在极限存在时成立**；部分积的酉性不代替极限的酉性 |
| \(\|S(it)-I\|\le2t^2c+2|t|\|K\|\) | `norm_cayleyS_sub_one_le` | \(L^2\) 算子范数 |
| 生成元可和（\(\sum c_k<\infty\)、\(\sum\|K_k\|<\infty\)）的 Cayley 通道：临界线上有序乘积收敛到酉矩阵 | `tendsto_orderedProd_cayleyS` | 逐点于 \(t\)；正面对照 |

计划 §5 第 4 周要求的是「在 \(K\) 上一致收敛」。本周只证逐点（固定 \(t\)）版本；紧集一致版本需要在 \(t\) 上一致的 \(\sum\sup\|a_n-1\|\) 控制，未做。三种收敛（逐点、紧集一致、算子范数）中，本周的定理是「固定 \(t\)、矩阵在 \(L^2\) 算子范数下收敛」。

### 6.2 原始局部乘积为什么不收敛 [Lean]

第 3 周 Cayley 通道（\(K_p=\begin{pmatrix}\log p&1\\1&-\log p\end{pmatrix}\)）在临界线上的显式形式（`localS_criticalLine`）：记 \(L=\log p\)，\(g=1+t^2(L^2+1)\)（`cayleyDen`），
\[
S_p(\tfrac12+it)=\begin{pmatrix}\frac{2-g}{g}+i\frac{2tL}{g} & i\frac{2t}{g}\\ i\frac{2t}{g} & \frac{2-g}{g}-i\frac{2tL}{g}\end{pmatrix}.
\]

| 结论（\(t\ne0\)） | 声明 |
|---|---|
| \(p\to\infty\) 时 \(S_p\to-I\)（因为 \(g\to\infty\)：对角 \(\to-1\)，相位 \(2tL/g\to0\)，非对角 \(\to0\)） | `tendsto_localS_criticalLine` |
| 原始有序乘积 `localSchemeA N` 对任何 \(L\) 都不收敛 | `not_tendsto_localSchemeA` |
| 非对角元 \(|(S_p)_{01}|=2|t|/g\) 在素数上不可和（\(g\le(1+5t^2)p\)，与 \(\sum_p1/p=\infty\) 比较） | `norm_localS_criticalLine_zero_one`、`cayleyDen_log_le`、`not_summable_localS_zero_one` |
| 任何对角酉归一化 \(S_p\mapsto D_pS_p\)（\(|(D_p)_{00}|=1\)，含 \(S_p\mapsto-S_p\)，\(D_p\) 可依赖 \(p\)、\(t\)）都不改变非对角元，所以 \(\sum_p\|D_pS_p-I\|=\infty\) | `not_summable_diagonal_mul_localS`、`not_summable_norm_diagonal_mul_localS_sub_one` |

不收敛的证明：若 \(P_N\to L\)，则 \(L\) 酉，沿素数子列 \(P_{q-1}^*P_q=S_q\)（`schemeA_prime`），故 \(S_q\to L^*L=I\)，与 \(S_q\to-I\) 矛盾。

**原因**：\(K_p\) 的范数随 \(\log p\) 增长，Cayley 变换把大生成元送到 \(-I\) 附近；而收敛需要 \(S_p\to I\) 且偏差可和。这是模型选择（耦合常数 1、生成元 \(\propto\log p\)）的后果，不是对散射理论的一般结论。

### 6.3 四条路线的比较（方案 A 与标量通道）

每条路线给出：定义、收敛拓扑、唯一性条件、本周是否采用。**原则**：不为得到 \(\xi\) 反向设计正则化；凡是必须借助 \(\zeta\) 的解析延拓才能定义的「正则化」，都视为把 \(\zeta\) 写进模型。

#### 路线 1：归一化乘积

- **定义**：取酉矩阵 \(U_p\)（归一化因子），考虑 \(\prod_p^{\to}U_pS_p\)。
- **拓扑**：固定 \(2\times2\)，\(L^2\) 算子范数；充分条件 \(\sum_p\|U_pS_p-I\|<\infty\)（§6.1）。
- **唯一性**：没有。若允许 \(U_p\) 依赖 \(t\)，取 \(U_p=S_p^{-1}\) 即得恒等乘积——**空洞**，归一化吸收了全部内容。因此必须先给一个与 \(S_p\) 无关的选取原则，否则「归一化乘积收敛」没有数学内容。
- **已知障碍**：
  - [Lean] 对角归一化（任意相位，可依赖 \(t\)）不可能使 \(\sum_p\|D_pS_p-I\|<\infty\)（§6.2）。
  - [手算] 与 \(t\) 无关的任意酉归一化 \(U_p\)：若对两个 \(t\ne t'\)（均非 0）都有 \(\sum_p\|U_pS_p(t)-I\|<\infty\)，则因 \(U_p\) 保范，\(\sum_p\|S_p(t)-S_p(t')\|<\infty\)。但非对角元之差 \(2it/g(t)-2it'/g(t')\sim\frac{2i}{\log^2p}\big(\tfrac1t-\tfrac1{t'}\big)\)，在素数上不可和（\(\sum_p1/\log^2p\ge\sum_p1/(4p)=\infty\)）。所以不存在与 \(t\) 无关、在两个不同的 \(t\) 上都绝对收敛的酉归一化。
  - **条件收敛**（非绝对）未判定，登记为 P27。
- **结论**：不采用。

#### 路线 2：对数行列式

- **Cayley 模型**：\(\det S_p\equiv1\)（`det_localS`），取主支 \(\log\det S_p\equiv0\)，部分和恒为 0、平凡收敛，**不携带任何信息**。这里没有可正则化的对象（P26 的障碍原样保留）。
- **标量通道**（输入了 Euler 因子，`eulerRatio`）：在 \(\operatorname{Re}s>0\) 上
  \[
  \log R_p(s)=\log(1-p^{-s})-\log(1-p^{-(1-s)})=\sum_{k\ge1}\frac{p^{-k(1-s)}-p^{-ks}}{k}.
  \]
  在临界线 \(s=\tfrac12+it\) 上，第 \(k\) 项为 \(\frac{2i}{k}p^{-k/2}\sin(kt\log p)\)。[手算]：\(k\ge3\) 的项在素数上绝对可和（\(\sum_pp^{-3/2}<\infty\)）；\(k=1\)（\(\sum_pp^{-1/2}|\sin(t\log p)|\)）与 \(k=2\)（\(\sum_pp^{-1}|\sin(2t\log p)|\)）**不绝对可和**（\(t\ne0\)；用 \(|\sin x|\ge\sin^2x=\tfrac12(1-\cos2x)\) 与素数定理给出的振荡和估计，未形式化）。
- **定义（候选）**：\(\log D^{\mathrm{ren}}(s)=\lim_N\big(\sum_{p\le N}\log R_p(s)-c_N(s)\big)\)，\(c_N\) 为抵消项。
- **拓扑**：逐点于 \(s\)，或临界线紧集上一致。
- **唯一性**：抵消项只确定到「相差一个收敛序列」，极限因此只确定到加性函数 \(\lim(c_N-c_N')\)；要得到唯一值，必须指定抵消项的规范形式。
- **为何不采用**：使 \(k=1,2\) 项有意义的自然抵消项是素数 zeta 函数 \(P(w)=\sum_pp^{-w}\) 在 \(w=s,1-s,2s,2-2s\) 处的值。\(P\) 在 \(\operatorname{Re}w\le1\) 上的延拓经由 \(P(w)=\sum_n\frac{\mu(n)}n\log\zeta(nw)\)，其奇点包含 \(\zeta\) 的零点与极点 [文献，Landau–Walfisz，待核对]。用它做正则化就是把 \(\zeta\) 写回模型——这正是审核禁止的「为得到 \(\xi\) 反向设计」。

#### 路线 3：正则化乘积（\(\zeta\)-正则化 / Fredholm 行列式）

- **定义**：(a) \(\zeta\)-正则化 \(\det_\zeta A=\exp(-Z_A'(0))\)，\(Z_A(w)=\sum_j\lambda_j^{-w}\)；(b) Fredholm \(\det(1+T)\)，\(T\) 迹类。
- **拓扑**：(a) 需要特征值序列及 \(Z_A\) 的亚纯延拓；(b) 迹范数 \(\|\cdot\|_1\)，\(\det(1+T)\) 在迹范数下连续。
- **唯一性**：(b) 在迹类上唯一（由有限秩情形的连续延拓确定）[文献]；(a) 依赖延拓与 \(0\) 处正则性，且对乘积不满足乘法性（多重反常）[文献，待核对]。
- **对方案 A 不适用**：方案 A 的空间是固定的 \(\mathbb C^2\)，每个部分积的行列式都是普通的有限维行列式；问题不在「行列式怎么定义」，而在「乘积是否有极限」。§6.2 已证原始极限不存在。
- **若改用直和** \(\bigoplus_p S_p\) 作用于 \(\bigoplus_p\mathbb C^2\)（这是不同于 A、B 的第三种组合，计划未列，本周不建立）：\(\det(1+T)\) 要求 \(T=\bigoplus(S_p-I)\) 迹类，即 \(\sum_p\|S_p-I\|_1<\infty\)，因 \(S_p\to-I\) 而不成立；归一化 \(-S_p\) 后仍有 \(\|{-S_p}-I\|_1\ge|(S_p)_{01}|\)，由 `not_summable_localS_zero_one` 不可和。
- **工具**：Mathlib 无迹类、无复 Fredholm 行列式；TauCeti 有 `traceClass`、`trace`，其 `fredholmDet` 是超度量版本，不是所需对象（第五月计划 §2.1）。
- **结论**：不采用。

#### 路线 4：Archimedean 因子 [Lean]

- **输入**：Archimedean 位上的测试函数取 Gaussian \(e^{-\pi x^2}\)（`ArchimedeanChannel.lean :: gaussianC`，docstring 标注 input）。
- **定义**：\(Z_\infty(s)=2\int_0^\infty x^{s-1}e^{-\pi x^2}\,dx\)（`archZeta`，即偶 Gaussian 的 \(\int_{\mathbb R^\times}e^{-\pi x^2}|x|^s\,d^\times x\)；\(\mathbb R^\times\) 形式未形式化）。定义中**不出现** \(\Gamma\)（`verify_month05.sh` 用 `sed` 抽取三个定义体，检查无 `Gamma`）。
- **推导**：`archZeta_eq_Gammaℝ`：\(\operatorname{Re}s>0\) 时 \(Z_\infty(s)=\Gamma_{\mathbb R}(s)=\pi^{-s/2}\Gamma(s/2)\)，是一个**计算**（变量替换 \(x\mapsto x^2\)、伸缩 \(u\mapsto\pi u\)、Euler 积分）。`archZeta_conj`：\(Z_\infty(\bar s)=\overline{Z_\infty(s)}\)，直接由积分得到，不经过 \(\Gamma\)。
- **通道**：\(S_\infty(s)=Z_\infty(1-s)/Z_\infty(s)\)（`archS`）；临界线上 \(|S_\infty|=1\)（`norm_archS_criticalLine`，非零性经 \(\Gamma_{\mathbb R}\) 不为零）；\(0<\operatorname{Re}s<1\) 上 \(S_\infty=\Gamma_{\mathbb R}(1-s)/\Gamma_{\mathbb R}(s)\)（`archS_eq_Gammaℝ_div`，定理而非定义）。与标量通道相乘：`norm_archS_mul_eulerRatioProduct`（有限 \(N\)，模 1）。
- **拓扑**：逐点于 \(s\)（\(\operatorname{Re}s>0\)，积分绝对收敛）。
- **唯一性条件**：结果依赖测试函数。换一个测试函数 \(f\)，局部积分一般变为 \(\Gamma_{\mathbb R}(s)\) 乘以一个依赖 \(f\) 的因子 [文献，Tate 论文，待核对]。Gaussian 的特殊之处是它在 \(\mathbb R\) 上关于 \(e^{2\pi ixy}\) 自对偶（Fourier 不变），这是 Tate 的选择，**不是**本项目推导出的唯一选择。所以 \(\Gamma_{\mathbb R}\) 的来源是「Gaussian + Mellin 积分」，而 Gaussian 是输入。
- **与 Cayley 模型的关系**：没有。\(S_\infty\) 是标量；Cayley 模型的方案 A 若乘以标量 \(S_\infty\)，\(\det\) 变成 \(S_\infty^2\)，这只是把输入的标量带进行列式，不是推导。本周不建立这一组合。
- **结论**：采用，作为 Archimedean 通道的候选（第五月计划 §8 A− 条件之一）。这是经典 Tate 计算，不是新数学。

#### 路线小结

| 路线 | 本周状态 | 不采用 / 采用的理由 |
|---|---|---|
| 归一化乘积 | 不采用 | 无唯一性（\(U_p=S_p^{-1}\) 空洞）；对角归一化 [Lean] 与 \(t\) 无关的酉归一化 [手算] 都不绝对收敛；条件收敛未判定（P27） |
| 对数行列式 | 不采用 | Cayley：恒为 0，无信息；标量：\(k=1,2\) 项需以素数 zeta 延拓抵消，即引入 \(\zeta\) |
| 正则化乘积 | 不采用 | 方案 A 维数固定，问题是极限而非行列式；直和组合不满足迹类条件；工具缺失 |
| Archimedean 因子 | 采用（候选） | Gaussian 输入 → \(\Gamma_{\mathbb R}\) 是计算结果 |

### 6.4 方案 B 的极限：障碍报告

方案 B 没有固定的环，§6.1 的定理不适用（第五月计划 §6 修正 3）。候选是 von Neumann 无限张量积：取单位参考向量 \(\xi_p\in\mathbb C^2\)，构造 \(\bigotimes_p(\mathbb C^2,\xi_p)\)；乘积算子 \(\bigotimes_pU_p\) 在其上定义的一个充分条件是 \(\sum_p|1-\langle\xi_p,U_p\xi_p\rangle|<\infty\) [文献，von Neumann 1939，确切条件待核对]。

[手算] 对 \(U_p=\pm S_p(\tfrac12+it)\)、\(t\ne0\)，**任意**单位参考向量（可依赖 \(p\)）都不满足该条件：

- 由 §6.2 的显式形式，\(-S_p=I-\frac2gI+(\text{反 Hermite 部分})\)：其中 \(-i\frac{2tL}g\sigma_z-i\frac{2t}g\sigma_x\) 是反 Hermite 的，对单位向量给出纯虚的内积。故
  \[
  \operatorname{Re}\big(1-\langle\xi,-S_p\xi\rangle\big)=\frac2g\ \ge\ \frac{2}{(1+5t^2)p}\quad(\texttt{cayleyDen\_log\_le}),
  \]
  对素数求和发散。
- 不加负号时 \(\operatorname{Re}(1-\langle\xi,S_p\xi\rangle)=2-\frac2g\to2\)，更不可和。

所以方案 B 的 von Neumann 极限在这一构造下不存在。这是对**一种构造**的障碍，不是「方案 B 不可能有极限」的定理。此外 Mathlib 与 TauCeti 均没有无限张量积。登记为 P28。方案 B 的有限行列式公式（P25）仍未证，本周未处理。

### 6.5 第 4 周的结论

1. 方案 A 的收敛定理（有序、不交换、极限酉、\(\det\) 收敛）已证；可和生成元的 Cayley 通道是正面例子。
2. 第 3 周的 Cayley 模型的原始乘积**不收敛**（Lean），任何对角归一化都不绝对收敛（Lean）。
3. 四条路线中只有 Archimedean 因子被采用，且 \(\Gamma_{\mathbb R}\) 来自输入的 Gaussian 的积分计算。
4. 第五月的阶段性关键问题（能否不预先写入 \(\xi\) 而由算子理论导出谱行列式）：**对本月的模型，答案是否定的**——Cayley 模型 \(\det\equiv1\) 且无极限；标量模型的行列式就是输入的 Euler 因子，且临界线上绝对收敛失败，正则化需引入 \(\zeta\)。按研发方案的表述，这条路线需要重新设计（第六月的事，本周不启动）。这是对本月模型的结论，不是不可能性定理。

## 7. 第六个月第 4 周：P25 与散射路线复核（P26–P28）

### 7.1 P25 已证

`ATNP/Physics/ScatteringRouteAudit.lean :: ATNP.det_piTensor`：对有限族 \(S:\iota\to M_n(\mathbb C)\)，
\[
\det\Big(\bigotimes_{p\in\iota}S_p\Big)=\prod_p(\det S_p)^{\,n^{|\iota|-1}}.
\]
路线：单点算子（\(a\) 处为 \(S_a\)，其余为 \(1\)）经 `Equiv.funSplitAt a` 重排为 \(S_a\otimes1\)（`reindex_piTensor_update`），`det_kronecker` 给出 \((\det S_a)^{n^{|\iota|-1}}\)（`det_piTensor_update`）；再对 `Finset` 归纳（`piTensor_mul`）。推论 `det_localSchemeB`：第五月 Cayley 通道的方案 B 在临界线上对一切 \(N,t\) 有 \(\det=1\)。§2 表中「任意有限族的公式未证（P25）」一格由此更新为已证。

### 7.2 现有局部通道复核

| 通道 | 定义（Lean） | 算子性质 | 行列式 / 算术信息 | 是否合格 |
|---|---|---|---|---|
| Cayley 通道 | `LocalScattering.lean :: localS p s`，只用 \(\log p\) | \(2\times2\)，有限维，处处有界；临界线上酉（第五月） | \(\det\equiv1\)（`det_localS`）；方案 B 也 \(\equiv1\)（`det_localSchemeB`，本周）；**无算术信息** | 否：P26 的「携带算术信息」不满足 |
| 标量 Euler 通道 | `LocalScattering.lean :: eulerRatio p s` | \(1\times1\)，临界线上模 1 | 行列式就是**输入的** Euler 比 \(\zeta_p(s)/\zeta_p(1-s)\) | 否：循环（局部因子预先写入；第六月禁止清单「无循环局部散射因子」） |
| Archimedean 通道 | `ArchimedeanChannel.lean :: archS s` | 标量，临界线上模 1（`norm_archS_criticalLine`） | \(\Gamma_{\mathbb R}(1-s)/\Gamma_{\mathbb R}(s)\) 是 Gaussian 输入的积分结果（`archS_eq_Gammaℝ_div`） | 只是一个位，不是素数族；不回答 P26 |

所有通道都是有限维、有界的；没有出现无界算子或定义域问题。定义域问题只会在组合的极限（无限乘积 / 无限张量积）中出现。

### 7.3 局部与全局组合条件

| 组合 | 已有的充分条件 | Cayley 通道是否满足 |
|---|---|---|
| 方案 A（同一空间上的有序乘积） | `GlobalScattering.lean :: tendsto_orderedProd_unitary`：各因子酉且 \(\sum_k\lVert a_k-1\rVert<\infty\) ⇒ 乘积收敛到酉矩阵，行列式随之收敛 | 否：\(S_p\to-I\)（`tendsto_localS_criticalLine`），原始乘积不收敛（`not_tendsto_localSchemeA`）；任何对角酉归一化都不绝对可和（`not_summable_norm_diagonal_mul_localS_sub_one`）。条件收敛未判定（P27） |
| 方案 B（张量积） | 有限：P25（本周）。无限：von Neumann 构造的充分条件 \(\sum_p\lvert1-\langle\xi_p,U_p\xi_p\rangle\rvert<\infty\)（文献，待核对） | 有限层 \(\det\equiv1\)；无限层：§6.4 手算对任意参考向量不满足（P28）。Mathlib / TauCeti 均无无限张量积 |

### 7.4 合格候选的条件与失败条件

合格的局部通道族 \(\{S_p\}\) 必须**同时**满足：

1. 定义中不出现 \(\zeta_p\)、Euler 因子、\(\xi\)、\(\Gamma\) 因子（可以用 \(p\)、\(\log p\) 等算术输入）；
2. 行列式（或其他谱不变量）随 \(s\) 的变化携带素数信息，不恒为常数；
3. 在临界线上至少有一种组合（方案 A 的可和性，或方案 B 的 von Neumann 条件）成立，或者有不依赖目标函数的正则化；
4. 归一化 / 正则化不由 \(\xi\) 反向设计（P27 的规定）。

失败模式（已证或已手算）：Cayley 模型满足 1、不满足 2、不满足 3；标量 Euler 模型满足 2、违反 1；Archimedean 通道不是素数族。

### 7.5 结论

**目前没有合格候选，散射路线暂停。** P26、P27、P28 保持开放并登记在 `Research/OpenProblems.md`；P25 关闭。重新启动的前提是出现同时满足 7.4 条件 1–3 的候选通道（含 Lean 定义与有界性 / 酉性证明），而不是对现有模型再加归一化。第五月的阶段性关键问题对现有模型的回答仍是否定的（§6.5 第 4 条）。
