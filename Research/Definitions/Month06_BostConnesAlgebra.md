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

**边界**：表示层只是**一个**具体表示，不是泛 Bost–Connes C*-代数；忠实性未陈述；没有时间演化或 KMS 态。（第 1 周模块内）

## 第 2 周：`ATNP/Physics/BostConnesDynamics.lean`

第 1 周定义均未改动；下表全部是新增定义。

| Lean 名称 | 数学含义 | 备注 |
|---|---|---|
| `bcU t` | \(U_t\varepsilon_k=k^{it}\varepsilon_k\)，\(U_t\in\) `unitary B(ℓ²(ℕ+))` | `Unitary.linearIsometryEquiv.symm (diagUnitary t)`：第五月 `diagUnitary` 的同一对象，换成酉元类型 |
| `bcEvol t` | \(\sigma_t(a)=U_taU_t^*\) | `Unitary.conjStarAlgAut ℂ _ (bcU t)`，\(B(\mathcal H)\) 的星代数自同构（`≃⋆ₐ[ℂ]`） |
| `BCRep.twist t ρ` | \((e,\ \mu)\mapsto(e,\ n\mapsto n^{it}\mu_n)\) | 结果仍是 `BCRep`（十个字段逐一证明）；\(n^{it}\) = 第五月 `phase arithEnergy t n` |
| `bcGen` | \(\{e(r)\}\cup\{\mu_n\}\subset B(\mathcal H)\) | `Set.range bcPhase ∪ Set.range bcIso` |
| `bcAlg` | 由 `bcGen` 生成的星子代数 | `StarAlgebra.adjoin ℂ bcGen`；**正则表示的像**，不是泛代数；闭包为 `bcAlg.topologicalClosure` |
| `bcContSub` | \(\{a: t\mapsto\sigma_t(a)\ \text{范数连续}\}\) | 证明用的星子代数，闭（`isClosed_bcContSub`） |
| `bcBasis k` | \(\varepsilon_k\) | `lp.single 2 k 1` |
| `bcPartition β` | \(Z(\beta)=\sum_{n\ge1}n^{-\beta}\) | **级数和**（`tsum`），不调用 \(\zeta\)；\(\beta\le1\) 时 `tsum` 取约定值，不用 |
| `bcWeight β n` | \(n^{-\beta}/Z(\beta)\) | \(\beta>1\) 时和为 1（`tsum_bcWeight`） |
| `kmsState hβ` | \(\omega_\beta(a)=\sum_n\frac{n^{-\beta}}{Z(\beta)}\langle\varepsilon_n,a\varepsilon_n\rangle\)，\(\beta>1\) | `B(ℓ²) →L[ℂ] ℂ`，`LinearMap.mkContinuous`，范数界 1；依赖 `hβ : 1 < β` |

**定义与实现对应（审核 R5）**：\(\sigma_t\) 与 \(U_t\) 都直接取自已有对象（第五月 `diagUnitary`、Mathlib `conjStarAlgAut`）；\(\sigma_t\) 在生成元上的公式是**定理**（`bcEvol_bcPhase`、`bcEvol_bcIso`），不是定义。`BCRep` 字段由 `scripts/Month06DependencyAudit.lean` 与审定名单逐一比对。

**边界**：一个表示；一个 KMS 态；KMS 条件只在单项式上；范数连续只在 `bcAlg` 闭包上。


## 第 3 周：`ATNP/Physics/ArithmeticSelfAdjoint.lean`、`ATNP/Physics/BostConnesKMS.lean`、`ATNP/Physics/BostConnesZeta.lean`

第 1、2 周定义均未改动；下表全部是新增定义。

| Lean 名称 | 数学含义 | 备注 |
|---|---|---|
| `multDomain w` | \(\{f\in\ell^2:(w_nf_n)\in\ell^2\}\) | `Submodule ℂ L2PNat`，\(w:\mathbb N^+\to\mathbb R\) |
| `multOp w` | \(f\mapsto(w_nf_n)\) | `L2PNat →ₗ.[ℂ] L2PNat`（`LinearPMap`），最大定义域 |
| `bcHam` | \(H=M_{\log}\) | `abbrev`，`multOp arithEnergy`（第五月 `arithEnergy n = log n`） |
| `bcUnitaryGroup` | \(U_t=\) 第五月 `diagUnitary t` | 第四月 `StronglyContinuousUnitaryGroup`；字段由已有定理填入，不重新定义群 |
| `bcHamDeriv f` | \(iHf\) | 差商的极限，证明用 |
| `bcMono n r m` | \(\mu_ne(r)\mu_m^*\) | `bcIso n * bcPhase r * (bcIso m).adjoint` |
| `bcMonoSet`、`bcMonoAlg` | 单项式集合；其张成作为星子代数 | `bcAlg_eq_bcMonoAlg` |
| `monoCoef n m z` | \(e^{iz(\log n-\log m)}\) | 单项式的整延拓系数 |
| `IsEntireExt b F` | \(F:\mathbb C\to B(\mathcal H)\) 整，且 \(F(t)=\sigma_t(b)\)（\(t\in\mathbb R\)） | 唯一（`IsEntireExt.unique`）；\(\sigma_{i\beta}(b):=F(i\beta)\) |
| `bcCStarAlg` | \(\mathcal A=\overline{\texttt{bcAlg}}\) | `abbrev`，`bcAlg.topologicalClosure`；正则表示的像的闭包，不是泛代数 |
| `bcEvolA t` | \(\sigma_t|_{\mathcal A}\) | `𝒜 →⋆ₐ[ℂ] 𝒜`，`StarAlgHom.codRestrict` |
| `kmsStateA hβ` | \(\omega_\beta|_{\mathcal A}\) | `𝒜 →L[ℂ] ℂ` |
| `BCKMSCondition β ω` | 解析元形式的 KMS 条件 | 存在 \(\sigma\)-不变、在 \(\mathcal A\) 中稠密的整解析星子代数 \(M\subseteq\mathcal A\)，对 \(a,b\in M\)：\(\omega(a\sigma_{i\beta}(b))=\omega(ba)\)。不是带域函数形式 |
| `IsBCKMSState β ω` | 态 + `BCKMSCondition` | \(\omega(1)=1\)，\(\omega(a^*a)\ge0\) |

