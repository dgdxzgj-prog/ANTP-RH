# Month 05 · 启动调查

日期：2026-12-18。对应建议 <https://chatgpt.com/s/t_6b24f8b1e5c08191b6a63e9d216440c7> §十.九「启动交付」：项目现状调查、Mathlib 能力调查、Bost–Connes 文献研究清单、第五个月目录与依赖设计、Week01 详细任务分解（见 [`Research/MonthlyPlans/Month05_Week01.md`](../MonthlyPlans/Month05_Week01.md)）。本文件只做调查与设计，**没有**新增 Lean 模型代码。

## 1. 项目现状

| 项 | 状态 |
|---|---|
| 分支 / HEAD | `master`，启动调查开始时为 `e57c9a8`（第四月月末审计修订），工作树干净（未跟踪 `Audit/week01_review_og.jpg` 不提交） |
| 第四月 | 月末审核：数学 B+、工程 B，有条件通过；修订（`3c5dcee`、`e57c9a8`，CI 均 success）后，据第五个月建议所述正式验收 B+、工程 A−。审计见 [`Audit/Month04.md`](../../Audit/Month04.md) |
| 已有 Lean 模块 | `ATNP/Basic/*`（3）、`ATNP/Weil/*`（10）、`ATNP/Physics/*`（10：`HilbertSpace`、`UnitaryFlow`、第四月 8 个） |
| 与本月相关的已有结果 | `ATNP/Physics/MellinDynamics.lean`（Mellin–Fourier 函数层面恒等式，第 4 周 Archimedean 通道会用到）；`ATNP/Physics/Adeles.lean`（\(\mathbb A_{\mathbb Q}\)、`RatIdeleClassGroup`）；`ATNP/Weil/ExplicitFormula.lean`（显式公式分项，素数幂项） |
| 仓库中已有的 Bost–Connes / Euler 乘积 / 散射代码 | 无（`rg -l "Bost|Connes|scatter" ATNP` 无命中；`ExplicitFormula.lean` 只引用素数幂项，不含 Euler 乘积） |
| 验证入口 | `scripts/verify_month03.sh`、`scripts/verify_month04.sh`（含全常量公理扫描）；CI `lean_action_ci.yml` 依次运行 |
| 开放问题（第四月遗留，本月不处理） | P14（类空间）、P15、P17、P18（自伴）、P19（\(H^1\)）、P20（函数演算）、P21（\(L^2\) Fourier 共轭） |

## 2. 研发方案第四阶段原文要点

`研发方案.md` 第四阶段：研究 Bost–Connes 系统的 C*-代数、时间演化、KMS 状态、配分函数、素数分解；建立有限素数散射模型 \(S_N(s)=S_\infty(s)\prod_{p\in P_N}S_p(s)\)；研究局部幺正性、全局乘积收敛、极限算子存在性、正则化行列式、Gamma 因子来源。关键问题：能否在不把 \(\xi(s)\) 预先写入模型的前提下，从算子理论推导出相应的谱行列式？否则路线需要重新设计。方案后文（「障碍一」）也写明：Bost–Connes 配分函数不等于零点谱。

## 3. Mathlib `v4.37.0` 能力调查（实测）

全部名称在 `scripts/Month05MathlibSurvey.lean` 中 `#check`，编译通过。文件路径相对于 `.lake/packages/mathlib/`。

### 3.1 可复用

