# 数学账本

工具链：Lean `v4.37.0`，Mathlib `v4.37.0`。

## 已证明

| 定理 | 结论 | 假设 | 依赖 | 审计 |
|---|---|---|---|---|
| `ATNP.one_half_on_criticalLine` | 复数 `1 / 2` 满足 `CriticalLine` | 无 | `CriticalLine` 的定义 | A |
| `ATNP.mathlib_RH_implies_RHStatement` | Mathlib 的 `RiemannHypothesis` 推出 `RHStatement` | `RiemannHypothesis` | `riemannZeta`、临界带定义、复数实部运算 | A |
| `ATNP.trivialZero_outside_strip` | \(-2(n+1)\) 是 zeta 零点，且不是 `NontrivialZero` | 无 | `riemannZeta_neg_two_mul_nat_add_one` | A |
| `ATNP.RHStatement_implies_RiemannHypothesis` | 临界带表述推出 Mathlib 表述 | `RHStatement` | `riemannZeta_ne_zero_of_one_le_re`，`riemannZeta_eq_zero_iff_of_re_nonpos` | A |
| `ATNP.RHStatement_iff_RiemannHypothesis` | 两种 RH 命题等价 | 无 | 上一行与 `mathlib_RH_implies_RHStatement` | A |
| `ATNP.zeta_dirichletSeries_of_one_lt_re` | \(\zeta\) 在 `1 < Re s` 等于 Dirichlet 级数 | `1 < s.re` | `zeta_eq_tsum_one_div_nat_cpow` | A |
| `ATNP.zeta_differentiableAt_off_one` | `s ≠ 1` 时 zeta 可微 | `s ≠ 1` | `differentiableAt_riemannZeta` | A |
| `ATNP.riemannZeta_one_sub_applicable_of_strip` | zeta 函数方程的侧条件在开临界带成立 | `0 < Re s < 1` | 实部 | A |
| `ATNP.riemannZeta_one_sub_of_strip` | 开临界带中的 zeta 函数方程 | `0 < Re s < 1` | `riemannZeta_one_sub` | A |
| `ATNP.completedRiemannZeta_eq_Gammaℝ_mul_zeta` | \(\Lambda=\Gamma_{\mathbb R}\zeta\) | `s ≠ 0` 且 `Gammaℝ s ≠ 0` | `riemannZeta_def_of_ne_zero` | A |
| `ATNP.xi_eq_half_mul_completedRiemannZeta` | \(\xi=\frac12 s(s-1)\Lambda\) | 同上 | 上一行 | A |
| `ATNP.xi_eq_half_mul_completedRiemannZeta₀` | 再写成 \(\Lambda_0-1/s-1/(1-s)\) | 同上 | `completedRiemannZeta_eq` | A |
| `ATNP.xi_one_sub` | \(\xi(1-s)=\xi(s)\) | `s ≠ 0`、`s ≠ 1`，两端 `Gammaℝ` 非零 | `completedRiemannZeta_one_sub` | A |
| `ATNP.xi_one_sub_of_strip` | 开临界带中的同一方程 | `0 < Re s < 1` | `Gammaℝ_ne_zero_of_re_pos` | A |
| `ATNP.xi_eq_zero_iff_riemannZeta_eq_zero_of_strip` | 开临界带中 \(\xi\) 与 \(\zeta\) 同时为零 | `0 < Re s < 1` | `Gammaℝ_ne_zero_of_re_pos` | A |
| `ATNP.nontrivialZero_one_sub` | 非平凡零点关于 `s ↦ 1-s` 对称 | `NontrivialZero s` | 上面两条 | A |
| `ATNP.not_nontrivialZero_zero` | `s = 0` 不是非平凡零点 | 无 | 开临界带定义 | A |
| `ATNP.not_nontrivialZero_one` | `s = 1` 不是非平凡零点 | 无 | 开临界带定义 | A |
| `ATNP.not_nontrivialZero_of_Gammaℝ_eq_zero` | `Gammaℝ` 的零点不是非平凡零点 | `Gammaℝ s = 0` | `Gammaℝ_ne_zero_of_re_pos` | A |
| `ATNP.Gammaℝ_eq_zero_at_trivialZero` | 平凡零点处 `Gammaℝ = 0` | 无 | `Gammaℝ_eq_zero_iff` | A |
| `ATNP.Xi_neg` | \(\Xi(-t)=\Xi(t)\) | 无 | `xi_one_sub_of_strip` | A |
| `ATNP.Xi_eq_zero_iff_riemannZeta_eq_zero` | 临界线上 \(\Xi(t)=0\leftrightarrow\zeta(1/2+it)=0\) | 无 | 开临界带零点对应 | A |
| `ATNP.differentiable_classicalXi` | `classicalXi` 在全平面复可微 | 无 | `differentiable_completedZeta₀` | A |
| `ATNP.classicalXi_one_sub` | \(\operatorname{classicalXi}(1-s)=\operatorname{classicalXi}(s)\) | 无 | `completedRiemannZeta₀_one_sub` | A |
| `ATNP.xi_eq_classicalXi` | 逐点 `xi` 等于 `classicalXi` | `s ≠ 0`、`s ≠ 1`、`Gammaℝ s ≠ 0` | `xi_eq_half_mul_completedRiemannZeta₀` | A |
| `ATNP.xi_ne_classicalXi_zero` | 二者在 `s=0` 不相等 | 无 | 直接计算 | A |
| `ATNP.xi_ne_classicalXi_one` | 二者在 `s=1` 不相等 | 无 | 直接计算 | A |
| `ATNP.classicalXi_eq_xi_on_critical_line` | 临界线上两条定义一致 | 无 | 开临界带等式 | A |
| `ATNP.hermitian_eigenvalue_conj_eq` | Hermitian 矩阵的特征值共轭不变 | 矩阵 Hermitian，且 \(\mu\) 是特征值 | `LinearMap.IsSymmetric.conj_eigenvalue_eq_self` | A |
| `ATNP.hermitian_spectral_theorem` | Hermitian 矩阵酉对角化为实特征值对角阵 | 矩阵 Hermitian，有限 `Fin n` | `Matrix.IsHermitian.spectral_theorem` | A |
| `ATNP.WeilTestFunction.zero_of_nonpos` | 测试函数在非正实数上为 0 | `g` 属于 `WeilTestFunction` | `TestFunction.zero_on_compl` | A |
| `ATNP.WeilTestFunction.nonempty` | 测试函数类型非空 | 无 | 零元素 | A。不是非零测试函数存在 |
| `ATNP.WeilTestFunction.coe_zero` | 零测试函数逐点为 0 | 无 | 定义 | A |
| `ATNP.nonzeroWeilTestFunction_ne_zero` | 显式 bump 测试函数非零 | 无 | `ContDiffBump`，中心 `1` | A |
| `ATNP.exists_nonzero_WeilTestFunction` | 存在非零 Weil 测试函数 | 无 | 上一行 | A |
| `ATNP.exists_pos_ne_zero_nonzeroWeilTestFunction` | 存在 \(x>0\) 使 \(g(x)\ne 0\) | 无 | 在 `1` 处值为 `1` | A |
| `ATNP.nonzeroWeilTestFunction_tsupport_away_from_zero` | 拓扑支集上 \(x\ge 1/4\) | 无 | 闭球 `[1/4,7/4]` | A |
| `ATNP.testMellinConvergent_nonzeroWeilTestFunction` | 显式非零测试函数对任意 `s` Mellin 绝对收敛 | 无 | 支集远离 0 + 连续紧支可积 | A |
| `ATNP.WeilTestFunction.testMellinConvergent` | 任意 Weil 测试函数对任意 `s` Mellin 绝对收敛 | 无 | 同上 | A |
| `ATNP.testMellin_add` / `testMellin_smul` / `testMellin_linear` | 固定 `s` 时对测试函数线性 | 无 | `integral_add`、`mellin_const_smul` | A |
| `ATNP.entire_testMellin` / `differentiable_testMellin` | Mellin 变换为整函数 | 无 | Mathlib Big-O 可微 + 紧支消逝 | A |
| `ATNP.testMellin_eq_logIntegral` | \(G(s)=\int e^{su}h(u)\,du\) | 无 | 换元 \(t=e^u\) | A |
| `ATNP.exists_vertical_decay_bound` | 固定实部垂直快速衰减 | 无 | `mellin_eq_fourier` + Fourier 衰减 | A |
| `ATNP.exists_uniform_vertical_decay_bound` | 有界实部区间一致垂直快速衰减 | 无 | Leibniz 控制 + Fourier 衰减 | A |
| `ATNP.ZeroSumAbsConv.of_finite` | 有限零点集上配对项绝对可和 | 有限性 | `hasSum_fintype` | A |
| `ATNP.one_le_zeroMultiplicity_of_nontrivialZero` | 非平凡零点代数重数 \(\ge 1\) | `NontrivialZero` | `analyticOrderNatAt`、恒等定理 | A |
| `ATNP.nontrivialZerosImBounded_finite` | \(0<\operatorname{Im}\rho\le T\) 的非平凡零点有限 | 无 | 闭球紧 + `inter_riemannZetaZeros_finite` | A |
| `ATNP.infinite_trivialZeros_in_height_zero_slice` | 实轴上的零点切片无限（平凡零点） | 无 | `riemannZeta_neg_two_mul_nat_add_one` | A |
| `ATNP.zeroCountingFunctionUnweighted_le_zeroCountingFunction` | 集合计数 \(\le\) 带重数草稿 \(N(T)\) | 无 | 重数 \(\ge 1\) | A |
| `ATNP.ZeroSumFinite.absConv_unweighted` | 有限加权和底层集合绝对可和 | 有限性 | `ZeroSumAbsConv.of_finite` | A |
| `ATNP.zeroSumFinite_nontrivialImBounded_sum_of_nonpos` | 非正高度截断的有限和为 0 | \(T\le 0\) | 截断为空 | A |
| `ATNP.ZeroSumWeightedAbsConv.of_finite` | 有限集上加权配对项绝对可和 | 有限性 | `hasSum_fintype` | A。仅有限集 |
| `ATNP.ZeroSumFinite.absConv_weighted` | `ZeroSumFinite` 按自身权重绝对可和 | 无 | 上一行 | A |
| `ATNP.MultiplicityZeroSum.summable` | 加权绝对收敛 ⇒ 加权复项可和 | 结构字段 `weightedAbsConv` | `Summable.of_norm` | A |
| `ATNP.weightedSummable_of_countingBound_of_decay` | 计数界（\(d\) 次）+ \(d+2\) 阶衰减 ⇒ 加权绝对可和 | `WeightedCountingBound`、`RapidDecayOn`、\(C,K\ge0\) | 单位壳层 + `summable_of_sum_le` + p 级数 | A。不依赖 RH |
| `ATNP.rapidDecayOn_zeroPairTerm_testMellin` | 实部在 \([0,1]\) 时 Mellin 配对项任意阶衰减 | 实部条件 | `exists_uniform_vertical_decay_bound`（两因子） | A |
| `ATNP.nontrivialZeroSum_weightedAbsConv_of_countingBound` | 全体非平凡零点带重数配对和绝对收敛 | **`NontrivialZeroCountingBound C d`（未证）** | 上两行 | B。条件定理 |
| `ATNP.LinearInnerRepresentation.normSquare_nonneg` | 线性表示的范数平方非负 | 无 | `sq_nonneg` | A。不是 Weil 正性 |
| `ATNP.LinearInnerRepresentation.normSquare_eq_re_inner` | \(\|Vg\|^2=\mathrm{Re}\langle Vg,Vg\rangle\) | 无 | Mathlib 内积约定 | A |
| `ATNP.normSquareRepresentation_implies_positive` | 同一个 `V` 对全部测试函数给出一次范数平方时，实值泛函非负 | 存在 `NormSquareRepresentation` | `sq_nonneg` | A |
| `ATNP.WeilTestFunction.tsupport_subset_positiveRay` | 拓扑支集落在 `(0, ∞)` | `g` 属于 `WeilTestFunction` | `TestFunction.tsupport_subset` | A |
| `ATNP.HermitianSesquilinearForm.diagonal_im_eq_zero` | Hermitian 半双线性形式的对角元虚部为 0 | 结构中的 `hermitian` 场 | `RCLike.conj_eq_iff_im` | A |
| `ATNP.zeroRealFunctional_hasNormSquare` | 零泛函等于零映射的范数平方 | 无 | `norm_zero` | A。这是零泛函，不是 Weil 型 |
| `ATNP.zeroRealFunctional_isPositive` | 零泛函非负 | 无 | `le_rfl` | A。平凡，不是 Weil 正性 |
| `ATNP.unitaryFlow_mem_unitary` | \(U(t)=\exp(-itH)\) 为酉元 | `H` Hermitian，有限矩阵 | `exp_mem_unitary_of_mem_skewAdjoint` | A |
| `ATNP.unitaryFlow_add` | \(U(t+s)=U(t)U(s)\) | 有限矩阵 | `exp_add_of_commute` | A |
| `ATNP.continuous_unitaryFlow` | \(t\mapsto U(t)\) 在 L2 算子范数下连续 | 有限矩阵 | `exp_continuous` | A |
| `ATNP.symmetric_on_complete_space_continuous` | 全空间对称算子在完备空间上连续 | 算子定义在全空间 | `IsSymmetric.continuous` | A |

