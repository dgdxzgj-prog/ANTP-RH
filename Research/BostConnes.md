# Bost–Connes 系统：数学结构与形式化差距

第五个月研究文档。§1 为第 1 周 A 轨文献对照（W1-T9）。Lean 代码：`ATNP/Physics/BostConnes.lean`。

**书目核对状态**：下列文献信息来自启动调查 `Research/BostConnes/Month05_Startup.md` §4 和通行表述。**本周没有逐页核对原文的定理编号**，凡标「待核对」的条目不得作为引用依据。

## 1. 原始陈述（文献）与本项目的形式化层

### 1.1 代数

| 对象 | 文献中的陈述 | 来源 |
|---|---|---|
| Hecke 代数 | Bost–Connes 最初把系统定义为 Hecke 对 \((P_{\mathbb Q}^+,P_{\mathbb Z}^+)\)（\(ax+b\) 群的有理与整数部分）的 Hecke 代数 \(\mathcal H_{\mathbb Q}\) 及其 C*-完备化 | Bost–Connes 1995（定理编号待核对） |
| 生成元与关系 | \(e(r)\)（\(r\in\mathbb Q/\mathbb Z\)）、等距 \(\mu_n\)（\(n\in\mathbb N^\times\)）：\(\mu_n^*\mu_n=1\)，\(\mu_n\mu_m=\mu_{nm}\)，\(\mu_n\mu_m^*=\mu_m^*\mu_n\)（\(\gcd(n,m)=1\)），\(\mu_ne(r)\mu_n^*=\frac1n\sum_{ns=r}e(s)\) | Bost–Connes 1995；Connes–Marcolli 2008 第 3 章 |
| 半群交叉积 | 该 C*-代数同构于半群交叉积 \(C^*(\mathbb Q/\mathbb Z)\rtimes_\alpha\mathbb N^\times\)，\(\alpha_n(x)=\mu_nx\mu_n^*\) | Laca–Raeburn 1996 |
| 扩张为群交叉积 | 经扩张，半群交叉积是 \(C_0(\mathbb A_f)\rtimes\mathbb Q_+^\times\) 的满角（full corner） | Laca 的扩张理论（Laca 1998 或 Laca 2000 *From endomorphisms to automorphisms and back*，J. London Math. Soc.；**具体出处待核对**） |

本项目已形式化的部分（`ATNP/Physics/BostConnes.lean`）：