| 对象 | 声明 | 文件 | 关键假设 / 备注 |
|---|---|---|---|
| \(\mathbb Q/\mathbb Z\) | `AddCircle (1 : ℚ)` | `Mathlib/Topology/Instances/AddCircle/Defs.lean` | Mathlib 自身以此表示 \(\mathbb Q/\mathbb Z\)（`Mathlib/Algebra/Module/CharacterModule.lean :: CharacterModule`） |
| 挠点有限 | `AddCircle.finite_torsion` | 同上 | `(p) (hn : 0 < n)`；实测 `AddCircle.finite_torsion (1 : ℚ) (by norm_num)` 对 \(n=3\) 通过 |
| 挠点计数上界 | `AddCircle.card_torsion_le_of_isSMulRegular` | 同上 | `n ≠ 0`、`IsSMulRegular 𝕜 n`；结论 `encard ≤ n`（**只有上界**） |
| 有理点的阶 | `AddCircle.addOrderOf_div_of_gcd_eq_one` | 同上 | `0 < n`、`gcd m n = 1` |
| 整除性 | `IsDivisibleBy` | `Mathlib/GroupTheory/Divisible.lean` | `DivisibleBy` 已弃用 |
| 正整数 | `PNat`（`ℕ+`） | `Mathlib/Data/PNat/*` | 交换幺半群 |
| 群代数 | `AddMonoidAlgebra` | `Mathlib/Algebra/MonoidAlgebra/Defs.lean` | 有限支撑 |
| C*-代数类 | `CStarAlgebra`、`CStarRing`、`CStarRing.norm_of_mem_unitary` | `Mathlib/Analysis/CStarAlgebra/Classes.lean`、`Basic.lean` | — |
| 矩阵 C* 结构 | `Matrix.instCStarRing`、`Matrix.instL2OpNormedRing` | `Mathlib/Analysis/CStarAlgebra/Matrix.lean` | 只在 `open scoped Matrix.Norms.L2Operator` 下是实例（`#synth` 实测） |
| \(\zeta\) 的级数 | `zeta_eq_tsum_one_div_nat_cpow`、`zeta_nat_eq_tsum_of_gt_one` | `Mathlib/NumberTheory/LSeries/RiemannZeta.lean` | `1 < re s` / `1 < k` |
| \(\zeta\) 与 L 级数 | `LSeries_one_eq_riemannZeta` | `Mathlib/NumberTheory/LSeries/Dirichlet.lean` | `1 < s.re` |
| \(p\)-级数收敛 | `Real.summable_nat_rpow_inv` | `Mathlib/Analysis/PSeries.lean` | 当且仅当 \(1<p\) |
| Euler 乘积 | `riemannZeta_eulerProduct_tprod`、`riemannZeta_eulerProduct_hasProd`、`riemannZeta_eulerProduct` | `Mathlib/NumberTheory/EulerProduct/DirichletLSeries.lean` | `1 < s.re`；`tprod` 对 `Nat.Primes` 无序；`riemannZeta_eulerProduct` 是 `primesBelow n` 上有限积的极限 |
| 有限素数层 | `EulerProduct.summable_and_hasSum_smoothNumbers_prod_primesBelow_tsum` | `Mathlib/NumberTheory/EulerProduct/Basic.lean` | `NormedCommRing`、完备；`f 1 = 1`、互素可乘、每个 \(p\) 处 `Summable ‖f(p^n)‖`；结论：对任意 `N`，`∏_{p<N} ∑' n, f(p^n)` 是 \(N\)-光滑数上的和 |
| 光滑数 | `Nat.smoothNumbers`、`Nat.smoothNumbersUpTo`、`Nat.primesBelow` | `Mathlib/NumberTheory/SmoothNumbers.lean`、`PrimeCounting.lean` | — |
| 酉矩阵 | `Matrix.unitaryGroup`、`Matrix.mem_unitaryGroup_iff`、`Matrix.kronecker_mem_unitary`、`Matrix.det_of_mem_unitary` | `Mathlib/LinearAlgebra/UnitaryGroup.lean` | `det_of_mem_unitary`：`A ∈ unitaryGroup → A.det ∈ unitary α` |
| 行列式 | `Matrix.det_mul`、`Matrix.det_diagonal`、`Matrix.det_kronecker` | `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`、`Kronecker.lean` | `det_kronecker`：`det (A ⊗ₖ B) = det A ^ card n * det B ^ card m` |
| 无穷乘积 | `HasProd`、`Multipliable`、`multipliable_one_add_of_summable` | `Mathlib/Topology/Algebra/InfiniteSum/*`、`Mathlib/Analysis/SpecialFunctions/Log/Summable.lean` | 后者：`NormedCommRing`、`NormOneClass`、完备，`Summable ‖f i‖` ⇒ `Multipliable (1 + f i)`；**要求交换** |
| Gamma | `Complex.Gamma`、`Complex.Gammaℝ`、`Complex.Gamma_eq_integral`、`Complex.GammaIntegral` | `Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean`、`Deligne.lean` | `Gammaℝ s = π^(-s/2) Γ(s/2)` |
| \(\ell^2\) | `lp`、`lp.instInnerProductSpace` | `Mathlib/Analysis/InnerProductSpace/l2Space.lean` | — |

### 3.2 缺口（检索方式：在 Mathlib 源码中 `rg`）

| 对象 | 检索词 | 结果 | 处理 |
|---|---|---|---|
| 交叉积（含半群交叉积） | `[Cc]rossed ?[Pp]roduct` | 0 个文件 | 不构造 Bost–Connes C*-代数；系数层接口 + 群代数层定理 |
| KMS 状态 | `\bKMS\b` | 只在 `StandardSubspace.lean` 的 TODO | 文献审计；有限维 Gibbs 态 |
| 迹类 / Hilbert–Schmidt | `[Hh]ilbert[ _-]?[Ss]chmidt`、`trace.?class` | 0 / 只有无关的 `registerTraceClass` | 第 4 周正则化行列式只做条件定理或障碍报告 |
| Fredholm 行列式 | `[Ff]redholm` | 只有 Fredholm **算子**（指标）`Mathlib/Analysis/Normed/Operator/Fredholm/` | 同上 |
| 无限张量积 | — | 无 | 张量积模型（方案 B）不能直接取极限 |
| Bost–Connes | `Bost` | 0 | — |
| 非交换无穷乘积收敛判据 | — | 只有交换版本 | 第 4 周自证有序矩阵乘积版本 |

