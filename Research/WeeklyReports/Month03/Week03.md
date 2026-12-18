# Month 03 · Week 03

状态：审核 <https://chatgpt.com/s/t_6b249b543efc819189c88c1b6447d8cd> 评 **A−（通过）**，进入第 4 周。  
注（按审核 6.4）：下表曾附源码行号，随文件演进易失准；自 Week 04 起统一采用 `文件路径 :: 声明名` 定位源码。  
实际执行日期：2026-12-18（计划窗口 2027-02-03–02-09，提前启动）。  
依据：[`第三个月开发计划.md`](../../../第三个月开发计划.md) §4 第 3 周；Week02 复审 <https://chatgpt.com/s/t_6b249346cf808191953854818abbf2c1>（Week02 评级 B+，有条件通过）第三、五、六节。该复审的 P0（根模块导入）经用户确认为误会，本周不再处理；`ATNP.lean` 第 13–14 行自 `dc71c62` 起即导入 `ZeroSum` 与 `ZeroSumConvergence`，本周新增的两个模块在第 15–16 行。  
黎曼猜想没有被证明。Weil 正性没有被证明。经典 Weil 显式公式**没有**被证明：本周只给出分项定义、截断、收敛接口和一个未证明的 `Prop`。

## 本周结论（先读这里）

| 审核项 | 本周结果 | 评级建议 |
|---|---|---|
| P1 零点共轭对称性 | **已证**：集合对称 + 重数不变（`zeroMultiplicity_conj`） | A |
| P1 正 / 负虚部计数对应，转换为 `WeightedCountingBound` | **已证**：`nontrivialZeroCountingBound_of_positive`（常数 \(2C+C_0\)，同次数） | A |
| P1 Riemann–von Mangoldt | **条件接口**：`RiemannVonMangoldtStatement`（`Prop`，未证）；已证它推出 2 次计数界，进而推出零点和绝对收敛 | 接口 A；公式本身 D |
| P2 经典显式公式分项 | 选定 Bombieri (2000) 一个版本；四项定义 + 截断 + 收敛接口；`ExplicitFormulaStatement` 未证 | 分项 B；公式 D |
| 归一化核对 | 三个测试函数的数值核对，误差 \(\le 5\times10^{-8}\)（不是证明） | — |

## 一、零点对称性（`ATNP/Weil/ZeroSymmetry.lean`）

| 对象 | 行 | 含义 |
|---|---|---|
| `iteratedDeriv_conj_conj` | 62 | \(\partial^k(\overline{f(\bar z)}) = \overline{(\partial^k f)(\bar z)}\)，由 Mathlib `deriv_conj_conj` 归纳 |
| `iteratedDeriv_riemannZeta_conj` | 68 | \(\zeta^{(k)}(\bar s)=\overline{\zeta^{(k)}(s)}\)（用 Mathlib `riemannZeta_conj`） |
| `analyticOrderAt_riemannZeta_conj` | 81 | \(\rho\ne 1\) 时 `analyticOrderAt ζ (conj ρ) = analyticOrderAt ζ ρ` |
| `zeroMultiplicity_conj` | 99 | 重数在共轭下不变（无条件；\(\rho=1\) 时两边相同） |
| `nontrivialZero_conj_iff` | 107 | \(\rho\) 是非平凡零点 ⇔ \(\bar\rho\) 是 |
| `nontrivialZero_one_sub`（Month 01，`ATNP/Analysis/CompletedZeta.lean:142`） | — | 函数方程的**集合级**对称 \(\rho\mapsto 1-\rho\)，本周直接复用 |
| `nontrivialZero_one_sub_conj` | 111 | `zeroPairTerm` 使用的反射 \(\rho\mapsto 1-\bar\rho\) 保持非平凡零点 |

重数不变的证明：Mathlib 的 `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero` 把 \(n\le\operatorname{ord}\) 写成前 \(n\) 个导数为零；共轭把 \(\zeta^{(k)}(\bar\rho)\) 变成 \(\overline{\zeta^{(k)}(\rho)}\)，是否为零不变；两边阶数都有限（Week01 的 `analyticOrderAt_riemannZeta_ne_top`），于是相等。

**未证**：重数在 \(\rho\mapsto 1-\rho\) 下不变。这需要 \(\Gamma(s)\cos(\pi s/2)\) 在 \(\rho\) 处的解析阶（为零且非极点），本周没有做。本周的计数桥接只用到共轭，不依赖这一项。

## 二、计数桥接（审核第三节的两个细节）

Week01 计数函数是正虚部 \(N(T)=\sum_{0<\operatorname{Im}\rho\le T}m_\rho\)；Week02 的 `NontrivialZeroCountingBound C d` 是对 \(\lvert\operatorname{Im}\rho\rvert\le n\) 的任意有限片。本周把两者的转换写成定理，不再隐含换算。

