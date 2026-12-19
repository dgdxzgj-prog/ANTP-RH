# 定理依赖

工具链：Lean `v4.37.0`，Mathlib `v4.37.0`（`b19a33db3379`）。

## 本仓库

```text
Mathlib.riemannZeta
  └─ ATNP.NontrivialZero
        └─ ATNP.RHStatement
              ▲
              │  mathlib_RH_implies_RHStatement
              │
Mathlib.RiemannHypothesis
```

| 条目 | 依赖 | 证明了什么 |
|---|---|---|
| `CriticalLine` | 复数实部 | 只是定义 |
| `NontrivialZero` | `riemannZeta` | 只是定义 |
| `RHStatement` | 上面两项 | 只是命题 |
| `one_half_on_criticalLine` | `CriticalLine`，`Complex.one_re`，`Complex.div_natCast_re` | \((1/2)\) 在临界线上 |
| `mathlib_RH_implies_RHStatement` | Mathlib 的 `RiemannHypothesis` 作为假设 | 临界带表述被 Mathlib 表述推出。不证明其中任何一个 |

`ATNP/Basic/LeanBasics.lean` 里的练习不进入这条依赖图。

## ATNP-RH-002

```text
riemannZeta_ne_zero_of_one_le_re
riemannZeta_eq_zero_iff_of_re_nonpos
mathlib_RH_implies_RHStatement
        └─ RHStatement_implies_RiemannHypothesis
                └─ RHStatement_iff_RiemannHypothesis
```

| 条目 | 依赖 | 证明了什么 |
|---|---|---|
| `trivialZero_outside_strip` | `riemannZeta_neg_two_mul_nat_add_one`，复数实部 | 平凡零点是零，且不在开临界带 |
| `RHStatement_implies_RiemannHypothesis` | 上面两个半平面定理，以及 `RHStatement` 假设 | 临界带表述推出 Mathlib 表述 |
| `RHStatement_iff_RiemannHypothesis` | 上一行与 `mathlib_RH_implies_RHStatement` | 两种命题等价。不证明黎曼猜想 |

`#print axioms` 对这三条以及两个 Mathlib 半平面定理的结果都是 `propext`、`Classical.choice`、`Quot.sound`。这是传递闭包的顶层公理，不是把每个 Mathlib 引理再展开成证明树。

## 第 2 周：从 zeta 到 \(\xi\)、\(\Xi\)

```text
zeta_eq_tsum_one_div_nat_cpow          （仅 1 < Re s）
differentiableAt_riemannZeta           （s ≠ 1）
        └─ zeta_dirichletSeries_of_one_lt_re
        └─ zeta_differentiableAt_off_one

riemannZeta_def_of_ne_zero
Gammaℝ_ne_zero_of_re_pos
        └─ completedRiemannZeta_eq_Gammaℝ_mul_zeta     （s ≠ 0 且 Gammaℝ s ≠ 0）
                └─ xi_eq_half_mul_completedRiemannZeta
                        └─ xi_eq_half_mul_completedRiemannZeta₀
                           （再引用 completedRiemannZeta_eq）

completedRiemannZeta_one_sub           （无侧条件）
        └─ xi_one_sub
                └─ xi_one_sub_of_strip
                        ├─ nontrivialZero_one_sub
                        └─ Xi_neg

xi_eq_zero_iff_riemannZeta_eq_zero_of_strip
        ├─ xi_eq_zero_of_nontrivialZero
        ├─ nontrivialZero_of_xi_eq_zero_of_strip
        └─ Xi_eq_zero_iff_riemannZeta_eq_zero
```