**约定**：第四月生成元 \(Gv=i\lim\frac{U_tv-v}{t}\)；本群 \(G=-H\)（`generator_bcUnitaryGroup`），即 \(U_t=e^{itH}\)（只在生成元意义下）。KMS：\(\omega(a\,\sigma_{i\beta}(b))=\omega(ba)\)，与第 2 周 \(\omega(AB)=\omega(B\sigma_{i\beta}(A))\) 是同一恒等式。

**边界**：一般 Stone 定理、函数演算、谱 / 预解式 / 紧预解式、带域形式的 KMS、KMS 分类、泛代数都不在本周。`BostConnesZeta` 只有一个定理（\(Z(\beta)=\zeta(\beta)\)，实 \(\beta>1\)），没有新定义。

## 第 4 周：`ScatteringRouteAudit.lean`、`Tensor/DensityMatrix.lean`、`BostConnesTruncation.lean`、`ArithmeticResolvent.lean`

第 1–3 周定义与第四、第五月定义均未改动（SHA-256 清单 `scripts/Month06Frozen.sha256`）；下表全部是新增定义。`ScatteringRouteAudit` 只有定理，没有新定义。

| Lean 名称 | 数学含义 | 备注 |
|---|---|---|
| `IsDensityMatrix ρ` | \(\rho\succeq0\)，\(\operatorname{tr}\rho=1\) | `Matrix n n ℂ`，有限维 |
| `ptrace Y` | \((\operatorname{Tr}_BY)_{ij}=\sum_kY_{(i,k),(j,k)}\) | `Matrix (m × n) (m × n) ℂ → Matrix m m ℂ`；TauCeti `partialTraceRight` 约定 |
| `pureState ψ` | \(\lvert\psi\rangle\langle\psi\rvert\) | `vecMulVec ψ (star ψ)` |
| `reducedState A ρ` | \(\rho\) 在位点集 \(A\subseteq\iota\) 上的约化态 | 指标 `ι → n` 经 `Equiv.piEquivPiSubtypeProd` 拆成 \((A\to n)\times(A^c\to n)\) 后取 `ptrace` |
| `entropy hρ` | \(S(\rho)=\sum_i\eta(\lambda_i)\)，\(\eta=\) `Real.negMulLog` | 对 Hermite 矩阵定义（`hρ : ρ.IsHermitian`）；与 TauCeti `vonNeumannEntropy` 在 Hermite 矩阵上相等（不依赖） |
| `maxMixed` | \(I/d\) | `diagonal (1/card n)` |
| `truncWeight β N n` | \(n^{-\beta}/Z_N(\beta)\)（\(n\le N\)），否则 0 | \(Z_N=\) 第五月 `partitionFn β N` \(=\sum_{j<N}(j+1)^{-\beta}\)；任意实 \(\beta\) |
| `truncState β N` | \(\omega_N(a)=\sum_n\texttt{truncWeight}\,\langle\varepsilon_n,a\varepsilon_n\rangle\) | `(L2PNat →L[ℂ] L2PNat) →L[ℂ] ℂ`；\(N\ge1\) 时是态 |
| `compress N a` | \(P_NaP_N\) 在 \(\varepsilon_1,\dots,\varepsilon_N\) 下的矩阵 | `Matrix (Fin N) (Fin N) ℂ`，\((j,k)\mapsto\langle\varepsilon_{j+1},a\varepsilon_{k+1}\rangle\) |
| `gibbsDensity β N` | \(\rho_N=\operatorname{diag}(p_j)\)，\(p_j=(j+1)^{-\beta}/Z_N\) | \(=e^{-\beta H_N}/Z_N\)（\(H_N=\) 第五月 `truncEnergy`），本周未单独陈述该等式 |
| `diagOp d hd` | \(f\mapsto(d_nf_n)\)，\(\lVert d_n\rVert\le C\) | `L2PNat →L[ℂ] L2PNat`，\(\lVert\cdot\rVert\le C\) |
| `resolventCoeff n` | \((\log n-i)^{-1}\) | \(\lvert\cdot\rvert\le1\) |
| `bcResolvent` | \(R=(H-i)^{-1}\) | `diagOp resolventCoeff`；与第 3 周 `bcHam` 的关系由 `bcHam_bcResolvent`、`bcResolvent_bcHam` 给出 |
| `finSupp N` | \(\{f:f_n=0\ (n>N)\}\) | 有限维子空间（实例 `finiteDimensional_finSupp`） |
| `restrictFin N` | \(f\mapsto(f_1,\dots,f_N)\) | 线性映射，证明 `finSupp N` 有限维用 |

**边界**：`entropy` 只对有限维 Hermite 矩阵定义；`truncState` 的熵、\(\omega_\beta\) 的熵都没有定义。`bcResolvent` 只在一点 \(i\)；预解集、谱没有定义。没有无限张量积。
