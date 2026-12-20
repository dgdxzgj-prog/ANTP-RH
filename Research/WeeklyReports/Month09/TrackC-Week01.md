# 主线 C 第 1 周：已有算子的盘点（作用空间、定义域、稠密性、闭性）

第九个月主线 C（阿代尔算子与谱理论，15%）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §7.2。日期 2026-12-20。只做文档盘点，不新建 Lean 模块，不修改冻结模块（第四至第六个月的 `ATNP/Physics/*` 均在 `scripts/Month07Final.sha256` 中）。素数散射（R19）继续暂停。

主线 C 与 Gate C（Frobenius / Dwork 局部整除，主线 A 的验收）是两回事（计划 C14）。

---

## 1. 算子清单

| 算子 | 模块 :: 声明 | Hilbert 空间 | 定义域 | 稠密 | 闭 | 有界 |
|---|---|---|---|---|---|---|
| 算术 Hamiltonian \(H\varepsilon_n=(\log n)\varepsilon_n\) | `ATNP/Physics/ArithmeticSelfAdjoint.lean :: bcHam`（`multOp arithEnergy`） | \(\ell^2(\mathbb N_{>0})\)（`L2PNat`） | 最大定义域 `multDomain`：\(\{f:(\log n\,f_n)\in\ell^2\}\) | **是**（`dense_multDomain`） | **是**（自伴 ⇒ 闭；`isSelfAdjoint_bcHam`） | 否 |
| 一般乘法算子 \(f\mapsto(w_nf_n)\)，\(w\) 实 | `ArithmeticSelfAdjoint.lean :: multOp` | 同上 | `multDomain w` | 是 | 是（自伴，`isSelfAdjoint_multOp`） | 当且仅当 \(w\) 有界（未单独陈述） |
| 截断 Hamiltonian \(\mathrm{diag}(\log1,\dots,\log N)\) | `ArithmeticHamiltonian.lean :: truncEnergy` | \(\mathbb C^N\) | 全空间 | — | — | 是（矩阵） |
| 对角酉群 \(U_t\varepsilon_n=n^{it}\varepsilon_n\) | `ArithmeticHamiltonian.lean :: diagUnitary`；`ArithmeticSelfAdjoint.lean :: bcUnitaryGroup` | \(\ell^2(\mathbb N_{>0})\) | 全空间 | — | — | 是（酉） |
| \(U_t\) 的生成元 | `StoneGenerator.lean :: generator`，实例 `bcUnitaryGroup.generator` | 同上 | \(\{v:(U_tv-v)/t\text{ 收敛}\}\) | **是**（等于 \(-H\)，`generator_bcUnitaryGroup`） | 是 | 否 |
| 平移群 / 伸缩群的生成元 | `StoneGenerator.lean :: translationGroup`、`dilationGroup` | \(L^2(\mathbb R)\)、\(L^2((0,\infty),dx/x)\) | 同上（抽象） | **未证**（`StoneGeneratorStatement dilationGroup` 开放） | 未证 | 否 |
| 预解式 \((H-i)^{-1}\) | `ArithmeticResolvent.lean :: bcResolvent` | \(\ell^2(\mathbb N_{>0})\) | 全空间 | — | — | 是，\(\le1\)；**紧**（`isCompactOperator_bcResolvent`） |
| Bost–Connes 生成元 \(e(r)\)、\(\mu_n\) | `BostConnesAlgebra.lean`、`BostConnesDynamics.lean` | \(\ell^2(\mathbb N_{>0})\)（正则表示） | 全空间 | — | — | 是 |
| 局部 / 素数 / 全局散射算子 | `LocalScattering.lean`、`PrimeScattering.lean`、`GlobalScattering.lean` | — | — | — | — | 第六个月暂停（R19），本月不审计 |

## 2. 本周对验收问题 1、2 的回答

**问题 1（作用空间）。** 唯一已具体指定、并作为算术 Hamiltonian 研究的无界算子是 \(\ell^2(\mathbb N_{>0})\) 上的 \(H=\log n\)。一般乘法算子 `multOp w` 在权函数 \(w\) 无界时也是无界算子，但它是参数化的定义，不是一个具体指定的算子。（第 1 周审核修订：原文「唯一已构造的无界算子」与表中 `multOp` 冲突。）\(L^2(\mathbb R)\) 与 \(L^2((0,\infty),dx/x)\) 上的平移、伸缩群只有群本身与生成元的抽象定义，生成元的定义域没有刻画。

**问题 2（定义域、稠密性）。** \(H\) 的最大定义域稠密，\(H\) 自伴，因而闭。平移、伸缩生成元：对称（`generator_isFormalAdjoint`），稠密与自伴**未证**。

（问题 3–5 按计划在第 2–4 周回答。本周的初步记录：问题 3——\(H\) 自伴已证，平移/伸缩生成元只证了对称；问题 4——\(H\) 在 \(i\) 处的预解式紧，谱、离散谱、重数未形式化；问题 5 见 §3。）

## 3. 关于问题 5 的初步观察（不作结论）

\(H\) 的特征值恰为 \(\{\log n:n\ge1\}\)（`hasEigenvalue_bcHam_iff`），\(\mathrm{tr}\,e^{-\beta H}=\sum n^{-\beta}=\zeta(\beta)\)（\(\beta>1\)，实轴）。素数信息在这里是**构造时输入的**：\(\log n=\sum_pv_p(n)\log p\)，特征值就是素数对数的非负整组合。按计划 §7.2 的重启条件第一条（「构造不预先输入局部素数因子」），\(H\) 不是合格候选。

**\(Z(\beta)=\mathrm{tr}\,e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。** \(H\) 的谱是实的（自伴），但这与 \(\zeta\) 非平凡零点无关：\(\zeta\) 的零点不是 \(H\) 的谱，也不由 \(H\) 的谱以任何已证方式决定。

## 4. 第 2 周计划

对称、自伴、本质自伴的区分：逐个算子列出「形式对称」（`IsFormalAdjoint`）与「自伴」（`IsSelfAdjoint`）的已证状态；平移生成元的本质自伴性在 Mathlib v4.37.0 中能否证明（需要 Sobolev 空间 \(H^1(\mathbb R)\) 的刻画，开放问题已登记）只做评估。

不声称：谱与 \(\zeta\) 零点的联系；RH。RH 未由本项目证明。
