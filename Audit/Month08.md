# Month 08 · 月末审计

**日期。** 实际执行 2026-12-19；第八个月原计划周期 2027-06-19 至 2027-07-18，四周均提前启动。

依据：[`Research/MonthlyPlans/Month08.md`](../Research/MonthlyPlans/Month08.md) §七–§十；研发方案 V2.0 §五（Gate 与月末停止规则）。周报：[`Week01`](../Research/WeeklyReports/Month08/Week01.md)、[`Week02`](../Research/WeeklyReports/Month08/Week02.md)、[`Week03`](../Research/WeeklyReports/Month08/Week03.md)、[`Week04`](../Research/WeeklyReports/Month08/Week04.md)。

**结论一句话。** 本月弄清了外部算术张量证明的结构，建立了张量谱的有限模型、素数超额的条件化命题和抽象增益比较接口。计划 §十的核心问题——「是否已经找到一个可独立定义、可严格测量、可建立上下界的算术张量对象？」——的答案是**否**：本项目没有具体的价格、具体的上界或下界。黎曼猜想未由本项目证明。

---

## 1. 四周交付总览

| 周 | 主题 | 主要交付 | 独立审核 |
|---|---|---|---|
| 1 | 外部证明结构与关键命题审计（不写 Lean） | `Overview.md`、`ProofArchitecture.md`、`ClaimInventory.md`、`IndependentVerification.md` | A−，有条件通过（[`Audit/Month08_Week01.md`](Month08_Week01.md)）；条件由第 2 周前置核验满足 |
| 2 | Strassen 张量谱的有限模型 | `TensorSpectrum.md`；`ATNP/Tensor/ArithmeticTensorSpectrum.lean` | A−，有条件通过（[`Audit/Month08_Week02.md`](Month08_Week02.md)）；有限维定义域已在第 3 周开始时修正 |
| 3 | 非临界零点与素数超额（\(K=\mathbb Q\)） | `PrimeExcess.md`；`ATNP/NumberTheory/PrimeExcess.lean` | B+，有条件通过（[`Audit/Month08_Week03.md`](Month08_Week03.md)）；原命题 E 撤回，第 4 周修订为命题 E′、S（经第 4 周复审通过，条件化） |
| 4 | 抽象增益与矛盾定理；月末审计 | `GainComparison.md`；`ATNP/Tensor/ArithmeticGain.lean`、`ATNP/Tensor/GainContradiction.lean`；本文件 首轮 B+ 有条件通过；修订后复审 **A−，修改后通过**（[`Audit/Month08_Week04.md`](Month08_Week04.md)；§11、§12） |

## 2. 证据

### 2.1 证据类型（分列，不合并为「独立验证通过」）

| 类型 | 本月内容 |
|---|---|
| Lean kernel 检查 | 四个模块（第 2 周 1 个、第 3 周 1 个、第 4 周 2 个）在本地与 CI 中编译通过；`Month08AxiomsAll.lean` 扫描 139 个常量，非标准公理 0 |
| 独立 worktree 构建 | 每周在独立 worktree 检出提交后运行 `scripts/verify_month08.sh`，日志首行为 `commit: <sha>`：`Week02-verify.log`、`Week03-verify.log`、`Week04-verify.log` |
| CI | 第 2 周 [run 50495067678](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50495067678)、第 3 周 [run 50500095257](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50500095257) success；第 4 周 [run 50508440339](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50508440339) success（`53837f9`） |
| Python 有限样本 | 第 4 周块引理抽样（`Research/Experiments/Month08/Week04/`）；不构成证明 |
| 手写证明 | 第 3 周 §1.3、§1.4；第 4 周修订的引理 3.2、3.3，命题 E′、S。引理 3.3、命题 E′、S 经第 4 周复审通过（阅读复核，未形式化）；§1.3、§1.4 未单独审核 |
| 外部材料 | 「外部声明已读」与「本项目机械核对」，没有任何一项达到「独立数学验证」 |
| 第三方审计 | 每周有独立审核（审核文本）。**审核者没有重跑 Lean 构建、SHA256 检查或依赖闭包脚本**；上面几类工程证据都是本项目自己的 |

### 2.2 依赖审计（三层分列）

`scripts/Month08DependencyAudit.lean` 对每个模块分别报告文件导入层、声明调用层、证明依赖层，三层是三个不同的闭包：

