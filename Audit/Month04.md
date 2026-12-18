# Month 04 · 月末审计

状态：月末独立审核（<https://chatgpt.com/s/t_6b24f38fcb78819193a671be901140b4>）：**数学研究成果 B+，工程验收 B，整体有条件通过**；要求修订后再做一次冻结审核。本文件已按该审核修订（§7），**等待冻结审核**。「自评」只是交付方对照计划的判断。冻结结论：据第五个月建议 <https://chatgpt.com/s/t_6b24f8b1e5c08191b6a63e9d216440c7> 所述，第四月**正式验收 B+，工程验收 A−**（冻结审核正文未单独提供）。  
计划周期：2027-02-19 – 2027-03-20（实际提前执行：2026-12-18）。  
依据：[`第四个月开发计划.md`](../第四个月开发计划.md)、[`Research/MonthlyPlans/Month04.md`](../Research/MonthlyPlans/Month04.md)；Week03 审核建议的月末审计范围：前三周和第四周的代码、CI、开放问题、依赖图、公理清单。  
工具链锁定：Lean `v4.37.0` / Mathlib `v4.37.0`（未升级）。

> **数学边界（不变）**：本月没有证明 RH、Weil 正性、显式公式、RvM、Hilbert 表示存在性、\(Q_W=\|Vg\|^2\)、「谱 = 零点」，也没有证明缩放 / 平移群生成元稠定或自伴。Stone 定理不在 Mathlib 中，本仓库没有把它设为公理；`StoneGeneratorStatement` 是未证 `Prop`。阿代尔类空间 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 在本仓库中**没有定义**。

## 1. 四周交付总览

| 周次 | 模块 | 审核评级 | 核心成果 |
|---|---|---|---|
| Week 01 | `ATNP/Physics/Padic.lean`、`ATNP/Physics/Adeles.lean` | **A−**（<https://chatgpt.com/s/t_6b24d0dd3ea481919e0523e8b5fc03fe>） | 经典乘积公式；`AdeleRing ℤ ℚ` 按素数取分量、受限性、阿代尔范数乘积公式；`InfiniteAdeleRing ℚ ≃+* ℝ` |
| Week 02 | `ATNP/Physics/AdelicMeasure.lean`、`ATNP/Physics/UnitaryDilation.lean` | **A−**（<https://chatgpt.com/s/t_6b24d74aeec8819190b58a357314f345>） | \(dx/x\) 及缩放不变；\(L^2(\mathbb R_{>0},dx/x)\) 上实际构造的幺正缩放群；对数坐标酉同构；\(\mathbb Q_p\) 在 Borel 结构下的 Haar 测度 |
| Week 03 | `ATNP/Physics/StrongContinuity.lean`、`ATNP/Physics/StoneGenerator.lean` | **A−**（<https://chatgpt.com/s/t_6b24de0a3170819180c83d5e68994b1a>） | 整个 \(L^2\) 上强连续；`LinearPMap` 生成元与对称性；Stone 结论为未证 `Prop` |
| Week 04 | `ATNP/Physics/MellinDynamics.lean`、`ATNP/Physics/AdelicScaling.lean` | 随月末审核：M4-09 通过、M4-10 部分完成 | 缩放 ↔ 相位乘法；\(\operatorname{Re}s=0\) 上 Mellin = 对数坐标 Fourier；平移 ↔ \(e^{-2\pi it\xi}\)；\(x^{1/2}\) 扭转；\(\mathbb A_{\mathbb Q}\) 上阿基米德缩放与 \(\mathbb Q^\times\) 相容 |

## 2. 目标对照验收表（M4-01 – M4-11）

