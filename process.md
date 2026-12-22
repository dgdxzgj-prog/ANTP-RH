# ATNP-RH 研发过程

## 第 1 周完成结果

日期：2026-12-17。  
阶段：第 1 周基础设施与黎曼猜想命题形式化。第 2 周尚未开始。  
黎曼猜想没有被证明。`RHStatement` 只是命题。

### 完成情况

| 计划任务 | 结果 |
|---|---|
| 建立 Lean 4 + Mathlib 工程 | 完成。工程在当前仓库根目录，包名 `ATNP` |
| 固定工具链 | 完成。Lean `v4.37.0`，Mathlib `v4.37.0`（`b19a33db3379b26e9dd8e640ee93c4f0548fca0a`） |
| Mathlib 缓存与 `lake build` | 完成。缓存 9211 个文件已解开；`lake build` 成功，6615 个作业 |
| Cursor 项目规则 | 完成。`.cursor/rules/` 下有 `project.mdc`、`lean-proof.mdc`、`research.mdc` |
| 研究记录库 | 完成。`Research/`、`Audit/`、`PROJECT_STATUS.md`、`MATHEMATICAL_LEDGER.md`、`RESEARCH_LOG.md` |
| Lean 基础练习 | 完成。`ATNP/Basic/LeanBasics.lean` 已编译，内容是语言练习 |
| 形式化 RH 命题 | 完成。使用 Mathlib 的 `riemannZeta`，没有另造 zeta |
| 证明审计 | 完成。见 `Audit/Assumptions.md` |
| Git 初始提交 | 其后已完成。提交 `00574e4` 已推送到 `https://github.com/dgdxzgj-prog/ANTP-RH`（公开） |

接受的 Lean 文件中没有 `sorry`。本周没有修改 `lean-toolchain` 和 Mathlib 版本，也没有从源码重编 Mathlib。

### 环境

| 项目 | 值 |
|---|---|
| Lean | `4.37.0`，提交 `8ace68f13a4e75a6379035dc8cb6366221ca8c1d` |
| Lake | `5.0.0-src+8ace68f` |
| 工具链 | `leanprover/lean4:v4.37.0` |
| Mathlib | `v4.37.0`，修订 `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` |

`lake exe cache get` 的结果是缓存已经解开，没有新文件要下载。`RiemannZeta.olean` 存在。

`.github/workflows/lean_action_ci.yml` 来自官方 `lake new math` 模板。本周没有远程仓库，没有运行 GitHub Actions。

### 数学结果

Mathlib 的 `Mathlib/NumberTheory/LSeries/RiemannZeta.lean` 中已有这些对象，本周只引用、不重写：

- `riemannZeta`
- `RiemannHypothesis`
- `completedRiemannZeta`
- `completedRiemannZeta₀`
- `completedRiemannZeta_one_sub`
- `completedRiemannZeta₀_one_sub`
- `riemannZeta_one_sub`

研发方案中的 \(\xi\) 与 Mathlib 的 `completedRiemannZeta`（\(\Lambda\)）规范化不同。本周没有新写完成函数。

本仓库定义在 `ATNP/Basic/Definitions.lean`：

- `CriticalLine s`：`s.re = 1 / 2`。
- `NontrivialZero s`：`riemannZeta s = 0` 且 `0 < s.re < 1`。
- `RHStatement`：开临界带中的每个零点都在临界线上。

Mathlib 的 `RiemannHypothesis` 更宽：它要求每个零点在排除平凡零点 `-2(n+1)` 和 `s = 1` 之后，实部都等于 `1 / 2`。

### 已证明的定理

| 定理 | 结论 | 假设 | 审计 |
|---|---|---|---|
| `one_half_on_criticalLine` | 复数 `1 / 2` 在临界线上 | 无 | A |
| `mathlib_RH_implies_RHStatement` | Mathlib 的 `RiemannHypothesis` 推出 `RHStatement` | `RiemannHypothesis` | A |

第二条只说明强表述能推出临界带表述。它不证明这两个命题中的任何一个。

`#print axioms` 的结果：

```text
'ATNP.mathlib_RH_implies_RHStatement' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.one_half_on_criticalLine' depends on axioms: [propext, Classical.choice, Quot.sound]
```

没有 `sorryAx`，也没有项目自定义公理。

### 未完成的数学问题

- P1：`RHStatement` 推回 Mathlib 的 `RiemannHypothesis`。需要排除临界带外的非平凡零点。
- P2：\(\xi\) 与 `completedRiemannZeta`、`completedRiemannZeta₀` 的对应关系。
- P4：尚未阅读 `leanprover-community/riemann-hypothesis` 的源码。Alpöge–Claude 与 OpenAI 的形式化证明本周没有审计结论。

本周没有新增物理猜想，也没有把 \(Q_W(g)=\|\mathcal V g\|^2\) 写入猜想表。

### 证据文件

- 周报：`Research/WeeklyReports/Week01.md`
- 构建记录：`Audit/Verification.md`
- 审计：`Audit/Assumptions.md`、`Audit/Axioms.md`
- 定义与依赖：`Research/Definitions.md`、`Research/ProofDependencies.md`
- 账本与状态：`MATHEMATICAL_LEDGER.md`、`PROJECT_STATUS.md`、`RESEARCH_LOG.md`

### 下一步

第 2 周 Day 8：研究 zeta 的定义域，确认要引用的 Mathlib 定理全名，再开始 `ATNP/Analysis/ZetaBasics.lean`。

## 第一周收尾与第二周启动

日期：2026-12-17。第一周验收维持 **B**。没有改已编译的第一周证明，也没有改工具链。

收尾结果：

- Git：`master` 上没有提交。暂存 29 个文件。`user.name` 和 `user.email` 都未配置，所以没有提交，也没有编造身份。没有远程。
- CI：`lean_action_ci.yml` 没有写死版本，远程执行时会读 `lean-toolchain` 和 `lake-manifest.json`。本机没有 `act`，仓库没有远程，工作流没有运行。状态改为**未验收**。

ATNP-RH-002 已开始。`ATNP/Analysis/ZetaBasics.lean` 用 Mathlib 的半平面定理证明了 `RHStatement` 与 `RiemannHypothesis` 等价。当时的 `lake build` 成功，7495 个作业。黎曼猜想仍未证明。

## 第 2 周完成结果

日期：2026-12-17。第一周验收仍是 **B**。

`ATNP/Analysis/CompletedZeta.lean` 定义 `xi` 与 `Xi`，并证明开临界带中的函数方程和零点对应。`ZetaBasics.lean` 补上 Dirichlet 级数接口，以及 `riemannZeta_one_sub` 在开临界带可用。最终 `lake build` 成功，7497 个作业。没有 `sorry`。

五个问题的回答、Weil 显式公式的缺口，以及外部仓库只读到结构、没有编译，都写在 `Research/WeeklyReports/Week02.md`。Git 仍未提交，GitHub Actions 仍未验收。黎曼猜想没有被证明。

## 第二周审核补充

审核结论是有条件通过。随后补上 `classicalXi`，用 `Λ₀` 写出整函数，并证明它和逐点 `xi` 在 `s=0`、`s=1` 不相等。第一周等级仍是 B。Weil 显式公式改写到 `Research/WeilExplicitFormula.md`。

## 第 3 周

`ATNP/Physics/HilbertSpace.lean` 与 `UnitaryFlow.lean` 已编译。有限维 Hermitian 矩阵的特征值共轭不变，\(U(t)=\exp(-itH)\) 是范数连续的酉群。Mathlib 没有 Stone 定理。Berry–Keating 的定义域和本质自伴性未证明。当时 `lake build` 成功，7503 个作业。周报是 `Research/WeeklyReports/Week03.md`。

## 第三周审核补充

审核要求把特征值共轭、实谱和酉对角化分开，并核对内积约定与酉元成员关系。已加入 `hermitian_spectral_theorem`，它引用 Mathlib 的 `Matrix.IsHermitian.spectral_theorem`。Berry–Keating 仍是候选，Stone 定理仍缺失。整周等级维持 B。第一周等级维持 B。

## 第 4 周

测试函数使用 Mathlib 在 `(0, ∞)` 上的 `TestFunction`，变换使用 `mellin`。`ATNP/Weil/TestFunctions.lean`、`QuadraticForm.lean`、`Positivity.lean` 已编译。正性没有被证明。\(\mathcal V\) 的存在记为 C2。