| 模块 | 层 | 禁用项 | 结果 |
|---|---|---|---|
| `ArithmeticTensorSpectrum` | 张量层 | ζ / L 级数；一切其他 `ATNP` 模块 | 三层均 0 |
| `PrimeExcess` | 数论层 | `ATNP.Weil`、`ATNP.Physics`、`BostConnes*`、`ATNP.Tensor` 与更早月份的模块（允许 Mathlib `riemannZeta`） | 三层均 0；未证 `Prop` `LandauOscillationStatement` 只被 `thetaOscillation_of_landau` 使用 |
| `ArithmeticGain` | 增益层（张量层） | ζ / L 级数；一切其他 `ATNP` 模块 | 三层均 0 |
| `GainContradiction` | 增益层（张量层） | ζ / L 级数；`ArithmeticGain` 以外的一切 `ATNP` 模块 | 三层均 0 |

### 2.3 本月冻结清单

`scripts/Month08Final.sha256`（4 个模块）：

```text
ATNP/Tensor/ArithmeticTensorSpectrum.lean
ATNP/NumberTheory/PrimeExcess.lean
ATNP/Tensor/ArithmeticGain.lean
ATNP/Tensor/GainContradiction.lean
```

逐周清单：`scripts/Month08Week02.sha256`（有限维修订后的张量谱模块）、`scripts/Month08Week03.sha256`（`PrimeExcess.lean`）。第七个月的 29 个冻结模块（`scripts/Month07Final.sha256`）本月未改动。`verify_month08.sh` 检查以上三份清单。

第 4 周的两个模块在本次审核前就列入冻结清单。若审核要求修改，修改后重新生成清单并在审核归档中记录，不改写本月历史提交。

## 3. 最终验收表（计划 §八）

「没有提交证据的项目不标记为通过。」

| 编号 | 验收项目 | 判定 | 证据 | 说明 |
|---|---|---|---|---|
| M08-01 | 外部版本固定 | **通过** | `Overview.md` §M8：提交 `d8a83e95…`、工具链 v4.34.1、Mathlib 提交、论文 `paper.pdf` SHA-256、主定理实际导入的外部包 | 第 1 周审核 A− |
| M08-02 | 证明架构 | **通过**（限文件层与陈述层） | `ProofArchitecture.md`：论文侧与 Lean 侧依赖图、比较定理逐步拆解、闭包统计 | 外部的声明级与证明级依赖没有做（外部工具链不同，本项目不构建外部仓库） |
| M08-03 | 关键命题清单 | **通过** | `ClaimInventory.md`：20 条命题，含定义、前提、结论、状态 | 无一达到「已验证」 |
| M08-04 | 张量谱基础 | **通过**（限有限模型） | `TensorSpectrum.md`：限制预序、单位张量、张量秩、展平秩的定义与结构性质 | 展平秩只是部分公理函数；乘法性与直和可加未形式化（P37） |
| M08-05 | 张量谱 Lean 模型 | **通过** | `ArithmeticTensorSpectrum.lean`；`Week02-verify.log`；CI run 50495067678 | 有限维定义域修正后以 `Month08Week02.sha256` 锁定 |
| M08-06 | 素数超额研究 | **通过**（条件化） | `PrimeExcess.md`：命题 E′、S 的量词与参数完整，条件化于 H1(\(\mathbb Q\)) | 第 3 周命题 E 已撤回；修订版（块引理第 4 步按审核修订）经第 4 周复审通过，仍条件化于 H1(\(\mathbb Q\))。验收要求的是「条件完整的命题」，不是无条件证明 |
| M08-07 | 素数超额 Lean 接口 | **通过** | `PrimeExcess.lean`；`Week03-verify.log`；CI run 50500095257 | 已证（初等步骤）与未证（`LandauOscillationStatement`）分开；第 3 周审核：工程通过 |
| M08-08 | 增益定义 | **通过**（抽象） | `GainComparison.md` §1；`ArithmeticGain.lean :: configGain` | 只有形状，没有具体价格 |
| M08-09 | 抽象上下界接口 | **通过** | `GainComparison.md` §2、§3；`GainContradiction.lean :: UpperBound`、`LowerBound` | 完整的假设清单与量词结构；与外部比较定理逐步对应 |
| M08-10 | 矛盾比较定理 | **通过** | `GainContradiction.lean :: gain_contradiction` 等；只依赖标准三公理 | 抽象定理；`Week04-verify.log`（`53837f9`，exit 0）；CI [run 50508440339](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50508440339) |
| M08-11 | 工程审计 | **通过** | `verify_month08.sh`；`Month08Axioms.lean`（111 个声明）、`Month08AxiomsAll.lean`（139 个常量）、`Month08DependencyAudit.lean`（四个模块三层）；逐周 worktree 日志与 CI | 审核者未重跑 |
| M08-12 | 路线可行性 | **通过** | 本文件 | 判断见 §4–§6 |

