# Month 04 · Week 03：强连续性与 Stone 定理准备

状态：**独立审核 A−，通过并冻结**（<https://chatgpt.com/s/t_6b24de0a3170819180c83d5e68994b1a>）。审核意见（\(D(H)=H^1\) 单列、自伴需要 \(D(H^*)=D(H)\)、函数演算单列为缺口）与对审核正文「\(H\subseteq H^*\) 已证」的更正，在 [`Week04.md`](Week04.md) §5 处理；本文件正文不改。  
实际执行日期：2026-12-18（计划窗口 2027-03-05 – 03-11，**提前启动**）。  
任务单：[`Research/MonthlyPlans/Month04_Week03.md`](../../MonthlyPlans/Month04_Week03.md)（依据月计划第 3 周与 Week02 审核 <https://chatgpt.com/s/t_6b24d74aeec8819190b58a357314f345> 附带的任务单）。  
本周只研究实数模型（\(\mathbb R\) 与 \(\mathbb R_{>0}\)）。没有阿代尔类空间上的强连续性；**没有**证明生成元稠定或自伴；与 RH、Weil 正性、显式公式无直接推论。

## 证据绑定

| 项 | 值 |
|---|---|
| 代码提交 | `f0c467511f5bde210a22adc51ceb3803802137a7` |
| CI | [run 50244497096](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50244497096)：success，`headSha` = `f0c467511f5bde210a22adc51ceb3803802137a7`；`Root module, sources, and axiom audit (Month 03)` 与 `(Month 04)` 两步均 success |
| 构建日志 | [`Week03-verify.log`](Week03-verify.log)：在 `f0c4675` 的干净工作树上运行 `./scripts/verify_month04.sh` 的完整输出（首行打印该 SHA） |

`verify_month04.sh` 通过：`scripts/Month04Axioms.lean` **列出的** 77 个声明（W1 23 + W2 29 + W3 25）全部只依赖 `[propext, Classical.choice, Quot.sound]`。这是对脚本所列声明的检查，不是全仓库所有定理的传递依赖审计。`verify_month03.sh` 回归通过。

## 1. 核心定理：整个 \(L^2\) 上的强连续性

\[
\forall\varphi\in L^2(\mathbb R,du):\ \lim_{t\to0}\|T_t\varphi-\varphi\|_2=0,\qquad
\forall f\in L^2(\mathbb R_{>0},dx/x):\ \lim_{t\to0}\|U_tf-f\|_2=0 .
\]
实际证明的是更强的 \(t\mapsto T_t\varphi\)、\(t\mapsto U_tf\) 在**每一点**连续。全部为无条件 Lean 定理，作用在类型 `L2line`、`L2mult` 的**任意**元素上。

| 声明 | 内容 | 任务 |
|---|---|---|
| `ATNP/Physics/StrongContinuity.lean :: shiftMap` | \(t\mapsto(u\mapsto u-t)\)，作为 \(\mathbb R\to C(\mathbb R,\mathbb R)\) 的连续映射 | T1 |
| `ATNP/Physics/StrongContinuity.lean :: continuous_translation_apply` | \(t\mapsto T_t\varphi\) 连续，全部 \(\varphi\in L^2(\mathbb R)\) | **T1** |
| `ATNP/Physics/StrongContinuity.lean :: tendsto_translation_sub_zero` | \(\|T_t\varphi-\varphi\|\to0\) | T1 |
| `ATNP/Physics/StrongContinuity.lean :: expCoord_logCoord_dilation` | \(U_tf=V^{-1}(T_t(Vf))\) | T2 |
| `ATNP/Physics/StrongContinuity.lean :: continuous_dilation_apply` | \(t\mapsto U_tf\) 连续，全部 \(f\in L^2(dx/x)\) | **T2** |
| `ATNP/Physics/StrongContinuity.lean :: tendsto_dilation_sub_zero` | \(\|U_tf-f\|\to0\) | **T2** |
| `ATNP/Physics/StrongContinuity.lean :: continuous_dilationUnitary_apply` | 同上，对 W2 的 `dilationUnitary` | T2 |
| `ATNP/Physics/StrongContinuity.lean :: multHaar_Ioo_zero_eq_top`、`not_isLocallyFiniteMeasure_multHaar` | \(dx/x\) 在 \(0\) 附近质量无穷，不是 \(\mathbb R\) 上的局部有限测度 | **T3** |

