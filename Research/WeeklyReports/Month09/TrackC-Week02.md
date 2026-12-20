# 主线 C 第 2 周：形式对称、自伴与本质自伴的区分

第九个月主线 C（阿代尔算子与谱理论，15%）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §7.2。日期 2026-12-20。只做文档审计，不新建 Lean 模块，不修改冻结模块（`ATNP/Physics/*` 在 `scripts/Month07Final.sha256` 中）。素数散射（R19）继续暂停。**不提出新的谱联系。**

---

## 1. 三个概念与 Mathlib v4.37.0 的对应

| 概念 | 数学定义（稠密定义域 \(D(T)\) 上的线性算子 \(T\)） | Mathlib v4.37.0 |
|---|---|---|
| 形式对称 | \(\langle Tu,v\rangle=\langle u,Tv\rangle\)，\(u,v\in D(T)\)；等价于 \(T\subset T^*\) | `LinearPMap.IsFormalAdjoint T T` |
| 自伴 | \(T=T^*\)（含定义域相等） | `IsSelfAdjoint T`（`LinearPMap` 上的 star 结构，\(T^*=\)`T†`） |
| 本质自伴 | \(T\) 可闭，且闭包 \(\overline T\) 自伴；等价于 \(T^*\) 自伴 | **没有定义**。有 `LinearPMap.IsClosable`、`LinearPMap.closure`，可写成 `T.IsClosable ∧ IsSelfAdjoint T.closure`，本项目未写 |

**两个 Mathlib 陷阱（写在这里防止误读）。**

1. `LinearPMap.adjoint` 在定义域**不稠密**时定义为 0。所以「`IsSelfAdjoint T`」只有与 `Dense T.domain` 一起才有通常含义；本项目凡引用自伴处都同时有稠密性定理（如 `dense_multDomain`），或者像 `StoneGeneratorStatement` 那样把稠密写进陈述。
2. 形式对称不蕴含自伴：\(T\subset T^*\) 可以真包含。下面 §3 给出本项目自己的算子上的例子。

## 2. 逐个算子

| 算子 | 形式对称 | 自伴 | 本质自伴 | 依据（`文件 :: 声明`） |
|---|---|---|---|---|
| 乘法算子 `multOp w`（\(w\) 实，最大定义域） | 已证 | **已证** | 是（自伴 ⇒ 闭 ⇒ 闭包为自身） | `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multOp_isFormalAdjoint`、`multOp_adjoint`、`isSelfAdjoint_multOp`、`dense_multDomain` |
| 算术 Hamiltonian \(H=\)`bcHam`\(=\)`multOp arithEnergy` | 已证 | **已证** | 是 | `ArithmeticSelfAdjoint.lean :: isSelfAdjoint_bcHam` |
| \(H\) 限制在有限支撑序列上的 \(H_0\) | 是（手写） | **否**（手写） | **是**（手写） | §3；未形式化 |
| 酉群 `bcUnitaryGroup` 的生成元 | 已证 | **已证**（等于 \(-H\)） | 是 | `ArithmeticSelfAdjoint.lean :: generator_bcUnitaryGroup`（`= -bcHam`）、`stoneGeneratorStatement_bcUnitaryGroup` |
| 平移群生成元（\(L^2(\mathbb R)\)，\((T_t\varphi)(u)=\varphi(u-t)\)） | 已证 | **未证** | **未证** | `ATNP/Physics/StoneGenerator.lean :: translationGroup_generator_isFormalAdjoint`；`StoneGeneratorStatement translationGroup` 开放 |
| 伸缩群生成元（\(L^2((0,\infty),dx/x)\)，\((U_tf)(x)=f(e^{-t}x)\)） | 已证 | **未证** | **未证** | `StoneGenerator.lean :: dilationGroup_generator_isFormalAdjoint`；`StoneGeneratorStatement dilationGroup` 开放 |
| 一般强连续酉群的生成元 | 已证 | 未证（开放接口） | 未证 | `StoneGenerator.lean :: generator_isFormalAdjoint`、`StoneGeneratorStatement`（`Dense ∧ IsSelfAdjoint`，是 `def … : Prop`，不是公理）；条件化闭性 `generator_isClosed_of_stone` |
| 截断 Hamiltonian `truncEnergy`（\(\mathbb C^N\) 上对角实矩阵） | 是 | 是（有限维 Hermitian） | — | `ArithmeticHamiltonian.lean :: truncEnergy`；Hermitian 性是对角实矩阵的直接事实，本表不另引声明 |
| 预解式 `bcResolvent` \(=(H-i)^{-1}\) | **否** | **否**（正规，不自伴） | — | `ArithmeticResolvent.lean :: bcResolvent`；伴随为 \((H+i)^{-1}\)（对角系数取共轭，手写） |
| 对角酉 `diagUnitary`、Bost–Connes 生成元 \(e(r)\)、\(\mu_n\) | 一般否 | 一般否（酉或等距，非自伴） | — | `BostConnesAlgebra.lean`、`BostConnesDynamics.lean`；本表只记录它们是有界、处处定义的，未在 Lean 中讨论对称性 |