| 对象 | 行 | 含义 |
|---|---|---|
| `PositiveZeroCountingBound C d` | 151 | **假设形状**：\(\forall n\in\mathbb N,\ N(n)\le C(n+1)^d\) |
| `zeroCountingFunction_mono` | 159 | \(N\) 单调 |
| `sum_le_zeroCountingFunction_of_pos` | 168 | 上半平面有限片 \(\le N(T)\) |
| `sum_le_zeroCountingFunction_of_neg` | 177 | 下半平面有限片经共轭单射到上半平面，权重不变，故 \(\le N(T)\) |
| `realAxisNontrivialZeros_finite`、`realAxisZeroWeight` | 137、141 | 实轴上的非平凡零点构成有限集，总重数记为 \(C_0\ge 0\) |
| `positiveZeroCountingBound_of_nontrivial` | 203 | 平凡方向：`NontrivialZeroCountingBound C d ⇒ PositiveZeroCountingBound C d` |
| `nontrivialZeroCountingBound_of_positive` | 214 | **桥接**：`PositiveZeroCountingBound C d ⇒ NontrivialZeroCountingBound (2C + C₀) d` |

证明：把有限片 \(u\) 按 \(\operatorname{Im}>0\)、\(<0\)、\(=0\) 三分。前两部分各 \(\le N(n)\le C(n+1)^d\)，第三部分 \(\le C_0\le C_0(n+1)^d\)。所以两种计数约定在常数意义下等价，次数不变。

经典上 \(\zeta\) 在 \((0,1)\) 内没有实零点，即 \(C_0=0\)；这一事实没有形式化，桥接也不需要它（只用了实轴零点集有限，由紧集与零点集离散得到）。

## 三、Riemann–von Mangoldt 的条件接口

```lean
def RiemannVonMangoldtStatement : Prop :=
  ∃ C : ℝ, ∀ T : ℝ, 2 ≤ T →
    |(zeroCountingFunction T : ℝ) -
        (T / (2 * π) * Real.log (T / (2 * π)) - T / (2 * π))| ≤ C * Real.log T
```

（`ZeroSymmetry.lean:258`。出处：Titchmarsh, *The Theory of the Riemann Zeta-Function*, Thm 9.4；Davenport, *Multiplicative Number Theory*, Ch. 15。）它是 `Prop`，不是 axiom；没有任何定理证明它。

