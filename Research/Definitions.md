# 数学定义

只记录已经在 Mathlib 或本仓库 Lean 文件中核对过的对象。没有核对过的公式不写入本文件。

## Mathlib 中的 zeta

来源：`Mathlib/NumberTheory/LSeries/RiemannZeta.lean`，Mathlib `v4.37.0`，提交 `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`。

| 名称 | 数学含义 | 状态 |
|---|---|---|
| `riemannZeta` | 黎曼 zeta 函数 \(\zeta:\mathbb C\to\mathbb C\)。Mathlib 在 \(s=1\) 处赋了一个值；数学上 \(\zeta\) 在 \(s=1\) 无定义 | 直接引用，不另造 zeta |
| `completedRiemannZeta` | 完成函数 \(\Lambda(s)\)。文件说明它在 \(\Gamma(s/2)\) 的极点之外满足 \(\Lambda(s)=\pi^{-s/2}\Gamma(s/2)\zeta(s)\)，并在 \(s=0\) 有一处修正 | 已找到定义。第 1 周不重新形式化 |
| `completedRiemannZeta₀` | 整函数 \(\Lambda_0(s)=\Lambda(s)+1/s+1/(1-s)\)（在右端有定义处） | 已找到定义。第 1 周不重新形式化 |
| `RiemannHypothesis` | 见下一节 | Mathlib 中的命题，不是已证明定理 |

已在同一文件中找到、本周只登记不调用的定理：

- `completedRiemannZeta₀_one_sub`：\(\Lambda_0(1-s)=\Lambda_0(s)\)
- `completedRiemannZeta_one_sub`：\(\Lambda(1-s)=\Lambda(s)\)
- `riemannZeta_one_sub`：在 \(s\notin\{0,-1,-2,\ldots\}\) 且 \(s\neq 1\) 时，\(\zeta(1-s)=2(2\pi)^{-s}\Gamma(s)\cos(\pi s/2)\zeta(s)\)
- `riemannZeta_neg_two_mul_nat_add_one`：\(\zeta(-2(n+1))=0\)
- `differentiableAt_riemannZeta`：\(s\neq 1\) 时 \(\zeta\) 可微
- `zeta_eq_tsum_one_div_nat_cpow`：\(1<\operatorname{Re}(s)\) 时 \(\zeta(s)=\sum_{n=0}^\infty n^{-s}\)（按 Mathlib 的 \(0^s\) 约定）

研发方案里的

\[
\xi(s)=\frac12 s(s-1)\pi^{-s/2}\Gamma(s/2)\zeta(s)
\]

与 Mathlib 的 \(\Lambda\) 不是同一个规范化。对应关系见下一节，只在 `s ≠ 0` 且 `Gammaℝ s ≠ 0` 时成立。

## 本仓库定义

文件：`ATNP/Basic/Definitions.lean`。

| 名称 | 含义 |
|---|---|
| `CriticalLine s` | \(s.re = 1/2\) |
| `NontrivialZero s` | `riemannZeta s = 0` 且 \(0 < \operatorname{Re}(s) < 1\) |
| `RHStatement` | 任意临界带零点都在临界线上 |

`NontrivialZero` 使用 Mathlib 的 `riemannZeta`。它把「非平凡零点」定义成开临界带中的零点。Mathlib 的 `RiemannHypothesis` 则排除负偶数平凡零点和 \(s=1\)。这两种表述已由 `ATNP.RHStatement_iff_RiemannHypothesis` 证明等价，见 `Research/ProofDependencies.md`。等价不表示黎曼猜想已被证明。

## ATNP-RH-002 已核对的 Mathlib 事实

来源仍是 Mathlib `v4.37.0`。以下名称都在源码中读到，本项目没有另造同名对象。

