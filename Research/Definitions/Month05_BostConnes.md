# 第五个月定义表：Bost–Connes 算术骨架

文件：`ATNP/Physics/BostConnes.lean`（第 1 周）。

| Lean 名称 | 数学含义 | 备注 |
|---|---|---|
| `RatCircle` | \(\mathbb Q/\mathbb Z\) | `abbrev` 为 Mathlib `AddCircle (1 : ℚ)` |
| `ratCircleAction` | \(\mathbb N^\times\to\operatorname{End}(\mathbb Q/\mathbb Z)\)，\(n\mapsto(r\mapsto nr)\) | 幺半群同态 `ℕ+ →* AddMonoid.End RatCircle` |
| `torsion n` | \(K_n=\{s:ns=0\}\) | 加法子群，`(ratCircleAction n).ker` |
| `torsionGen n` | \(1/n\in\mathbb Q/\mathbb Z\) | `torsion_eq_zmultiples`：\(K_n=\langle1/n\rangle\) |
| `torsionFinset n` | \(K_n\) 作为 `Finset` | `card_torsionFinset`：\(|K_n|=n\) |
| `heckeSum n` | \(S_n=\sum_{s\in K_n}e(s)\in\mathbb C[\mathbb Q/\mathbb Z]\) | \(e(s)\) = `AddMonoidAlgebra.single s 1` |
| `heckeProj n` | \(\pi_n=\frac1nS_n\) | 文献中 \(\pi_n=\mu_n\mu_n^*\)；这里只在群代数中 |
| `arithEnergy n` | \(E(n)=\log n\) | 函数，不是算子 |
| `phase E t i` | \(e^{itE(i)}\) | 一般指标集 |
| `phaseEvolution E t` | 有限支撑函数上 \(f_i\mapsto e^{itE(i)}f_i\) | `(ι →₀ ℂ) →ₗ[ℂ] (ι →₀ ℂ)` |
| `BCIndex` | 单项 \(\mu_ne(r)\mu_m^*\) 的标签 \((n,r,m)\) | 只是标签，没有乘法 |
| `bcEnergy` | \((n,r,m)\mapsto E(n)-E(m)\) | |
| `bcEvolution t` | 标签上的 \(\sigma_t\)：系数乘以 \((n/m)^{it}\) | 不是 C*-自同构 |
| `diagEvolution t` | \(\mathbb C^{(\mathbb N^\times)}\) 上 \(e_n\mapsto n^{it}e_n\) | 有限支撑 |

**约定**：\(\sigma_t(\mu_n)=n^{it}\mu_n\)，相位 \(e^{+itE}\)（`bcEvolution_single_mu`）。第四月的 \(U_t=e^{-itH}\) 是另一个对象（\(L^2(\mathbb R_{>0},dx/x)\) 上的缩放群），二者的符号约定不必一致，本周也没有把它们联系起来。

## 第 2 周：`ATNP/Physics/ArithmeticHamiltonian.lean`

| Lean 名称 | 数学含义 | 备注 |
|---|---|---|
| `partitionFn β N` | \(Z_N(\beta)=\sum_{n=1}^N n^{-\beta}\) | 实 \(\beta\) |
| `rpowNegHom β` | \(n\mapsto n^{-\beta}\)，`ℕ →* ℝ` | \(0\mapsto0^{-\beta}\) |
| `truncLevel j` | \(E_j=\log(j+1)\)，`j : Fin N` | 基 \(e_{j+1}\) |
| `truncEnergy N` | \(H_N=\operatorname{diag}(\log1,\dots,\log N)\) | 实矩阵 |
| `gibbsWeight β j` | \((j+1)^{-\beta}\) | \(e^{-\beta H_N}\) 的对角元 |
| `gibbsState β A` | \(\omega_{\beta,N}(A)=\operatorname{tr}(e^{-\beta H_N}A)/Z_N(\beta)\) | 复矩阵 |
| `truncEvolution z A` | \(\sigma_z(A)_{jk}=e^{iz(E_j-E_k)}A_{jk}\) | \(z\in\mathbb C\)；\(z=i\beta\) 用于 KMS |
| `L2PNat` | \(\ell^2(\mathbb N^\times)\) | `lp (fun _ : ℕ+ => ℂ) 2` |
| `diagUnitary t` | \(U_te_n=n^{it}e_n\) | `L2PNat ≃ₗᵢ[ℂ] L2PNat`，有界 |