**有界算子的说明。** 有界、处处定义的算子上，形式对称 ⇔ 自伴（Hellinger–Toeplitz 的平凡方向：定义域都是全空间），本质自伴也与自伴重合。所以三者的区分只对无界算子（`multOp`、`bcHam`、平移 / 伸缩生成元）有内容。

## 3. 本项目算子上的区分实例（手写，未形式化）

**\(H_0\) 对称但不自伴。** 令 \(c_{00}\subset\ell^2(\mathbb N_{>0})\) 为有限支撑序列，\(H_0=H|_{c_{00}}\)。

- 对称：\(\langle H_0u,v\rangle=\sum_n\log n\,u_n\bar v_n=\langle u,H_0v\rangle\)。
- 不自伴：\(H_0^*\supset H\)（\(H\) 自伴且 \(H_0\subset H\) ⇒ \(H=H^*\subset H_0^*\)）；取 \(f_n=1/n\)，则 \(\sum(\log n)^2/n^2<\infty\)，\(f\in D(H)\subset D(H_0^*)\) 但 \(f\notin c_{00}=D(H_0)\)，所以 \(D(H_0)\ne D(H_0^*)\)。
- 本质自伴：对 \(f\in D(H)\)，截断 \(P_Nf\in c_{00}\)，\(P_Nf\to f\)，\(H_0P_Nf=P_NHf\to Hf\)。所以 \(H_0\) 的图的闭包包含 \(H\) 的图；又 \(H\) 闭且 \(H_0\subset H\)，得 \(\overline{H_0}=H\)，自伴。

这个例子说明：「在一个稠密的好子空间上对称」只给出形式对称；要得到自伴，必须找到**正确的定义域**（这里是最大定义域 `multDomain`），或证明闭包自伴。第五个月证明 `isSelfAdjoint_multOp` 时用的正是最大定义域。

## 4. 平移与伸缩生成元：为什么停在形式对称

形式上，按 `StoneGenerator.lean` 的约定 \(Hv=i\lim_{t\to0}(U_tv-v)/t\)（即 \(U_t=e^{-itH}\)）：

- 平移：\(\frac{d}{dt}\varphi(u-t)|_{t=0}=-\varphi'(u)\)，生成元形式上为 \(-i\,d/du\)，自然定义域是 Sobolev 空间 \(H^1(\mathbb R)\)；
- 伸缩：\(\frac{d}{dt}f(e^{-t}x)|_{t=0}=-xf'(x)\)，生成元形式上为 \(-i\,x\,d/dx\)；经 \(x=e^u\) 酉等价于平移情形。

要证明 `StoneGeneratorStatement`（稠密 + 自伴），有两条路线，都不在本周范围：

1. **一般 Stone 定理。** 对 \(v\in E\) 用向量值积分 \(\int_0^\infty e^{-s}U_sv\,ds\) 构造定义域中的元素，证明稠密，再证 \(\mathrm{ran}(H\pm i)=E\)。需要 Bochner 积分与强连续性的配合（P8 Stone 定理；稠密与自伴本身是 **P18**）。
2. **具体 Fourier 刻画。** 平移生成元经 Fourier 变换成为乘法算子 \(\xi\mapsto\xi\)，可借用 `isSelfAdjoint_multOp` 的思路；但需要 \(L^2(\mathbb R)\) 上的 Plancherel 酉算子，并要先把抽象生成元与 \(-i\,d/du\)（定义域 \(H^1(\mathbb R)\)）等同，这是 **P19**；Mathlib v4.37.0 的现有工具与本项目接口之间的差距本周未评估完。

在 P18、P19 解决之前，不把 \(-i\,d/du\) 或 \(-i\,x\,d/dx\) 称为（自伴的）生成元；\(U_t=e^{-itH}\) 只作为符号约定（P20）。

## 5. 本周对验收问题 3 的回答

**问题 3（能否证明对称、自伴或本质自伴）。**

- 自伴（因而本质自伴）：`multOp w`（\(w\) 实）、`bcHam`、`bcUnitaryGroup` 的生成元——**已在 Lean 中证明**。
- 只有形式对称：平移、伸缩生成元，以及一般强连续酉群的生成元——稠密与自伴**未证**（P18；与 \(-i\,d/du\) 的等同是 P19）。
- 对称不自伴而本质自伴：\(H_0=H|_{c_{00}}\)——手写，未形式化，作为区分三个概念的实例。
- 有界算子（截断、预解式、Bost–Connes）：三者区分无内容；预解式正规而不自伴。

（问题 4 紧性、预解式、迹类在第 3 周；问题 5 在第 4 周。）

## 6. 不声称

自伴性只说明谱是实的。\(H\) 的谱是 \(\{\log n\}\)，素数信息由构造输入（第 1 周 §3），不满足素数散射重启条件第一条。本周没有新的谱联系，也不推测 \(\zeta\) 零点与任何算子谱的关系。

**\(Z(\beta)=\mathrm{tr}\,e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。** 不声称 RH、Weil 正性或「谱 = 零点」。RH 未由本项目证明。