| 编号 | 项目 | 计划目标 | 实际交付（`文件 :: 声明`） | 自评 |
|---|---|---|---|---|
| M4-01 | 局部 \(p\)-进结构 | B | `ATNP/Physics/Padic.lean :: rat_product_formula`、`finite_setOf_padicNorm_ne_one` | B+ |
| M4-02 | \(\mathbb A_{\mathbb Q}\) + 受限积接口 | B+ | `ATNP/Physics/Adeles.lean :: eventually_norm_finiteAdeleComponent_le_one`、`ratAdele_norm_algebraMap_eq_one`、`ratInfiniteAdeleEquivReal` | A− |
| M4-03 | 阿代尔测度研究 | B | `ATNP/Physics/AdelicMeasure.lean :: multHaar_eq_withDensity`、`measurePreserving_mul_left_multHaar`、`exists_padic_addHaar`。只有局部结论；\(\mathbb A_{\mathbb Q}\) 与类空间上的测度未构造（P14、P15） | B−（部分） |
| M4-04 | \(L^2(\mathbb R_{>0},dx/x)\) 模型 | A− | `ATNP/Physics/UnitaryDilation.lean :: logCoordEquiv` | A− |
| M4-05 | 幺正缩放群 | A | `ATNP/Physics/UnitaryDilation.lean :: dilationHom` | A |
| M4-06 | 强连续性 | A | `ATNP/Physics/StrongContinuity.lean :: continuous_translation_apply`、`continuous_dilation_apply`（整个 \(L^2\)） | A |
| M4-07 | Stone 适用性审计 | B+ | `Research/AdelicPrep/Month04_MathlibSurvey.md` §5；`ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.StoneGeneratorStatement`（未证 `Prop`） | B+ |
| M4-08 | 生成元 + 定义域 | B+（A− 延伸） | `ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.generator`、`generator_isFormalAdjoint`。稠密、\(H\subseteq H^*\)、自伴、\(D(H)=H^1\) 均未证（P18、P19） | B（低于计划 B+：只有对称性） |
| M4-09 | Mellin–Fourier 桥接 | B+ | `ATNP/Physics/MellinDynamics.lean :: mellin_dilation_imagAxis`、`mellin_imagAxis_eq_fourier_logCoord`、`fourier_translate`、`mellin_sqrt_twist`、`lintegral_sqrt_twist`。函数层面；\(L^2\) 层面酉共轭未证（P21） | B+ |
| M4-10 | 阿代尔类空间上的缩放 | B | `ATNP/Physics/AdelicScaling.lean :: adeleScale`、`adeleScale_mul`、`adeleScale_smul`、`adeleScale_orbit`。只到「\(\mathbb A_{\mathbb Q}\) 上作用 + 与 \(\mathbb Q^\times\) 相容」；商、商上的测度与 \(L^2\) 未做 | B−（只到第 2 层） |
| M4-11 | 月末审计 | 必需 | 本文件；修订见 §7 | 审核：待修订 → 已按审核修订，待冻结审核 |
| — | 谱 = 零点 / Weil 正性 / RH | 不在范围 | 未涉及 | — |

自评整体：**B+**（与计划目标一致；M4-03、M4-08、M4-10 低于各自目标，M4-02 高于目标）。

## 3. 构建、公理与 CI 证据

### 3.1 统一入口

`scripts/verify_month04.sh`（`set -euo pipefail`，任何检查失败即非零退出）：根导入（8 个模块）、关键声明 grep、「`StoneGeneratorStatement` 未被无条件断言」检查、源码无 `sorry` / `axiom` 检查、`lake build`、`lake env lean ATNP.lean`、八个模块逐个 `lake env lean`、调研名称 `#check`（`scripts/Month04MathlibSurvey.lean`）、`scripts/Month04Axioms.lean` 的 100 条 `#print axioms`，以及（自 `3c5dcee` 起）全常量公理扫描 `scripts/Month04AxiomsAll.lean`。Month 03 回归由 `scripts/verify_month03.sh` 执行；CI `lean_action_ci.yml` 先后运行这两个脚本，都是必跑步骤，所以 `verify_month04.sh` 内部不再重复调用 Month 03 回归。

### 3.2 公理清单

