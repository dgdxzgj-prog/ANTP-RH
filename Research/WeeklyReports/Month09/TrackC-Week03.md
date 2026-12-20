# 主线 C 第 3 周：预解式紧性、热半群迹类与 \(\zeta(\beta)\)

第九个月主线 C（阿代尔算子与谱理论，15%）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §7.2。日期 2026-12-20。只做文档审计，不新建 Lean 模块，不修改冻结模块（`ATNP/Physics/*` 在 `scripts/Month07Final.sha256` 中）。**不提出新的谱联系。**

按第 2 周审核意见，严格区分三个问题，**不把热半群的迹类性质推广到预解式**：

1. \(H\) 的预解式是否紧；
2. \(e^{-\beta H}\) 何时是迹类；
3. 它的迹是否等于 \(\zeta(\beta)\)。

对象：\(\ell^2(\mathbb N_{>0})\) 上的 \(H=\)`bcHam`\(=\)`multOp arithEnergy`，\(He_n=(\log n)\,e_n\)（`ATNP/Physics/BostConnes.lean :: arithEnergy`，`ATNP/Physics/ArithmeticSelfAdjoint.lean :: isSelfAdjoint_bcHam`）。\(H\) 是对角算子，以下全部由对角元决定。

---

## 1. 问题 1：预解式紧，但不是 Hilbert–Schmidt，更不是迹类

| 结论 | 依据 |
|---|---|
| \(R=(H-i)^{-1}\) 是有界对角算子，对角元 \((\log n-i)^{-1}\)，\(\|R\|\le1\) | Lean：`ATNP/Physics/ArithmeticResolvent.lean :: resolventCoeff`、`norm_resolventCoeff_le`、`bcResolvent` |
| \(R\) 确是 \(H-i\) 的逆（两侧） | Lean：`ArithmeticResolvent.lean :: bcHam_bcResolvent`、`bcResolvent_bcHam` |
| **\(R\) 紧** | Lean：`ArithmeticResolvent.lean :: isCompactOperator_bcResolvent`（有限截断 `isCompactOperator_diagOp_trunc` 在算子范数下逼近，`norm_bcResolvent_sub_trunc_le`）。原因：\(|\log n-i|^{-1}\to0\) |
| \(R\) **不是** Hilbert–Schmidt | 手写：奇异值 \(s_n=|\log n-i|^{-1}=(1+\log^2n)^{-1/2}\)；\(\sum_ns_n^2=\sum_n\frac1{1+\log^2n}=\infty\)（\(1+\log^2n=o(n)\)，故项最终大于 \(1/n\)） |
| \(R\) **不是**迹类 | 手写：迹类 ⇒ Hilbert–Schmidt；或直接 \(\sum s_n=\infty\) |
| 一切 \(R^k\)（\(k\ge1\)）都不是迹类 | 手写：\(\sum_n(1+\log^2n)^{-k/2}=\infty\)，因为 \((1+\log^2n)^{k/2}=o(n)\)，项最终大于 \(1/n\) |

所以 \(H\) 有**紧预解式**（离散谱 \(\{\log n\}\)，每个特征值重数 1，只在 \(+\infty\) 聚集），但预解式的任何幂都不是迹类。这与 Schatten 类的「谱计数函数增长」一致：特征值 \(\le\Lambda\) 的个数 \(N(\Lambda)=\lfloor e^\Lambda\rfloor\) 指数增长。

## 2. 问题 2：\(e^{-\beta H}\) 何时是迹类

\(e^{-\beta H}\) 是对角算子，对角元 \(n^{-\beta}\)（\(\beta\in\mathbb R\)；\(\beta\ge0\) 时有界）。