三个有限网络实验在 `Experiments/FiniteNetworks/`。素数集合是 \(\{2,3,5\}\)，总维数 8。C3 与 C4 有反例。月度验收在 `Audit/Month01.md`。最终 `lake build` 成功，7513 个作业。Git 仍未提交，持续集成仍未验收。黎曼猜想没有被证明。

## 第四周审核修订

按审核意见把实值泛函和半双线性形式分开，写明范数平方表示的全称量词，并把 C3 的反例改成不依赖浮点阈值的证明。Weil 正性、显式公式和 \(\mathcal V\) 的等级改为 D。第四周整体仍是 B。`Audit/Month01.md` 的验收表已按这次证据更新。再次 `lake build` 成功，7513 个作业。

## 第一个月验收审核修订

对照 <https://chatgpt.com/s/t_6b2386cde3f4819188d55be2e5df470a>：月度总评 **B**，记为提前完成的阶段性验收；开发计划记录实际执行周期；CI 改为已触发但未成功验收；Create Release 失败原因写入 `Audit/Verification.md`；`Week04.md` 补上 Git 后续修订。Weil 行保持 D。黎曼猜想没有被证明。

## 第一月第二次修订与第二月计划

对照 <https://chatgpt.com/s/t_6b23898aabc481919870bb9e8fd8ebac> 纠正测试函数非空与拓扑状态，收紧公理审计范围表述，并冻结 `Audit/Month01.md`（仍为 B）。按 <https://chatgpt.com/s/t_6b238b1be9108191951addee2318e2bd> 写成 `第二个月开发计划.md`。`lake build` 仍成功（7513 jobs）。

## 第二个月第 1 周

对照 <https://chatgpt.com/s/t_6b238f4bed1c8191b7a180d6b20db7ec>：记为**提前完成**（2026-12-17，早于计划窗口 2026-12-21–12-27）。构造 `nonzeroWeilTestFunction`：中心 `1` 的实 bump，复值化后装入 `WeilTestFunction`。已证明非零、支集 ⊆ `[1/4,7/4]`。周报在 `Research/WeeklyReports/Month02/Week01.md`。等级 A 仅指本周核心任务，不代表第二个月整体为 A。审核证据为仓库报告，未独立复现。

## 第二个月第 2 周

按同一审核意见启动 Mellin 绝对收敛。源码 `ATNP/Weil/MellinTransform.lean`：先证支集正下界 ⇒ 被积函数连续紧支 ⇒ `MellinConvergent`；P0 验收定理 `testMellinConvergent_nonzeroWeilTestFunction`；P1 线性 `testMellin_linear`。全纯性未证。不声称 Weil 正性或 RH。周报在 `Research/WeeklyReports/Month02/Week02.md`。`lake build` 成功，7515 个作业。验收按后续审核冻结为 **A**。

## 第二个月第 3 周

对照 <https://chatgpt.com/s/t_6b2391c6f218819196f9c8d86a981b47> 修订主题：整性、垂直衰减、零点和审计。交付 `entire_testMellin`、`exists_vertical_decay_bound`、`ZeroSumCandidate`；审计写入 `WeilExplicitFormula.md`。不声称 Weil 正性或 RH。周报在 `Research/WeeklyReports/Month02/Week03.md`。`lake build` 成功，7517 个作业。

对照 <https://chatgpt.com/s/t_6b239fcab96c8191b39734b50337e043>：Week03 验收改为 **B+**；补源码定位与一致衰减 `exists_uniform_vertical_decay_bound`。第 4 周交付 `ATNP/Weil/HilbertRepresentation.lean` 与 `Month02/Week04.md`；月末 `Audit/Month02.md` 总评 **B+**。`lake build` 成功，7519 个作业。

## 第二个月冻结修订

对照 <https://chatgpt.com/s/t_6b23a6aa150481918f6ba5a89576f467>：确认 `ATNP.lean` 已导入 Mellin/Hilbert；删除 `ClassicalWeilQuadraticFormDefined := False`；修订 `Positivity.lean` 非空性注释；Week04 周综合改为 **B+**（接口 A）；`Audit/Month02.md` 按审计冻结为 **B+**。`lake build` 复验成功，7519 个作业。不声称 RH / Weil 正性 / \(Q_W\) 已建立。

对照 <https://chatgpt.com/s/t_6b23aa280d8c81918cab36ac9025cc11>：复审指出冻结记录与可见源码不一致。再次核对当前 master：恒假标记已删除、Positivity 注释已更新、根导入保留；本机复验写入 `Audit/logs/month02_freeze_reverify_summary.md`。月总评保持 **B+**，不升 A。

## 第二个月最终冻结一致性

对照 <https://chatgpt.com/s/t_6b23aca75454819181f32a84296bb4b0>：源码侧两项 P0 早已删除；问题在验收证据未绑定同一提交。现以唯一冻结快照重写 `Audit/Month02.md` 与 `Audit/logs/month02_freeze_reverify_summary.md`。月总评 **B+**，不升 A。

## 第三个月计划

对照 <https://chatgpt.com/s/t_6b23b1c448708191b530f175ed8ab906> 写成 `第三个月开发计划.md` 与 `Research/MonthlyPlans/Month03.md`。周期 2027-01-20 至 2027-02-18。主线：重数零点 → 绝对收敛 → 显式公式 → 正式 Weil 二次型候选；探索线仅阿代尔预备。不承诺 RH / 正性 / 表示存在。

## 第三个月第 1 周

提前启动（2026-12-17）。交付 `ATNP/Weil/ZeroSum.lean`：代数重数、非平凡高度截断有限性、草稿计数函数、有限加权零点和；审计写入 `Research/Definitions/Month03_WeilQuadraticForm.md` 与周报 `Month03/Week01.md`。禁止集合和冒充重数和、有限截断冒充无限收敛。`lake build` 7527 jobs。不声称 RH / 正性 / 无限绝对收敛。

审核 <https://chatgpt.com/s/t_6b2487b5fd0481919238c94db53283f3> 评 **B**。修订：补加权有限绝对可和与 `MultiplicityZeroSum`；根导入在 `8ba4ac8` 已存在（审核读到旧快照），补独立根编译；行号按 `81562bb` 更新。

## 第三个月第 2 周

提前启动（2026-12-18）。`ATNP/Weil/ZeroSumConvergence.lean`：抽象绝对收敛定理（不依赖 RH）、Mellin 配对两因子衰减、条件 zeta 桥接（前提 `NontrivialZeroCountingBound` 未证）。周报 `Month03/Week02.md`。`lake build` 7529 jobs。

审核 <https://chatgpt.com/s/t_6b248db21b5c8191ad92e442ca3996c1> 暂定 B。P0 查证为旧快照（`8ba4ac8`），`dc71c62` 源码完整；不改 Lean。新增验证脚本、CI 运行该脚本、干净克隆构建记录。复审 <https://chatgpt.com/s/t_6b249346cf808191953854818abbf2c1> 评 **B+**（P0 经用户确认为误会）。

## 第三个月第 3 周

提前启动（2026-12-18）。`ATNP/Weil/ZeroSymmetry.lean`：零点共轭对称与重数不变、正/负虚部计数桥接、Riemann–von Mangoldt 条件接口（未证 `Prop`）⇒ 计数界。`ATNP/Weil/ExplicitFormula.lean`：Bombieri (2000) 归一化的零点 / 素数幂 / Archimedean / 极点四项、截断与收敛接口；`ExplicitFormulaStatement` 未证。数值核对脚本 `scripts/explicit_formula_numeric_check.py`。周报 `Month03/Week03.md`。`lake build` 7533 jobs；39 个声明三项标准公理。

## 第三个月第 4 周与月末

提前启动（2026-12-18）。Week 03 审核评 **A−**。本周无条件证明 `archimedeanIntegrable` 与 `mellin_mellinDual`；新建 `ATNP/Weil/WeilQuadraticForm.lean`（正式 Weil 二次型候选、截断收敛与 Hilbert 接口连接）；交付探索线报告 `Research/AdelicPrep/Month03.md` 与月末验收 `Audit/Month03.md`。`lake build` 7535 jobs；57 个声明三项标准公理。

## 第四个月计划

对照 <https://chatgpt.com/s/t_6b24ba6b7858819198688109c9aa2958> 写成 `第四个月开发计划.md` 与 `Research/MonthlyPlans/Month04.md`。周期 2027-02-19 至 2027-03-20。主线：阿代尔动力学与自伴算子（\(p\)-进/阿代尔 → 测度与幺正缩放 → 强连续 → Stone 生成元 → Mellin–Fourier）。TauCeti 路线图只读参考。每周完成后停止等待审核。不承诺谱 = 零点 / Weil 正性 / RH。

