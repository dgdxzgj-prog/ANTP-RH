# 主线 B 第 1 周：现有 Weil 显式公式与测试函数的盘点

第九个月主线 B（Weil 正性，25%）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §7.1。日期 2026-12-20。本周只做文档盘点，不新建 Lean 模块，不修改 `ATNP/Weil/*`。

**本月问题。** 能否在一个严格限定的测试函数空间内，把显式公式转化为可验证的核正性或有限 Gram 矩阵正性？完整 Weil 正性等价于 RH（V2.0 §10.3），不是本月目标。

---

## 1. 模块清单与依赖

| 模块（月份） | 主要对象 | 已证 | 未证 / 条件 |
|---|---|---|---|
| `ATNP/Weil/TestFunctions.lean`（第二月） | `WeilTestFunction`：Mathlib `TestFunction`，\((0,\infty)\) 上紧支撑 \(C^\infty\)，值在 \(\mathbb C\)；载体 `ℝ → ℂ`，\((-\infty,0]\) 上为 0 | 存在非零实例（支撑在 \([1/4,7/4]\) 的 bump） | — |
| `MellinTransform.lean`（第二月） | `testMellin g s = ∫_0^∞ t^{s-1} g(t) dt` | 绝对收敛、线性、整函数、对数坐标拉回、固定 \(\sigma\) 与紧带上的一致竖直衰减 | — |
| `QuadraticForm.lean`（第二月） | `RealFunctional`（任意 `WeilTestFunction → ℝ`）、`HermitianSesquilinearForm`、`zeroPairTerm G ρ = G(ρ)·conj G(1-conj ρ)`、`ZeroSumCandidate` | 结构定义；零形式 | 「候选」不是经典 Weil 形式 |
| `ZeroSum.lean`（第三月） | 零点重数 `zeroMultiplicity`（解析阶）、有限高度截断、`N(T)` 草稿 | 非平凡零点有限截断有限 | \(N(T)=O(T\log T)\) 未证 |
| `ZeroSumConvergence.lean`（第三月） | `WeightedCountingBound`、`RapidDecayOn` | 抽象层：计数界 + 衰减 ⇒ 加权和绝对收敛 | ζ 层：`NontrivialZeroCountingBound` 未证 |
| `ZeroSymmetry.lean`（第三月） | 共轭对称、计数桥、`RiemannVonMangoldtStatement` | \(\rho\mapsto\bar\rho\) 保持零点与重数；两种计数界等价 | \(\rho\mapsto1-\rho\) 的重数不变未证；RvM 未证（P11） |
| `ExplicitFormula.lean`（第三月） | Bombieri 规范下的显式公式各项：`ZeroContribution`、`PoleCorrection = ĝ(0)+ĝ(1)`、`PrimePowerContribution = ∑ Λ(n)(g(n)+n^{-1}g(1/n))`、`ArchimedeanContribution`、`explicitFormulaRHS`、`mellinDual` | 素数项有限支撑（无条件）；阿基米德项可积（无条件）；极点项、素数项、阿基米德被积函数在 `mellinDual` 下不变 | `ExplicitFormulaStatement` 未证（P6） |
| `WeilQuadraticForm.lean`（第三月） | `weilPairingSumTruncated T g = ∑_{|Im ρ|≤T} m_ρ G(ρ) conj G(1-conj ρ)`，其实部 `weilQuadraticFormTruncated`；极限 `weilQuadraticForm` | 二次齐性 \(Q(cg)=|c|^2Q(g)\)；配对项共轭对称；计数界下截断收敛 | 正性未证；与素数侧相等未证；实值性依赖未证的重数对称 |
| `Positivity.lean`、`HilbertRepresentation.lean`（第二月） | `IsPositive Q`、范数平方表示接口 | 有表示 ⇒ 正 | 对 Weil 形式的表示存在性未证 |

依赖：`ExplicitFormula` 导入 `ZeroSymmetry`，因而闭包含 \(\zeta\)（零点侧）。素数侧与阿基米德侧的定义本身只用 `vonMangoldt`、`mellin` 与实积分。

## 2. 各项的定义域、收敛条件与共轭对称