| 条目 | 依赖 | 证明了什么 |
|---|---|---|
| `zeta_dirichletSeries_of_one_lt_re` | `zeta_eq_tsum_one_div_nat_cpow` | 只在 `1 < Re s` 时 \(\zeta\) 等于 Dirichlet 级数 |
| `zeta_differentiableAt_off_one` | `differentiableAt_riemannZeta` | `s ≠ 1` 时可微 |
| `riemannZeta_one_sub_applicable_of_strip` | 开临界带的实部 | `riemannZeta_one_sub` 的侧条件在开临界带成立 |
| `riemannZeta_one_sub_of_strip` | 上一行与 `riemannZeta_one_sub` | 开临界带中的 zeta 函数方程。余弦因子是否非零没有证明 |
| `completedRiemannZeta_eq_Gammaℝ_mul_zeta` | `riemannZeta_def_of_ne_zero` | 所述假设下 \(\Lambda=\Gamma_{\mathbb R}\zeta\) |
| `xi_eq_half_mul_completedRiemannZeta` | 上一行 | 所述假设下 \(\xi(s)=\frac12 s(s-1)\Lambda(s)\) |
| `xi_eq_half_mul_completedRiemannZeta₀` | 上一行与 `completedRiemannZeta_eq` | 再写成 \(\Lambda_0\) 减去 `1/s + 1/(1-s)` |
| `xi_one_sub` | `completedRiemannZeta_one_sub` 与上一恒等式在 `s` 和 `1-s` | 假设下 \(\xi(1-s)=\xi(s)\) |
| `xi_one_sub_of_strip` | `Gammaℝ_ne_zero_of_re_pos` | 开临界带中无额外侧条件 |
| `xi_eq_zero_iff_riemannZeta_eq_zero_of_strip` | 开临界带中 `1/2`、`s`、`s-1`、`Gammaℝ` 均非零 | \(\xi(s)=0\leftrightarrow\zeta(s)=0\) |
| `nontrivialZero_one_sub` | 上面两条 | 非平凡零点关于 `s ↦ 1-s` 对称 |
| `Gammaℝ_eq_zero_at_trivialZero` | `Gammaℝ_eq_zero_iff` | 平凡零点处 `Gammaℝ` 为 0，因此不能用 \(\xi=\frac12 s(s-1)\Lambda\) |
| `Xi_neg` | `xi_one_sub_of_strip` | \(\Xi(-t)=\Xi(t)\) |

这些定理的 `#print axioms` 都是 `propext`、`Classical.choice`、`Quot.sound`。没有 `sorryAx`。

审核后已经形式化的区分：

- `classicalXi` 由 `Λ₀` 定义，`differentiable_classicalXi` 与 `classicalXi_one_sub` 已证明。
- `xi_eq_classicalXi` 只在 `s ≠ 0`、`s ≠ 1` 且 `Gammaℝ s ≠ 0` 时成立。
- `xi_ne_classicalXi_zero` 与 `xi_ne_classicalXi_one` 证明二者在极点处不相等。

仍未形式化：

- `riemannZeta_one_sub` 里 `2 * (2π)^(-s) * Gamma s * cos(π s / 2)` 在开临界带非零。零点对称没有走这条路。
- \(\Lambda\) 的零点集合等于 zeta 的非平凡零点。开临界带里只证明了 \(\xi\) 与 \(\zeta\) 同时为零。
- \(t\mapsto\operatorname{classicalXi}(1/2+it)\) 取实值。

## 第 3 周：有限维 Hilbert 空间

```text
InnerProductSpace / EuclideanSpace ℂ (Fin n)
        ├─ finiteHilbert_inner_conj_symm
        ├─ finiteHilbert_norm_sq
        └─ finiteHilbert_complete

Matrix.IsHermitian
        └─ LinearMap.IsSymmetric          （toEuclideanLin）
                ├─ conj_eigenvalue_eq_self
                │       └─ hermitian_eigenvalue_conj_eq
                └─ spectral_theorem
                        └─ hermitian_spectral_theorem

IsSelfAdjoint.smul_mem_skewAdjoint
exp_mem_unitary_of_mem_skewAdjoint
        └─ unitaryFlow_mem_unitary
exp_add_of_commute
        └─ unitaryFlow_add
```

Hellinger–Toeplitz（`IsSymmetric.continuous`）的假设是算子定义在全空间。它不依赖、也不推出稠密定义域上的本质自伴。

Stone 定理没有 Mathlib 条目，所以不出现在这张图里。

## Weil 显式公式：依赖登记

详细边界在 `Research/WeilExplicitFormula.md`。摘要：

Mathlib `v4.37.0` 里没有 Weil 显式公式定理。测试函数类型已经接上 Mathlib；其余各行仍是公式本身的缺口。