## 第四个月第 1 周

提前启动（2026-12-18）。按 `Research/MonthlyPlans/Month04_Week01.md` 完成 T0–T10：`ATNP/Physics/Padic.lean`（\(p\)-进特化引理，经典乘积公式，路线 B 素因子分解）；`ATNP/Physics/Adeles.lean`（`AdeleRing ℤ ℚ` 别名、按素数取分量、受限性、Mathlib \(v\)-进绝对值与 Ostrowski \(p\)-进绝对值相等、`ℤ` 版本阿代尔范数乘积公式、`InfiniteAdeleRing ℚ ≃+* ℝ`、伊代尔类群别名）。新增 `scripts/verify_month04.sh`、`scripts/Month04Axioms.lean`、`scripts/Month04MathlibSurvey.lean`，CI 接入。文档：调研、依赖图、数学笔记 §1、周报。更正计划中不存在的名称 `LinearPMap.IsSelfAdjoint`。本周完成后停止，等待独立审核。

## 第四个月第 2 周

Week01 审核 <https://chatgpt.com/s/t_6b24d0dd3ea481919e0523e8b5fc03fe> 评 **A−**，通过。按审核附带任务单写 `Research/MonthlyPlans/Month04_Week02.md` 并执行（提前启动 2026-12-18）：`ATNP/Physics/AdelicMeasure.lean`（`multHaar = exp_* du`，等于 \(\mathbf 1_{x>0}dx/x\)，缩放不变；\(\mathbb Q_p\) Haar 测度存在于任意 Borel 结构下）；`ATNP/Physics/UnitaryDilation.lean`（`dilation`、`dilationEquiv`、`dilationUnitary`、`dilationHom`、`translation`、`logCoordEquiv`、`logCoord_dilation`）。审核补充项：`Adeles.lean` 注明范数来源；P14 写明非 Hausdorff 进入 Lean 前须澄清的四项；\(12/35\) 回归表做成 Lean `example`。新开放问题 P15–P17。本周完成后停止，等待审核。

## 第四个月第 3 周

Week02 审核 <https://chatgpt.com/s/t_6b24d74aeec8819190b58a357314f345> 评 **A−**，通过并冻结。按审核附带任务单写 `Research/MonthlyPlans/Month04_Week03.md` 并执行（提前启动 2026-12-18）：`ATNP/Physics/StrongContinuity.lean`（整个 \(L^2\) 上平移 / 缩放群强连续；\(dx/x\) 不局部有限）；`ATNP/Physics/StoneGenerator.lean`（强连续酉群接口、`LinearPMap` 生成元、对称性、未证 `StoneGeneratorStatement`）。Week02 周报按审核修订四处措辞。`verify_month04.sh` 新增 W3 导入、关键声明、逐模块编译，以及「`StoneGeneratorStatement` 未被无条件断言」检查。新开放问题 P18、P19。本周完成后停止，等待审核。

## 第四个月第 4 周与月末审计

Week03 审核评 **A−**，通过并冻结。按月计划第 4 周与审核建议写 `Research/MonthlyPlans/Month04_Week04.md` 并执行（提前启动 2026-12-18）：`ATNP/Physics/MellinDynamics.lean`（缩放 ↔ 相位乘法、\(\operatorname{Re}s=0\) 上 Mellin = 对数坐标 Fourier、平移 ↔ \(e^{-2\pi it\xi}\)、\(x^{1/2}\) 扭转；全部为函数层面恒等式）；`ATNP/Physics/AdelicScaling.lean`（阿代尔作用三层中的前两层）。Week03 审核修订记入 Week04 周报 §5、P18–P20、Definitions §3.3。新开放问题 P20、P21。月末审计 `Audit/Month04.md`，含全常量公理审计脚本 `scripts/Month04AxiomsAll.lean`。本月完成后停止，等待审核。

## 第四个月月末审核修订

月末审核：数学 B+，工程 B，有条件通过。P0（`master` 回退）核对后未能复现，证据写入 `Audit/Month04.md` §7.1。P1：`scripts/Month04AxiomsAll.lean` 改为检查模块已加载、逐模块计数、失败即报错，接入 `verify_month04.sh` 与 CI（`3c5dcee`，run 50261019044），日志 `Audit/logs/month04_all_constants_axioms.md`。不改 Lean 定理。等待冻结审核。

## 第五个月计划

第四月冻结（据建议：正式 B+，工程 A−）。按第五个月建议写计划与启动调查（项目现状、Mathlib 实测、文献清单、目录与依赖设计、第 1 周任务分解），只新增 `scripts/Month05MathlibSurvey.lean`（`#check`），没有模型代码。第 1 周等待审核同意后启动。

计划 1.1：按用户建议加入 TauCeti 只读参考（同工具链、同 Mathlib 修订；不作 Lake 依赖，待用户决定）。TauCeti 已有挠子群精确计数，W1-T2 不再计为非平凡定理；第 1 周仍未启动。

## 第五个月第 1 周

计划 1.1 获同意后启动。先在临时文件里逐段编译（作用与计数 → Hecke 幂等元 → 能量与演化 → Bézout 与 \(\pi_m\pi_n=\pi_{\mathrm{lcm}}\)），再整理为 `ATNP/Physics/BostConnes.lean` 并收窄导入；临时文件已删除。代码单独提交 `0d9c4b7` 并接入 CI，在干净工作树上生成 `Week01-verify.log`，再写文档。第 2 周等待审核。

## 第五个月第 2 周

第 1 周审核 A−、通过后启动。先写任务单 `Month05_Week02.md`（含审核遗留项 R1–R5），在临时文件中按「配分函数 → Euler 三层 → 矩阵 Gibbs/KMS → \(\ell^2\) 酉群与强连续」逐段编译，整理为 `ATNP/Physics/ArithmeticHamiltonian.lean`，临时文件已删除。代码提交 `3516762` 接入 CI，干净工作树日志，再写文档。第 3 周等待审核。

## 第五个月第 3 周

第 2 周审核 A−、通过后启动。先写任务单 `Month05_Week03.md`（含审核遗留 R1–R4），在三个临时文件中分别编译「审核遗留（共轭、星、KMS 唯一性）」「局部通道（标量 → 一般 Cayley → \(K_p\)）」「全局组合（方案 A、方案 B、具体模型）」，再整理为 `ATNP/Physics/LocalScattering.lean`、`ATNP/Physics/PrimeScattering.lean` 并把遗留定理并入 `ArithmeticHamiltonian.lean`；临时文件已删除。删去一个只是重命名 Mathlib `det_kronecker` 的引理。代码提交 `3b73d0c` 接入 CI，干净工作树日志，再写文档。第 4 周等待审核。


## 第五个月第 4 周

第 3 周审核 A−、通过后启动。先写任务单 `Month05_Week04.md`（含审核遗留 R1–R7），按审核要求先研究原始乘积为什么不收敛，再决定是否正则化。Lean 部分按「有序乘积收敛与酉极限」「临界线显式形式与不收敛 / 不可和」「Gaussian Mellin 积分」三段完成，整理为 `ATNP/Physics/GlobalScattering.lean`、`ATNP/Physics/ArchimedeanChannel.lean`（计划原名 `ScatteringDeterminant.lean`，因正则化行列式只有障碍报告而按内容改名）。`verify_month05.sh` 新增 Archimedean 定义体不含 `Gamma` 的检查。代码提交 `2e5226a` 接入 CI，干净工作树日志，再写文档与月末审计。停止，等待审核；不启动第六个月。

## 第五个月月末审核修订

独立审核最终 B+、允许冻结。只修订文档：`Audit/Month05.md`（文首状态、数学边界中的 \(\zeta\) 表述、§1 第 4 周评级、§3.3 补入 `7a74f36` 的 CI、§8 自评与最终验收表、§9 记录审核路线建议、新增 §10 修订记录）、`Week04.md` 状态、`PROJECT_STATUS.md`、`RESEARCH_LOG.md`。没有 Lean 改动。第六个月不启动，等待路线重设计计划的审批。

## 第六个月计划

第五月冻结（B+）。按第六个月建议写计划；先在锁定版本上实测 `#check` / `#synth`（`scripts/Month06MathlibSurvey.lean`），更新 TauCeti 只读克隆到 `ee9a02b7` 并用 `rg` 核对声明名，再据实测写技术修正（计划 §6）。只新增调研脚本，没有模型代码。第 1 周等待用户同意后启动。