## 4. A 轨文献清单（第 1 周开始逐条核对书目信息与定理编号）

| 文献 | 用途 |
|---|---|
| J.-B. Bost, A. Connes, *Hecke algebras, type III factors and phase transitions with spontaneous symmetry breaking in number theory*, Selecta Math. (N.S.) 1 (1995) | 原始构造：Hecke 代数、时间演化、配分函数 \(\zeta(\beta)\)、\(\beta=1\) 相变 |
| M. Laca, I. Raeburn, *Semigroup crossed products and the Toeplitz algebras of nonabelian groups*, J. Funct. Anal. 139 (1996) | 以 \(C^*(\mathbb Q/\mathbb Z)\rtimes\mathbb N^\times\) 表述 Bost–Connes 代数；生成元与关系 |
| M. Laca, *Semigroups of \*-endomorphisms, Dirichlet series, and phase transitions*, J. Funct. Anal. 152 (1998) | KMS 态的分类、Dirichlet 级数 |
| A. Connes, M. Marcolli, *Noncommutative Geometry, Quantum Fields and Motives*, AMS Colloquium Publ. 55 (2008)，第 3 章 | 系统表述；低温极端态与 \(\hat{\mathbb Z}^\times\) |
| O. Bratteli, D. W. Robinson, *Operator Algebras and Quantum Statistical Mechanics 2* | KMS 条件的一般定义 |
| L. D. Faddeev, B. S. Pavlov, *Scattering theory and automorphic functions* (1972) | 散射矩阵中出现 \(\zeta\) 比值的经典例子（模曲面）——对照「是否把 \(\zeta\) 写进模型」 |
| P. D. Lax, R. S. Phillips, *Scattering Theory for Automorphic Functions*, Ann. Math. Studies 87 (1976) | 同上；散射矩阵的幺正性与解析延拓 |
| B. Simon, *Trace Ideals and Their Applications*（第 2 版 2005） | 迹类、Fredholm 行列式、正则化行列式 |
| J. Tate, *Fourier analysis in number fields and Hecke's zeta-functions*（博士论文 1950；收于 Cassels–Fröhlich 1967） | Archimedean 局部因子 \(\Gamma_{\mathbb R}(s)\) 来自局部 zeta 积分 |
| A. Connes, *Trace formula in noncommutative geometry and the zeros of the Riemann zeta function*, Selecta Math. 5 (1999) | 第四月已引用；本月只作背景，不进入验收 |

书目细节（卷号、年份、页码、定理编号）在第 1 周 A 轨报告中逐条核对，核对前不作为引用依据。

## 5. 第五个月目录与依赖设计

```
ATNP/Physics/
├── BostConnes.lean            W1  imports Mathlib only (AddCircle, AddMonoidAlgebra, PNat)
├── ArithmeticHamiltonian.lean W2  imports BostConnes (energy E), Mathlib zeta / EulerProduct
├── LocalScattering.lean       W3  imports Mathlib matrices (unitaryGroup); no zeta import
├── PrimeScattering.lean       W3  imports LocalScattering (models A and B, determinants)
├── GlobalScattering.lean      W4  imports PrimeScattering (ordered products, convergence)
└── ScatteringDeterminant.lean W4  imports GlobalScattering, MellinDynamics (archimedean channel)
```

设计约束：
- `LocalScattering.lean` 与 `PrimeScattering.lean` **不导入** `riemannZeta` 相关模块。若某个具体例子用到 \(p^{-s}\) 形式的局部 Euler 因子，在独立性审计表中逐项登记；\(\zeta\) 只允许在对照定理（明确标为「对照」）中出现。
- 方案 A（同一空间上的有序乘积）与方案 B（Kronecker 积）分别定义、分别定理，不共用一个「全局散射」定义。
- 所有收敛定理写明拓扑：逐点、紧集一致、\(L^2\) 算子范数（`Matrix.Norms.L2Operator`）。
- 工程：`scripts/verify_month05.sh`、`scripts/Month05Axioms.lean`、`scripts/Month05AxiomsAll.lean`（模块已加载检查 + 逐模块计数），CI 新增一步。

依赖图（计划）：

```
BostConnes ── ArithmeticHamiltonian ──(对照)── Mathlib riemannZeta / EulerProduct
LocalScattering ── PrimeScattering ── GlobalScattering ── ScatteringDeterminant ── MellinDynamics (W4 archimedean)
```
Bost–Connes 一支与散射一支在 Lean 中没有依赖边；二者的联系（若有）在 `Research/ScatteringConjectures.md` 中作为猜想记录。