| 名称 | 文件 | 含义 |
|---|---|---|
| `riemannZeta` | `RiemannZeta.lean` | \(\zeta\)。在 \(s=1\) 处有一个数学上无定义、但实现里取了非零值的点 |
| `differentiableAt_riemannZeta` | 同上 | \(s\neq 1\) 时可微 |
| `zeta_eq_tsum_one_div_nat_cpow` | 同上 | 仅当 \(1<\operatorname{Re}(s)\) 时等于 Dirichlet 级数 |
| `riemannZeta_neg_two_mul_nat_add_one` | 同上 | \(\zeta(-2(n+1))=0\) |
| `riemannZeta_one_sub` | 同上 | 带侧条件的 zeta 函数方程 |
| `completedRiemannZeta` | 同上 | \(\Lambda(s)\)。文档说明在 \(s\neq 0\) 的修正之外满足 \(\Lambda(s)=\pi^{-s/2}\Gamma(s/2)\zeta(s)\) |
| `completedRiemannZeta₀` | 同上 | \(\Lambda_0(s)=\Lambda(s)+1/s+1/(1-s)\) |
| `completedRiemannZeta_one_sub` | 同上 | \(\Lambda(1-s)=\Lambda(s)\) |
| `completedRiemannZeta₀_one_sub` | 同上 | \(\Lambda_0(1-s)=\Lambda_0(s)\) |
| `Gammaℝ` | `Gamma/Deligne.lean` | \(\Gamma_{\mathbb R}(s)=\pi^{-s/2}\Gamma(s/2)\) |
| `riemannZeta_def_of_ne_zero` | `RiemannZeta.lean` | \(s\neq 0\) 时 \(\zeta(s)=\Lambda(s)/\Gamma_{\mathbb R}(s)\) |
| `riemannZeta_ne_zero_of_one_le_re` | `Nonvanishing.lean` | \(\operatorname{Re}(s)\ge 1\) 时 \(\zeta(s)\neq 0\)，包括 \(s=1\) 的实现值 |
| `riemannZeta_eq_zero_iff_of_re_nonpos` | 同上 | \(\operatorname{Re}(s)\le 0\) 时，\(\zeta(s)=0\) 当且仅当 \(s=-2(n+1)\) |

研发方案中的 \(\xi(s)=\frac12 s(s-1)\pi^{-s/2}\Gamma(s/2)\zeta(s)\) 不是 `completedRiemannZeta`。在 `ATNP/Analysis/CompletedZeta.lean` 中：

| 名称 | 含义 |
|---|---|
| `xi s` | \((1/2)\,s(s-1)\,\Gamma_{\mathbb R}(s)\,\zeta(s)\)。`Gammaℝ` 来自 `Gamma/Deligne.lean` |
| `Xi t` | `xi ((1/2 : ℂ) + (t : ℂ) * I)`，即 \(\Xi(t)=\xi(1/2+it)\) |

已编译的关系：

- `s ≠ 0` 且 `Gammaℝ s ≠ 0` 时，`completedRiemannZeta s = Gammaℝ s * riemannZeta s`。
- 同一条件下，`xi s = (1/2) * s * (s - 1) * completedRiemannZeta s`。
- 再代入 `completedRiemannZeta_eq`，得到 `xi s = (1/2) * s * (s - 1) * (completedRiemannZeta₀ s - 1/s - 1/(1-s))`。

Mathlib 的 `Gamma` 与 `riemannZeta` 在极点处取了有限值。逐点乘积 `xi` 不是整函数。经典整函数是另一个定义 `classicalXi`：

\[
\operatorname{classicalXi}(s)=\frac12 s(s-1)\Lambda_0(s)+\frac12.
\]

`differentiable_classicalXi` 用的谓词是 `Differentiable ℂ`，与 Mathlib 称 `Λ₀` 为整函数时所用的谓词相同。`classicalXi_one_sub` 对所有 `s` 给出 \(\operatorname{classicalXi}(1-s)=\operatorname{classicalXi}(s)\)。`xi_ne_classicalXi_zero` 与 `xi_ne_classicalXi_one` 证明二者在 `s=0` 和 `s=1` 不相等：逐点值是 `0`，整函数值是 `1/2`。开临界带和临界线上二者相等。