## 第六个月第 1 周

用户同意后启动。按任务单顺序在一个临时文件中逐段编译：星结构（一次通过）→ 特征与对角算子 → 一般单射的推前 / 拉回及伴随 → 等距与相位关系 → 纤维特征和与关键关系 → 星同态 → `BCRep`。修正的编译错误主要是 API 名称（本版 Mathlib 算子作用用通用的 `mul_apply_eq_comp` 等；`lp` 元素的成员证明用 `lp.memℓp`）。整理为 `ATNP/Physics/BostConnesAlgebra.lean`，临时文件已删除。验证脚本首次运行因「无公理声明」计数的 `grep` 无匹配在 `pipefail` 下退出，已修正。代码提交 `3ddb0eb` 接入 CI，干净工作树日志，再写文档。第 2 周等待审核。

## 第六个月第 2 周

第 1 周审核 A−、有条件通过后启动。先写任务单 `Month06_Week02.md`（含审核遗留 R1–R7），在临时文件中按「`BCRep` 接口 → \(U_t\)、\(\sigma_t\) → 生成元公式 → twist → 子代数与闭包 → 范数连续 → KMS 态」逐段编译。修正的错误主要是 API 名称（`Unitary.conjStarAlgAut` 需单独导入 `Mathlib.Algebra.Star.UnitaryStarAlgAut`；`StarAlgHom.map_adjoin`；`if_pos` / `if_neg` 已弃用，改为 `ite_eq_left` / `ite_eq_right`）与重写顺序（改用 `linear_combination`）。整理为 `ATNP/Physics/BostConnesDynamics.lean`，零警告，临时文件已删除。新增依赖闭包审计脚本并接入 `verify_month06.sh`。代码提交 `b37ae83` 接入 CI，干净工作树日志，再写文档。第 3 周等待审核。

## 第六个月第 3 周

第 2 周审核 A−、通过后启动。先归档评审（`Audit/Month06_Week02.md`），写任务单（R8–R11 对应关系、三个层次的验收区分）。在临时文件中分三段逐段编译：自伴与生成元 → 单项式、解析延拓、KMS 与 C*-动力系统 → \(\zeta\) 桥接。修正的错误主要是 API 名称与证明细节（`†` 需 `open scoped LinearPMap`；`lp.single` 需类型标注；`set` 引起 simp 循环，改用 `generalize` + `lift`；`0 ≤` 需 `open scoped ComplexOrder`）。整理为三个模块时，模块模式下需显式 `public import` 恒等定理所在的 Mathlib 文件（临时文件导入整个 `ATNP`，掩盖了这一点）。零警告，临时文件已删除。verify 脚本的禁用 `grep` 首次运行误匹配 docstring 中的 "spectrum.**"，模式收紧为 Lean 标识符用法。代码提交 `599b158` 接入 CI，干净工作树日志，再写文档。第 4 周等待审核。

## 第六个月第 4 周与月末

第 3 周审核 A−、通过后启动。先归档评审、写任务单（审核遗留项逐条对应，根入口拆分因影响 CI 留作月末建议）。按「P25 → 密度矩阵 → 截断 → 预解式」在临时文件中逐段编译。修正的错误主要是：`Fintype.card_unique` 改写到错误的项（改用 `card_subtype_eq`）；复数矩阵的 `PosSemidef` 需要 `open scoped ComplexOrder`；对角熵的 `simp` 递归过深（改用 `change` 到多重集形式）；`if_pos` 在 `Function.Embedding` 强制下决定性实例不匹配（改用 `split_ifs`）；泛函空间 `(B(ℓ²) →L[ℂ] ℂ)` 上 `squeeze_zero_norm'` 的实例合一超时（改为逐点收敛 + 算子范数误差界）；模块模式下证明项中的 `by split_ifs` 留下元变量（提出为具名引理 `norm_truncCoeff_le`）；`lp` 的数字投影 lint（`.memℓp'`、`.property`）。依赖审计新增截断组与 `DensityMatrix` 自足检查，均带正对照。删除临时文件后运行第三至第六月验证脚本，提交代码、等 CI、在干净工作树上生成验证日志，再写周报、月末审计与台账。

## 第六个月第 4 周评审与月末评审收尾

