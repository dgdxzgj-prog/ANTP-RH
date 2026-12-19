# 第八个月第 3 周周报：非临界零点与素数超额（\(K=\mathbb Q\)）

**日期。**

- 实际执行日期：2026-12-19。
- 原计划周期：2027-07-03 至 2027-07-09（第八个月 2027-06-19 至 2027-07-18）。
- 本周属提前启动；第 4 周是否同步提前，由用户另行决定。
- Git 提交时间为实际执行时间，不代表计划周期。

依据：第 2 周独立审核 A−、有条件通过（[`Audit/Month08_Week02.md`](../../../Audit/Month08_Week02.md)）；用户指示「请根据评审结果并结合第八个月的计划启动第三周的研发」。  
任务单：[`Research/MonthlyPlans/Month08_Week03.md`](../../MonthlyPlans/Month08_Week03.md)。数学材料：[`Research/External/OpenAIMath/PrimeExcess.md`](../../External/OpenAIMath/PrimeExcess.md)。  
状态：**独立审核 B+，有条件通过**（工程与形式化通过；核心解析命题有条件通过；归档 [`Audit/Month08_Week03.md`](../../../Audit/Month08_Week03.md)）。审核指出：§3.3 的正密度引理是对单变量 \(T\) 的平均，而命题 E 需要固定 \(T\)、对伸缩参数 \(u\) 的正密度，量词方向不对齐，**原命题 E 的证明不成立**。第 4 周开始时已在 `PrimeExcess.md` §2.4、§3 中撤回原命题 E，改为对固定 \(T\) 的 \(u\) 变量论证（命题 E′），见第 4 周周报。下文 §3.3 保留原文，不再代表当前结论。原状态：等待用户审核。

## 1. 交付