### 1.1 所用 Mathlib 定理与全部前提

唯一的分析输入是 `MeasureTheory.Lp.compMeasurePreserving_continuous`（文件 `Mathlib/MeasureTheory/Function/LpSpace/ContinuousCompMeasurePreserving.lean`），经同文件的 `Continuous.compMeasurePreservingLp` 调用。它的陈述：设 `X`、`Y` 为带 Borel σ-代数的 R₁ 拓扑空间，`μ` 满足 `InnerRegularCompactLTTop`，`ν` 局部有限，`1 ≤ p < ∞`；则
\[
(g,\sigma)\ \mapsto\ g\circ\sigma\quad\text{在}\quad L^p(\nu)\times\{\sigma\in C(X,Y):\ \sigma\text{ 把 }\mu\text{ 推到 }\nu\}
\]
上联合连续。它的证明是「简单函数在 \(L^p\) 中稠密（`Lp.simpleFunc.dense`）+ 每个 \(g\mapsto g\circ\sigma\) 是 1-Lipschitz（`Lp.isometry_compMeasurePreserving`）」，即审核建议的「稠密 + 等距」路线，已在 Mathlib 内部完成。

本周取 \(X=Y=\mathbb R\)、\(\mu=\nu=\) Lebesgue、\(p=2\)。前提逐条由实例满足（`#synth` 实测）：

| 前提 | 满足方式 |
|---|---|
| `R1Space ℝ`、`BorelSpace ℝ` | `instR1Space`、`Real.borelSpace` |
| `volume.InnerRegularCompactLTTop` | `Measure.Regular.instInnerRegularCompactLTTop` ← `Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure` |
| `IsLocallyFiniteMeasure volume` | `Real.locallyFinite_volume` |
| `p = 2 ≠ ∞`、`Fact (1 ≤ 2)` | `ENNReal.ofNat_ne_top`；实例 |
| 每个 \(\sigma_t(u)=u-t\) 保测 | `MeasureTheory.measurePreserving_sub_right` |
| \(t\mapsto\sigma_t\) 在 \(C(\mathbb R,\mathbb R)\)（紧开拓扑）中连续 | `shiftMap := ContinuousMap.curry …`，连续性由类型给出 |

**没有**「先对连续紧支撑函数证明，再写成对全部 \(L^2\) 成立」的步骤：结论直接来自对整个 \(L^p\) 陈述的 Mathlib 定理。连续紧支撑函数的稠密性定理（`MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le`、`Lp.boundedContinuousFunction_dense`）已调研并记下全部假设，但本路线不需要。

### 1.2 为什么不直接对 \(dx/x\) 使用（T3）

前提 `IsLocallyFiniteMeasure ν` 对 \(\nu=\texttt{multHaar}\) **不成立**，而且在 Lean 中证明了这一点：\(\texttt{multHaar}((0,\varepsilon))=\mathrm{vol}((-\infty,\log\varepsilon))=\infty\)（`multHaar_Ioo_zero_eq_top`），而 \(0\) 的每个邻域都含某个 \((0,\varepsilon)\)（`not_isLocallyFiniteMeasure_multHaar`）。所以按审核建议的路线：先在 \(L^2(\mathbb R,du)\) 上证明平移群强连续，再经 W2 的 `logCoordEquiv` 搬回。具体地，\(U_tf=V^{-1}(T_t(Vf))\)（由 `logCoord_dilation` 与 `expCoord_logCoord` 推出），\(V^{-1}\)（`expCoord`）是连续线性等距，复合保持连续。

## 2. Stone 定理准备（T4）

### 2.1 三层

| 层 | 内容 | 状态 |
|---|---|---|
| A | 强连续一参数幺正群 | **已证**：`ATNP/Physics/StoneGenerator.lean :: translationGroup`、`dilationGroup`，字段全部由已证定理填充 |
| B | Stone 定理的来源、前提、Mathlib 缺口 | **审计完成**：Mathlib 无 Stone 定理（§2.4）；结论写成**未证** `Prop` `StoneGeneratorStatement` |
| C | 具体生成元 | **部分**：`LinearPMap` 生成元已定义，对称已证；稠定、自伴、与 \(-i\,d/du\) 的等同**未证** |