两项评审（均 A−、通过）后：评审归档 `Audit/Month06_Week04.md`；按月末评审的六项必须修正修订 `Audit/Month06.md`（新增 §10 对照表）；同步周报状态行、`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`Research/OpenProblems.md` P24。只改文档，运行 `verify_month06.sh` 确认冻结与构建不变后提交，绑定 CI。第七个月不启动。

## 第七个月计划修订与第 1 周

计划评审（A−，有条件通过）后先归档评审（`Audit/Month07_Plan.md`），逐条修订计划、月度任务书与第 1 周任务单为 v1.1（新增 §12 修订对照表）。第 1 周第一步核对 23 个冻结文件（路径、SHA-256、最后修改提交），合并为 `scripts/Month07Frozen.sha256`。Lean 模块分段编译。修正的错误主要是：模块内 `omit ... in` 去掉了后续证明实际用到的节变量（`cannot omit referenced section variable`）；`star` 与 `starRingEnd` 的形式不一致（先把辅助等式改写为 `invSqrtTwo * starRingEnd ℂ invSqrtTwo = 1/2`，再 `split_ifs <;> simp_all`）；`Finset.prod_coe_sort` 改写失败（改用 `exact` 让定义展开对齐 `primorial`）；单点集 `{p}` 的 `Fintype` 实例与一般 `Subtype.fintype` 不一致导致 `whnf` 超时（把主模型熵定理改为对任意二分 \(A\)、\(p\in A\)、\(q\notin A\) 陈述，既避开实例不一致又更一般）；\(\mathbb Z/p\) 的域结构需 `Mathlib.Algebra.Field.ZMod`；`ZMod.cast_eq_val` 需要 `NeZero` 实例在其后声明；风格 linter（数字投影改 `.property`、长行、flexible `simp` 改 `simp only`、`unusedDecidableInType` 改用 `classical`）。\(M=6\) 的 CRT 表用 `decide` 在内核中核对。verify 脚本的公理计数正则起初不接受只依赖 `[propext]` 的声明，已放宽为标准三项的任意子集。支线 X3 在 `/tmp` 的只读副本中限时重建，不进入本仓库。提交代码、等 CI、在该提交的独立 git worktree 上生成验证日志，再写周报与台账，停止等待审核。

## 第七个月第 2 周

第 1 周审核 A−、通过后启动。先归档审核（`Audit/Month07_Week01.md`），写任务单 `Month07_Week02.md`（§0 逐条对应审核要求）。Lean 分段编译：命题 A → CRT → 命题 B → 反例与障碍 → 审核跟进 → 整除图。修正的错误主要是：`simp` 把 `ZMod.castHom` 规范化为 `.cast`，导致随后的 `rw` 找不到模式（改用 `simp only` 与显式 `rw`）；CRT 等式中 `simp` 后两侧 `if` 的实例不一致（改为 `simp only [submatrix_apply]` 后 `rw [fst_chineseRemainder]`）；`open Matrix` 下 `mul_apply` 解析为 `Pi.mul_apply`（改写 `Matrix.mul_apply`、`Matrix.smul_apply`）；`ZMod 2` 上 `Fin.sum_univ_two` 不能直接改写（改用 `decide` 证明 `univ = {0, 1}` 再 `Finset.sum_pair`）；强归纳中把目标与假设一起泛化导致类型不符（把可达性拆成独立引理 `reflTransGen_mul`）；`if_pos` / `if_neg` 已弃用；未用节变量与 `DecidableEq` 的 linter（`omit … in`、`classical`）。\(N=12\) 边表与纤维表用 `decide`，未用 `native_decide`。verify 脚本新增：两个新模块的声明 grep、导入白名单、禁用 grep、docstring 边界与「not a partial trace」、第 1 周模块哈希。提交代码、等 CI、在该提交的独立 git worktree 上生成验证日志，再写周报与台账，停止等待审核。

## 第七个月第 3 周

第 2 周审核 A−、通过后启动。先归档审核（`Audit/Month07_Week02.md`），写任务单 `Month07_Week03.md`（§0 逐条对应审核意见，§1 固定定义）。Lean 在单个草稿文件中分段编译：Gibbs 与双随机引理 → 熵上界 → Schur 凹性 → 部分迹的 Kronecker 协变 → 单点边缘与乘积酉 → \(\Delta I\ge0\) → 实例 → 上界与障碍，最后拆成两个模块并删除草稿。修正的错误主要是：`open Real` 下 `π` 是 `Real.pi` 的记号，不能作变量名（改为 `σ`）；谱定理的 `conjStarAlgAut` 形式需 `simpa [Unitary.conjStarAlgAut_apply]` 展开，且 `rw [hspec]` 因 `hρ` 依赖 `ρ` 而出现 motive 错误（改为把右端改写回去）；`Finset.prod_univ_sum` 带 `piFinset`，全空间求积应用 `Fintype.prod_sum`；`ZMod.pow_card_pow` 需导入 `Mathlib.FieldTheory.Finite.Basic`（只在下界模块导入）；`omit … in` 与实际用到的节变量冲突；数字投影、长行 linter。依赖审计的正对照 `Real.concaveOn_negMulLog` 起初不在闭包中，追查发现 `value?` 不返回定理证明，改为读取 `.thmInfo`。障碍定理从「对所有 \(m\)」加强为「对充分大的 \(m\)」后单独提交。每个代码提交都等 CI、在该提交的独立 git worktree 上生成验证日志，再写周报与台账，停止等待审核。

## 第七个月第 4 周与月末

第 3 周复核 A−、通过后启动；先归档复核（`Audit/Month07_Week03.md`），写任务单 `Month07_Week04.md`（§0 逐条对应复核意见）。Lean：新模块 `MainModelObstruction.lean`，先在 Mathlib 中定位 `Chebyshev.theta_ge`、`theta_eq_log_primorial`（`Mathlib/NumberTheory/Chebyshev.lean`，不导入 L 级数）与 `isLittleO_log_rpow_atTop`（根命名空间，在 `Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics`，起初误写为 `Real.` 前缀）。脚本：第 3 周与月末哈希清单、依赖图脚本（读 `.thmInfo` 遍历证明）、verify 扩充。两处 grep 问题：边界句被折行导致 grep 失败（重新折行文档并更新月末清单哈希）；Lean 输出把长列表折行导致正对照 grep 失败（先用 `tr` 拼平）。独立反例搜索脚本按数学陈述重写，不复用旧脚本。代码提交后等 CI、在该提交的独立 git worktree 上生成验证日志（先删符号链接再移除 worktree），再写周报、月末审计与台账，停止等待审核。

## 第七个月第 4 周审核后

审核 A−、通过后先归档（`Audit/Month07_Week04.md`），再逐条处理三项注意事项。全部是文档修订，不改 Lean，冻结清单不变，因此只做一次文档提交并等 CI。核对参数化时发现：按素数个数 \(N\) 的子序列版本障碍不能由现有定理直接得到（其假设要求对所有 \(n\ge N_0\)），如实记为未形式化，而不是写成推论。

## 研发方案 V2.0

先核对仓库现状（V1.0 文件、外部审计 X1–X4、第七个月审计在远程的状态），再在只读副本与 Mathlib 中机械检索草案提到的对象（Strassen、Dwork、Chebotarev、显式公式），只记录文件事实，不复制代码。草案中与实测不符或不可分月验收的部分写入 §十「技术修正」，而不是静默改写草案。只写文档，不建空的 Lean 模块，不启动第八个月。

## 第八个月计划

以用户意见为主体写计划，再逐条对照 V2.0 第四节与仓库现状：重新查询上游 HEAD、列出只读副本中相关预印本目录、确认冻结清单包含关系（23 个均在 29 个之内）、确认旧路径 `Research/External/OpenAIMath.md` 的引用位置。差异写入计划 §〇 对照表，不静默改写用户意见。只提交计划与台账，不建 Lean 模块，不启动第 1 周。

## 第八个月第 1 周

先写任务单，再按「版本 → 依赖图 → 命题 → 风险」顺序做。闭包用脚本解析 import 行；第一次遗漏了 `import all X`，得出虚假的外部包「all」与 1075 个文件，修正正则后为 1080 个、外部只有 Mathlib 与 Lean。`git mv` 后相对链接失效，逐个修正；旧路径留重定向说明，历史报告不改写。风险审查中凡涉及量词的结论都回到 Lean 证明文本核对（如 `arithmeticBound` 内部 `estimate` 的量词），不只看陈述。只写文档，提交后等 CI，停止等待审核。

## 第八个月第 2 周

先归档审核、写前置核验，在外部只读副本中按声明名定位「价格 ⇒ `Scaled`」，逐字段读 `IsPoint`、`Scaled`、`ColdPrice` 与 `mono_kernel`，把结论分到文件导入层与声明调用层，证明依赖层明确标为未做。再按核验结果固定任务单的形式化范围：先查 Mathlib v4.37.0 有哪些 `Matrix.rank` 引理，缺 Kronecker 与分块对角公式，于是把乘法与直和可加移到「不做」，并据此定下命名规则（谱点 / 对数谱点 / 部分公理函数）。数学定义写入 `TensorSpectrum.md` 后才开始 Lean。Lean 用坐标数组与矩阵实现，不用外部 `Layout`；`lake build` 暴露 `env lean` 看不到的实例参数 linter，把只在证明中使用的 `Fintype` / `DecidableEq` 改为 `Finite` 与 `classical`。核验脚本新增三层依赖报告与正向对照。文献值在写入前复核：任务单初稿的 \(\mathrm R(W\otimes W)=7\) 改为 \(\le8\)（Christandl–Jensen–Zuiddam；Chen–Friedland），均标「文献，未核对」。

## 第八个月第 3 周

先归档第 2 周审核并修正有限维定义域：给四个定义加 `Finite` 参数后，相关定理逐个补参数（实例推断失败处），并重新折行过长的文档行，再生成哈希清单。数学材料先于 Lean：在外部只读副本中读 `Dirichlet.lean`、`Gaussian/Spec.lean`、`Select/Statement.lean`、`Round/Statement.lean` 的陈述，只记录量词结构，不复制证明；在 Mathlib 中检索 Landau / Pringsheim（无）与 Chebyshev 函数的现有引理。Lean 只放不依赖显式公式的步骤。依赖审计改为对张量层与数论层分别运行，并加入「未证 `Prop` 只被条件化使用」的检查。两处错误：数论层正向对照起初写成 `Real.isLittleO_log_rpow_atTop`（实际在根命名空间，第七个月已遇到过），用 `env.contains` 核对后修正；数论层文件导入层原先不统计 ζ 模块而直接打印 0，改为如实计数（7 个）并标注「允许」。verify 脚本中含反引号的 grep 模式在双引号内被 shell 执行，改用单引号。复核文档时发现 \(E^*\le\beta_0-1\) 的上界写错（\(E^*\) 是对全部零点取最大），改为 \(E^*<\Theta-1\)。提交代码、等 CI、在该提交的独立 git worktree 上生成验证日志，再补记周报，停止等待审核。

## 第八个月第 4 周

先归档第 3 周审核，把审核的五项必查清单逐条变成数学修订，再写任务单，形式化范围固定为张量层的抽象接口，命题 E′ 不接入 Lean。数学修订先在草稿中写成两变量展开，确认量词次序 \(\delta\to c\to S\to(L_1,\tau,\ell)\to T\) 后才替换正文，撤回原命题 E 时保留原文与撤回原因。增益对象只从第 1 周机械核对过的外部定义取形状。Lean 先写抽象定义与矛盾定理，再写条件审查用的具体实例；遇到的问题：`Mathlib.Data.Real.Basic` 已弃用；`linarith`、`ring` 需显式导入；`⌈R⌉₊` 记号未导入，改用 `exists_nat_ge`（导入 `Archimedean.Real.Basic`）；`if_false` 已弃用改 `ite_false`；`atTop` 的 `Preorder` 实例卡住，显式写 `(atTop : Filter ℕ)`。依赖审计给 `auditModule` 加 ATNP 模块白名单参数，并在文件导入层日志中列出白名单内的导入；verify 脚本对新模块逐个编译、有任何输出即失败。块引理的数值检查用标准库重写，记录其局限（随机搜索给出下确界的上方估计）。生成第 3 周哈希清单与本月冻结清单，写周报与月末审计。提交代码、等 CI、在该提交的独立 git worktree 上生成验证日志，再补记周报，停止等待审核。

## 第八个月第 4 周审核后修订

先归档审核意见，把必修与建议事项逐条列成落实表。修订块引理时没有只替换 \(\ell\) 的公式，而是重写第 4 步：导数界的推导、最大值点的存在、两种情形的区间与端点，并把审核的反例写进修订说明。随后按「谁引用了被修改的结论」逐个复查：命题 E′ 只用到区间的包含与长度，命题 S 的四条正则性不等式随 \(\ell\) 变小方向不变。外部输入的核对在只读副本中按声明名定位证明项，只做文本扫描与前提比对，结论按三级状态分列，不把「外部有证明」写成「本项目已复核」。Lean 文件与哈希清单不动，只提交文档，等 CI，停止等待复审。


## 第八个月月末归档

先把复审意见归档为 `Audit/Month08_Week04.md` §八，再按复审指出的问题全文检索「待审核」「待复审」，逐处判断：结论性陈述改为「经第 4 周复审通过（阅读复核，未形式化）」，历史叙述（提交时的状态、复审前原文）保留并加注。复审新提出的 `primeWeight`=`dLog` 待核实写入 `PrimeExcess.md` 开头与 P42，不把本项目已证的权重界写成两个权重对象相同。`OpenProblems.md` 中 P43 关闭，P42、P46、P50、P51 标为保留；`Audit/Month08.md` 新增最终归档一节。Lean 文件与哈希清单不动，只提交文档，跑 verify 脚本、等 CI，停止；第九个月不启动。

## 第九个月计划

先读 V2.0 的第九个月条目与第八个月月末审计的 Gate 判定，再在本机 Mathlib 源码中按关键词检索 Frobenius、赋值、Artin–Hasse 的现有工具，并在外部只读副本中只定位与 Frobenius / Dwork 相关的文件（不读证明体），同时用 `git ls-remote` 核对上游版本。计划以用户意见为主体，把核对结果写成对照表（版本漂移、外部已有文件、Mathlib 现状、依赖分层细化、编号对应、Gate 连续判定），候选定理只列为候选并写明它们是否真正经过 Frobenius / Dwork。只写文档，提交、等 CI，停止等待批准。

## 第九个月第 1 周

先处理计划 C1（外部版本差异用 `git diff --quiet` 限定到 ERH 目录与工具链文件）和 C3、C4（Mathlib 声明逐个 `#check`），再写任务单固定形式化范围：哪些只引用 Mathlib，哪些由本项目证明，哪些登记为开放问题（等号计数、分圆域 Frobenius、非平凡同余类的辅助素数）。Lean 按「有限域 → \(\mathbb Z/p^r\) → 数环 → 辅助素数」顺序写，\(\mathbb Z/p^r\) 的反例与小实例用 `decide`；每写完一段即 `lake build` 查风格 linter 警告。审计脚本沿用第八个月的闭包函数，正向对照选本模块实际用到的 Mathlib 引理。数学文档从已证障碍 `frobenius_comp_eq` 出发，把结论整理成「四类信息是否累计」的表格，后半个问题不预设答案。P50、P42 只读外部定义与证明结构，结论按三级状态写；P46 未开始，写明延到第 2 周。主线 B、C 只做盘点，分别写独立周报。最后跑 verify 03–09，提交、等 CI，用独立 worktree 生成验证日志，停止等待审核。