**术语**（第 1 周审核 R1）：`heckeProj` 是群代数中的**代数幂等元**（Hecke 型幂等元），不是正交投影。

## 第 3 周：`ArithmeticHamiltonian.lean`（审核遗留）、`LocalScattering.lean`、`PrimeScattering.lean`

| Lean 名称 | 数学含义 | 备注 |
|---|---|---|
| `truncEnergyC N` | \(H_N\) 作为复对角矩阵 | 用于 \(e^{izH_N}\) |
| `criticalLine t` | \(\tfrac12+it\) | \(1-s=\bar s\) |
| `localEulerFactorInv p s` | \(1-p^{-s}\) | **输入**：\(\zeta\) 的局部因子 |
| `eulerRatio p s` | \((1-p^{-s})/(1-p^{-(1-s)})\) | **输入**：局部 Euler 因子之比 |
| `cayleyS K c z` | \((1-z^2c)^{-1}((1+z^2c)I+2zK)\) | \(K^2=c\) 时 \(=(1-zK)^{-1}(1+zK)\) |
| `genOf a` | \(\begin{pmatrix}a&1\\1&-a\end{pmatrix}\) | 实 \(a\)；耦合 1 是建模选择 |
| `localGen p` | \(K_p=\) `genOf (log p)` | 只用能量 \(E(p)\) |
| `localGenSq p` | \(c_p=(\log p)^2+1\) | \(K_p^2=c_p\) |
| `localS p s` | \(S_p(s)=\) `cayleyS` \(K_p\ c_p\ (s-\tfrac12)\) | \(2\times2\)；无 Euler 因子 |
| `primesUpTo N` | \(\le N\) 的素数，递增 | `List ℕ` |
| `schemeA Sinf S N` | \(S_\infty S_{p_1}\cdots S_{p_k}\) | 方案 A，有序 |
| `piTensor S` | \(\bigotimes_pS_p\)，矩阵元 \(\prod_pS_p(x_p,y_p)\) | 指标 `ι → n` |
| `schemeB S N` | `piTensor` 于 \(\{p\le N\text{ 素}\}\) | 方案 B |
| `localSchemeA N s`、`localSchemeB N s` | Cayley 通道的两种组合，\(S_\infty=I\) | |
| `eulerRatioProduct N s` | \(\prod_{p\le N}\) `eulerRatio p s` | **输入**；不声称与 \(\zeta\) 的等式 |


## 第 4 周：`GlobalScattering.lean`、`ArchimedeanChannel.lean`

| Lean 名称 | 数学含义 | 备注 |
|---|---|---|
| `orderedProd a n` | \(a_0a_1\cdots a_{n-1}\)（左到右） | 任意赋范环；不假设交换 |
| `cayleyDen t L` | \(g=1+t^2(L^2+1)\) | 临界线上 Cayley 通道的分母；\(L=\log p\) |
| `gaussianC x` | \(e^{-\pi x^2}\)（取值于 \(\mathbb C\)） | **输入**：Archimedean 位上的测试函数选取 |
| `archZeta s` | \(2\int_0^\infty x^{s-1}e^{-\pi x^2}dx\)（`2 * mellin gaussianC s`） | 定义中无 \(\Gamma\)；\(\operatorname{Re}s>0\) 时**算得** \(=\Gamma_{\mathbb R}(s)\)（`archZeta_eq_Gammaℝ`） |
| `archS s` | \(Z_\infty(1-s)/Z_\infty(s)\) | 标量；临界线上模 1 |

拓扑：`tendsto_orderedProd_unitary` 等在 `open scoped Matrix.Norms.L2Operator` 下（\(L^2\) 算子范数）；`not_tendsto_localSchemeA` 用矩阵的默认（逐元）拓扑，在固定有限维上与任何范数拓扑一致。