`Xi_neg` 只说明临界线上的偶对称。它不推出零点为实数，也不推出黎曼猜想。

## Berry–Keating

这一节只记录候选算子和未知项。它不给出「该算子的谱就是黎曼零点虚部」。

经典哈密顿量是 \(xp\)。对称化候选是 \(\frac12(xp+px)\)。在半直线上，形式微分表达式常写成 \(-i\bigl(x\frac{d}{dx}+\frac12\bigr)\)。本仓库没有把这个表达式定义成 Lean 算子。

Mathlib 里能对上的对象：

| 名称 | 位置 | 能说明什么 |
|---|---|---|
| `LinearMap.IsSymmetric` | `InnerProductSpace/Symmetric.lean` | 全空间上 \(\langle Tx,y\rangle=\langle x,Ty\rangle\) |
| `IsSymmetric.continuous` | 同上 | Hellinger–Toeplitz：完备空间上、定义在每个向量上的对称算子自动连续 |
| `LinearPMap` | `LinearAlgebra/LinearPMap.lean` | 定义在子模上的线性映射。文件说它是无界算子理论的基础，目前用于 Hahn–Banach |
| `Matrix.IsHermitian` | `LinearAlgebra/Matrix/Hermitian.lean` | 有限矩阵 \(A^H=A\) |

没有找到亏指标、本质自伴或自伴扩张的定理。`LinearMap.IsSymmetric` 不能代替稠密定义域上的对称性。Hellinger–Toeplitz 的假设是算子定义在全空间，所以它不能证明 Berry–Keating 候选是自伴的。

单独列出的未知项：

- 定义域：Schwartz 函数、紧支函数，或半直线上的边界条件。未选定。
- 选定定义域后，算子是否对称。未证明。
- 是否本质自伴，自伴扩张是否唯一。未证明。
- 谱是连续还是离散。未证明。
- 谱与黎曼零点虚部的关系。没有任何已证定理把二者等同。

## Weil 测试函数

第 4 周采用的函数空间是 \((0,\infty)\) 上的复值紧支光滑函数。Lean 里它是 Mathlib 已有的 `TestFunction`，支集落在开半直线 `positiveRay = (0, ∞)` 中，可微阶是 `(⊤ : ℕ∞)`，也就是 \(C^\infty\)。名称是 `ATNP.WeilTestFunction`。这里没有再定义一套测试函数。

载体类型是 `ℝ → ℂ`。`tsupport ⊆ positiveRay` 使映射在 \((-\infty,0]\) 上取值为 0。`zero_of_nonpos` 使用的是这个零延拓，点 \(x\le 0\) 仍是 `ℝ` 上的输入。

变换约定是 Mathlib 的 `mellin`：

\[
\operatorname{mellin}(f)(s)=\int_{t>0} t^{s-1}\cdot f(t)\,dt.
\]

`testMellin` 只是把 `WeilTestFunction` 送进这个积分。`testMellinConvergent` 是 `MellinConvergent` 的别名。对任意 `WeilTestFunction` 与任意固定 `s : ℂ`，绝对收敛、整性（`entire_testMellin`）、固定实部垂直快速衰减以及有界实部区间上的一致衰减（`exists_uniform_vertical_decay_bound`）已在 `ATNP/Weil/MellinTransform.lean` 证明；反演和像空间没有证明。

第二个月第 4 周在 `ATNP/Weil/HilbertRepresentation.lean` 建立复线性范数平方表示接口：`LinearInnerRepresentation`（不假设完备/连续）与 `HilbertInnerRepresentation`（完备目标）。`normSquare` 非负且等于内积实部。经典 Weil 型的表示存在性是独立命题 `WeilNormSquareRepresentationExists`，尚未实例化。零映射只表示零泛函，不称为 Weil 表示。