## 第九个月第 2 周

先归档第 1 周审核并完成三处文字修订，再按审核规定的五项顺序工作。开工时逐个 `#check` 赋值、Wilson、LTE、阶乘赋值与卷积相关声明，记录弃用名的替代名与两个缺口（Cauchy–Binet、Dwork）。主线 A 先在草稿中写系数递推与手写整性论证，再写 Lean：整性用谓词 `IsPIntegral`（避开 `padicValRat p 0 = 0`），先证封闭性，再证 Wilson 一步与 \(p\nmid n\) 的归约，最后用 `decide` 做 \(p=2,3\) 的实例；用 Python 精确有理数计算只作数值证据，定位 \(n=2p\) 处逐项论证的失效。草稿与 Lean 完成后才读外部 `ArtinHasse.lean` 的声明签名，按三级状态写对照表。P46、P51 只读外部陈述与证明结构，写入 `PrimeExcess.md`。主线 B 发现 Mathlib 只有加法群卷积，改在对数坐标中卷积再推回 \((0,\infty)\)，复用第二个月的对数拉回与 Mellin 积分表示；依赖审计中 `ExplicitFormula` 的文件导入带入 \(\zeta\) 模块，脚本只在文件导入层放行，声明调用层与证明依赖层仍禁止。主线 C 只写文档，逐个算子查冻结模块中的声明名。最后跑 verify 03–09，提交、等 CI，用独立 worktree 生成验证日志，停止等待审核。

## 第九个月第 3 周

先归档第 2 周审核，把五项要求逐条写成任务单的落实表，并先判定 P57（张量层不能导入数论层，Dwork 不进入本周依赖链）。主线 A 先在草稿文件中试写未求和 Cauchy–Binet（行列式按行多重线性展开），通过后再写子式整除谓词及其退化情形、乘积与限制下的单调性，最后写域上的秩判据与模 \(p\) / \(\mathbb Q\) 对照。遇到的问题：`Field (ZMod p)` 需导入 `Mathlib.Algebra.Field.ZMod`；改写秩不等式时类型类搜索超时，改为显式给出域参数并单独证明 `det` 与 `map` 交换；`ZMod.pow_card` 需导入 `Mathlib.FieldTheory.Finite.Basic`；`push_neg` 已弃用改 `push Not`。转为正式模块（`module` / `public import`）后出现未使用实例假设的 linter 警告，按提示把只在证明中用到的 `Fintype` 换成 `Finite` 并在证明内 `Fintype.ofFinite`，未用的 `DecidableEq` 改用 `classical`。主线 B 先写每一项的共轭对称（对数坐标中的变量替换），`simp` 在对称引理上循环，改为显式参数与 `rw`；再写 \(f(1)\) 的积分式与常数项的符号。主线 C 只写文档，逐项查冻结模块中的声明名，Mathlib 无迹类定义。审计脚本加入两个模块，依赖审计的正向对照先用错了 `rank_submatrix_le` 的命名空间，修正后通过。最后跑 verify 03–09，提交、等 CI，用独立 worktree 生成验证日志，停止等待审核。

## 第九个月第 4 周与月末

先归档第 3 周审核并修订两处表述，再在任务单中固定 Gate C 的三条判定准则，避免事后调整标准。主线 A 先在草稿文件中试证 Kronecker 秩（经秩分解，而非子式），通过后再推广到整数张量积与直和的三个展平；直和的展平不是分块对角而是嵌入在更大列集中的分块对角，先证「去掉零列不改变秩」再归约。子式权重在张量积下的公式先用 Python 暴力搜索检验朴素猜想，找到反例后写成 Lean 定理，精确公式只手写并用独立脚本做数值核对。桥接模块按 C8 只导入两个模块；精确性定理用 `section` 变量与 `include` / `omit` 管理条件，使每条定理只带实际用到的假设。遇到的问题：`Submodule.mem_span_range_iff_exists_fun` 显式取环参数；`fromBlocks` 的零实例使 `rw` 失败，改用 `convert`；`nlinarith` 证不出自然数乘积的严格不等式，改为显式 `calc`；Gram 展开中 `simp` 与对称引理循环，改用显式 `rw`；`PosSemidef` 需要 `open scoped ComplexOrder`。依赖审计除正对照外加入 Artin–Hasse 负对照。最后写月末审计，按开工时的准则判定 Gate C 未通过；跑 verify 03–09，提交、等 CI，用独立 worktree 生成验证日志，停止等待审核。

## 第九个月审核后归档与第十个月方向建议

先核对审核提出的两处不一致：第 3 周等级逐个文件检索，全部为 B+，与归档一致；Smith 核对的两个数字中只有 7920 有脚本可复现，重跑确认后在脚本头部与任务单加注。随后自查月末文档中的一般化表述，发现「域秩对迭代不变」超出了 Lean 定理的范围（定理只对 `frobPair`）；写 Hadamard 幂的数值检查，确认一般族上亏量会随迭代增长，但与非 \(p\) 幂指数比较后不是 Frobenius 特有，于是只收窄文档、不改判定；冻结 Lean 的 docstring 本已限定该族，未动。方向建议先列审核对方向 B 的四项要求，逐项找候选（饱和指数与 Arakelov 斜率），每条性质先写数值检查再写手写论证；起草「非平凡下界」时用中国剩余定理构造检验自己的判据，发现原判据可被平凡满足，改为超额形式，并据此把方向 B 的成功条件与方向 C 对齐。所有新数值放进 `scripts/month09_postreview_checks.py`。最后更新台账、运行第九月验证脚本、提交（不含审核截图）、跟踪 CI，停止等待用户决定。

