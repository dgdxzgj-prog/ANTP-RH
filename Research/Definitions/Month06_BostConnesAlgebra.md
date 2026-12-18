# 第六个月定义表：Bost–Connes 代数结构

## 第 1 周：`ATNP/Physics/BostConnesAlgebra.lean`

| Lean 名称 | 数学含义 | 备注 |
|---|---|---|
| `BCGroupAlg` | \(\mathbb C[\mathbb Q/\mathbb Z]\) | `abbrev` 为 `AddMonoidAlgebra ℂ RatCircle`，与第五月 `heckeProj` 所在的类型相同 |
| `bcInstStar` 等五个实例 | \(\big(\sum a_re(r)\big)^*=\sum\overline{a_r}e(-r)\) | `Star`、`InvolutiveStar`、`StarAddMonoid`、`StarRing`、`StarModule ℂ`；只对 `BCGroupAlg`。TauCeti 路线 |
| `ratChar r` | \(\chi(r)=e^{2\pi ir}\in S^1\) | `Function.Periodic.lift`，值在 Mathlib `Circle` |
| `bcChar r k` | \(e^{2\pi ikr}\in\mathbb C\) | `(ratChar ((k : ℕ) • r) : ℂ)` |
| `unitMul c hc` | 乘以模 1 的序列 \(c\) | `L2PNat →L[ℂ] L2PNat`，保范 |
| `bcPhase r` | \(e(r)\)：\(\varepsilon_k\mapsto e^{2\pi ikr}\varepsilon_k\) | `unitMul (bcChar r) _` |
| `pushL2 hσ` | 单射 \(\sigma\) 的推前：\(\varepsilon_k\mapsto\varepsilon_{\sigma k}\) | 零延拓 `Function.extend σ f 0`，等距 |
| `pullL2 hσ` | 拉回：\(f\mapsto f\circ\sigma\) | 压缩；`adjoint_pushL2` |
| `bcIso n` | \(\mu_n\)：\(\varepsilon_k\mapsto\varepsilon_{nk}\) | `pushL2` 沿 \(k\mapsto nk\)；等距，非酉 |
| `bcIsoAdj n` | \(\mu_n^*\)：\((\mu_n^*f)(k)=f(nk)\)，即 \(\varepsilon_k\mapsto[n\mid k]\varepsilon_{k/n}\) | 显式定义；`adjoint_bcIso` 证明它是伴随 |
| `fiberFinset n r` | \(\{s\in\mathbb Q/\mathbb Z:ns=r\}\) | `Finset`，基数 \(n\)（第五月 `ncard_fiber`）；`fiberFinset n 0 = torsionFinset n` |
| `bcPhaseHom` | \(r\mapsto e(r)\)，`Multiplicative RatCircle →* B(ℓ²)` | |
| `bcRegularAlg` / `bcRegular` | 正则表示 \(\pi:\mathbb C[\mathbb Q/\mathbb Z]\to B(\ell^2(\mathbb N^\times))\) | 代数同态 / 星代数同态（`→⋆ₐ[ℂ]`） |
| `BCRep H` | Hilbert 空间 \(H\) 上的「Bost–Connes 表示」：\(e\)、\(\mu\) 与八条关系、\(e(0)=1\) | 定义（数据 + 关系），不是公理；`BCRep.regular` 为实例 |

**约定**：\(e(r)\) 的相位是 \(e^{+2\pi ikr}\)；\(\mu_n\) 是左乘 \(n\)。\(B(\ell^2)\) 上的星就是 Hilbert 伴随（Mathlib `ContinuousLinearMap.star_eq_adjoint`）。

**边界**：表示层只是**一个**具体表示，不是泛 Bost–Connes C*-代数；忠实性未陈述；没有时间演化或 KMS 态。