B 层接口没有被当作 C 层的证明：没有任何定理无条件地得出 `StoneGeneratorStatement`；`verify_month04.sh` 新增一项检查，若出现以 `dilationGroup.StoneGeneratorStatement` 或 `translationGroup.StoneGeneratorStatement` 为结论的定理即失败。

### 2.2 已证声明

| 声明 | 内容 |
|---|---|
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup` | 有界算子族 \(U_t\)：\(U_0=I\)、\(U_{t+s}=U_tU_s\)、\(\langle U_tv,w\rangle=\langle v,U_{-t}w\rangle\)、\(t\mapsto U_tv\) 连续 |
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.norm_map` | 由上述性质推出 \(\|U_tv\|=\|v\|\) |
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.domain` | \(D(H)=\{v:\ (U_tv-v)/t\text{ 当 }t\to0,\ t\ne0\text{ 时收敛}\}\)，`Submodule ℂ E` |
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.generator` | \(H:E\to_{\ell.}E\)（`LinearPMap`），\(Hv=i\lim(U_tv-v)/t\) |
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.tendsto_diffQuot_generator` | 差商 \(\to-iHv\)：符号与 \(U_t=e^{-itH}\) 一致 |
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.generator_eq_of_tendsto` | 差商 \(\to w\) 蕴含 \(v\in D(H)\)、\(Hv=iw\) |
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.generator_isFormalAdjoint` | **对称**：\(\langle Hv,w\rangle=\langle v,Hw\rangle\)，\(v,w\in D(H)\) |
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.generator_trivial` | Check：\(U_t=I\) 的生成元在全空间上为 \(0\) |
| `ATNP/Physics/StoneGenerator.lean :: inner_translation`、`inner_dilation_neg` | \(T_t^*=T_{-t}\)、\(U_t^*=U_{-t}\)（内积形式） |
| `ATNP/Physics/StoneGenerator.lean :: dilationGroup_generator_isFormalAdjoint`、`translationGroup_generator_isFormalAdjoint` | 缩放 / 平移群生成元对称 |
| `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.generator_isClosed_of_stone` | **条件**：**若** `StoneGeneratorStatement U`，则 \(H\) 闭 |

### 2.3 形式生成元与自伴生成元的区别