| 项 | 定义域 | 收敛 | 对称 |
|---|---|---|---|
| 零点项 \(\sum_\rho\hat g(\rho)\) | 非平凡零点（按重数），对称截断 \(|\mathrm{Im}\rho|\le T\) | 绝对收敛**条件化**于计数界（RvM） | \(\rho\mapsto\bar\rho\)（已证）；\(\rho\mapsto1-\rho\) 的重数（未证） |
| 极点项 \(\hat g(0)+\hat g(1)\) | 全体 `WeilTestFunction` | 无问题 | `mellinDual` 不变（已证） |
| 素数项 \(\sum\Lambda(n)(g(n)+n^{-1}g(n^{-1}))\) | 全体 | **有限和**（紧支撑） | `mellinDual` 不变（已证） |
| 阿基米德项 \(-(\log4\pi+\gamma)g(1)-\int_1^\infty\cdots\) | 全体 | 无条件可积（已证） | 被积函数 `mellinDual` 不变（已证） |

## 3. 两个结构性观察（决定第 2 周的方向）

**观察 1：零点侧的逐项平方正性依赖 RH。** `weilQuadraticForm g = Re ∑_ρ m_ρ G(ρ) conj G(1-conj ρ)`。若 RH 成立，\(1-\bar\rho=\rho\)，每项为 \(m_\rho|G(\rho)|^2\ge0\)，得到直接正性。所以**目前的逐项平方正性论证依赖 RH**；按计划 §7.1 验收第 5 条，它不能作为 RH 的独立证据。不依赖 RH 的其他零点侧正性论证（零点配对、整体求和或其他恒等变形）尚未排除，但本项目没有建立任何一条。（第 1 周审核修订：原文「任何从零点侧出发的正性论证都会把 RH 带进来」过强。）**本项目现有的不依赖 RH 的候选路线是在显式公式右侧（极点、素数、阿基米德）证明**，而两侧相等本身是未证的 `ExplicitFormulaStatement`（P6）。因此第 2–4 周的受限正性结果，如果在右侧证明，就只是关于右侧泛函的定理；把它说成「零点侧正」须以 `ExplicitFormulaStatement` 为显式前提。

**观察 2：现有右侧是关于 \(g\) 的线性泛函，Weil 二次型需要卷积。** 经典 Weil 二次型是 \(W(g*\tilde g)\)，其中 \(\tilde g(x)=x^{-1}\overline{g(x^{-1})}\)、\(*\) 是 \((0,\infty)\) 上的乘法卷积，且 \(\widehat{g*\tilde g}(s)=\hat g(s)\overline{\hat g(1-\bar s)}\)（文献，未核对规范）。本项目**没有**定义乘法卷积，也没有证明 `WeilTestFunction` 对它封闭。第 2 周须先补这一层（定义与 Mellin 乘法公式），否则「Weil 二次型在受限空间上的严格定义」（验收第 2 条）无从谈起。现有 `weilQuadraticForm` 是零点侧的定义，不能直接替代。

## 4. 第 2 周候选的受限测试函数族

**小支撑族。** 取 \(\mathrm{supp}\,g\subset(a,b)\)，\(b/a<2\)。则 \(g*\tilde g\) 的支撑在 \((a/b,b/a)\subset(1/2,2)\)，素数项中 \(n\ge2\) 的 \(g*\tilde g(n)\) 与 \(n^{-1}g*\tilde g(n^{-1})\) 都为 0：右侧只剩极点项与阿基米德项。于是在这个族上，Weil 二次型变成「极点 + 阿基米德」的二次型，与素数无关。

- 文献中有小支撑时 Weil 泛函正性的结果（Yoshida 1992；Bombieri 2000 的讨论），**确切陈述**——支撑长度的界、是否需要 \(\hat g(0)=\hat g(1)=0\) 之类的附加条件——**未核对**，第 2 周先核对原文再决定。
- 这一族的意义有限：它恰好避开了素数，因而不含素数信息，也不推出 RH。按验收第 5 条，这样的结果不依赖 RH，但也不接近 RH；须写明它与完整 Weil 正性的逻辑距离（第 4 周）。

**有限维 Gram 族。** 取有限个测试函数 \(g_1,\dots,g_k\)，Gram 矩阵 \(M_{ij}=W(g_i*\tilde g_j)\)。验收第 4 条要求矩阵元素与 Weil 二次型的等式；在观察 2 补齐之前不能写。

## 5. 本周结论

- 本项目已有显式公式右侧三项的无条件定义与收敛，零点侧条件化于计数界，两侧相等未证。
- 主线 B 的受限正性若要不依赖 RH，必须在右侧证明；第 2 周的前置工作是乘法卷积与 \(\widehat{g*\tilde g}\) 公式。
- 候选受限族：小支撑（避开素数项），待核对文献陈述。

不声称：Weil 正性；显式公式；RH。RH 未由本项目证明。

新开放问题：**P55**（`WeilTestFunction` 的乘法卷积 \(g*\tilde g\) 与 Mellin 乘法公式；Weil 二次型 \(W(g*\tilde g)\) 的右侧定义）。