| 文献对象 | Lean | 差距 |
|---|---|---|
| \(\mathbb Q/\mathbb Z\)，\(\mathbb N^\times\) 作用 \(r\mapsto nr\) | `RatCircle`（`AddCircle (1 : ℚ)`）、`ratCircleAction : ℕ+ →* AddMonoid.End RatCircle` | 无 |
| \(\#\{s:ns=0\}=n\)，\(\#\{s:ns=r\}=n\) | `natCard_torsion`、`ncard_torsion`、`ncard_fiber` | 无。`natCard_torsion` 按 TauCeti `TauCeti/Algebra/AddCircle.lean :: AddCircle.natCard_torsionBy` 的路线自证 |
| \(\pi_n=\mu_n\mu_n^*=\frac1n\sum_{ns=0}e(s)\) | `heckeProj`（在群代数 `AddMonoidAlgebra ℂ RatCircle` 中）；`heckeProj_mul_self`、`heckeProj_mul`（\(\pi_m\pi_n=\pi_{\mathrm{lcm}}\)）、`single_mul_heckeProj` | 只在群代数 \(\mathbb C[\mathbb Q/\mathbb Z]\) 中；**没有** \(\mu_n\)，因而 \(\pi_n=\mu_n\mu_n^*\) 只是文献中的等式，不是 Lean 定理。`heckeProj` 是**代数幂等元**（Hecke 型幂等元）：没有用到星运算、Hilbert 空间表示或正交性，**不称为正交投影**（第 1 周审核 P1） |
| \(\mu_n e(r)\mu_m^*\) 张成稠密子代数 | `BCIndex = ℕ+ × RatCircle × ℕ+` 仅作为**标签** | 标签空间上没有乘法，没有商掉关系；不同标签在真正的代数中可能线性相关（例如 \(\mu_n\mu_n^*=\pi_n\) 把 \((n,0,n)\) 与 \((1,s,1)\) 的组合联系起来） |
| C*-完备化、交叉积 | 无 | Mathlib 无交叉积；TauCeti 只有离散**群**交叉积（`TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Discrete.lean`），不覆盖半群作用 |

### 1.2 时间演化与能量

| 对象 | 文献 | Lean | 差距 |
|---|---|---|---|
| \(\sigma_t(e(r))=e(r)\)，\(\sigma_t(\mu_n)=n^{it}\mu_n\) | Bost–Connes 1995 | `bcEvolution t`：标签 \((n,r,m)\) 处系数乘以 \((n/m)^{it}\)（`phase_bcEnergy_eq_cpow`）；`bcEvolution_zero`、`bcEvolution_add`、`bcEvolution_single_one_one`、`bcEvolution_single_mu`（符号检查） | 只是标签空间上的线性单参数群；**不是** C*-自同构（没有乘法可保持） |
| Hamiltonian \(H\varepsilon_n=(\log n)\varepsilon_n\) 于 \(\ell^2(\mathbb N^\times)\) | Bost–Connes 1995（在 \(\ell^2(\mathbb N^\times)\) 上的表示中实现 \(\sigma_t\)） | `arithEnergy n = log n`；`arithEnergy_mul`；`diagEvolution`、`diagEvolution_norm`（有限支撑上 \(\sum|f_n|^2\) 不变——这**不是** \(\ell^2\) 上的酉性，第 1 周审核 P1）；第 2 周：`ATNP/Physics/ArithmeticHamiltonian.lean :: diagUnitary`（整个 \(\ell^2(\mathbb N^\times)\) 上的线性等距同构，群律、强连续） | \(E\) 是函数，不是算子；无界算子 \(H\)、其定义域、\(U_t=e^{itH}\) 均未构造（P24） |

### 1.3 配分函数与 KMS 态（第 2 周的文献审计对象，此处只记录）

| 陈述 | 文献 | 本项目状态 |
|---|---|---|
| \(\operatorname{Tr}(e^{-\beta H})=\sum_{n\ge1}n^{-\beta}=\zeta(\beta)\)，\(\beta>1\) | Bost–Connes 1995 | 第 2 周：截断 \(Z_N(\beta)\) 与 Mathlib `zeta_eq_tsum_one_div_nat_cpow` 对接；只在实轴 \(\beta>1\) |
| \(0<\beta\le1\)：唯一 KMS\(_\beta\) 态 | Bost–Connes 1995；另有 Neshveyev 的遍历性证明（Proc. AMS 2002，**待核对**） | 不形式化 |
| \(\beta>1\)：极端 KMS\(_\beta\) 态由 \(\hat{\mathbb Z}^\times\)（等价地，\(\mathbb Q^{\mathrm{cyc}}\to\mathbb C\) 的嵌入）参数化；对称群 \(\hat{\mathbb Z}^\times\) 自发破缺；\(\beta=1\) 处相变 | Bost–Connes 1995；Connes–Marcolli 2008 第 3 章 | 不形式化 |
| 低温（\(\beta=\infty\)）态在有理子代数上的取值生成 \(\mathbb Q^{\mathrm{ab}}\) | Bost–Connes 1995；Connes–Marcolli 2008（有理子代数由三角 Eisenstein 函数描述） | 不形式化。TauCeti `TauCeti/NumberTheory/BostConnes/TrigonometricEisenstein.lean` 形式化了有理子代数的 Eisenstein 函数部分 |
| KMS 条件的一般定义 | Bratteli–Robinson 第 2 卷 §5.3 | Mathlib 无；TauCeti `TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean :: IsKMSState` 有 |

### 1.4 结论

本周得到的是 Bost–Connes 系统的**算术骨架**：\(\mathbb Q/\mathbb Z\) 上的 \(\mathbb N^\times\) 作用与计数、群代数中的 Hecke 幂等元及其乘法律、能量的可加性、以及在标签上读出的相位演化。真正的 Bost–Connes C*-代数（半群交叉积）、\(\sigma_t\) 作为其自同构、KMS 态，均未构造，登记为 `Research/OpenProblems.md` P22、P23。本周没有任何陈述涉及 \(\zeta\) 的零点、谱或 RH；`BostConnes.lean` 不引用 \(\zeta\)（`verify_month05.sh` 检查）。

## 2. KMS 态：文献审计（第 2 周，W2-T10）

**书目核对状态同 §1：定理编号待核对。**

### 2.1 定义

- **KMS 条件**（Bratteli–Robinson 第 2 卷 §5.3，编号待核对）：C*-代数 \(A\) 上的单参数自同构群 \(\sigma_t\)，态 \(\omega\) 称为 KMS\(_\beta\) 态，若对所有 \(a,b\) 存在带域 \(0\le\operatorname{Im}z\le\beta\) 上有界连续、内部全纯的 \(F\)，边值 \(F(t)=\omega(a\sigma_t(b))\)、\(F(t+i\beta)=\omega(\sigma_t(b)a)\)。对解析元 \(b\) 等价于 \(\omega(ab)=\omega(b\,\sigma_{i\beta}(a))\)（约定差异：不同文献 \(i\beta\) 与 \(-i\beta\) 的位置不同，引用时须按原文统一）。
- **TauCeti 的形式化**（只读）：`TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean :: IsKMSState`——对 `CStarAction (Multiplicative ℝ) A`，态范数为 1，且每对 \(a,b\) 存在 `IsKMSFunction`（带域上的上述函数）。有限维：`TauCeti/Analysis/CStarAlgebra/Action/Gibbs.lean :: Matrix.IsHermitian.isKMSState_iff_eq_gibbsState`（Hermite 矩阵 \(K\) 生成的作用下，KMS\(_\beta\) 态唯一，等于 Gibbs 态）。

### 2.2 本项目第 2 周得到的（`ATNP/Physics/ArithmeticHamiltonian.lean`）

| 陈述 | Lean | 与 KMS 理论的关系 |
|---|---|---|
| \(\omega_{\beta,N}(A)=\operatorname{tr}(e^{-\beta H_N}A)/Z_N\) 线性、\(\omega(1)=1\)、\(\omega(A^*A)\ge0\) | `gibbsState_add`、`gibbsState_smul`、`gibbsState_one`、`gibbsState_conjTranspose_mul_self_nonneg` | 有限维态 |
| \(\sigma_z(A)_{jk}=e^{iz(E_j-E_k)}A_{jk}\) 保持乘法、群律，\(\omega\) 不变 | `truncEvolution_mul`、`truncEvolution_add`、`gibbsState_truncEvolution` | 对一切复 \(z\)，\(\sigma_z(A)=e^{izH_N}Ae^{-izH_N}\)（第 3 周 `truncEvolution_eq_conj`、实情形 `truncEvolution_real_eq_conj`）；实 \(t\) 保持 \(^*\)（`truncEvolution_conjTranspose`） |
| \(\omega(AB)=\omega(B\,\sigma_{i\beta}(A))\) | `gibbsState_kms` | 有限维 KMS 条件的**代数形式**。没有构造带域函数 |
| 线性泛函 \(\omega\)、\(\omega(1)=1\)、满足上式 ⇒ \(\omega=\omega_{\beta,N}\) | `eq_gibbsState_of_kms`（第 3 周） | 有限维唯一性，正性是结论而不是假设。TauCeti 对一般 Hermite 矩阵有同类结果 `Matrix.IsHermitian.isKMSState_iff_eq_gibbsState`；本项目对对角 \(H_N\) 独立证明，不计为原创 |

### 2.3 Bost–Connes 的 KMS 分类（文献，不形式化）

| 区间 | 陈述 | 来源 | 形式化障碍 |
|---|---|---|---|
| \(0<\beta\le1\) | 唯一 KMS\(_\beta\) 态 | Bost–Connes 1995；Neshveyev 2002（遍历性证明，待核对） | 需要 P22 的 C*-代数；唯一性证明用 \(\mathbb Q_+^\times\) 在 \(\mathbb A_f\) 上作用的遍历性 |
| \(\beta>1\) | 极端 KMS\(_\beta\) 态 \(\leftrightarrow\hat{\mathbb Z}^\times\)；在 \(\ell^2(\mathbb N^\times)\) 上的表示中 \(\omega_{\beta,\chi}(a)=\zeta(\beta)^{-1}\operatorname{Tr}(\pi_\chi(a)e^{-\beta H})\) | Bost–Connes 1995；Connes–Marcolli 2008 第 3 章 | 需要 P22 与无界 \(H\)（P24）；\(\operatorname{Tr}e^{-\beta H}=\zeta(\beta)\) 本身只需 \(\beta>1\) 的级数——这一部分本周以截断 + 极限形式完成（`tendsto_partitionFn_riemannZeta`） |
| \(\beta=\infty\) | 基态，有理子代数上的取值生成 \(\mathbb Q^{\mathrm{ab}}\) | 同上 | 同上 |
| \(\beta=1\) | 相变（对称性 \(\hat{\mathbb Z}^\times\) 自发破缺） | 同上 | — |

**边界**：\(\operatorname{Tr}e^{-\beta H}=\zeta(\beta)\) 是实轴 \(\beta>1\) 上的级数恒等式；它说的是 \(H\) 的谱为 \(\{\log n\}\)，与 \(\zeta\) 的零点**无关**。有限维 KMS 恒等式不是 Bost–Connes KMS 分类的任何部分。

## 3. 有限维 KMS 与 Bost–Connes KMS 的边界（第 2 周审核 P1，第 3 周）

本项目中「KMS」一词只在下表左列的意义下有 Lean 定理。右列全部是文献内容，没有一项被形式化，后续报告不得混用。

| | 有限维 KMS（本项目已证） | Bost–Connes KMS（文献，未形式化） |
|---|---|---|
| 代数 | \(M_N(\mathbb C)\) | Bost–Connes C*-代数（P22，未构造） |
| 时间演化 | \(\sigma_z(A)=e^{izH_N}Ae^{-izH_N}\)，\(H_N=\operatorname{diag}(\log1,\dots,\log N)\)，对一切复 \(z\) 都有定义 | \(\sigma_t(\mu_n)=n^{it}\mu_n\) 作为 C*-代数的强连续自同构群（未构造；第 1 周只有系数层的线性映射 `bcEvolution`） |
| 解析延拓 | 不需要：有限维中 \(\sigma_{i\beta}\) 直接是矩阵元乘以 \(e^{-\beta(E_j-E_k)}\) | 需要：解析元、带域 \(0\le\operatorname{Im}z\le\beta\) 上的有界连续函数 |
| KMS 条件 | 代数恒等式 \(\omega(AB)=\omega(B\sigma_{i\beta}(A))\)（`gibbsState_kms`） | 带域函数的边值条件（§2.1） |
| 态 | \(\omega_{\beta,N}\) 存在、唯一（`eq_gibbsState_of_kms`），对一切实 \(\beta\) | \(\beta\le1\) 唯一；\(\beta>1\) 极端态由 \(\hat{\mathbb Z}^\times\) 参数化；\(\beta=1\) 相变（P23） |
| 与 \(\zeta\) | \(Z_N(\beta)\to\zeta(\beta)\)，实 \(\beta>1\)（第 2 周） | \(\beta>1\) 时的归一化常数是 \(\zeta(\beta)\) |

**不能推出的**：有限维的唯一性对一切 \(\beta\) 成立，**没有**相变；Bost–Connes 的相变是无限维（\(N\to\infty\)）且依赖 C*-代数结构的现象，不能从左列的任何定理得到，也不能说「已形式化 Bost–Connes KMS 理论」。

## 4. 第六个月第 1 周：群代数星结构与正则表示中的关系

Lean 代码：`ATNP/Physics/BostConnesAlgebra.lean`。两层结构分开陈述。

### 4.1 约定

- \(\mathbb Q/\mathbb Z\)=`RatCircle`（`AddCircle (1 : ℚ)`），\(\mathbb N^\times\)=`ℕ+`，\(e(r)\)=`single r 1`，与第五月一致。
- 特征 \(\chi(r)=e^{2\pi ir}\)：`ratChar`，由 \(q\mapsto\) `Circle.exp (2πq)` 经 `Function.Periodic.lift` 下降到 \(\mathbb Q/\mathbb Z\)；\(\chi(r)=1\iff r=0\)（`ratChar_eq_one_iff`）。
- \(\mathcal H=\ell^2(\mathbb N^\times)\)=`L2PNat`（第五月），\(e(r)\varepsilon_k=\chi(kr)\varepsilon_k\)，\(\mu_n\varepsilon_k=\varepsilon_{nk}\)，\((\mu_n^*f)(k)=f(nk)\)。

### 4.2 群代数层（纯代数）

| 内容 | Lean | 说明 |
|---|---|---|
| \(\big(\sum a_re(r)\big)^*=\sum\overline{a_r}e(-r)\)，`StarRing`、`StarModule ℂ` | `bcInstStarRing`、`bcInstStarModule`、`star_single` | TauCeti `TauCeti/Algebra/MonoidAlgebra/Star.lean :: MonoidAlgebra.instStarRing` 路线的加法版本，不计原创；实例只建在 \(\mathbb C[\mathbb Q/\mathbb Z]\) 上 |
| \(e(r)^*e(r)=1\) | `star_single_mul_self` | |
| \(\pi_n^*=\pi_n\) | `star_heckeProj` | 第五月 `heckeProj` 现在是群代数中的**自伴**幂等元。第五月审核 P1 的「不称正交投影」仍然适用于群代数层：群代数上没有内积 |

### 4.3 表示层（一个具体表示）

| 文献关系 | Lean（正则表示中） |
|---|---|
| \(\mu_n^*\mu_n=1\) | `adjoint_bcIso_mul_bcIso` |
| \(\mu_m\mu_n=\mu_{mn}\) | `bcIso_mul` |
| \(\mu_m\mu_n^*=\mu_n^*\mu_m\)，\(\gcd(m,n)=1\) | `bcIso_mul_adjoint_comm` |
| \(e(r)e(s)=e(r+s)\)，\(e(r)^*=e(-r)\) | `bcPhase_add`、`adjoint_bcPhase` |
| \(\mu_n^*e(r)\mu_n=e(nr)\) | `adjoint_bcIso_mul_bcPhase_mul_bcIso` |
| \(\mu_ne(r)\mu_n^*=\frac1n\sum_{ns=r}e(s)\) | `bcIso_mul_bcPhase_mul_adjoint` |
| \(\mu_n\mu_n^*=\pi(\pi_n)\) | `bcIso_mul_adjoint_eq_heckeProj`，\(\pi\)=`bcRegular`（\(\mathbb C[\mathbb Q/\mathbb Z]\to B(\mathcal H)\) 的星代数同态） |
| \(\mu_n\) 非酉 | `bcIso_two_mul_adjoint_ne_one` |

这些关系是第 1 节 §1.1 表中 Bost–Connes（1995）与 Laca–Raeburn（1996）的生成关系（原文编号仍待核对），这里只在**正则表示**中作为算子等式证明。`BCRep H` 把它们打包成接口，`BCRep.regular` 是唯一已知实例。

### 4.4 与泛 C*-代数的差距

1. **泛性质**：Bost–Connes C*-代数是由上述关系定义的泛 C*-代数（或半群交叉积，P22）。本周得到的是一个表示中的算子，它们生成的星子代数是正则表示的**像**。像与泛代数之间差一个商映射，只有证明正则表示忠实，二者才同构。**忠实性没有陈述，也没有证明。**
2. **生成的代数**：没有在 Lean 中取 \(e(r)\)、\(\mu_n\) 生成的星子代数或其闭包。
3. **其他表示**：Bost–Connes 文献中 KMS 态的 GNS 表示（\(\beta>1\) 时由 \(\hat{\mathbb Z}^\times\) 的元素扭转正则表示得到，文献，待核对）不在本周范围。`BCRep` 字段是否刻画了泛代数的全部表示，没有讨论。
4. **时间演化**：\(\sigma_t(\mu_n)=n^{it}\mu_n\) 作为 \(\mathrm{Ad}\,U_t\) 与 KMS 态是第 2 周的内容，本周不涉及。

## 5. 第六个月第 2 周：时间演化与一个 KMS 态（`ATNP/Physics/BostConnesDynamics.lean`）

**本节所有算子仍在 \(\ell^2(\mathbb N^\times)\) 的正则表示中；不是泛 C*-代数（P22）。**

### 5.1 约定

- \(U_t\varepsilon_k=k^{it}\varepsilon_k\)，即第五月 `diagUnitary t`（\(k^{it}=\) `phase arithEnergy t k` \(=e^{it\log k}\)）；Lean 中作为酉元 `bcU t`，没有重新定义。
- \(\sigma_t(a)=U_taU_t^*\)（`bcEvol t`，Mathlib `Unitary.conjStarAlgAut`），是 \(B(\ell^2(\mathbb N^\times))\) 整体的星代数自同构。
- KMS 约定同第五月：\(\omega(AB)=\omega(B\,\sigma_{i\beta}(A))\)；\(\sigma_{i\beta}\) **只在生成元上按值给出**：\(e(r)\mapsto e(r)\)，\(\mu_n\mapsto n^{-\beta}\mu_n\)，\(\mu_n^*\mapsto n^{\beta}\mu_n^*\)。

### 5.2 结果

| 文献陈述 | Lean | 说明 |
|---|---|---|
| \(\sigma_t\) 是自同构，\(\sigma_{s+t}=\sigma_s\sigma_t\) | `bcEvol`、`bcEvol_zero`、`bcEvol_add`、`norm_bcEvol` | 在 \(B(\mathcal H)\) 上；等距 |
| \(\sigma_t(e(r))=e(r)\)，\(\sigma_t(\mu_n)=n^{it}\mu_n\) | `bcEvol_bcPhase`、`bcEvol_bcIso`、`bcEvol_bcIsoAdj` | 逐点计算 |
| 关系在 \(\mu_n\mapsto n^{it}\mu_n\) 下保持（抽象） | `BCRep.twist`、`twist_zero_μ`、`twist_twist_μ`、`regular_twist_μ` | 对任意 `BCRep`；具体表示中的 \(\mathrm{Ad}\,U_t\) 保持关系是自动的，不计分 |
| \(\sigma_t\) 保持生成的星子代数及其闭包 | `bcAlg`、`bcEvol_mem_bcAlg`、`bcEvol_mem_bcAlg_closure` | `bcAlg` 是正则表示的像生成的星子代数 |
| \(t\mapsto\sigma_t(a)\) 范数连续 | `continuous_bcEvol_of_mem_closure` | **只**对 `bcAlg` 的范数闭包中的 \(a\)；在 \(B(\mathcal H)\) 整体上逐点范数连续不成立，本周不声称；强连续本周未证 |
| \(\beta>1\)：\(\omega_\beta(a)=Z(\beta)^{-1}\sum_nn^{-\beta}\langle\varepsilon_n,a\varepsilon_n\rangle\) 是态 | `kmsState`、`kmsState_one`、`kmsState_star_mul_self_nonneg` | 连续线性泛函，范数 \(\le1\)；\(Z(\beta)\) = `bcPartition β`，**定义为级数和** |
| \(\omega_\beta\circ\sigma_t=\omega_\beta\) | `kmsState_bcEvol` | 对一切 \(a\in B(\mathcal H)\) |
| KMS 条件 | `kms_bcPhase`、`kms_bcIso`、`kms_bcIsoAdj`、`kms_monomial` | \(\omega(xB)=c_x\,\omega(Bx)\)，\(x\) 为生成元或单项式 \(\mu_ne(r)\mu_m^*\)（\(c_x=n^{-\beta}m^{\beta}\)），\(B\) 任意有界算子 |
| \(\omega_\beta(\pi(\pi_n))=n^{-\beta}\) | `kmsState_bcIso_mul_adjoint` | 与第 1 周 \(\mu_n\mu_n^*=\pi(\pi_n)\) 合读 |

### 5.3 边界

1. **一个态**：\(\omega_\beta\) 是文献中 \(\omega_{\beta,\chi}\) 在 \(\chi=1\)（\(\hat{\mathbb Z}^\times\) 的单位元）处的那个（§2.3 表，文献，待核对）。没有其他 \(\chi\)，没有唯一性、分类或相变。
2. **KMS 条件的形式**：只在生成元与单项式上，以 \(\sigma_{i\beta}\) 的按值形式陈述；没有带域函数（§2.1），没有证明单项式张成 `bcAlg` 的稠密子空间，因而不能说 \(\omega_\beta\) 在 TauCeti `IsKMSState` 意义下是 KMS 态。
3. **\(Z(\beta)\)**：定义为 \(\sum_{n\ge1}n^{-\beta}\)，Lean 依赖闭包中不含 `riemannZeta`（`scripts/Month06DependencyAudit.lean`）。它与 \(\zeta(\beta)\) 相等是第五月已有的实轴结论，本周没有使用；第 3 周若要写 \(Z(\beta)=\zeta(\beta)\)，顺序必须是「级数定义 ⇒ 与 Mathlib `riemannZeta` 的级数表示对接」，不能反过来用 \(\zeta\) 定义 \(Z\)。
4. 与零点、谱、RH 无关。

## 6. KMS 分类与相变：本项目进度对照（文献，待核对）

在 §3 表的基础上，第六月第 2 周把右列「时间演化」与「态」两行各推进了一部分，其余不变：

| 文献内容 | 第 2 周后的状态 |
|---|---|
| \(\sigma_t\) 为 Bost–Connes C*-代数的强连续自同构群 | 在正则表示的像的闭包上：自同构（`bcEvol_mem_bcAlg_closure`）、**范数**连续（`continuous_bcEvol_of_mem_closure`）。泛代数上未构造（P22） |
| \(\beta>1\) 的 KMS\(_\beta\) 态 \(\omega_{\beta,\chi}\)，\(\chi\in\hat{\mathbb Z}^\times\) | 只有 \(\chi=1\)，KMS 条件只在单项式上（§5.3）。其他 \(\chi\) 需要扭转表示 \(\pi_\chi\)，未做 |
| \(\beta>1\) 极端态恰为这些 \(\omega_{\beta,\chi}\) | 未形式化（P23）：需要泛代数上任意 KMS 态的结构分析 |
| \(0<\beta\le1\) 唯一 | 未形式化（P23）；本周的级数在 \(\beta\le1\) 发散，`kmsState` 只对 \(\beta>1\) 定义 |
| \(\beta=1\) 相变、\(\beta=\infty\) 基态与 \(\mathbb Q^{\mathrm{ab}}\) | 未形式化 |

有限维 KMS（§3 左列）与本周的无限维单态构造都不蕴含分类或相变。


## 7. 第六个月第 3 周：自伴 Hamiltonian、解析元形式的 KMS 条件与 \(Z(\beta)=\zeta(\beta)\)

**仍在 \(\ell^2(\mathbb N^\times)\) 的正则表示中；\(\mathcal A\) 是正则表示的像的闭包，不是泛 C*-代数（P22）。**

### 7.1 Hamiltonian（`ATNP/Physics/ArithmeticSelfAdjoint.lean`）

| 陈述 | Lean | 说明 |
|---|---|---|
| \(D(H)=\{f:\sum|\log n|^2|f_n|^2<\infty\}\)，\(Hf(n)=\log n\,f(n)\) | `multDomain`、`multOp`、`bcHam` | 一般实乘子 \(w\) 的最大乘法算子，`LinearPMap` |
| \(D(H)\) 稠密，含全部 \(\varepsilon_n\) | `dense_multDomain`、`bcBasis_mem_multDomain` | |
| \(H\) 对称、**自伴** | `multOp_isFormalAdjoint`、`multOp_adjoint`、`isSelfAdjoint_bcHam` | 与 TauCeti `isSelfAdjoint_maximalMultiplication` 结论相同，不计原创 |
| \(U_t=\) 第五月 `diagUnitary t` 的第四月生成元 \(=-H\) | `bcUnitaryGroup`、`generator_bcUnitaryGroup` | 第四月约定 \(Gv=i\lim\frac{U_tv-v}{t}\)；故 \(U_t=e^{itH}\) 只在生成元意义下成立 |
| `StoneGeneratorStatement` 对此群成立 | `stoneGeneratorStatement_bcUnitaryGroup` | 第四月接口第一个被证明的实例；一般 Stone 定理未证 |
| 本征值恰为 \(\log n\) | `bcHam_basis`、`hasEigenvalue_bcHam_iff` | 只有点谱；谱、预解式、紧预解式未做 |
| Gibbs 权重 \(=e^{-\beta\log n}/Z(\beta)\) | `bcWeight_eq_exp` | 第 2 周权重的重写 |

### 7.2 KMS 条件（`ATNP/Physics/BostConnesKMS.lean`）

- **约定**：\(\sigma_{i\beta}(b)\) **定义**为 \(t\mapsto\sigma_t(b)\) 的整延拓 \(F\) 在 \(i\beta\) 处的值（`IsEntireExt b F`；唯一，`IsEntireExt.unique`）。不再「按值给出」，也不经 \(e^{-\beta H}\cdot e^{\beta H}\) 的函数演算。
- 单项式 \(\mu_ne(r)\mu_m^*\)（`bcMono`）乘法、伴随封闭，张成 `bcAlg`（`bcAlg_eq_bcMonoAlg`）；\(\sigma_z(\mu_ne(r)\mu_m^*)=e^{iz(\log n-\log m)}\mu_ne(r)\mu_m^*\)（`isEntireExt_bcMono`）。
- \(\omega_\beta(a\,\sigma_{i\beta}(b))=\omega_\beta(ba)\)，\(b\in\) `bcAlg`，\(a\in B(\mathcal H)\) 任意（`kms_entireExt`）。
- C*-动力系统 \((\mathcal A,\sigma)\)：`bcCStarAlg`、`bcEvolA`（星同态、群律、等距、范数连续）；限制态 `kmsStateA`；`BCKMSCondition`（Bratteli–Robinson 第 2 卷以整解析元表述的 KMS 定义的特例化写法，编号待核对）、`isBCKMSState_kmsStateA`。

### 7.3 \(Z(\beta)=\zeta(\beta)\)（`ATNP/Physics/BostConnesZeta.lean`）

`ofReal_bcPartition_eq_riemannZeta`：实 \(\beta>1\)。推导顺序：`bcPartition` 在第 2 周定义为级数（无 \(\zeta\)）⇒ 本模块与 Mathlib 的 Dirichlet 级数表示 `zeta_eq_tsum_one_div_nat_add_one_cpow` 对接。其他第六月模块不导入本模块，依赖审计用正反对照检查（`bcPartition` 的闭包不含 `riemannZeta`；桥接定理的闭包含）。没有解析延拓、零点、谱；配分函数不是零点谱。

### 7.4 三个层次（更正第 2 周的表述）

按第 2 周评审，第 2 周的成果应称为「\(\beta>1\) 的 Gibbs 型态，以及生成元和单项式上的 KMS 关系」（§5 的「KMS 态」一词以此为准）。

| 层次 | 内容 | 状态 |
|---|---|---|
| (i) | 第 2 周：Gibbs 型态 \(\omega_\beta\)，生成元与单项式上 \(\omega(xB)=c_x\omega(Bx)\)，\(\sigma_{i\beta}\) 按值 | 已证、已审定 |
| (ii) | 第 3 周：解析元形式，稠密 \(\sigma\)-不变整解析星子代数上的 KMS 等式；\((\mathcal A,\sigma)\) 与限制态 | 已证 |
| (iii) | 带域函数形式在整个 \(\mathcal A\) 上 | **未形式化**；(ii) ⇔ (iii) 是文献结果（待核对） |

§6 表中「\(\beta>1\) 的 KMS\(_\beta\) 态」一行更新为：\(\chi=1\) 的态在层次 (ii) 意义下是 \((\mathcal A,\sigma)\) 的 KMS 态；其他 \(\chi\)、极端性、唯一性、分类、相变仍未做（P23）。

## 8. 第六个月第 4 周：文献定位（R15）、有限截断与紧预解式

### 8.1 KMS 条件的文献出处（R15）

- **书目**：O. Bratteli, D. W. Robinson, *Operator Algebras and Quantum Statistical Mechanics 2: Equilibrium States. Models in Quantum Statistical Mechanics*, 第 2 版, Springer (Texts and Monographs in Physics), Berlin–Heidelberg 1997, ISBN 3-540-61443-5。
- **位置**：第 5.3 节 "KMS States"，第 5.3.1 小节 "The KMS Condition"（第 77 页起）。
- **Definition 5.3.1**：\((\mathfrak A,\tau)\) 为 C*-动力系统，\(\omega\) 为态，\(\beta\in\mathbb R\)。若对 \(A,B\) 属于 \(\mathfrak A\) 的某个范数稠密、\(\tau\)-不变的整解析元 \(*\)-子代数，有 \(\omega(A\,\tau_{i\beta}(B))=\omega(BA)\)，则称 \(\omega\) 为 \((\tau,\beta)\)-KMS 态。本项目 `BCKMSCondition`（第 3 周，`ATNP/Physics/BostConnesKMS.lean`）是这一定义在 \(\mathcal A=\overline{\texttt{bcAlg}}\) 上的写法，约定一致（\(\omega(a\,\sigma_{i\beta}(b))=\omega(ba)\)）。
- **与带域函数形式等价**：Proposition 5.3.7（与 Proposition 5.3.3 的整解析元准备结果配合），即 §7.4 层次 (ii) ⇔ (iii)。**本项目没有形式化这一等价**（R12 仍开放）。
- **核对方式**：上述编号与页码经二手来源核对——D. Ruelle, arXiv:math-ph/0107009 §7（引用 Definition 5.3.1 的形式）；K. Them, 汉堡大学博士论文（2014）附录 A.23（引用定义与命题编号）；出版社目录（dandelon.com 收录的第 2 版目录，5.3.1 小节起始页 77）。**原书页面未直接核对**：定义本身所在的确切页码（第 77 页或其后一两页）以及 Proposition 5.3.7 的页码未经原书确认。

### 8.2 有限截断与无限维态（`ATNP/Physics/BostConnesTruncation.lean`）

| 陈述 | Lean | 条件 |
|---|---|---|
| \(\omega_N(a)=Z_N^{-1}\sum_{n\le N}n^{-\beta}\langle\varepsilon_n,a\varepsilon_n\rangle\) 是 \(B(\ell^2)\) 上的态、\(\sigma_t\)-不变 | `truncState`、`truncState_one`、`truncState_star_mul_self_nonneg`、`truncState_bcEvol` | 任意实 \(\beta\)，\(N\ge1\) |
| \(\omega_N(a)=\) 第五月有限 Gibbs 态作用于 \(P_NaP_N\) 的 \(N\times N\) 矩阵 | `gibbsState_compress` | |
| \(\omega_N(a)=\operatorname{tr}(\rho_NP_NaP_N)\)，\(\rho_N\) 是密度矩阵 | `truncState_eq_trace`、`isDensityMatrix_gibbsDensity` | |
| \(S(\rho_N)=\beta\sum_jp_j\log(j+1)+\log Z_N\) | `entropy_gibbsDensity` | 有限维 |
| \(\lVert\omega_N-\omega_\beta\rVert\le2(1-Z_N/Z)\)（算子范数） | `norm_truncState_sub_kmsState_le` | \(\beta>1\)，\(N\ge1\) |
| \(Z_N\to Z\)，误差界 \(\to0\)，\(\omega_N(a)\to\omega_\beta(a)\) | `tendsto_partitionFn_bcPartition`、`tendsto_truncError`、`tendsto_truncState_apply` | \(\beta>1\)；不经 \(\zeta\) |
| \(\omega_N\) **不是** KMS：\(\omega_N(\mu_{N+1}\mu_{N+1}^*)=0\ne(N+1)^{-\beta}\omega_N(\mu_{N+1}^*\mu_{N+1})\) | `not_kms_truncState` | 任意 \(\beta\)，\(N\ge1\) |

说明：

1. 范数收敛以「算子范数误差界 + 界趋于 0」两条定理给出；在 Lean 中把它合成 `Tendsto truncState atTop (𝓝 (kmsState hβ))` 时，泛函空间 `(B(ℓ²) →L[ℂ] ℂ)` 上两个范数实例的合一超时，所以只陈述逐点收敛 `tendsto_truncState_apply`，其一致性由误差界体现。
2. **有限 ≠ 无限**：\(\omega_N\) 由有限维密度矩阵给出，但不满足 KMS 关系；KMS 只在极限 \(\omega_\beta\) 上成立（第 2、3 周）。
3. **有限熵不是无限维熵**：\(S(\rho_N)\) 是 \(N\) 维密度矩阵的 von Neumann 熵。没有定义 \(\omega_\beta\) 的熵（\(\omega_\beta\) 在 \(B(\ell^2)\) 上是正规态，其密度算子 \(\operatorname{diag}(n^{-\beta}/Z)\) 的熵是否有限、是否为 \(\lim S(\rho_N)\) 都没有证明），也没有陈述 \(N\to\infty\) 的极限。
4. 收敛需要 \(\beta>1\)；\(\beta\le1\) 时 \(Z_N\to\infty\)，本周不讨论。

### 8.3 紧预解式（R13，`ATNP/Physics/ArithmeticResolvent.lean`）

\(R=(H-i)^{-1}=\operatorname{diag}((\log n-i)^{-1})\)（`bcResolvent`）：有界，映入 \(D(H)\)，\((H-i)R=I\)、\(R(H-i)=I_{D(H)}\)（`bcHam_bcResolvent`、`bcResolvent_bcHam`）；\(\lVert R-R_N\rVert\le1/\log(N+1)\)，\(R_N\) 有限秩，故 \(R\) **紧**（`isCompactOperator_bcResolvent`）。

**不能**由此推出：\(H\) 的谱等于 \(\{\log n\}\) 的闭包或离散（标准推论，未形式化）；与 \(\zeta\) 零点的任何关系。\(H\) 的本征值 \(\log n\) 是 \(\zeta\) 的 Euler 乘积中的对数，不是零点；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\)（实 \(\beta>1\)，第 3 周桥接）也不意味着 \(\operatorname{Spec}(H)\) 含有零点信息。紧预解式不是 RH 所需的谱性质。

### 8.4 仍开放

- **R12**（带域函数形式的 KMS 条件）：未形式化；8.1 给出文献等价的出处。
- **R14**（KMS 唯一性与分类、\(\hat{\mathbb Z}^\times\) 参数化、相变）：未做（P23）。
- 泛 Bost–Connes C*-代数（P22）。