| 范围 | 方法 | 结果 |
|---|---|---|
| 脚本列出的 100 个声明（W1 23 + W2 29 + W3 25 + W4 23） | `scripts/Month04Axioms.lean`，每条 `#print axioms`；脚本核对条数 | 全部只依赖 `[propext, Classical.choice, Quot.sound]` |
| 八个模块中的**全部**常量（含自动生成的辅助常量） | `scripts/Month04AxiomsAll.lean`（`3c5dcee` 版）：先检查八个模块都在 `env.header.moduleNames` 中，否则报错；对模块属于这八个的每个常量调用 `Lean.collectAxioms`；逐模块计数，任一模块计数为 0 即报错；存在非标准公理即报错 | Padic 14、Adeles 24、AdelicMeasure 14、UnitaryDilation 45、StrongContinuity 14、StoneGenerator 68、MellinDynamics 11、AdelicScaling 13；`constants scanned: 203; with non-standard axioms: 0`。日志 [`Audit/logs/month04_all_constants_axioms.md`](logs/month04_all_constants_axioms.md)（首行 `3c5dcee`），并在 CI run 50261019044 中执行 |
| 源码 | `rg '\bsorry\b|^\s*axiom ' ATNP ATNP.lean` | 无匹配 |
| `StoneGeneratorStatement` 的使用 | `rg StoneGeneratorStatement ATNP`（`StoneGenerator.lean` 之外） | 无匹配；在 `StoneGenerator.lean` 内只作为定义与 `generator_isClosed_of_stone` 的显式假设出现 |

范围说明：第二行覆盖了 Month 04 八个模块中声明的全部常量，不覆盖 Month 01–03 的模块（它们由 `verify_month03.sh` 的 57 个声明审计）。反向测试：把该脚本的 `import ATNP` 换成只导入 `ATNP.Physics.StoneGenerator` 后运行，输出 `error: module not loaded: ATNP.Physics.Padic`，退出码 1——缺模块时不会给出看似正常的较小总数。

### 3.3 CI（每个提交与其自己的 run 绑定）

| 周 | 提交 | 内容 | CI run | 结论 |
|---|---|---|---|---|
| 计划 | `f7c8d64` | 月计划 | [50228558341](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50228558341) | success |
| W1 | `35d8a23` | 任务单 | [50229504594](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50229504594) | success |
| W1 | `017d3e2` | 代码 | [50231634312](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50231634312) | success |
| W1 | `8e448b5` | 文档 | [50232005025](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50232005025) | success |
| W2 | `9f20d55` | 代码 | [50240509284](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50240509284) | success |
| W2 | `2dd6ee6` | 文档 | [50241104789](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50241104789) | success |
| W3 | `f0c4675` | 代码 | [50244497096](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50244497096) | success |
| W3 | `075c421` | 文档 | [50245360788](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50245360788) | success |
| W4 | `6a84b98` | 代码 | [50249095197](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50249095197) | success |
| W4 | `d4a3bb8` | 文档 + 月末审计初版 | [50250220329](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50250220329) | success |
| 月末修订 | `3c5dcee` | 全常量扫描加固并接入 `verify_month04.sh` | [50261019044](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50261019044) | success，`headSha` = `3c5dcee2c39935063907c710da33c3b682767c5b`；CI 日志含八个模块各自的常量计数与 `all-constants axioms OK` |

构建日志（干净工作树、首行为 SHA）：`Audit/logs/month04_all_constants_axioms.md`（`3c5dcee`：`lake build`、`lake env lean ATNP.lean`、`verify_month04.sh`、`verify_month03.sh`、`Month04AxiomsAll.lean` 五条命令，退出码均为 0）、`Research/WeeklyReports/Month04/Week02-verify.log`（`9f20d55`）、`Week03-verify.log`（`f0c4675`）、`Week04-verify.log`（`6a84b98`）。Week01 没有单独的日志文件，证据是 CI run 50231634312。

## 4. 依赖图

完整依赖见 [`Research/ProofDependencies/Month04.md`](../Research/ProofDependencies/Month04.md)（W1–W4 各一节）。主干：