## 4. Gate 判定（V2.0 §五）

| Gate | V2.0 要求 | 本月判定 | 理由 |
|---|---|---|---|
| A 素数超额 | 非临界零点在明确条件下推出可利用的素数计数异常（稳定、足够强） | **未通过** | 只有两类结果：频繁振荡（Landau 路线，文献，未核对）；条件化于 H1(\(\mathbb Q\)) 的逐尺度超额（命题 E′、S，手写，经复审通过）。V2.0 §10：没有带零点的显式公式时，Gate A 只能以条件化 `Prop` 达到「陈述完整」，不能以「已证」通过 |
| B 张量谱测量 | 测量具有所需的张量积、直和、局部映射单调性等性质 | **未通过** | 已证的只有零、限制单调、\(\langle r\rangle\mapsto r\)、\(\le\mathrm R\)；乘法性与直和可加只有手写证明（P37）。按 V2.0，展平秩不得称为已建立的 Strassen 谱测量 |
| C Frobenius / Dwork | — | **未到达** | 不在本月范围 |
| D 独立上下界 | 同一对象、参数与假设一致、量词相容、下界不依赖待排除的结论 | **未到达** | 抽象接口满足全部四条（第 4 周，Lean 实例验证每一条的必要性）；但没有具体上界或下界，计划 §5.3 规定此时标「未到达」。不得组合为矛盾 |
| E Weil 正性与谱连接 | — | **未到达** | 不在本月范围 |

**月末停止规则。** Gate A、B 本月首次判定为「未通过」。若第九个月仍未通过、且没有新的数学输入，按 V2.0 规则资源转向其他主线。

## 5. 月末决策（计划 §九）

| 决策 | 判定 | 依据 | 含义 |
|---|---|---|---|
| D8-A 张量谱路线（Gate B） | **部分通过** | 有限模型已建立，可独立复现（Lean）；但不是谱点 | 缩小定义范围，继续研究（P37 的乘法性与直和可加；不开发边界秩、渐近秩、量子泛函，按第 2 周审核） |
| D8-B 素数超额路线（Gate A） | **部分通过** | 缺失的部分已经明确：H1(\(\mathbb Q\))（P42）、`RoundStatement`（P46）、引理 3.3 与命题 E′、S 的审核；常数不有效 | 暂停依赖逐尺度超额的张量构造；保留条件化陈述 |
| D8-C 增益比较路线（预备 Gate D） | **部分通过** | 同一对象上的抽象接口已确定，量词结构与外部比较定理一致；具体对象、上界、下界都没有 | 保留抽象接口，继续寻找具体构造；**不继续堆积形式化代码** |

## 6. 路线判断与对第九个月的建议（只给建议，不启动）

**桥梁问题（第 3 周审核四）。** 抽象矛盾要变成具体矛盾，需要四个输入：具体价格对、由超额推出的上界、构造下界、频繁超额（`GainComparison.md` §6）。本项目只有第四项的条件化版本，前三项都没有。其中上界（桥梁）依赖的局部域工具——单一特征 0 价格的乘积公式、约化、Dwork 斜率、七条定律——正是计划中第九个月 Frobenius / Dwork（Gate C）的内容。

建议（由用户决定）：

