# Month 04 · Mathlib 调研（W1-T0）

工具链：Lean `v4.37.0` / Mathlib `v4.37.0`（不升级）。  
**本文每个 Mathlib 名称都在 `scripts/Month04MathlibSurvey.lean` 中 `#check` 过**；`scripts/verify_month04.sh` 每次运行都会重编译该脚本，所以名称若失效，CI 会失败。缺口项（「无」）不能用 `#check` 证明，下面写明是怎样实测的。

## 1. 与已有模块的关系

| 模块 | 内容 | 第四月处理 |
|---|---|---|
| `ATNP/Physics/HilbertSpace.lean` | 有限维 Hilbert 空间玩具模型（第一、二月） | 保留不动，不作为第四月主线的基础 |
| `ATNP/Physics/UnitaryFlow.lean` | 有限维酉流 | 保留不动；第 2–3 周的缩放群在 \(L^2\) 上重新建立，不复用有限维结果 |
| `ATNP/Physics/Padic.lean`（新） | \(\mathbb Q\) 上的 \(p\)-进特化引理、经典乘积公式 | W1 |
| `ATNP/Physics/Adeles.lean`（新） | `AdeleRing ℤ ℚ` 的素数索引、受限性、阿代尔范数乘积公式、无穷部分 \(\cong\mathbb R\) | W1 |

## 2. 第四月盘点

### 2.1 局部域（W1）

| 数学对象 | Mathlib 声明 | 状态 |
|---|---|---|
| \(\mathbb Q_p\)、\(\mathbb Z_p\) | `Padic`、`PadicInt` | 复用 |
| \(\lvert p\rvert_p=p^{-1}\) | `Padic.norm_p`、`Padic.norm_p_zpow`、`padicNorm.padicNorm_p_of_prime` | 复用 |
| 超度量不等式 | `Padic.nonarchimedean`、`PadicInt.nonarchimedean` | 复用 |
| \(\|x\|\ne\|y\|\Rightarrow\|x+y\|=\max\) | `Padic.add_eq_max_of_ne`；一般形式 `IsUltrametricDist.norm_add_eq_max_of_norm_ne_norm` | 复用；任务单中的 `padic_norm_add_eq_max_of_ne` **不再自证** |
| 完备性 | `Padic.complete'` | 复用 |
| \(\mathbb Z_p\) 单位 | `PadicInt.isUnit_iff`、`PadicInt.mem_nonunits` | 复用 |
| 有理数的 \(p\)-进范数 | `Padic.eq_padicNorm`、`Padic.norm_rat_le_one`、`Padic.norm_int_le_one` | 复用 |
| Ostrowski 形式的 \(p\)-进绝对值 | `Rat.AbsoluteValue.padic`、`Rat.AbsoluteValue.padic_eq_padicNorm`、`Rat.AbsoluteValue.eq_on_nat_iff_eq` | T6 使用 |

### 2.2 阿代尔环（W1）

| 数学对象 | Mathlib 声明 | 状态 |
|---|---|---|
| \(\mathbb A_K\)、有限 / 无穷部分 | `NumberField.AdeleRing`、`IsDedekindDomain.FiniteAdeleRing`、`NumberField.InfiniteAdeleRing` | 复用（取 `R = ℤ`、`K = ℚ`） |
| 受限条件 | `FiniteAdeleRing.cofinite_mem_adicCompletionIntegers` | 复用 |
| 对角嵌入 | `FiniteAdeleRing.algebraMap_apply`（`rfl`）、`NumberField.AdeleRing.algebraMap_injective` | 复用 |
| 素理想 ↔ 素数 | `Rat.HeightOneSpectrum.primesEquiv`、`Rat.HeightOneSpectrum.span_natGenerator` | 复用 |
| \(v\)-进完备化 ↔ \(\mathbb Q_p\) | `Rat.HeightOneSpectrum.adicCompletion.padicEquiv`、`Padic.adicCompletionEquiv`；整数环 `Rat.HeightOneSpectrum.adicCompletionIntegers.padicIntEquiv`、`PadicInt.coe_adicCompletionIntegersEquiv_symm_apply` | 复用 |
| 完备化上的范数 | `NumberField.FinitePlace.norm_embedding`、`NumberField.HeightOneSpectrum.adicAbv_def`（以 `absNorm v` 为底） | T6 使用 |
| 赋值计算 | `IsDedekindDomain.HeightOneSpectrum.intValuation_singleton`、`IsDedekindDomain.HeightOneSpectrum.adicAbv_coe_eq_one_iff`、`Ideal.absNorm_span_singleton` | T6 使用 |
| 有限阿代尔范数 | `FiniteAdeleRing.norm_eq_finprod_of_isUnit` | T6 使用 |
| 阿代尔范数 | `NumberField.AdeleRing.norm_def`、`NumberField.InfiniteAdeleRing.coe_norm_eq_abs_norm` | T6 使用 |
| 乘积公式 | `NumberField.prod_abs_eq_one`（位置形式）；`NumberField.AdeleRing.norm_algebraMap_eq_one_of_ne_zero`、`FiniteAdeleRing.coe_norm_eq_inv_abs_norm`（**只对 `𝓞 K`**） | `ℤ` 版本由本仓库 T6 补出 |
| 无穷位 | `Rat.infinitePlace`、`Rat.isReal_infinitePlace`、`NumberField.InfinitePlace.Completion.ringEquivRealOfIsReal`、`RingEquiv.piUnique` | T7 使用 |
| 伊代尔类群 | `NumberField.IdeleClassGroup` | 别名（T8） |