```
Padic ─ Adeles ─────────────────────────────── AdelicScaling (W4: 𝔸_ℚ 上作用、ℚ^× 相容)
AdelicMeasure (dx/x) ─ UnitaryDilation (U_t, logCoordEquiv)
   ├─ StrongContinuity (整个 L² 上强连续)
   │    └─ StoneGenerator (LinearPMap 生成元、对称；StoneGeneratorStatement 未证)
   └─ MellinDynamics (W4: 函数层面的 Mellin/Fourier 恒等式；导入 StoneGenerator 只为共享 multHaar 等)
```

没有任何节点依赖 RH、Weil 正性、显式公式或 `StoneGeneratorStatement`（`generator_isClosed_of_stone` 把后者作为显式假设，除外）。`AdelicScaling` 与 `UnitaryDilation` 之间没有依赖边。

## 5. 开放问题（本月相关）

| 编号 | 问题 | 月末状态 |
|---|---|---|
| P8 | Stone 定理 | Mathlib 缺口；本仓库有抽象接口、生成元与对称性；结论为未证 `Prop` |
| P13 | 阿代尔缩放动力学 | 实数模型：幺正、强连续、生成元对称、Mellin 侧为相位乘法；阿代尔侧只到 \(\mathbb A_{\mathbb Q}\) 上作用 |
| P14 | 阿代尔类空间 | 未定义；缩放与 \(\mathbb Q^\times\) 相容已证 |
| P15 | \(\mathbb A_{\mathbb Q}\) 上 Haar 测度 | 未构造 |
| P16 | \(\mathbb Q_p\) 的可测结构 | Mathlib 无实例；以实例参数处理 |
| P17 | 完整阿代尔缩放群 | 部分（阿基米德分量） |
| P18 | 生成元稠定、自伴 | 未证；\(H\subseteq H^*\) 也未证（需稠密定义域） |
| P19 | \(D(H)=H^1\)、\(H\varphi=-i\varphi'\) | 未证 |
| P20 | \(U_t=e^{-itH}\) 的函数演算 | Mathlib 缺口 |
| P21 | \(L^2\) 层面 Fourier 酉共轭 \(T_t\) 为乘法算子 | 未证 |

详见 [`Research/OpenProblems.md`](../Research/OpenProblems.md)。

## 6. 审计发现

| 编号 | 发现 | 处理 |
|---|---|---|
| A4-1 | Week03 审核正文称「\(H\subseteq H^*\) 已证」，与代码不符 | 已在 Week04 周报 §5、P18、Definitions §3.3 更正：只证了 `IsFormalAdjoint` |
| A4-2 | 脚本 `#print axioms` 只覆盖 100 个列出的声明 | 月末补做八个模块全部常量的审计（§3.2），结果相同 |
| A4-3 | `MellinDynamics.lean` 导入 `StoneGenerator`，依赖图上看起来像用到了生成元 | 实际只用到 `multHaar` 等 W2 对象；没有定理引用生成元。记录在依赖图中，不改代码 |
| A4-4 | Week01 无构建日志文件 | 以 CI run 为证据；不补造历史日志 |
| A4-5 | M4-08、M4-10 低于计划目标 | 如实自评；对应开放问题 P18–P21、P14 |
| A4-6 | 月末审核 P0：当前 `master` 的 `ATNP.lean` 缺少两个 Week04 导入、`verify_month04.sh` 只检查六个模块、公理清单只有 W1–W3 | **未能复现**，证据见 §7.1。审核描述的内容与 Week03 提交 `f0c4675` 的文件一致，推测读到的是旧快照。仍按审核要求加固扫描脚本并重新取证（§7.2） |
| A4-7 | 月末审核 P1：全常量扫描的输入环境可能不完整，且未接入 CI | 成立。已加固（检查模块已加载、逐模块计数、失败即报错）、接入 `verify_month04.sh` 与 CI，并在干净工作树重新运行（§7.2） |
| A4-8 | 月末审核 P2：`MellinDynamics` 经 `StoneGenerator` 间接依赖 Stone 接口 | 接受为后续建议：将公共测度定义与动力学定义拆分。本次不改 Lean 代码，记录在案 |

## 7. 月末审核修订（2026-12-18）

依据月末审核 <https://chatgpt.com/s/t_6b24f38fcb78819193a671be901140b4>（数学 B+，工程 B，有条件通过）。不修改任何 Lean 定理，不改变开放问题的状态，不改动历史提交与历史 CI 记录。

### 7.1 P0「当前 `master` 回退」：核对结果

审核称当前 `master` 上 `ATNP.lean` 的导入停在 `StoneGenerator`，`verify_month04.sh` 只检查六个模块。修订前的 `master` 是 `d4a3bb8`，核对如下：

| 核对项 | 方法 | 结果 |
|---|---|---|
| 远端 `master` 的提交 | `git ls-remote origin master` | `d4a3bb8a925298226c5a54cf2675067b2488260e` |
| `ATNP.lean` 内容 | `gh api repos/dgdxzgj-prog/ANTP-RH/contents/ATNP.lean?ref=master` | blob `d403a5a94b00ebfab073e7c20eb8fd6b69242931`；第 16、17 行为 `import ATNP.Physics.MellinDynamics`、`import ATNP.Physics.AdelicScaling` |
| `ATNP.lean` 最后一次修改 | `git log -- ATNP.lean` | `6a84b98`（Week04 代码提交）；之后没有提交修改它 |
| `verify_month04.sh` | `raw.githubusercontent.com/.../master/scripts/verify_month04.sh` | 含 `MellinDynamics` 6 处：导入检查、关键声明、逐模块编译列表 |
| `Month04Axioms.lean` | `grep -c '^#print axioms'` | 100 |
| CI 实际执行 | run 50250220329（`d4a3bb8`）日志 | 八个模块各打印 `OK`，随后 `axioms OK (100 declarations, standard three only)` |

结论：修订前的 `master` 与 `6a84b98` 在这些文件上相同，没有发生回退。审核表中「当前 master」一列（导入止于 `StoneGenerator`、六个模块、只有 W1–W3 公理清单）与 Week03 提交 `f0c4675` 的文件一致。所以没有「恢复导入」类的代码修改；修订后的 `master` 仍然满足审核 P0 列出的全部八项要求，证据是 §7.2 中新的 SHA、CI 与日志。

### 7.2 P1：加固全常量扫描并重新取证

| 项 | 值 |
|---|---|
| 修订提交 | `3c5dcee2c39935063907c710da33c3b682767c5b`（`scripts/Month04AxiomsAll.lean`、`scripts/verify_month04.sh`） |
| CI | [run 50261019044](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50261019044)：success，`headSha` 与修订提交一致 |
| 日志 | [`Audit/logs/month04_all_constants_axioms.md`](logs/month04_all_constants_axioms.md)：首行 `commit: 3c5dcee…`；五条命令退出码均为 0 |
| 八模块独立编译 | 八个模块各 `OK`（日志与 CI） |
| 100 项公理清单 | `axioms OK (100 declarations, standard three only)` |
| 全常量扫描 | 八个模块逐一计数（见 §3.2），合计 203，非标准公理 0；数字是本次实际运行结果 |

扫描脚本的改动：(i) 八个模块必须出现在 `env.header.moduleNames` 中，否则 `throwError`——不会仅因模块名写在数组里就当作已加载；(ii) 输出每个模块的常量数，任一为 0 即报错；(iii) 存在非标准公理即报错，退出码非零。`verify_month04.sh` 检查八个模块各有正计数且非标准公理数为 0。

### 7.3 不变的边界

M4-03、M4-08、M4-10 仍为部分完成。RH、Weil 正性、显式公式、Stone 自伴性（含 \(H\subseteq H^*\)）、谱识别、阿代尔类空间及其上的测度与幺正动力学均**未证明**。`StoneGeneratorStatement` 仍是未证 `Prop`。

**本月到此为止。停止，等待冻结审核；不自动启动第五个月。**