## 第十个月计划制定

用户确认方向 B 后，按用户意见的结构写计划（四周安排、主线安排、资源、红线、决策表），先做机械核对再定稿：重新推导上界时发现目标不等式对任何具体矩阵都不可能成立，于是在计划 §〇 写明 B-1 的通过只能是「假设 \(E\) 下的矛盾」，并要求 \(E\) 在开工时写定；查冻结的第八个月接口，确认无条件上下界不相容的定理限制了量词设计；在本机 Mathlib 中检索 Smith 标准形、Kronecker 行列式、格指数与 Hadamard 不等式，记录缺口。决策文档只在顶部加一行决策说明，正文不改。更新台账、提交（不含审核截图）、跟踪 CI，停止等待批准。

## 第十个月第 1 周

先写任务单，把 B-0 的九项与计划条目逐条对应，再逐项「先写数值检查、后写手写证明」。本机没有 numpy / sympy，于是用 `fractions` 自写列 Hermite 形，独立计算饱和格，用来核对「最高阶子式 gcd = 饱和指数」，避免用同一公式自证。起草判据时先用比值型下界，被中国剩余定理构造廉价满足，改为超额的符号。量词设计起初套用 `gain_contradiction_configGain`，复查冻结接口发现它对全部价格对量化，改为单点参数空间与通用定理。主线 B 先用 Lean 中的定义直接数值计算 \(W\)，与对数坐标公式对照（差约 \(10^{-6}\)）后再推导下界；Rayleigh 商最小值用自写 Jacobi 迭代，接近 \(\log2\) 时加密 \(N\) 仍不收敛，于是只报告不确定。推论的「正定」改为正半定（线性无关时正定）。更新台账，提交（不含审核截图），跟踪 CI，停止等待审核。

## 第十个月第 2 周

先归档第 1 周审核，把四项修订与 T3 的引理拆分做完，再写任务单：判据、族与素数集的依赖、\(\mathcal H\) 的容许条件和各候选的 \(\mathcal H\) 都在看任何候选数值之前写定。分析时先写框架命题，发现「成功即证明 \(\neg\mathcal H\)」后，把每个候选的问题改写为「\(\mathcal H\) 从哪一项进入」。P0 先用递推算 Artin–Hasse 系数与 Hankel 行列式，看到 \(p\) 进赋值几乎为 0、分母迅速增长；于是分两条入口：秩入口的假设用对数导数的缺项结构证明为真，局部入口用乘积公式定位到分母，并补一项数值检查分母的增长阶。P1、P2 先找闭式：Vandermonde 的列差分给出局部下界，Kummer 矩阵经下降阶乘化为 Vandermonde 得到精确行列式，用 120 例核对后才写入。主线 B 先查文献，再把 Bombieri 显式公式逐项与本项目 Lean 定义比对，只把比对结果写作机械核对，文献结论按「外部声明已读」处理；Yoshida 原文未读到，如实注明。更新台账，提交（不含审核截图），跟踪 CI，停止等待审核。

## 第十个月第 3 周

先归档第 2 周审核并做四项措辞修订，再写任务单，把「四问中任一问对零点 / 素数相关对象无正面答案即不满足启动条件」「已知定理只作原型」两条判定规则在审查前写定。审查时先归纳方向 B 的失败原因，再找一个确实成功的乘积公式论证（Apéry）当作正面答案的样板，核对其外部事实时 Casoratian 的符号一度写反（39 例不符），改为 \(a_{n-1}b_n-a_nb_{n-1}=6/n^3\) 后 0 不符。由样板看出素数信息只以 \(\psi(n)\le cn\) 的尺度进入，于是写出命题 4.1：这类线性边际论证在 RH 与非 RH 下结论相同。候选表逐项填写后，零点 / 素数相关对象在 Q2、Q4 上没有正面答案，按规则保持停止。主线 B 尝试下载 Yoshida 原文被站点拦截，只能把函数空间对应做成单向论证并列出两项待复核点；P62 不关闭。

## 第十个月第 4 周

先归档第 3 周审核。修订命题 4.1 时意识到原证明只控制了上界 \(U_n\)，所以结论也只能是关于 \(U_n\) 的符号；\(\mu>0\) 一款原来暗含了「小性不成立」，这是上界推不出的。推论 4.2 原文把 RH 与非 RH 下 \(\psi(x)-x\) 的量级写成像精确渐近，改成上界与 Ω 型存在性，并补上 Littlewood 的无条件 Ω 结果——它说明即使 RH 成立，偏差也无穷多次达到 \(\sqrt x\) 级，因而 \(\mu=0\) 的论证必须利用无穷多个 \(n\) 上的偏差而不是一致渐近。端点情形单独写出周期延拓光滑的理由。再尝试取得 Yoshida 原文：mathbooks.org 有卷目录但第 21 卷没有整卷 PDF。月末审计前先把第十一个月的 Gate 准则写进任务单，再逐条填表，避免按已有投入延续路线。复跑本月四个脚本与三份冻结清单后写审计。

## 第十个月月末审核后

审核指出工程验收引用了「每周 CI 成功」，但第 4 周的 run 编号当时还没写入审计；补记时把 CI 证据与本地冻结哈希核对分开写，避免一项证据替代另一项。P62 的范围原来混写为「\(\ell\le0.085\)」，按审核拆成显式常数、初等下界为正、外部线索三层。第十一个月不自行启动，等待用户决定。

## 第十一个月建议

先读本项目第七至第九月的外部审计记录，避免把已做过的陈述层审计重做一遍；发现命题清单里外部下界对任意价格成立、零点只经上界侧的「频繁」超额进入，正好可以拿来检验第十个月推论 4.2，于是把它定为审计的第一目标。核对第十个月推论 5.2 原文后，把饱和斜率与外部价格的差别写成单调方向相反，而不是笼统的「不是谱点」。方向三先列出类型上的障碍，再只保留一个可以在有限模型中证明或否定的问题。

## 第十一个月建议：Yoshida 文献核查

收到「本项目把阈值误读为 \(2^{24}\)」的报告后，先在仓库里检索原文措辞，而不是直接接受更正：检索结果表明本项目没有这一表述，问题出在 `\tfrac12` 未渲染时的显示。仍然把记号改成不依赖渲染的 \((\log 2)/2\)，因为读者会遇到同样的误读。批量替换时一条模式误匹配了饱和斜率文档里的 \(\iota=\tfrac12\log2^k\)（会改变数学含义），检查 diff 后已撤回该文件；以后同类替换先列出全部匹配再改。报告中的后续文献逐条去查原文或摘要：Burnol 的窗口说法与原文不符，予以更正；Liu 的大窗口含素数项，说明「\(\log 2\) 以外」已是另一个问题，于是不把它列为 P62 的延续。

## 第十一个月计划

计划正文以用户意见为主体，只在「制定时的核对与补充」一节加入仓库事实。加了一条用户意见里没有、但我认为必要的规则：A4 要独立验证的子引理须在读外部证明之前写定，否则容易事后挑最容易的一条，使「独立验证」的分量打折扣。Gate 七条与第十个月 G1–G5、N5 的对应关系写明，避免两套准则并存时各说各话。

## 第十一个月第一周

读原文时先用 PDF 文字层，很快发现公式几乎全被 OCR 弄坏（Theorem 1 的不等式本身都缺失），于是改为渲染页面图像逐页看，并在核查文件里写明不以文字层为依据。归一化核对时，原文的阿基米德项是 Fourier 侧定义加一个分布恒等式，本项目是 \(x\) 侧积分，常数差一个 \(\log 2\)；手算截断积分后恰好抵消，这一步若跳过，「四项一致」就只是看起来一致。抽查原文印出的数值时，\(t_1=700\) 对应的 \(C\) 对不上，先怀疑自己的公式，算了 \(\log 350\) 与 \(\log 400\) 后确认是原文把 800 印成了 700，并核实两种读法下 (6.9) 都成立。定位上，本项目定理 3.2 原本被当作独立成果，读到原文 Lemma 2 后承认二者机制相同，独立部分只剩显式常数，如实写入。

## 第十一个月第二周