| 对象 | Mathlib 里能引用的邻近材料 | 状态 |
|---|---|---|
| 测试函数 | Mathlib `TestFunction`，别名 `WeilTestFunction`。显式非零例子 `nonzeroWeilTestFunction`（`ContDiffBump` → `ofRealCLM`） | 类型、零元非空、典范拓扑、显式非零均已接上。一般指定支集构造仍缺 |
| Mellin 绝对收敛 | `ATNP.Weil.MellinTransform`：`testMellinConvergent_*`、线性 | 任意 `WeilTestFunction`、任意固定 `s` 已证 |
| Mellin 整性与垂直衰减 | `entire_testMellin`、`exists_vertical_decay_bound`、`exists_uniform_vertical_decay_bound`、`mellin_eq_fourier` | 已证。反演仍缺 |
| 零点和候选 | `ZeroSumCandidate` + `absConv`；有限情形 `ZeroSumAbsConv.of_finite` | 无限和缺形式化 \(N(T)\) 渐近 |
| 重数 / 有限截断 | `ZeroSum.lean`：`zeroMultiplicity`、`nontrivialZerosImBounded_finite`、`ZeroSumFinite`、`ZeroSumWeightedAbsConv`、`MultiplicityZeroSum`、草稿 `zeroCountingFunction` | Week 01 B（审核）。集合 ≠ 重数；有限 ≠ 无限收敛。详见 `ProofDependencies/Month03.md` |
| 零点和绝对收敛 | `ZeroSumConvergence.lean`：抽象定理 + Mellin 配对衰减 + 条件 zeta 桥接 | Week 02（B+）：抽象部分无条件；zeta 部分以 `NontrivialZeroCountingBound` 为前提 |
| 零点对称与计数桥接 | `ZeroSymmetry.lean`：`zeroMultiplicity_conj`、`nontrivialZeroCountingBound_of_positive`、`RiemannVonMangoldtStatement` ⇒ 计数界 | Week 03：对称与桥接已证；RvM 是未证假设 |
| Hilbert 表示接口 | `LinearInnerRepresentation` / `HilbertInnerRepresentation`；`normSquare_nonneg` | 接口 A。Weil 型表示存在 D |
| 实值泛函 | `RealFunctional`。半双线性法则在 `HermitianSesquilinearForm`，目前只有零形式 | 接口已编译。Weil 对角未构造 |
| Mellin 变换 | `Mathlib.Analysis.MellinTransform`；`LSeries/MellinEqDirichlet.lean`；`LSeries/AbstractFuncEq.lean` 的 `WeakFEPair`、`StrongFEPair` | 这是 zeta 函数方程的基础设施，不是显式公式 |
| 素数幂项 | `ExplicitFormula.lean`：`PrimePowerContribution`（Bombieri 归一化），有限支撑可和 | 分项已定义；公式未证 |
| 零点和 | `LSeries/ZetaZeros.lean` 的 `riemannZetaZeros`：闭、离散，与紧集相交有限 | 只有零点集；重数与有限和在 `ZeroSum.lean` |
| Archimedean / Gamma 贡献 | `ExplicitFormula.lean`：`ArchimedeanContribution`（\(\log4\pi+\gamma\) 与积分项） | 已定义；可积性 `ArchimedeanIntegrable` 未证 |
| 收敛与围道 | 无 | 缺口 |

## 外部证明

结构笔记在 `Research/ResearchRoadmap.md`。`leanprover-community/riemann-hypothesis` 的 README 与文件树已读，证明没有编译，也不进入上表。OpenAI 的扩展或拟黎曼猜想源码未能核对。

## 第五个月

见 `Research/ProofDependencies/Month05.md`（第 1 周：`ATNP/Physics/BostConnes.lean`，只依赖 Mathlib）。

第六个月：见 `Research/ProofDependencies/Month06.md`（第 1 周：`ATNP/Physics/BostConnesAlgebra.lean`，依赖第五月 `BostConnes`、`ArithmeticHamiltonian` 与 Mathlib；第 2 周：`ATNP/Physics/BostConnesDynamics.lean`，依赖第 1 周模块、第五月 `diagUnitary` 与 Mathlib `UnitaryStarAlgAut`；第 3 周：`ArithmeticSelfAdjoint.lean`（依赖第 2 周模块与第四月 `StoneGenerator`）、`BostConnesKMS.lean`（依赖第 2 周模块与 Mathlib 恒等定理）、`BostConnesZeta.lean`（唯一导入 `riemannZeta` 的第六月模块，只被根模块导入）；第 4 周：`ScatteringRouteAudit.lean`（P25，依赖第五月散射模块）、`Tensor/DensityMatrix.lean`（只依赖 Mathlib）、`BostConnesTruncation.lean`（依赖第五月有限 Gibbs 数据、第 2 周模块与 `DensityMatrix`）、`ArithmeticResolvent.lean`（R13，依赖第 3 周模块））。