**研究状态（非 Lean 定理）：** 仓库中尚无名为经典 Weil 二次型 \(Q_W\) 的正式定义。该缺口记在 `OpenProblems.md` 的 P12 与 `PROJECT_STATUS.md`，不得用恒假命题伪装成“已证明不存在”。

第三个月第 1 周零点/重数对象见 `Research/Definitions/Month03_WeilQuadraticForm.md` 与 `ATNP/Weil/ZeroSum.lean`：`zeroMultiplicity`、`nontrivialZerosImBounded`、`zeroCountingFunction`、`ZeroSumFinite`。第 3 周新增 `ZeroSymmetry.lean`（共轭对称、计数桥接、`RiemannVonMangoldtStatement`）与 `ExplicitFormula.lean`（显式公式四项、截断、未证的 `ExplicitFormulaStatement`），定义表见同一文件的 Week 03 节。

类型非空已由零元素证明（`WeilTestFunction.nonempty`）。Mathlib 提供典范 LF 拓扑实例。显式非零测试函数 `nonzeroWeilTestFunction` 已构造：中心在 `1` 的 `ContDiffBump`，支集落在 `[1/4,7/4]⊂(0,∞)`，并且在 `1` 处取值为 `1`。任意指定紧集上的一般非零构造、完备化与所需连续性仍未证明。

`RealFunctional`（旧名 `TestQuadraticForm`）是 `WeilTestFunction → ℝ`。这个类型本身不构成二次型。二次型数据放在 `HermitianSesquilinearForm`：第一变元共轭线性，第二变元线性，并且 \(B(h,g)=\overline{B(g,h)}\)。已构造的只有零形式。Weil 显式公式没有被定义成这个结构的对角。`IsPositive` 在类型非空且存在非零测试函数之后不再是空真，但仍不是 Weil 正性。

研发方案里的简化形状

\[
Q_W(g)=\sum_{\rho} G(\rho)\overline{G(1-\overline{\rho})}
\]

只保留零点配对。它相对完整显式公式省略的项写在 `Research/WeilExplicitFormula.md`。该简化式在 Lean 中没有被定义成等式。`IsPositive` 是实值泛函的非负性质。零泛函的非负已经证明，Weil 型的非负没有证明，也没有被写成公理。

第五个月第 1 周 Bost–Connes 算术骨架的定义表见 `Research/Definitions/Month05_BostConnes.md`（`ATNP/Physics/BostConnes.lean`）。

第六个月第 1 周 Bost–Connes 代数结构（群代数星结构、正则表示、`BCRep`）与第 2 周时间演化、KMS 态（`bcEvol`、`BCRep.twist`、`bcAlg`、`bcPartition`、`kmsState`）、第 3 周自伴 Hamiltonian 与解析元形式 KMS 条件（`multOp`、`bcHam`、`bcUnitaryGroup`、`bcMono`、`IsEntireExt`、`bcCStarAlg`、`bcEvolA`、`kmsStateA`、`BCKMSCondition`、`IsBCKMSState`）、第 4 周有限维密度矩阵、截断与预解式（`IsDensityMatrix`、`ptrace`、`reducedState`、`entropy`、`truncState`、`compress`、`gibbsDensity`、`diagOp`、`bcResolvent`）的定义表见 `Research/Definitions/Month06_BostConnesAlgebra.md`（`ATNP/Physics/BostConnesAlgebra.lean`、`ATNP/Physics/BostConnesDynamics.lean`、`ATNP/Physics/ArithmeticSelfAdjoint.lean`、`ATNP/Physics/BostConnesKMS.lean`、`ATNP/Physics/BostConnesZeta.lean`；第 4 周 `ATNP/Physics/ScatteringRouteAudit.lean`、`ATNP/Tensor/DensityMatrix.lean`、`ATNP/Physics/BostConnesTruncation.lean`、`ATNP/Physics/ArithmeticResolvent.lean`）。