1. **若继续主线 A**：第九个月只研究桥梁的数学部分，即外部 `arithmeticBound` 中 `estimate` 一层的局部比较（P34、P35、P48），以「能否在 \(\mathbb Q\) 上写出一个条件完整的上界命题」为验收，不新增增益层 Lean 代码。
2. **若一个月内桥梁仍无条件完整的陈述**：按停止规则，主线 A 的资源转向其他主线（V2.0：主线 B Weil 正性限定函数类，或主线 C）。
3. 不建议的方向：
   - 继续扩充抽象接口；
   - 把第七个月的 \(\Delta I\) 当作增益对象（维数障碍已证，且不是同一对象）；
   - 在命题 E′、S 审核前把它们接入 Lean（第 3 周审核八.5）。

## 7. 全部未完成任务

| 类别 | 项目 |
|---|---|
| 外部审计 | P34（上界内部均匀性）、P35（局部比较与 `[ACH]` A.1）、P36（tag 测试）、P40（价格 ⇒ 谱点的独立验证） |
| 张量谱 | P37（乘法性、直和可加）、P38（\(\mathrm R(W)=3\)）、P39（边界秩等，未定义） |
| 素数超额 | P41（Landau–Ingham）、P42（H1(\(\mathbb Q\))）、P43（H2，已被引理 3.3 取代；复审通过后关闭）、P44（引理 3.2、3.3 的 Lean 化）、P45（\(\neg\)RH ⇒ 非临界零点；无实零点）、P46（`Smoothed` ⇒ `BandExcess`，`RoundStatement`） |
| 增益 | P47（具体价格对）、P48（具体上界 / 桥梁）、P49（构造下界）、P50（外部 `Admissible` 的 \(n\ge1\) 与退化配置约定） |
| 审核 | 第 4 周复审 A−，修改后通过；块引理的 Lean 化未做（P44） |
| 有效常数 | P51（块引理 \(n\ge2\) 的有效 \(L_1,\tau,\ell\)） |
| 用户决定 | C5（`UnresolvedProblems.md`）；第七个月月末最终验收；R20（`ATNP/Core.lean`）；第九个月方向 |

## 8. 边界核对（计划 §7.2、§十一）

| 要求 | 核对 |
|---|---|
| 不允许 `sorry`、`native_decide`；不新增公理 | verify 脚本检查四个模块与全部 `ATNP` 源文件；139 个常量只依赖标准三公理 |
| 不把外部定理标记为本项目成果 | 外部结论一律为「外部声称，本项目未复核」；三级状态分列 |
| 不用普通秩冒充 Strassen 谱 | 展平秩称「部分公理函数」；Gate B 未通过 |
| 不用抽象矛盾定理冒充具体上下界 | Gate D「未到达」；模块文档写明 |
| 不用形式化接口冒充解析证明 | Lean 中没有无条件的素数超额；命题 E′、S 不在 Lean 中 |
| 不修改冻结模块 | `sha256sum -c scripts/Month07Final.sha256` 通过 |
| 外部仓库不复制、不导入 | 四个模块的导入只有 Mathlib 与本项目模块 |
| 外部 gain 不是 von Neumann 熵 | 各文档写明，不假定映射 |

## 9. 自评

**本月 B+（待用户审核）。**

- 理解外部结构（目标 1）：完成到陈述层与文件层，证明层没有读完。
- 独立的张量谱模型（目标 2）：只是有限模型，不是谱点。
- 零点与超额的严格联系（目标 3）：条件化，第 3 周有一次证明错误，经审核发现并已撤回。
- 抽象增益比较定理（目标 4）：完成。
- 第九个月是否具备 Frobenius / Dwork 的条件（目标 5）：判断是「只具备研究桥梁数学部分的条件，不具备形式化条件」。

本月对核心问题的回答是否定的。按计划，这意味着应调整路线，而不是扩大项目规模（§6）。

## 10. 不声称

- 不声称 RH、Weil 正性、显式公式或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- 不声称复现了外部 ERH 证明的任何一个主要分支。外部 `openai/math` 的结论（含 Dedekind ζ 的扩展 RH）是外部声称，本项目未复核。
- **黎曼猜想未由本项目证明。**

## 11. 第 4 周审核后的修订与最终归档状态（2026-12-20）

第 4 周审核（[`Audit/Month08_Week04.md`](Month08_Week04.md)）：**B+，有条件通过，修改后归档**；不接受自评 A−。审核对 M08、Gate 与 D8 的判定没有提出异议，认为「没有具体价格、没有具体上下界，Gate D 未到达」的判断准确，并赞成停止扩张增益层形式化代码。

