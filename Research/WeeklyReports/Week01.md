# ATNP-RH-W01：第一周验收报告

验收日期：2026-12-17。  
验收方式：只检查现有工程，不改写 Lean 代码、工具链或目录。  
本次 `lake build` 的完整标准输出和标准错误已保存为 [Week01-build.log](Week01-build.log)。

## 验收结论

**B：部分通过。**

Lean 工程、Mathlib 引用、RH 命题形式化和两条已编译定理通过了本次实际检查。Git 初始提交没有完成，因此不能把第一周整项标为通过。没有运行过的项目都不标为通过。

| 检查项 | 本次是否实际执行 | 结果 |
|---|---|---|
| Lean、Mathlib、Lake 版本与配置一致 | 是 | 通过 |
| `lake build` | 是，退出码 0 | 通过 |
| 项目目录 | 是 | 通过 |
| Git 状态 | 是 | 不通过：已暂存，没有提交 |
| `.cursor/rules/` | 是，读了三份规则 | 通过 |
| RH 定义使用 Mathlib 的 `riemannZeta` | 是，对照了 Mathlib 源码 | 通过 |
| `sorry`、项目公理、未声明的关键假设 | 是 | 通过 |
| 猜想被标成已证明定理 | 是 | 通过：没有发现这种标记 |
| GitHub Actions | 否 | 未验收：工作流文件存在，本次没有运行 |

## 环境和版本信息

本次在仓库根目录执行 `lean --version` 与 `lake --version`：

| 项目 | 实际值 | 配置位置 |
|---|---|---|
| Lean | `4.37.0`，`x86_64-unknown-linux-gnu`，提交 `8ace68f13a4e75a6379035dc8cb6366221ca8c1d` | 由 `lean-toolchain` 选择 |
| Lake | `5.0.0-src+8ace68f`（Lean `4.37.0`） | 同上 |
| 工具链 | `leanprover/lean4:v4.37.0` | `lean-toolchain` |
| 包名 | `ATNP` | `lakefile.toml` |
| Mathlib 要求 | `scope = "leanprover-community"`，`rev = "v4.37.0"` | `lakefile.toml` |
| Mathlib 锁定修订 | `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`，`inputRev = "v4.37.0"` | `lake-manifest.json` |

`lakefile.toml` 还设置了 `relaxedAutoImplicit = false`、`weak.linter.mathlibStandardSet = true` 和 `linter.style.header = false`。版本文件与清单一致。本次没有修改这些配置。

## 项目结构

本次 `find` 看到的项目文件如下。`.lake` 与 `.git` 未展开。

```text
ATNP.lean
ATNP/Basic/Definitions.lean
ATNP/Basic/LeanBasics.lean
ATNP/Basic/RHStatement.lean
.cursor/rules/project.mdc
.cursor/rules/lean-proof.mdc
.cursor/rules/research.mdc
.github/workflows/create-release.yml
.github/workflows/lean_action_ci.yml
.github/workflows/update.yml
lakefile.toml
lake-manifest.json
lean-toolchain
.gitignore
README.md
PROJECT_STATUS.md
MATHEMATICAL_LEDGER.md
RESEARCH_LOG.md
process.md
Research/Definitions.md
Research/Conjectures.md
Research/OpenProblems.md
Research/ProofDependencies.md
Research/ResearchRoadmap.md
Research/WeeklyReports/Week01.md
Audit/Assumptions.md
Audit/Axioms.md
Audit/Verification.md
研发方案.md
第一个月开发计划.md
```

第 2 周及以后的 `Analysis`、`Physics`、`Weil` 和 `Experiments` 目录尚未建立。这与第一周只建必要文件的安排一致。

## 构建结果

命令：`lake build`。  
退出码：`0`。  
完整输出：

```text
Build completed successfully (6615 jobs).
```

Lake 这次没有逐条打印 6615 个作业名称。上面两行就是该命令的全部输出，并已写入 `Research/WeeklyReports/Week01-build.log`。

构建成功只说明当前 Lean 文件通过了类型检查。它不说明黎曼猜想成立。

## 已完成的 Lean 定义与定理

定义在 `ATNP/Basic/Definitions.lean`，并 `public import Mathlib.NumberTheory.LSeries.RiemannZeta`。

| 名称 | 种类 | 内容 | 本次结论 |
|---|---|---|---|
| `CriticalLine` | 定义 | `s.re = 1 / 2` | 已编译 |
| `NontrivialZero` | 定义 | `riemannZeta s = 0 ∧ 0 < s.re ∧ s.re < 1` | 已编译。zeta 是 Mathlib 的 `riemannZeta` |
| `RHStatement` | 定义，类型为 `Prop` | 临界带零点都在临界线上 | 已编译。不是 `theorem`，不是 `axiom` |
| `one_half_on_criticalLine` | 定理 | 复数 `1 / 2` 满足 `CriticalLine` | 已编译。不涉及任何零点 |
| `mathlib_RH_implies_RHStatement` | 定理 | 假设 Mathlib 的 `RiemannHypothesis`，结论是 `RHStatement` | 已编译。不证明其中任何一个命题 |

`ATNP/Basic/LeanBasics.lean` 里的 `addition_comm`、`identity_function` 等是语言练习。它们随默认目标一起编译，不进入黎曼猜想依赖，也不算研究定理。

Mathlib 源码中的标准命题是：

```text
def RiemannHypothesis : Prop :=
  ∀ (s : ℂ) (_ : riemannZeta s = 0)
    (_ : ¬∃ n : ℕ, s = -2 * (n + 1)) (_ : s ≠ 1), s.re = 1 / 2
```

