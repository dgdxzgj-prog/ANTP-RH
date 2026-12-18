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