**必修修改（已完成，只改文档）：**

- `PrimeExcess.md` §3.3：块引理第 4 步 \(\ell=\min(\tau/\Lambda,L_1/2)\)，补端点论证与逐步自查；
- §3.4、§3.5：命题 E′、S 的复查，结论不变；
- 审核状态更新：本文件、`OpenProblems.md`、周报。

**建议事项：**

- 单项情形的有效常数已给出；\(n\ge2\) 的有效常数登记 P51；
- H1(\(\mathbb Q\))、`RoundStatement` 的三级状态核对见 `PrimeExcess.md` §3.8：外部有证明项，本项目未复核；
- 块引理未形式化，独立数学审计未完成（P44）。

**本月判定不变**：M08-01–12 如 §3；Gate A、B 未通过，C、D、E 未到达；D8-A/B/C 部分通过。本月冻结清单 `scripts/Month08Final.sha256` 不变（四个 Lean 模块未改动）。

**最终归档条件**：修订后的块引理、命题 E′、S 经复审。复审前本月处于「修改完成，待最终归档」状态。

**第九个月**：按审核意见不启动。审核建议的三个关键问题与 §6 一致：H1 验证、`RoundStatement` 验证、增益桥梁（具体价格 \(H,J\)）；其中增益桥梁决定路线能否继续。是否启动、方向如何，由用户决定。

黎曼猜想未由本项目证明。

## 12. 第八个月最终归档（2026-12-20）

**第 4 周最终验收：A−，修改后通过**（[`Audit/Month08_Week04.md`](Month08_Week04.md) §八）。复审逐步检查了块引理 3.3 的四步、命题 E′ 的三个环节（分块归一化、主导项下界、量词次序）与命题 S 的八项构造条件，均通过；E′、S 是条件化的手写证明。

**各周最终状态：**

| 周 | 最终状态 |
|---|---|
| 1 | A−，有条件通过；条件由第 2 周前置核验满足 |
| 2 | A−，有条件通过；有限维定义域已修正并以 `scripts/Month08Week02.sha256` 锁定 |
| 3 | B+，有条件通过；原命题 E 撤回，由第 4 周的命题 E′、S 取代 |
| 4 | A−，修改后通过 |

**本月判定（不变）：**

- M08-01–12 如 §3。M08-06 的依据由「待复审」改为「复审通过，条件化」。
- Gate A、B 未通过；Gate C、D、E 未到达。
- D8-A、D8-B、D8-C 均为部分通过。

**冻结。** 本月冻结清单 `scripts/Month08Final.sha256`（4 个 Lean 模块）自 `53837f9` 起未变；第七个月的 29 个冻结模块未改动。审核后的修订只改文档。

**证据纪律（复审评价）。** 本月区分了五类内容：数学上已证明的、Lean 内核已检查的、依赖外部定理的、只是研究假设的、仍然缺失的桥梁。本月的证据链如下：

| 环节 | 状态 |
|---|---|
| H1(\(\mathbb Q\)) | 外部有证明项（本项目机械核对），**未独立验证**；外部 `primeWeight` 在 \(\mathbb Q\) 时是否恰为 `dLog` 未核实 |
| H1(\(\mathbb Q\)) ⇒ E′ ⇒ S | 手写证明，复审通过 |
| S ⇒ `BandExcess` | 条件化于外部 `RoundStatement`（外部有证明项，**未独立验证**） |
| `BandExcess` ⇒ 频繁超额 | 未做 |
| 频繁超额 ⇒ 增益上界（桥梁） | 未做；没有具体价格 |
| 增益下界 | 未做 |
| 抽象比较 ⇒ 矛盾 | Lean 已证（逻辑接口） |

**保留的未解决问题**（复审指定）：P42（独立验证 H1(\(\mathbb Q\))，尤其是权重实例化）、P46（独立验证 `RoundStatement`）、P50（外部 `Admissible` 的 \(n\ge1\) 与退化配置约定）、P51（块引理的有效常数，多项情形）。其余见 §7。

**第九个月。** 本归档不启动第九个月。复审建议：以 P42、P46 与具体算术增益桥梁为主要对象，不再扩张没有具体算术内容的抽象形式化层。是否启动、何时启动，由用户决定。

**第八个月归档完成。** 黎曼猜想未由本项目证明。

