# Month 03 · 月末验收报告

状态：独立审核（<https://chatgpt.com/s/t_6b24b15ca44c8191aa201d62f0dcb351>）：**第三月数学成果 A−，工程与验收完整度 B，整体 B+（有条件通过）**。本次按最终修订任务统一报告状态、非零性表述、二次型性质边界与 CI 证据。  
计划周期：2027-01-20 – 2027-02-18（实际提前执行：2026-12-17 – 2026-12-18）。  
依据：[`第三个月开发计划.md`](../第三个月开发计划.md)、[`Research/MonthlyPlans/Month03.md`](../Research/MonthlyPlans/Month03.md)。  
工具链锁定：Lean `v4.37.0` / Mathlib `v4.37.0`（未升级）。

> **核心数学边界（不变）**：黎曼猜想（`RHStatement`）没有被证明；Weil 正性（`IsPositive weilQuadraticForm`）没有被证明；Hilbert 表示存在性（`WeilNormSquareRepresentationExists weilQuadraticForm`）没有被证明；经典 Weil 显式公式（`ExplicitFormulaStatement`）与 Riemann–von Mangoldt 公式（`RiemannVonMangoldtStatement`）均没有被证明。以上命题在 Lean 中均为未证明的 `Prop`，没有任何一项被设为 `axiom`。

## 1. 四周交付总览

| 周次 | 核心模块 | 阶段审核评级 | 核心成果 |
|---|---|---|---|
| Week 01 | `ATNP/Weil/ZeroSum.lean` | **B+**（复审通过） | 代数重数 `zeroMultiplicity`、非平凡高度截断有限性、草稿计数函数、有限加权和 `ZeroSumFinite`、`ZeroSumWeightedAbsConv`、`MultiplicityZeroSum` |
| Week 02 | `ATNP/Weil/ZeroSumConvergence.lean` | **B+**（有条件通过；P0 经确认系误会） | 抽象加权绝对收敛定理（RH 无关）、Mellin 双因子衰减、条件 zeta 桥接 |
| Week 03 | `ATNP/Weil/ZeroSymmetry.lean`、`ATNP/Weil/ExplicitFormula.lean` | **A−**（通过） | 共轭对称与重数不变、正/绝对虚部计数桥接、RvM 条件接口、Bombieri (2000) 显式公式四项与截断、数值归一化核对 |
| Week 04 | `ATNP/Weil/ExplicitFormula.lean`（补全）、`ATNP/Weil/WeilQuadraticForm.lean`、`Research/AdelicPrep/Month03.md` | 独立审核：数学 **A−**，整体 **B+**（有条件通过） | **无条件** `archimedeanIntegrable`、`mellin_mellinDual` 与极点对称、正式 Weil 二次型候选与截断收敛、Hilbert 接口依赖连接、阿代尔预备报告 |

## 2. 目标对照验收表（M3-1 – M3-10）

| 编号 | 项目 | 计划目标 | 实际交付（`文件 :: 声明`） | 自评 |
|---|---|---|---|---|
| M3-1 | 重数 + 有限截断 | A | `ZeroSum.lean :: zeroMultiplicity`, `nontrivialZerosImBounded_finite`, `ZeroSumFinite`, `MultiplicityZeroSum` | A |
| M3-2 | 抽象绝对收敛 | A | `ZeroSumConvergence.lean :: weightedSummable_of_countingBound_of_decay`, `rapidDecayOn_zeroPairTerm_testMellin`；`ZeroSymmetry.lean :: zeroMultiplicity_conj`, `nontrivialZeroCountingBound_of_positive` | A |
| M3-3 | 完整 \(N(T)\) 形式化 | B 或 D | `ZeroSymmetry.lean :: RiemannVonMangoldtStatement`（未证 `Prop`）⇒ `positiveZeroCountingBound_of_riemannVonMangoldt` ⇒ `nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt` | 接口 A；公式本身 D |
| M3-4 | 显式公式分项 + 归一化 | B | `ExplicitFormula.lean :: PrimePowerContribution`, `PoleCorrection`, `ArchimedeanContribution`, `ZeroContribution`, `archimedeanIntegrable`（无条件）, `mellin_mellinDual`；Bombieri (2000) 归一化冻结 + 数值核对 | A |
| M3-5 | 无条件完整显式公式 | D 可接受 | `ExplicitFormula.lean :: ExplicitFormulaStatement`（未证 `Prop`） | D（符合预期） |
| M3-6 | Weil 二次型候选 | A | `WeilQuadraticForm.lean :: weilQuadraticFormTruncated`, `weilQuadraticForm`（候选泛函已定义，非零性未证） | A（定义）；非零性未证 |
| M3-7 | 代数 / 收敛 API | A 或 B | 无条件：`weilQuadraticForm_smul`、`zeroPairTerm_conj_eq`；条件于 `MultiplicityOneSubConjInvariant`：`weilPairingSumTruncated_im_eq_zero`；条件于 `NontrivialZeroCountingBound` / `RiemannVonMangoldtStatement`：`tendsto_weilQuadraticFormTruncated`；条件于 `RHStatement`：`weilQuadraticFormTruncated_nonneg_of_RH`；条件于 `WeilNormSquareRepresentationExists`：`weilQuadraticForm_isPositive_of_hilbertRep`。完整极化恒等式、半双线性形式与完整二次型结构尚未全部建立 | B+（齐次性与条件接口完成） |
| M3-8 | Weil 正性 | D | `IsPositive weilQuadraticForm` 未证（仅条件于 `RHStatement` 的截断非负与条件于 `HilbertRep` 的依赖链） | D（符合预期） |
| M3-9 | Hilbert 表示存在性 | D | `WeilNormSquareRepresentationExists weilQuadraticForm` 未证 | D（符合预期） |
| M3-10 | 阿代尔预备报告 | B | `Research/AdelicPrep/Month03.md`（阿代尔/类空间、\(L^2(\mathbb{R}_{>0}, dx/x)\)、Stone 前置） | B |

## 3. 构建、公理与证据边界

统一验证入口：`scripts/verify_month03.sh`（已在 GitHub Actions `lean_action_ci.yml` 中作为构建后必跑步骤）。

- **根模块导入**：`ATNP.lean` 导入全部 5 个 Month 03 模块（`ZeroSum`、`ZeroSumConvergence`、`ZeroSymmetry`、`ExplicitFormula`、`WeilQuadraticForm`）。
- **编译**：`lake build` 成功（7535 个作业）；`ATNP.lean` 及 5 个 Month 03 模块均单独通过 `lake env lean`。
- **公理审计**：`scripts/Month03Axioms.lean` 覆盖 Month 03 全部 57 个关键声明，均只依赖 `[propext, Classical.choice, Quot.sound]`；`ATNP/` 与 `ATNP.lean` 中无 `sorry`，无 `axiom`。
- **GitHub Actions 实证（Week 04，不复用 Week 03 记录）**：
  - `c97d0f73cef2039f92a8259604103ed3bec28d91` → Run [50211579596](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50211579596)（Success，2026-12-18）；
  - `f75981956f2869cb2812ed10975198dcf01232ef` → Run [50219819592](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50219819592)（Success，2026-12-18）。
- **证据边界**：定理级 `#print axioms` 覆盖 57 个声明，不等于对仓库全部定理的穷尽传递闭包审计；数值脚本 `scripts/explicit_formula_numeric_check.py` 是归一化 sanity check，不是形式化证明。

详细日志：`Audit/logs/month03_week04_build_axioms.md`。