| 条件定理 | 行 | 结论 |
|---|---|---|
| `zeroCountingFunction_le_of_rvm` | 265 | 单个 \(T\ge2\) 上：\(N(T)\le T^2+\lvert C\rvert T\)（用 \(\log x\le x-1\)、\(2\pi\ge1\)） |
| `positiveZeroCountingBound_of_riemannVonMangoldt` | 290 | RvM ⇒ `PositiveZeroCountingBound (4(1+|C|)) 2`；\(n<2\) 时用单调性归到 \(T=2\) |
| `nontrivialZeroCountingBound_of_riemannVonMangoldt` | 308 | RvM ⇒ `NontrivialZeroCountingBound C' 2`，\(C'\ge0\) |
| `nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt` | 317 | RvM ⇒ 对每个 Weil 测试函数，带重数配对和绝对收敛 |

于是 Week02 的条件定理现在挂在一个**有文献出处、形状标准**的假设上，而不是一个专门为证明设计的计数界上。Riemann–von Mangoldt 本身（需要辐角原理与 \(S(T)=O(\log T)\)）仍未形式化。

## 四、经典显式公式分项（`ATNP/Weil/ExplicitFormula.lean`）

### 选定的文献版本

只用一个版本：E. Bombieri, *Problems of the Millennium: The Riemann Hypothesis*（Clay Mathematics Institute, 2000）中的 Weil 显式公式。\(g\) 光滑、紧支于 \((0,\infty)\)，\(\hat g(s)=\int_0^\infty g(x)x^{s-1}\,dx\)（即本仓库的 `testMellin`）：

\[
\sum_\rho \hat g(\rho)
 = \hat g(0)+\hat g(1)
 -\sum_{n\ge1}\Lambda(n)\bigl(g(n)+n^{-1}g(n^{-1})\bigr)
 -(\log 4\pi+\gamma)\,g(1)
 -\int_1^\infty\Bigl(g(x)+x^{-1}g(x^{-1})-\tfrac{2}{x}g(1)\Bigr)\frac{dx}{x-x^{-1}},
\]

\(\sum_\rho\) 取非平凡零点、计重数，按 \(\lim_{T\to\infty}\sum_{\lvert\operatorname{Im}\rho\rvert\le T}\) 理解。公式是凭记忆转写的，**须对照原文复核**；本周用数值方法核对了符号与常数（第五节）。

### Lean 分项

| 项 | 定义（行） | 截断 | 已证 | 未证 / 条件 |
|---|---|---|---|---|
| 零点项 \(\sum m_\rho\hat g(\rho)\) | `zeroTerm` 177、`ZeroContribution` 190 | `zeroContributionTruncation g T`（182，\(\lvert\operatorname{Im}\rho\rvert\le T\)，有限集） | `rapidDecayOn_testMellin`（194，单因子一致衰减）；计数界下绝对收敛 `zeroContributionAbsConv_of_countingBound`（205）；截断 \(T\to\infty\) 收敛到 `ZeroContribution` `tendsto_zeroContributionTruncation`（218） | 计数界（RvM）未证 |
| 素数幂项 \(\sum\Lambda(n)(g(n)+n^{-1}g(1/n))\) | `primePowerTerm` 64、`PrimePowerContribution` 72 | `primePowerTruncation f N`（68） | **无条件**：\(n\) 充分大时项为零（`primePowerTerm_eventually_zero` 86，因 \(g\) 在 \([\varepsilon,M]\) 外为零），可和（103），等于有限截断（110），截断收敛（116） | — |
| Archimedean 项 \(-(\log4\pi+\gamma)g(1)-\int_1^\infty\cdots\) | `archimedeanConstant` 134、`archimedeanIntegrand` 138、`ArchimedeanContribution` 162 | `archimedeanTruncation g R`（166，\(\int_1^R\)） | 在 `ArchimedeanIntegrable g` 下 \(R\to\infty\) 收敛（`tendsto_archimedeanTruncation` 169）；分子在 \(x=1\) 为零（150） | **`ArchimedeanIntegrable g` 未证**（预期对每个测试函数成立：\(x=1\) 可去奇点，\(\infty\) 处 \(O(x^{-2})\)） |
| 极点项 \(\hat g(0)+\hat g(1)\) | `PoleCorrection` 128 | — | 定义 | — |
| 函数方程对称 | `mellinDual g(x)=x^{-1}g(x^{-1})` 56 | — | 素数幂项不变（75）、Archimedean 被积函数不变（141，\(x\ne0\)）、\(g^\sharp(1)=g(1)\)（58） | Mellin 侧 \(\widehat{g^\sharp}(s)=\hat g(1-s)\) 未写 |

### 公式本身

```lean
def explicitFormulaRHS g := PoleCorrection g - PrimePowerContribution g + ArchimedeanContribution g
def ExplicitFormulaStatement g : Prop :=
  ArchimedeanIntegrable g ∧ Tendsto (zeroContributionTruncation g) atTop (𝓝 (explicitFormulaRHS g))
```

（248 行。）**未证明，未假设，没有任何定理以它为结论。** 唯一相关的定理是

`explicitFormulaStatement_iff_of_countingBound`（255）：在计数界与 Archimedean 可积性下，`ExplicitFormulaStatement g ↔ ZeroContribution g = explicitFormulaRHS g`。

它只说明“截断极限”与“无序和”两种读法一致（极限唯一性），**不**说明任何一边成立。这正是审核要求的边界：条件绝对收敛不等于显式公式的零点项已经建立。

Lean 的 Bochner 积分与 `tsum` 在不可积 / 不可和时取 0，所以 `ArchimedeanContribution` 和 `ZeroContribution` 是全定义的，但只在相应条件下有数学意义。`ExplicitFormulaStatement` 把 `ArchimedeanIntegrable` 写进合取，避免这一陷阱。

## 五、归一化的数值核对（不是证明）

`scripts/explicit_formula_numeric_check.py`（纯 Python，无依赖；已接入 `verify_month03.sh`）。取对数高斯 \(g(x)=\exp(-(\log x-c)^2/(2\cdot0.12^2))\)，其 Mellin 变换有闭式；零点侧用前 15 个零点（\(\gamma\le65.11\)，经典数值），其余各项数值积分。

| 中心 | 检验重点 | 零点侧 | 右边 | 差 |
|---|---|---|---|---|
| \(x=2\) | 素数项 \(\Lambda(2)g(2)\) | \(-0.198235651712\) | \(-0.198235651735\) | \(2.3\times10^{-11}\) |
| \(x=1\) | 常数 \(\log4\pi+\gamma\)、积分核 | \(+0.174571042992\) | \(+0.174571092997\) | \(-5.0\times10^{-8}\) |
| \(x=1/2\) | \(n^{-1}g(1/n)\) 项 | \(-0.103314532198\) | \(-0.103314532205\) | \(7.6\times10^{-12}\) |

\(x=1\) 情形的 \(5\times10^{-8}\) 来自积分起点取 \(u=10^{-7}\)（被积函数在 \(x=1\) 附近约为 \(0.5\)）。第一次运行时积分上限取 \(e^8\)，出现 \(6.7\times10^{-4}\) 的偏差，恰为丢掉的尾项 \(\int_{e^8}^\infty 2x^{-2}dx=2e^{-8}\)；延长上限后消失。这组核对支持转写的符号与常数正确，但测试函数不是紧支的，零点侧只用有限个零点且假设它们在临界线上（仅数值，Lean 中没有这一假设），所以它**不是**证明，也不替代对原文的核对。

## 六、文献 — 定理依赖表

| 文献结果 | 本仓库对象 | 状态 |
|---|---|---|
| \(\zeta(\bar s)=\overline{\zeta(s)}\) | Mathlib `riemannZeta_conj` | Mathlib 已证 |
| 函数方程 \(\zeta(1-s)=2(2\pi)^{-s}\Gamma(s)\cos(\pi s/2)\zeta(s)\) | Mathlib `riemannZeta_one_sub` | Mathlib 已证 |
| 零点重数共轭不变 | `zeroMultiplicity_conj` | 本周已证 |
| 零点重数 \(\rho\mapsto1-\rho\) 不变 | — | 未证 |
| 正 / 绝对虚部计数等价 | `nontrivialZeroCountingBound_of_positive`、`positiveZeroCountingBound_of_nontrivial` | 本周已证 |
| Riemann–von Mangoldt（Titchmarsh 9.4） | `RiemannVonMangoldtStatement` | **假设**，未证 |
| RvM ⇒ 多项式计数界 | `positiveZeroCountingBound_of_riemannVonMangoldt` | 本周已证 |
| 测试函数 Mellin 一致垂直衰减 | `exists_uniform_vertical_decay_bound`（Month 02） | 已证 |
| \(\Lambda\) 与素数幂项有限 | Mathlib `ArithmeticFunction.vonMangoldt`；`primePowerTerm_eventually_zero` | 本周已证 |
| Euler 常数 \(\gamma\) | Mathlib `Real.eulerMascheroniConstant` | Mathlib 定义 |
| Archimedean 积分收敛 | `ArchimedeanIntegrable` | **开放**，未证 |
| Weil 显式公式（Bombieri 2000） | `ExplicitFormulaStatement` | **未证** |
| Weil 正性 ⇔ RH | — | 未涉及 |

## 七、数学边界

- 共轭对称、重数不变、计数桥接、RvM ⇒ 计数界：已证明（标准三公理）。
- Riemann–von Mangoldt 公式本身：未形式化，只作为显式假设出现在定理参数中。
- 非平凡零点和绝对收敛：仍是**条件**定理（条件现在可以是 RvM）。
- 显式公式：只有分项、截断与收敛接口；`ExplicitFormulaStatement` 未证明。条件绝对收敛不建立零点项。
- RH 没有被证明；Weil 正性没有被证明；没有把 \(Q_W=\lVert Vg\rVert^2\) 当作已证。

## 八、未完成与下一步（Week 04 建议）

| 项目 | 优先级 |
|---|---|
| 证明 `ArchimedeanIntegrable g`（\(x=1\) 处用 \(g\) 的 \(C^1\) 性质，\(\infty\) 处 \(O(x^{-2})\)） | P1 |
| Mellin 侧 \(\widehat{g^\sharp}(s)=\hat g(1-s)\)，把 FE 对称从被积函数推到极点项 | P2 |
| 重数在 \(\rho\mapsto1-\rho\) 下不变 | P2 |
| 对照 Bombieri 原文逐项复核转写（符号、\(\log4\pi+\gamma\)、积分核） | P1（文献） |
| Riemann–von Mangoldt 形式化可行性评估（辐角原理、\(S(T)\)） | P2（研究） |

## 九、构建与公理

- `scripts/verify_month03.sh` 全部通过：根导入第 13–16 行；`lake build` 成功（7533 个作业）；`lake env lean ATNP.lean` 成功；`#print axioms` 覆盖 Week 01–03 共 39 个声明，全部只依赖 `propext`、`Classical.choice`、`Quot.sound`；数值核对 OK。
- 脚本修复：Lean 会把过长的 `#print axioms` 输出折行，原脚本逐行计数会误判；现在先压平再计数。
- 无 `sorry`，无新增 axiom。`RiemannVonMangoldtStatement`、`PositiveZeroCountingBound`、`NontrivialZeroCountingBound`、`ArchimedeanIntegrable`、`ExplicitFormulaStatement` 都是 `Prop` 定义，只以定理参数或结论的形式出现。

日志：`Audit/logs/month03_week03_build_axioms.md`（含对应 commit 与 CI 运行）。