### 2.3 测度、酉群、Fourier（W2–W4，仅盘点）

| 数学对象 | Mathlib 声明 | 计划用途 |
|---|---|---|
| 保测映射诱导的 \(L^p\) 等距 | `MeasureTheory.Lp.compMeasurePreservingₗᵢ` | W2 缩放算子 |
| 保测复合的连续性 | `Filter.Tendsto.compMeasurePreservingLp` | W3 强连续性 |
| \(L^2\) Plancherel | `MeasureTheory.Lp.norm_fourier_eq` | W4 |
| Mellin = Fourier（换元） | `mellin_eq_fourier` | W4 |
| 无界算子伴随 / 自伴 | `LinearPMap.adjoint`；自伴性是通用的 `IsSelfAdjoint`，作用于 `E →ₗ.[𝕜] E`（`LinearPMap.isSelfAdjoint_def`）；`IsSelfAdjoint.isClosed`、`IsSelfAdjoint.dense_domain` | W3 生成元 |

**名称更正**：计划文件原写 `LinearPMap.IsSelfAdjoint`，`#check` 失败——Mathlib 没有这个常量。已在 `第四个月开发计划.md`、`Research/MonthlyPlans/Month04.md`、`Research/OpenProblems.md` 中改为上表写法。`Filter.Tendsto.compMeasurePreservingLp`、`MeasureTheory.Lp.norm_fourier_eq` 存在，但不在 `import ATNP` 的闭包中，使用时需加 `Mathlib.MeasureTheory.Function.LpSpace.ContinuousCompMeasurePreserving`、`Mathlib.Analysis.Fourier.LpSpace`。

### 2.4 缺口（实测方式）

| 缺口 | 实测 |
|---|---|
| 无 Stone 定理（强连续酉群 ↔ 自伴生成元） | `rg -il "stone's theorem\|Stone theorem\|theorem stone\|OneParameterUnitary\|StronglyContinuousUnitary"` 在 Mathlib 源码中只命中 Banach–Stone、Erdős–Stone、Stone–Čech、Stone–Weierstrass，没有酉群的 Stone 定理。**不作为公理**；W3 做分层处理 |
| `ℚ_[p]` 无 `MeasurableSpace` 实例 | `example (p : ℕ) [Fact p.Prime] : MeasurableSpace ℚ_[p] := inferInstance` 实例合成失败（2026-12-18，v4.37.0）。W2 复核：在整个 Mathlib 源码中检索 `MeasurableSpace (ℚ_[`、`BorelSpace ℚ_[` 均无结果；`Mathlib/NumberTheory/Padics/Measure/` 是 \(p\)-进分布（`AbstractMeasure`），不是测度。W2 的处理：把可测结构作为 `[MeasurableSpace ℚ_[p]] [BorelSpace ℚ_[p]]` 实例参数（`ATNP/Physics/AdelicMeasure.lean :: exists_padic_addHaar`） |
| `ℤ` 版本的阿代尔乘积公式 | `FiniteAdeleRing.coe_norm_eq_inv_abs_norm` 的类型是 `FiniteAdeleRing (𝓞 K) K`，不能直接用在 `FiniteAdeleRing ℤ ℚ` 上。**W1 已在本仓库补出**（`ATNP/Physics/Adeles.lean :: ratAdele_norm_algebraMap_eq_one`） |