| 任务 | 交付 |
|---|---|
| 审核归档 | [`Audit/Month08_Week02.md`](../../../Audit/Month08_Week02.md) |
| 审核四.1 有限维定义域（先于第 3 周） | `ATNP/Tensor/ArithmeticTensorSpectrum.lean` 修订；哈希清单 `scripts/Month08Week02.sha256` |
| W08-09 / 10 / 11 数学材料 | [`PrimeExcess.md`](../../External/OpenAIMath/PrimeExcess.md) |
| W08-12 Lean | `ATNP/NumberTheory/PrimeExcess.lean`（根导入 `ATNP.lean` 已加） |
| 工程 | `scripts/verify_month08.sh`、`scripts/Month08Axioms.lean`、`scripts/Month08AxiomsAll.lean`、`scripts/Month08DependencyAudit.lean`（张量层与数论层分别审计）；独立 worktree 日志 `Week03-verify.log` |
| 台账 | `Research/OpenProblems.md` P41–P46；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` |

## 2. 审核条件的落实

| 审核要求 | 落实 |
|---|---|
| 四.1：`tensorRank` 显式要求 `[Finite α] [Finite β] [Finite γ]`；`flatRank₁/₂/₃` 同样检查 | 四个定义都加了三个 `Finite` 参数，相关定理补上对应参数。模块文档和 `TensorSpectrum.md` 写明「有限模型」的适用范围。修订后的文件记入 `scripts/Month08Week02.sha256`，`verify_month08.sh` 检查该哈希 |
| 四.2：乘法性、直和可加保留在 P37；展平秩不称谱点；不开发边界秩、渐近秩、量子泛函 | P37 记入审核意见；本周没有新的张量代码 |
| 六：先回答「\(\beta>\tfrac12\) 在什么明确条件下给出可用的素数超额」 | `PrimeExcess.md` 先写，Lean 后写；Lean 只放不依赖显式公式的初等步骤与一个未证 `Prop` |
| 六：不把「存在非临界零点产生振荡项」写成「已经得到正素数超额」 | `PrimeExcess.md` 每条结论标注「Lean 已证 / 手写证明 / 手写草图 / 文献，未核对 / 外部声称 / 条件化」；Lean 中没有任何定理无条件地断言素数超额 |
| 三：审计边界 | 见 §8：本周的构建、公理与 CI 成功是本项目自己的工程证据，不是审核者独立重跑的结果 |

## 3. 主要结论

**结论一句话**：一个 \(\tfrac12<\beta_0<1\) 的零点 \(\rho_0\) 在**频繁意义**下给出 \(\psi(x)-x\ge c\,x^{\beta_0}\)（Landau–Ingham，文献，未核对）；外部张量构造需要的是**每个大尺度上、正比例伸缩参数上**的超额，本项目只给出了它的机制和一个**条件化**命题，没有证明。

### 3.1 审核六的五项检查

| 检查 | 回答 | 依据与状态 |
|---|---|---|
| 1. 零点贡献是否有稳定的正向下界 | **逐点没有**。一对共轭零点贡献 \(-\frac{2x^\beta}{\lvert\rho\rvert}\cos(\gamma\log x-\arg\rho)\)，在 \(\log x\) 上一半时间为负。只有「正密度集合上的正下界」 | `PrimeExcess.md` §2.1（手写）、§3.3（手写证明） |
| 2. 其他零点是否抵消 | 在给定 \(x\) 上无法排除。Landau 型定理绕开逐点抵消，但只给「无穷多个 \(x\)」；Gaussian 光滑把有效零点压到有限支配族，族内抵消只能在正密度集合上排除，且需通用性条件 H2 | §2.2、§2.4 |
| 3. 是否需要平滑与区间平均 | **需要**。方差 \(\propto\log X\) 的 Gaussian 光滑使支配族有限；对伸缩参数平均得到正密度 | §2.4、§3.3 |
| 4. 是否与外部权重一致 | 是。\(w(p)=\frac{p-1}{p^2}\log p\) 的 Dirichlet 级数 \(D(z)\) 在 \(\Re z>\tfrac12\) 上的极点恰为 \(z=1\)（留数 1）与 \(\zeta\) 的零点（留数 \(-m_\rho\)）；\(\zeta\) 在 \((0,1)\) 无实零点，故外部「实极点留数和为 0」对 \(\mathbb Q\) 成立 | §1.3、§1.4（手写证明）；`mertensWeight_nonneg`、`mertensWeight_le`（Lean 已证） |
| 5. 参数增长速度 | 超额尺度 \(X^{E^*}\)，\(E^*\in(-\tfrac12,\Theta-1)\)（\(\Theta=\sup_\rho\Re\rho\)）；外部阈值 \(b/m=X^{-1/2+O(1/J)}\)，\(J\) 充分大时超额压过阈值。常数 \(c,E^*,\tau,\kappa,L_0\) 依赖零点配置，**不统一、不有效** | §3.4、§4 |

### 3.2 计划 §4.3 的验收问题

| 问题 | 回答 |
|---|---|
| 非临界零点能否导出所需超额 | 频繁意义下能（文献）；外部所需的逐尺度形式**未证明**，只有条件化命题 E |
| 需要何种平滑与区间 | Gaussian 光滑（方差 \(\propto\log X\)）加伸缩参数区间 \([0,L]\)，\(L_0\le L\le\delta\log X\) |
| 误差能否严格控制 | 条件化地能：误差 \(X^{-1/2+5\delta}\) 加支配族之外的零点贡献；后者需要零点计数的多项式界（P11，未证） |
| 参数与张量构造是否兼容 | 指数层面兼容（\(E^*>-\tfrac12\)）；常数不一致是主要代价 |
| 是否存在振荡障碍 | 存在：任何**指定**尺度或指定伸缩都可能是负超额；结论只能是「每个大尺度上，正比例的伸缩参数」 |

### 3.3 条件完整的命题（验收要求「至少一个」）

**命题 E**（`PrimeExcess.md` §3.2）。在 H1（Gaussian 光滑显式公式及尾部估计，P42）与 H2（支配三角多项式 \(P\not\equiv0\)，P43）下，若 \(\zeta(\rho_0)=0\)、\(\tfrac12<\beta_0<1\)，则存在 \(c>0\)、\(E^*\in(-\tfrac12,\Theta-1)\)（\(\Theta=\sup_\rho\Re\rho\)）、\(\delta_1,\kappa>0\)、\(L_0\)，使对一切充分大的 \(T=\log X\) 与 \(L_0\le L\le\delta T\)，满足 \(E(T,u)\ge\delta_1e^{E^*T}-R(T)\) 的 \(u\in[0,L]\) 的测度 \(\ge\kappa L\)。

证明分两部分：支配族的存在与指数（§2.4，手写草图，依赖 H1、H2）；正密度引理（§3.3，**手写证明**，估计对窗口起点一致）。这正是 Landau 型「无穷多个 \(x\)」与外部 `Selects`「每个充分大的尺度」之间的差别。

Lean 中的条件完整命题：`ATNP/NumberTheory/PrimeExcess.lean :: thetaOscillation_of_landau`（假设未证 `Prop` `LandauOscillationStatement`）。

## 4. Lean 结果

`ATNP/NumberTheory/PrimeExcess.lean`：数论层，只导入 `Mathlib.NumberTheory.Chebyshev`、`Mathlib.NumberTheory.LSeries.RiemannZeta`、`Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics`；没有 `axiom`、`sorry`、`native_decide`、`structure`、`class`；15 个声明，模块 16 个常量全部只依赖标准三公理；新模块零警告。

| 任务单 §3 必做 | 声明 | 状态 |
|---|---|---|
| 1. \(0\le w(p)\le\log p/p\) | `mertensWeight_nonneg`、`mertensWeight_le` | Lean 已证 |
| 2. 素数幂可忽略（\(\beta>\tfrac12\)） | `eventually_two_sqrt_mul_log_le`、`thetaExcess_of_psiExcess`、`thetaDeficit_of_psiDeficit` | Lean 已证（用 Mathlib `Chebyshev.psi_sub_theta_le`、`Chebyshev.theta_le_psi`、`isLittleO_log_rpow_atTop`） |
| 3. 频繁超额 ⇒ 非 \(O(x^\alpha)\) | `not_isBigO_of_frequently`、`not_isBigO_of_psiExcess`、`not_isBigO_of_thetaExcess` | Lean 已证 |
| 4. 条件化振荡 | `LandauOscillationStatement`（未证 `Prop`）、`thetaOscillation_of_landau` | **条件化** |

谓词 `PsiExcess`、`PsiDeficit`、`ThetaExcess`、`ThetaDeficit` 都是「频繁」（`∃ᶠ x in atTop`），不是「最终」，也不控制尺度。模块文档写明：本模块**不**无条件证明任何素数超额，外部所需的逐尺度超额**不**在此陈述。

## 5. 依赖层次

`scripts/Month08DependencyAudit.lean` 对张量层与数论层分别报告三层（数字来自本地运行）：

| 层 | 张量层（`ArithmeticTensorSpectrum`） | 数论层（`PrimeExcess`） |
|---|---|---|
| 文件导入层 | 3659 个模块；其他 `ATNP` 模块 0；L 级数 / ζ 模块 0（禁止） | 5080 个模块；其他 `ATNP` 模块 0；L 级数 / ζ 模块 7（允许） |
| 声明调用层（只沿类型与定义体） | 闭包 1688；禁用 0 | 闭包 4878；禁用 0 |
| 证明依赖层（再沿定理证明） | 闭包 15795；禁用 0 | 闭包 54179；禁用 0 |
| 证明依赖层中的 `ATNP` 模块 | 只有本模块 | 只有本模块 |
| 正向对照（证明依赖层） | `Matrix.rank_mul_le_left` 等六个，均在 | `Chebyshev.psi_sub_theta_le`、`Chebyshev.theta_le_psi`、`isLittleO_log_rpow_atTop`、`tendsto_rpow_atTop`、`riemannZeta`，均在 |

禁用项：张量层禁止 ζ / L 级数（名称与 Mathlib 模块）与其他一切 `ATNP` 模块（含数论层）；数论层禁止 `ATNP.Weil`、`ATNP.Physics`、`BostConnes*`、`ATNP.Tensor` 与更早月份的模块，允许 Mathlib 的 `riemannZeta`。两层互相独立。

条件化使用：证明依赖层含 `LandauOscillationStatement` 的常量恰为它本身与 `thetaOscillation_of_landau`（脚本检查，否则失败）。

三层是三个不同的闭包，文件导入层的闭包不称为证明闭包。外部材料本周只读了陈述（`Dirichlet.lean`、`Gaussian/Spec.lean`、`Select/Statement.lean`、`Round/Statement.lean`），没有做任何一层的依赖审计。

## 6. 状态等级

外部状态三级保持分开：

- **外部声明已读**：本周外部材料（`PrimeAnalytic`、`dLog`、`Gaussian.Explicit`、`Selects`、`Smoothed`）都只到这一级。
- **本项目机械核对**：本周无新增。
- **独立数学验证**：无。

本项目自己的结论另分「Lean 已证」「手写证明」「手写草图」「文献，未核对」「条件化」（`PrimeExcess.md` 开头）。手写证明有三项：\(D(z)\) 的极点结构（§1.3，依赖 \(\zeta'/\zeta\) 的延拓）、\(\zeta\) 在 \((0,1)\) 无实零点（§1.4）、正密度引理（§3.3）。

## 7. 验收（任务单 §4）

| 验收项 | 结果 |
|---|---|
| 审核四.1 先于第 3 周完成 | 完成（§2） |
| 计划 §4.3 五个问题与审核六五项检查逐条回答 | 完成（§3） |
| 至少一个条件完整的命题 | 命题 E（数学，条件 H1、H2）；`thetaOscillation_of_landau`（Lean，条件 `LandauOscillationStatement`） |
| `lake build` 通过；新模块零警告 | 完成（本地）。构建警告全部来自冻结模块 `ATNP/Physics/ArithmeticHamiltonian.lean` |
| 29 个冻结模块不变；第 2 周模块哈希一致 | `sha256sum -c scripts/Month07Final.sha256`、`scripts/Month08Week02.sha256` 通过 |
| 新声明只依赖标准三公理 | `Month08Axioms.lean` 86 个声明（第 2 周 71 + 第 3 周 15）；`Month08AxiomsAll.lean` 两模块 110 个常量，非标准公理 0 |
| 数论层闭包无 `ATNP.Weil`、`ATNP.Physics`、`BostConnes*`、`ATNP.Tensor`；张量层闭包无 ζ 与数论层 | 三层均为 0（§5） |
| Lean 中没有无条件的素数超额定理 | 是（§4；依赖审计的条件化检查） |
| verify 脚本在独立 worktree 上首行为 `commit: <sha>` | 完成：`Week03-verify.log` 首行 `commit: c584804…`，exit 0 |
| CI 成功 | [run 50500095257](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50500095257) success |
| 历史验证脚本（第三至七个月）仍通过 | 本地全部 exit 0 |

## 8. 审计边界

第 2 周审核者说明其核对的是公开周报、Lean 文件与验证日志，没有独立运行本项目的 Lean 环境。因此本周报及此前周报中的「构建成功」「公理只含标准三项」「CI success」都是**本项目自己的工程证据**（本地运行、独立 worktree 日志、GitHub Actions 记录），不是审核者亲自重跑的结果。

## 9. 没有做的内容

- Landau–Ingham 定理的证明与形式化（P41）。
- Gaussian 光滑显式公式与尾部估计（P42，依赖 P6、P11）；通用性条件 H2（P43）。
- 正密度引理的 Lean 证明（P44）。
- \(\neg\)RH ⇒ 存在 \(\tfrac12<\Re\rho<1\) 的零点；\(\zeta\) 无实零点的形式化（P45）。
- 外部带状超额对 \(\mathbb Q\) 的推导（P46）；一般数域。
- 第 2 周遗留：P37（乘法、直和可加）、P38–P40；按审核意见不开发边界秩、渐近秩或量子泛函。

## 10. 提交与 CI

- 代码提交 `c584804`；CI [run 50500095257](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50500095257) success（`headSha` 一致，第三至八个月六个验证步骤均 success）。
- 独立 worktree（检出 `c584804`，重建 ATNP）运行 `scripts/verify_month08.sh`，exit 0；日志 [`Week03-verify.log`](Week03-verify.log)，首行 `commit: c5848047e85f72bbffd0772cd17574397d310e1e`。
- 历史验证脚本 `verify_month03.sh`–`verify_month07.sh` 在本地全部 exit 0。
- 本节补记为只改文档的后续提交。

## 11. 不声称

- 不声称本项目证明了任何素数超额。「存在非临界零点产生振荡项」不等于「已经得到正素数超额」；Landau 型结论只是频繁意义、文献未核对、在 Lean 中为未证 `Prop`。
- 外部 `Selects`、`Gaussian.Explicit`、`Smoothed`、`RoundStatement` 等一律为「外部声称，本项目未复核」。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵；本周的超额与第七个月的 \(\Delta I\)、\(e\) 以及第 2 周的展平秩之间不假定任何映射。
- 不声称 RH、Weil 正性、显式公式或「谱 = 零点」，也不声称 Spec(H) 含 \(\zeta\) 零点信息。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

## 12. 自评

**A−（待用户审核）。**

做得好的方面：

- 审核条件（有限维定义域）先于本周工作完成，并有哈希锁定；
- 先回答「在什么条件下」再写 Lean；频繁超额、逐尺度超额、条件化命题三者明确分开；
- 正密度引理给出完整手写证明，说明了 Landau 型结论与外部 `Selects` 量词之间的差距如何弥合；
- 数论层与张量层分别做三层依赖审计，并机械检查未证 `Prop` 只被条件化使用。

不足：

- Landau 定理与 Gaussian 显式公式都未证，命题 E 依赖两个未证假设；
- 通用性条件 H2 本项目没有理解外部的处理方式；
- 常数不统一，后续张量构造能否容忍这一点尚未分析；
- 外部材料只到「外部声明已读」。

## 13. 下一步

**停止，等待用户审核本周报、任务单与 `PrimeExcess.md`。** 第 4 周（抽象增益比较与月末审计）是否启动、是否提前，由用户决定。

仍待用户决定的事项：

- 计划 §〇 C5：开放问题是否单列 `UnresolvedProblems.md`；本周续编 P41–P46。
- 第七个月月末最终验收。
- R20。