位置：`Mathlib/NumberTheory/LSeries/RiemannZeta.lean`。本仓库没有自定义另一个 zeta，也没有把 `RiemannHypothesis` 写成已证明定理。

## 未完成任务

以下各项本次有证据，但没有完成，因此不标为通过。

- Git 初始提交：分支 `master` 上没有提交。29 个文件处于暂存区。`process.md` 和本报告的新内容尚未进入版本历史。原因是仓库没有配置作者身份；验收时没有改 Git 配置，也没有补做提交。
- GitHub Actions：`.github/workflows/lean_action_ci.yml` 存在，本次没有运行。状态是未验收，不是执行失败。
- `RHStatement → RiemannHypothesis`：未证明。
- \(\xi\) 与 `completedRiemannZeta` 的对应：未形式化。
- `leanprover-community/riemann-hypothesis` 以及 Alpöge–Claude、OpenAI 形式化证明的源码：本周没有阅读，没有审计结论。

## 数学定义审计

`NontrivialZero` 把非平凡零点定义成开临界带中的 `riemannZeta` 零点。Mathlib 的 `RiemannHypothesis` 还排除负偶数平凡零点和 `s = 1`，并约束其余所有零点。临界带表述更窄。文件和 `Research/Definitions.md` 写明了这个差别。

`mathlib_RH_implies_RHStatement` 的证明使用该差别：临界带中的 `s` 满足 `s ≠ 1`，也不能等于 `-2 * (n + 1)`，于是 Mathlib 命题给出 `s.re = 1 / 2`。反向蕴含没有写成定理。

`研发方案.md` 附录在条件推导中有「这就直接证明了黎曼猜想」一句。该附录自身标明是待证明方案。对应陈述没有 Lean 定理，账本也把它列为未证明。因此这不是一条被错标成已证明的形式化定理。

猜想登记与代码一致：`Research/Conjectures.md` 将 `RHStatement` 和 Mathlib 的 `RiemannHypothesis` 都标为未证明。

## 公理和依赖审计

在 `ATNP/` 与 `ATNP.lean` 中搜索 `sorry` 和 `axiom `，没有匹配。

本次执行：

```text
lake env lean --stdin
```

并导入 `ATNP.Basic.RHStatement` 后得到：

```text
'ATNP.mathlib_RH_implies_RHStatement' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.one_half_on_criticalLine' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.RHStatement' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`propext`、`Classical.choice`、`Quot.sound` 是 Lean 标准公理。输出中没有 `sorryAx`。`RHStatement` 出现在公理列表里，是因为它引用了 Mathlib 的 `riemannZeta`；它仍然是一个 `Prop` 定义，没有证明项。项目没有添加与黎曼猜想等价的公理。

依赖关系：

```text
Mathlib.riemannZeta
  └─ NontrivialZero
        └─ RHStatement
              ▲
              └── mathlib_RH_implies_RHStatement
                        ▲
                        └── 假设 Mathlib.RiemannHypothesis
```

## 第一周验收结论

**B：部分通过。**

通过的部分是：工具链与 Mathlib `v4.37.0` 一致，`lake build` 退出码为 0，RH 基础定义引用标准 `riemannZeta`，没有 `sorry` 和项目级 RH 公理，也没有把黎曼猜想标成已证明定理。

未通过的部分是：Git 没有初始提交，因此第一周保持 **B**。GitHub Actions 没有运行记录，记为未验收，而不是执行失败。

## 工程收尾

收尾日期：2026-12-17。没有修改已通过编译的第一周 Lean 证明，没有改 `lean-toolchain` 或 Mathlib 版本，没有重构目录。验收正文里「反向蕴含尚未证明」是当时的检查结果。随后 ATNP-RH-002 在新文件 `ATNP/Analysis/ZetaBasics.lean` 中证明了两种表述等价，记录见 `Research/WeeklyReports/Week02.md`。

### Git 检查报告

- 分支：`master`。提交数：0。
- 已暂存 29 个文件，包括 Lean 源码、三份 Cursor 规则、`lakefile.toml`、`lake-manifest.json` 和 `lean-toolchain`。
- 当时未跟踪：`process.md`、`Research/WeeklyReports/Week01-build.log`。本报告在暂存之后又有修改。
- `.gitignore` 只有 `/.lake`，Lake 缓存不会进入提交。
- `git config --get user.name` 与 `git config --get user.email` 都没有值。
- 没有设置 Git 身份，也没有编造作者。因此没有创建初始提交。
- 没有远程仓库。

要完成初始提交，需要先由用户设置 `user.name` 和 `user.email`，再确认提交清单。

### CI 检查报告

`.github/workflows/lean_action_ci.yml` 在 `push`、`pull_request` 和 `workflow_dispatch` 时运行，步骤是 `actions/checkout@v7`、`leanprover/lean-action@v1` 和 `leanprover-community/docgen-action@v1`。工作流文件本身没有写死 Lean 或 Mathlib 版本；若在 GitHub 上执行，工具链来自仓库里的 `lean-toolchain`（`v4.37.0`），Mathlib 来自 `lakefile.toml` 与 `lake-manifest.json`（`v4.37.0`，修订 `b19a33db3379`）。这是对文件的阅读结论，不是一次 Actions 运行结果。

本机没有 `act`。仓库没有提交，也没有 `git remote`。因此现有工作流无法在这里执行，需要推到 GitHub 后由远程运行。

状态：**未验收**。

另外两份工作流也没有运行：`update.yml` 只会在手动触发时尝试升级 Mathlib；`create-release.yml` 在 `lean-toolchain` 被推送到 `main` 或 `master` 时打标签。按项目规则，未确认前不升级 Mathlib。