| \(\beta\) | 结论 | 依据（手写，标准） |
|---|---|---|
| \(\beta<0\) | 无界，不是有界算子 | \(n^{-\beta}\to\infty\) |
| \(\beta=0\) | 恒等算子，有界，不紧 | — |
| \(0<\beta\le\tfrac12\) | 紧，不是 Hilbert–Schmidt | \(n^{-\beta}\to0\)；\(\sum n^{-2\beta}=\infty\) |
| \(\tfrac12<\beta\le1\) | Hilbert–Schmidt，不是迹类 | \(\sum n^{-2\beta}<\infty\)，\(\sum n^{-\beta}=\infty\) |
| \(\beta>1\) | **迹类** | 正对角算子是迹类 ⇔ 对角元可和；\(\sum n^{-\beta}<\infty\) |

Lean 中的对应：可和性 `ATNP/Physics/BostConnesDynamics.lean :: summable_rpow_neg`（\(\beta>1\)）；`bcPartition β := ∑' n, n^(-β)`。**Mathlib v4.37.0 没有迹类算子的定义**（无 `TraceClass`、无 Schatten 理想），所以「\(e^{-\beta H}\) 是迹类」在本项目中**没有 Lean 陈述**；Lean 只有「对角元可和」与有限截断上的矩阵迹（`ATNP/Physics/ArithmeticHamiltonian.lean :: trace_exp_neg_smul_truncEnergy`、`ATNP/Physics/BostConnesTruncation.lean :: truncState_eq_trace`）。

**不要混淆问题 1 与问题 2.** 预解式紧（问题 1）对**一切** \(\beta>0\) 给出 \(e^{-\beta H}\) 紧，但迹类只在 \(\beta>1\)；反过来，\(\beta>1\) 时 \(e^{-\beta H}\) 迹类，**不**蕴含预解式迹类（§1：预解式的任何幂都不是迹类）。二者分别由 \(n^{-\beta}\) 与 \((1+\log^2n)^{-1/2}\) 的可和性决定，增长尺度不同（幂函数对对数）。

## 3. 问题 3：迹是否等于 \(\zeta(\beta)\)

| 结论 | 依据 |
|---|---|
| \(\beta>1\) 时 \(\operatorname{tr}e^{-\beta H}=\sum_{n\ge1}n^{-\beta}=\zeta(\beta)\) | 手写：迹类对角算子的迹 = 对角元之和。数值等式的 Lean 部分：`ATNP/Physics/BostConnesZeta.lean :: ofReal_bcPartition_eq_riemannZeta`（`bcPartition β = ζ(β)`，\(\beta>1\)）；`ArithmeticHamiltonian.lean :: tendsto_partitionFn_riemannZeta`（截断配分函数 \(\to\zeta(\beta)\)） |
| \(\beta\le1\) | 不是迹类，迹无定义；\(\zeta(\beta)\) 的解析延拓值（如 \(\zeta(0)=-\tfrac12\)）**不是**任何迹 |
| 复 \(\beta\) | \(\mathrm{Re}\,\beta>1\) 时 \(e^{-\beta H}\) 迹类、迹为 \(\zeta(\beta)\)（手写）；临界带内不是迹类 |

**警告（固定表述）.** \(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。\(H\) 的谱是 \(\{\log n\}\)，在构造时就输入了；\(\zeta\) 的非平凡零点位于临界带内，那里 \(e^{-\beta H}\) 根本不是迹类，配分函数等式不能延拓成关于零点的谱陈述。本周没有、也不提出任何「谱 = 零点」的联系。

## 4. 结论

- 问题 1：预解式紧（Lean），不是 Hilbert–Schmidt、不是迹类（手写）。
- 问题 2：\(e^{-\beta H}\) 迹类当且仅当 \(\beta>1\)（手写；Mathlib 无迹类定义，Lean 只有可和性）。
- 问题 3：\(\beta>1\) 时迹为 \(\zeta(\beta)\)（数值部分 Lean，迹的解释手写）；\(\beta\le1\) 无迹。
- 三者互不蕴含；热半群的迹类性质没有推广到预解式。

不声称：新的谱联系；RH。RH 未由本项目证明。