上表定理的 `#print axioms` 结果都是 `propext`、`Classical.choice`、`Quot.sound`。这些定理不证明黎曼猜想。

`ATNP/Basic/LeanBasics.lean` 中的 `addition_comm`、`identity_function` 等是练习，不是研究内容。

## 未证明

| 条目 | 状态 |
|---|---|
| `RHStatement` | 命题已写好，没有证明项 |
| Mathlib 的 `RiemannHypothesis` | 仍是 `Prop` |
| `RHStatement → RiemannHypothesis` | 已证明，见 `RHStatement_implies_RiemannHypothesis`。黎曼猜想本身仍未证明 |
| 逐点 `xi` 在极点处等于 `classicalXi` | 已否定。`xi 0 = 0`，`classicalXi 0 = 1/2`，`s=1` 同样 |
| \(t\mapsto\operatorname{classicalXi}(1/2+it)\) 取实值 | 未证明。见 P7 |
| Weil 显式公式 | 未证明。见 P6。Month 03 Week 4：Bombieri (2000) 归一化已冻结；右侧三项（极点、素数幂、Archimedean）均**无条件**良定义且截断收敛（`archimedeanIntegrable` 已证），`mellin_mellinDual` 已证；`ExplicitFormulaStatement` 仍是未证 `Prop` |
| `IsPositive` 对 Weil 型成立 | 未证明，等级 D。零泛函的非负已证明，且标明是零泛函 |
| \(\mathcal V\) 使 \(Q_W(g)=\|\mathcal V g\|^2\) | 未证明，等级 D。见 C2 |
| `WeilTestFunction` 类型非空 | 已证明（零元素），等级 A |
| Mathlib 典范 LF 拓扑实例 | 已有，等级 A（基础设施） |
| 非零测试函数存在 | 已证明（显式 bump），等级 A。见 `exists_nonzero_WeilTestFunction` |
| 任意指定紧集上的一般非零构造 | 未证明，等级 D。本月只给一个显式例子 |
| 完备化与所需连续性 | 未证明，等级 D |
| `testMellin` 的绝对收敛 | 已证明（任意 `WeilTestFunction`、任意 `s`），等级 A。见 `testMellinConvergent_*` |
| `testMellin` 的整性 / 垂直衰减 | 已证明，等级 A。见 `entire_testMellin`、`exists_vertical_decay_bound`、`exists_uniform_vertical_decay_bound` |
| Hilbert 表示接口 | 已建立分层接口，等级 A。Weil 型表示存在仍为 D。见 `ATNP/Weil/HilbertRepresentation.lean` |
| 经典 Weil 二次型 \(Q_W\) | Month 03 Week 4 已立为正式候选 `WeilQuadraticForm.lean :: weilQuadraticForm` 及截断 `weilQuadraticFormTruncated`（不同于零泛函定义的候选泛函；非零性 `∃ g, Q g ≠ 0` 尚未证明）；二次齐次性与条件截断收敛已证；`IsPositive` 与 Hilbert 表示存在性仍未证（D） |
| `testMellin` 的反演和像空间 | 未证明，等级 D |
| 无限零点配对和的绝对收敛 | 条件定理（Month 03 Week 2–3）：在 `NontrivialZeroCountingBound`，或未证的 `RiemannVonMangoldtStatement` 下成立。无条件版本未证（缺 RvM），等级 D。有限情形 A |
| 零点重数共轭不变 | 已证明（`zeroMultiplicity_conj`），等级 A |
| 正虚部 / 绝对虚部计数界等价 | 已证明（`nontrivialZeroCountingBound_of_positive`、`positiveZeroCountingBound_of_nontrivial`），等级 A |
| Riemann–von Mangoldt 公式 | 未证明。只作为 `RiemannVonMangoldtStatement`（`Prop`）出现在定理参数中 |
| 零点重数在 \(\rho\mapsto1-\rho\) 下不变 | 未证明 |
| Weil 型的 `HermitianSesquilinearForm` | 未构造，等级 D。零形式已经构造 |
| Stone 定理 | Mathlib 中未找到。见 P8 |
| Berry–Keating 的本质自伴性 | 未证明。见 P9 |
| `riemannZeta_one_sub` 的余弦因子在开临界带非零 | 未证明。零点对称没有使用它 |
| C3：该 8 维空间上，边集真包含则互信息和严格增大 | 已否定，等级 E。精确反例是 Bell 态与去掉 \(|111\rangle\) 的等权叠加。浮点扫描不是证明 |
| C4：该 8 维空间上，子系统越大熵越大 | 已否定，等级 E。Bell 态单点熵 1、两体熵 0 |

## 失败路径

第 1 周没有被反例否定的猜想。编译失败过的证明草稿已改成现在的实部计算，没有保留 `sorry`。