先补正第一周周报，再把 A4 拆成三个子任务，并在读外部证明前写定要回答的问题。A2、A3 交给子代理做文本追踪，但它们的结论（`enough` 字段的计算、阶段 1 的 \(8\log m\)、`hPF` 的使用位置、价格字段清单）都逐行读原文件核对后才写入；导入闭包的文件数与子代理不同（计数范围不同），结论不受影响，如实记录。阶段总审的声明清单改为脚本生成：第一版把带参数的谓词也算成「未证陈述」，分两步细化（有约束变量的记为谓词，名字以 `Statement` 结尾的记为参数化未证陈述），最后只剩 6 条，逐条核对确实未被无条件断言。H1(\(\mathbb Q\)) 手写证明中把用到的经典结果列成 C1–C6 并标出 Mathlib 中有无对应，凭记忆引用的教材章节注明未核对。Gate 按七条逐项填表，候选不因已有投入放宽。

## 第十一个月第三周

H1 审核先把散落在各步的参数条件收成一张表，再逐条重推，这样才能回答「各边是否用同一组参数」；表一列出来，就发现原文没有给 \(x_0\) 与 \(T_0\) 的具体值，补上后证明不变。审核要求给出教材定理的准确出处，但我手边没有原书，只能写「未核对页码」；与其留一个未核对的引用，不如把它换掉：查 Mathlib 发现 `ZetaZeros.lean` 已有零点离散与紧集有限，矩形 Cauchy–Goursat 允许可数个例外点，于是留数定理可以用主部相减加一个张角引理证明，证明从此不依赖教材。`RoundStatement` 的缺口原以为要处理模 \(d\) 的圆，改为在 \(\mathbb R\) 上用周期切点集合后回绕自然消失；读外部 `Band` 定义时注意到区间必须非退化，这决定了末格必须有宽度下界，于是格宽只在一个很窄的区间里选。补完后与外部 `Fits` 对照，误差项逐项相同，说明第二周「每个伸缩至多一个近切点素数」的要求过强，同序号不同周期的素数只需计数。数值抽查脚本第一版在溢出分支里直接返回真，这种检查等于没做，已改。

## 第十一个月第四周

R8-A 最容易出错的地方是比较规则本身：如果允许任意选节点，等差节点 \(x_i=iP\) 就能让 core 局部主项与阿基米德主项精确相等，看上去像「\(\mu=0\) 通过」。但那里的相消是构造付出的，超额根本没有出现在任何一侧。所以任务单在计算前写定「超额只能经 \(\sum_{\mathrm{core}}\log p/p\) 进入」，再算。算下来，失败的原因比预想的更干脆：整数节点没有任何小性来源，每一次 \(p\) 进重合都已经在阿基米德一侧逐对付清，而 \(p\asymp X\) 的 core 素数只能解释主项的 \(O(1/J)\)。这个观察本身不新，但它把第二个族的要求压成了三条可检查的条件，而不是一句「换一个行列式」。量词说明这一步，原证明其实已经隐含了正确的次序；逐层列表的价值在于把「格宽在 \(H\) 给出之前选定」写成明文，这是引理 D 对 \(\mathcal R\) 中一切素数对取格宽的原因。

## 第十一个月第四周审核后

R8-A 初版的错误在于把「抽屉原理不能保证」读成了「不可能」。命题 4 的前提「\(D>\min P(s)\)」本来只是统一下界的门槛，写成必要条件后，结论就悄悄从一个方案扩大到了整个族。补正时发现误差项其实容易控制：统一下界只在 \(p<D\) 的素数上非零，而这些素数的 \(\theta\) 至多 \(D\log4\)，所以 \(P(s)\) 中更大的素数根本不进入。初版没有写这一步，是因为默认主项比较足够；审核要求把「形式主项比较」和「含误差项的完整比较」分开，两者现在是两个命题，各自的范围都写在陈述里。

## 第十二个月第一周

这一周最有用的一步是在逐类审查之前，先问假设本身在什么情形下有内容。答案比预想的更硬：素数位置模 \(B\) 互相分离，所以只要 \(H\) 足够短，就能把 core 安排在槽里，`BandExcess` 无条件成立。这一条把第十一个月 F1 的失败换了一个角度重新解释——不是计数没算好，而是只看一个 \(s\) 的对象根本碰不到假设的内容。另一端，以 RH 为假设可以证明长 \(H\) 上假设不成立，于是 R8 的目标在已审核前提下与 RH 等价。这两条一起说明，任何候选都必须让 \(H\) 的长度进入局部一侧，三类经典来源在本周都没有做到这一点。命题 7(b) 的初稿说法被脚本里随手加的一组节点否定，提醒「顺手的整除结论」也要先跑反例。

## 第十二个月第二周

把第一周的归约命题重写成「每一步都有出处」的完整证明，比预想的更有收获：命题 2 原来靠一个记不清出处的 Mertens 常数 2，自己推一遍反而得到更紧的窗口常数，并且整篇文档除了以 RH 为假设的推论 5 之外不再依赖任何未复核文献。命题 7(b) 原来借 Schur 多项式说明商是整数，其实只需要「交错多项式被 Vandermonde 整除」加上 Rolle 定理给的非零性，依赖链短了一截。审核指出的两处错误都属于「顺手多说了一句」——次数互异不等于次数连续，充分大的 \(J\) 不等于任意 \(J\)。`RoundStatement` 的依赖表把形式化的真实工作量摆了出来：难点不在 Hoeffding，而在参数条件的逐条比较和「有限个区间之并」这种 Mathlib 没有的数据结构。

## 第十二个月第三周

审核说得对：「50 位十进制，余量远大于舍入误差」是一个让人放心的说法，但不是证明。真正写成有理上界之后才发现余量只有万分之一的量级——够用，但并不像先前描述的那样「充足」，这一点值得记住。有限计数路线的对照比预期顺利：测度证明里独立性其实只用了两次，而且都是乘积分解；引理 D 的网格版本连新的参数条件都不需要，间距直接从 (F9′) 的余量里取。最难说清的是 Hoeffding 引理：完全不用测度就要自己做凸性加 Taylor，借用 Mathlib 又会把测度带回来，只好把它关在一条引理的证明里，交给审核决定。年度验收准备主要是在找东西放在哪里；开放问题的分类只能算初稿。

## 第十二个月第四周

第一次 `lake build` 七秒就结束了，全部命中缓存——如果照抄「退出码 0」，这份记录就和 CI 截图没有区别。把项目的构建产物移走再编，两分多钟，59 个模块真正过了一遍，这才算本地证据；Mathlib 仍然用的是已有产物，这一点也照实写了。脚本这边，`yoshida_constants.py` 第一次就失败了，原因只是机器上没有 `mpmath`。补上依赖重跑当然能过，但失败本身要留在记录里：它说明此前没有任何地方记录过这些脚本的运行环境与依赖。另一个收获是把 19 个脚本分成「自带判定」和「只打印数值」两类，后者跑完只说明能复现，不说明数值对。年度报告最难的是 Gate A 和 Gate E：一个有完整的手写零点端，一个字面上满足「限定函数类上的正性」，都很容易被写成「部分通过」。最后都记作未通过，把理由和反方的读法一起写出来，交给审核。年度结论选 (4)，不是因为工作少，而是每条主线停下来的地方都有证据。

## 第十二个月第四周审核后

审核把 Gate E 改成了窄范围通过，理由让人信服：Gate 的条件是开工前写定的，「限定函数类上的正性」就是写进去的中间验收目标；我在看到结果之后说「素数项为 0，所以不算」，等于事后加了一条原文没有的条件。为了不高估而收紧判定，同样是一种对规则的改写，只是方向相反。Gate A 的修正也是同一类问题：「Lean 中只能条件化」被我当成了否定手写证明的理由，但 Gate 本身从没要求先形式化。两处的教训是一样的——保守不等于严格，严格是按写定的条件判。P55、P56 则相反：项目方的关闭建议放了三个月没有裁定，这次由审核逐条对着 Lean 文件裁定，P56 只关了已证的部分，剩余的精确公式仍分别挂在 P58、P60 上。

## 项目暂停

封存时最想留下的一句话是：这一年最可靠的产出是边界。熵模型的障碍定理、R8 与 RH 的等价、Gate 的逐条裁定，都说明「哪里走不通」比「哪里像是通的」更值得写下来。新项目要从这里出发，而不是从类比出发：几何 gain 不是 von Neumann 熵，这一点已经有定理挡着；真正有 Lean 定理积累的是子式整除与 Kronecker 秩，下一步的算术问题（P58、P60）也在那里。两项获批事项只是延期，重启时从类型冻结开始。