## 3. 第四月文件结构（W1 修订）

| 文件 | 周 | 说明 |
|---|---|---|
| `ATNP/Physics/Padic.lean` | W1 | 已建 |
| `ATNP/Physics/Adeles.lean` | W1 | 已建；T6、T7 并入此文件，不另建文件 |
| `ATNP/Physics/AdelicMeasure.lean` | W2 | 按计划 |
| `ATNP/Physics/UnitaryDilation.lean` | W2 | 按计划 |
| `ATNP/Physics/StrongContinuity.lean` | W3 | 已建 |
| `ATNP/Physics/StoneGenerator.lean` | W3 | 已建 |
| `ATNP/Physics/MellinDynamics.lean` | W4 | 按计划 |

## 4. W2 增补（均在 `scripts/Month04MathlibSurvey.lean` 中 `#check`）

| 用途 | Mathlib 声明 |
|---|---|
| \(L^p\) 上与保测映射复合 | `MeasureTheory.Lp.compMeasurePreserving`、`Lp.coeFn_compMeasurePreserving`、`Lp.compMeasurePreserving_id_apply`、`Lp.compMeasurePreserving_comp_apply`、`Lp.compMeasurePreservingₗᵢ` |
| 前推测度即保测 | `Measurable.measurePreserving` |
| 一维换元 | `MeasureTheory.lintegral_image_eq_lintegral_abs_deriv_mul` |
| Lebesgue 平移不变 | `MeasureTheory.map_add_right_eq_self`、`MeasureTheory.measurePreserving_sub_right` |
| unitary ↔ 线性等距同构 | `Unitary.linearIsometryEquiv`、`Unitary.star_eq_inv`、`LinearIsometry.inner_map_map` |
| Haar 测度 | `MeasureTheory.Measure.addHaarMeasure`、`Measure.addHaarMeasure_self`、`IsUltrametricDist.isOpen_closedBall` |
| 第 3 周预备 | `MeasureTheory.Lp.compMeasurePreserving_continuous`（强连续性的候选工具；前提待 W3 逐条核对） |

Mathlib 没有现成的 \(\mathbb R_{>0}\) 上 `dx/x` 测度（只有 `Measure.volumeIoiPow`，其密度是 \(x^n\)，不是 \(x^{-1}\)），所以 W2 自建 `multHaar`。

## 5. W3：强连续性与 Stone（均在 `scripts/Month04MathlibSurvey.lean` 中 `#check`）

文件路径相对于 `.lake/packages/mathlib/`。假设照抄声明签名，未凭名称推测。

