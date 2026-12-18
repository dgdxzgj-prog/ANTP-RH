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