- **形式生成元** \(-i\,d/du\)：只是微分表达式。本周没有证明 \(C_c^\infty(\mathbb R)\subseteq D(H)\) 或在其上 \(H\varphi=-i\varphi'\)，也没有证明 \(D(H)=H^1(\mathbb R)\)（P19）。按审核要求，**不**把它称为自伴算子。
- **生成元** `translationGroup.generator`：定义域按差商收敛精确定义的 `LinearPMap`，已证对称。对称 ≠ 自伴：自伴还需要 \(D(H^*)=D(H)\)，而 Mathlib 的 `LinearPMap.adjoint` 在定义域不稠密时取垃圾值 \(0\)，稠密性本周未证。
- **自伴生成元**：Stone 定理的结论，`StoneGeneratorStatement`，**开放**（P18）。

### 2.4 Mathlib 缺口（实测）

在 Mathlib 源码中检索 `StronglyContinuous`、`C0Semigroup`、`infinitesimal generator`、`Stone's theorem`、`OneParameter`：无命中。Mathlib `v4.37.0` 没有强连续半群 / 酉群的生成元理论，也没有无界自伴算子的函数演算，因此 \(U_t=e^{-itH}\) 连陈述都无法写出，本周不写。可用的是 `LinearPMap.adjoint`、`LinearPMap.IsFormalAdjoint`、`IsFormalAdjoint.le_adjoint`（要求定义域稠密）、`IsSelfAdjoint.isClosed`。本仓库的 `ATNP/Physics/UnitaryFlow.lean` 只处理有限维矩阵（生成元有界），与本周无界生成元不重复。

完整清单（名称、文件、全部假设）见 [`Research/AdelicPrep/Month04_MathlibSurvey.md`](../../AdelicPrep/Month04_MathlibSurvey.md) §5；数学说明见 [`Research/Definitions/Month04_AdelicDynamics.md`](../../Definitions/Month04_AdelicDynamics.md) §3。

## 3. Week02 审核修订（T5）

依据 Week02 审核 <https://chatgpt.com/s/t_6b24d74aeec8819190b58a357314f345>（A−，无 P0）。只改措辞，不改定理与评级。

| 优先级 | 审核项 | 修订位置 |
|---|---|---|
| P1 | `exists_padic_addHaar` 的「任意 Borel 可测结构」过宽 | `Week02.md` §2、`Month04_AdelicDynamics.md` §2.5：改为「对给定拓扑，在与之兼容的 `MeasurableSpace`、`BorelSpace` 实例下」 |
| P1 | `norm_dilation` 易被读成逐点绝对值不变 | `Week02.md` §2：写明 \(L^2(dx/x)\) 范数保持 |
| P2 | `logCoordEquiv` 称为酉同构 | `Week02.md` §2：复 Hilbert 空间之间的满射线性等距同构，因而是酉算子 |
| — | 公理审计范围 | `Week02.md` 证据段与 §4、本周报：限定为脚本列出的声明 |

修订记录见 `Week02.md` §10。

## 4. 编译与公理

- `lake build` 成功；`StrongContinuity.lean`、`StoneGenerator.lean` 独立编译成功，无警告。
- 根模块 `ATNP.lean` 新增 `import ATNP.Physics.StrongContinuity`、`import ATNP.Physics.StoneGenerator`，`lake env lean ATNP.lean` 成功。
- `scripts/Month04Axioms.lean` 新增 25 条 `#print axioms`，合计 77 条，全部三项标准公理；脚本核对条数一致。范围只限这 77 个列出的声明。
- `scripts/Month04MathlibSurvey.lean` 新增 15 个 W3 名称的 `#check`。
- 无 `sorry`，无 `axiom`。`StoneGeneratorStatement` 是 `def … : Prop`，不是公理。

## 5. 开放问题

| 编号 | 问题 | 状态 |
|---|---|---|
| P8 | Stone 定理 | Mathlib 缺口已审计；本仓库有生成元与对称性；结论为未证 `Prop` |
| P13 | 阿代尔缩放动力学 | 实数模型的强连续性已证；生成元对称；自伴未证 |
| P18（新） | 缩放 / 平移群生成元稠定、自伴 | 未证。候选路线：抽象（\(\frac1s\int_0^sU_rv\,dr\) 证稠密，再证 \(D(H^*)\subseteq D(H)\)）或具体（Plancherel 化为乘 \(2\pi\xi\)） |
| P19（新） | 生成元与 \(-i\,d/du\) 的等同、\(D(H)=H^1\) | 未证 |

## 6. 失败尝试与原因

| 尝试 | 结果 | 原因 / 处理 |
|---|---|---|
| 直接对 `multHaar` 用 `Continuous.compMeasurePreservingLp` | 前提不满足 | `multHaar` 不是局部有限测度；在 Lean 中证明了这一点（`not_isLocallyFiniteMeasure_multHaar`），改走对数坐标 |
| `diffQuot_add` 用 `simp only [map_add]` | 未展开 `U.op t (v + w)` | 改为 `rw [(U.op t).map_add]` |
| 用 `simpa` 把差商的线性性代入 `Tendsto` | `diffQuot` 未展开，类型不匹配 | 先 `rw [show U.diffQuot (v + w) = … from funext …]` |
| `inner_smul_real_left` 处理 \(\mathbb R\)-数乘 | 未生效 | 用 `← Complex.coe_smul` 转成 \(\mathbb C\)-数乘，再用 `inner_smul_left`、`Complex.conj_ofReal` |
| 子类型写 `v.2` | lint 警告「Numeric projections are disallowed」 | 改为 `v.prop` |

## 7. 第 4 周入口（不自动启动）

月计划第 4 周：Mellin 在 \(\operatorname{Re}s=0\) 上等于对数坐标 Fourier 变换；缩放 ↔ 相位乘法；临界线扭转 \(x^{1/2}\)；阿代尔作用分层；月末审计。P18 的路线 (b)（Plancherel）与第 4 周的 Mellin–Fourier 桥接共用工具，可在审核同意后并入。**本周到此停止，等待独立审核。**