| 声明 | 文件 | 全部假设 | 结论 | 本周用法 |
|---|---|---|---|---|
| `MeasureTheory.Lp.compMeasurePreserving_continuous` | `Mathlib/MeasureTheory/Function/LpSpace/ContinuousCompMeasurePreserving.lean` | `X`、`Y`：`TopologicalSpace`、`MeasurableSpace`、`BorelSpace`、`R1Space`；`μ.InnerRegularCompactLTTop`；`IsLocallyFiniteMeasure ν`；`E` 赋范加法群；`Fact (1 ≤ p)`；`hp : p ≠ ∞` | `(g, f) ↦ compMeasurePreserving f g` 在 `Lp E p ν × {f : C(X, Y) // MeasurePreserving f μ ν}` 上连续 | 核心工具；经下一行调用 |
| `Continuous.compMeasurePreservingLp` | 同上 | 同上，另加 `hf : Continuous f`（`Z → Lp`）、`hg : Continuous g`（`Z → C(X, Y)`）、`∀ z, MeasurePreserving (g z) μ ν` | `z ↦ compMeasurePreserving (g z) _ (f z)` 连续 | `continuous_translation_apply`（`f` 取常值） |
| `MeasureTheory.Lp.simpleFunc.dense` | `Mathlib/MeasureTheory/Function/SimpleFuncDenseLp.lean` | `Fact (1 ≤ p)`，`p ≠ ∞` | 简单函数在 `Lp E p μ` 中稠密 | 上面定理证明内部的稠密性来源；本仓库不直接调用 |
| `MeasureTheory.Lp.isometry_compMeasurePreserving` | `Mathlib/MeasureTheory/Function/LpSpace/Basic.lean` | `Fact (1 ≤ p)`，`f` 保测 | `compMeasurePreserving f` 是等距 | 上面定理证明内部的误差控制；本仓库不直接调用 |
| `MeasureTheory.Lp.boundedContinuousFunction_dense` | `Mathlib/MeasureTheory/Function/ContinuousMapDense.lean` | `BorelSpace α`、`NormalSpace α`、`SecondCountableTopologyEither α E`、`NormedSpace ℝ E`、`Fact (1 ≤ p)`、`p ≠ ∞`、`μ.WeaklyRegular` | 有界连续函数在 `Lp` 中稠密 | 调研：任务单要求的「连续函数稠密」；本周路线未用 |
| `MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le` | 同上 | `BorelSpace`、`R1Space`、`WeaklyLocallyCompactSpace α`、`μ.Regular`、`NormedSpace ℝ E`、`p ≠ ∞`、`MemLp f p μ`、`ε ≠ 0` | 存在连续紧支撑 `g` 使 `eLpNorm (f - g) p μ ≤ ε` | 调研：连续紧支撑函数稠密；本周路线未用 |
| `ContinuousMap.curry` | `Mathlib/Topology/CompactOpen.lean` | 拓扑空间 | `C(X × Y, Z) → C(X, C(Y, Z))` | `shiftMap` |
| `MeasureTheory.Measure.finiteAt_nhds` | `Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean` | `IsLocallyFiniteMeasure μ` | `μ.FiniteAtFilter (𝓝 x)` | `not_isLocallyFiniteMeasure_multHaar`（反证） |
| `Real.volume_Iio` | `Mathlib/MeasureTheory/Measure/Lebesgue/Basic.lean` | — | `volume (Iio a) = ∞` | `multHaar_Ioo_zero_eq_top` |
| `tendsto_iff_norm_sub_tendsto_zero` | `Mathlib/Analysis/Normed/Group/Continuity.lean` | 赋范群 | `f → a` 当且仅当 `‖f - a‖ → 0` | `tendsto_dilation_sub_zero` |
| `tendsto_nhds_limUnder`、`tendsto_nhds_unique` | `Mathlib/Topology/Basic.lean`、`Mathlib/Topology/Separation/Hausdorff.lean` | 前者要求极限存在；后者要求 `T2Space` 与 `NeBot` | 极限存在则 `limUnder` 是极限；极限唯一 | `derivative` 的定义与线性性 |
| `LinearPMap.IsFormalAdjoint`、`IsFormalAdjoint.le_adjoint`、`LinearPMap.adjoint_isFormalAdjoint`、`IsSelfAdjoint.isClosed` | `Mathlib/Analysis/InnerProductSpace/LinearPMap.lean` | `le_adjoint`、`adjoint_isFormalAdjoint` 要求 `CompleteSpace` 与**定义域稠密** | 形式伴随 / 伴随的极大性 / 自伴蕴含闭 | 对称性用 `IsFormalAdjoint`；`le_adjoint` 因稠密性未证而**未用** |

`#synth` 实测（`volume : Measure ℝ`）：`InnerRegularCompactLTTop` ← `Measure.Regular.instInnerRegularCompactLTTop`；`Regular` ← `Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure`；`IsLocallyFiniteMeasure` ← `Real.locallyFinite_volume`；`R1Space ℝ` ← `instR1Space`；`BorelSpace ℝ` ← `Real.borelSpace`。

**Stone 缺口复核（W3）。** 在 Mathlib 源码中检索 `StronglyContinuous`、`C0Semigroup`、`infinitesimal generator`、`Stone's theorem`、`OneParameter`：无命中。Mathlib 没有强连续半群 / 酉群及其生成元的理论，也没有无界自伴算子的函数演算。本仓库的 `ATNP/Physics/UnitaryFlow.lean` 只处理有限维矩阵（生成元有界），与本周无界生成元不重复。
