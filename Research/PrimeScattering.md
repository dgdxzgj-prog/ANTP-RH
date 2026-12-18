# 有限素数散射网络：模型、比较与独立性审计（第五月第 3 周）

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
| 行列式 | \(\det S_N=\det S_\infty\prod_p\det S_p\)（`det_schemeA`） | 两因子：\(\det(A\otimes B)=\det A^{n}\det B^{n}\)（Mathlib `Matrix.det_kronecker`）；任意有限族的公式**未证**（P25） |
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
