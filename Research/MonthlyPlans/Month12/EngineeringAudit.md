# 年度工程全量审计（第十二个月第四周，T1）

| 项 | 内容 |
|---|---|
| 依据 | [`Month12.md`](../Month12.md) §七 第 4 条；第三周审核 [`Audit/Month12_Week03.md`](../../../Audit/Month12_Week03.md)（第四周范围：本地构建、脚本运行、冻结与扫描）；任务单 [`Week04_Tasks.md`](Week04_Tasks.md) T1 |
| 原始输出 | [`Audit/logs/month12_week04_engineering_audit.md`](../../../Audit/logs/month12_week04_engineering_audit.md)（构建日志全文、各脚本返回码与耗时、公理审计汇总行） |
| 日期 | 2026-12-21 |

RH 未由本项目证明。本文只记录工程事实；工程检查通过不提升任何数学结论的证明级别。

## 0. 三种状态的区分

第三周审核要求把「存在 / 语法检查 / 实际运行」分开，且 CI 成功不等于本地构建。本文对每项只用下列状态之一：

| 状态 | 含义 |
|---|---|
| 存在 | 文件在仓库中 |
| 语法检查 | `python3 -m py_compile` 通过；**不是运行** |
| 实际运行（自检） | 本地完整运行，返回码 0，且脚本自身打印了判定（`failures: 0`、`mismatches 0`、`OK` 等） |
| 实际运行（无判定） | 本地完整运行，返回码 0，但脚本只打印数值、不自带判定；返回码 0 只说明跑完了，不说明数值「对」 |
| CI | GitHub Actions 中运行；与本地结果分列 |

## 1. 本地 `lake build`

| 项 | 记录 |
|---|---|
| Git commit | `82662ea6b7435379611f54c0d2f4e15c6008819d`（工作树另有未提交的文档与一个 Python 脚本改动，**无 `.lean` 改动**） |
| Lean | `Lean (version 4.37.0, x86_64-unknown-linux-gnu, commit 8ace68f13a4e75a6379035dc8cb6366221ca8c1d, Release)`；`lean-toolchain` = `leanprover/lean4:v4.37.0` |
| Lake | `5.0.0-src+8ace68f` |
| Mathlib | `lake-manifest.json` rev `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`（inputRev `v4.37.0`） |
| 方式 | 先运行一次 `lake build`，全部命中缓存（7.1 s，不算有效证据）；随后把项目 `.lake/build` 移出，再运行 `time lake build` |
| 范围 | 59 个 `ATNP` 模块（58 个源文件 + 根模块 `ATNP`）全部重新编译；Mathlib 与其他依赖使用本地已有构建产物，**未重编 Mathlib** |
| 结果 | `Build completed successfully (8095 jobs).`，退出码 **0**，墙钟时间 2 分 14 秒 |
| 警告 | 7 条，全部是 `ATNP/Physics/ArithmeticHamiltonian.lean` 中的 linter 风格警告（行长、数字投影），无错误 |

**与 CI 对照（分列，不互相替代）**：`82662ea` 的 CI run 50775125652，success，09:57:22Z–10:03:03Z（约 5 分 41 秒），工作流 `.github/workflows/lean_action_ci.yml`（`leanprover/lean-action@v1` 默认含 `lake build`，再运行 `verify_month03`–`09`）。本地构建与 CI 是在同一提交上的两份独立证据。

**审核后补记（第四周审核，`Audit/Month12_Week04.md` §二）**：
- 本地构建的精确范围是**项目 ATNP 模块重建**；Mathlib 与其他依赖复用本机已有产物，不是全依赖冷启动构建。
- 本地构建绑定 `82662ea`。最终提交 `3e63ce4` 没有修改 Lean 文件，所以本地构建覆盖相同的 Lean 源码；`3e63ce4` 自身的 CI [run 50832573112](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50832573112)（#113，success，约 6 分 04 秒）是针对最终提交的独立证据。两者分开记录。

## 2. 7 个 verify 脚本（本地实际运行）

全部在第 1 节的构建之后，于同一工作树中依次运行。

| 脚本 | 返回码 | 耗时 | 关键输出 |
|---|---|---|---|
| `scripts/verify_month03.sh` | 0 | 62 s | 5 个 Weil 文件 OK；`axioms OK (57 declarations, standard three only)`；显式公式数值 `OK (max |diff| = 5.00e-08)` |
| `scripts/verify_month04.sh` | 0 | 91 s | `axioms OK (100 declarations, standard three only)`；全常量 203 个，非标准公理 0 |
| `scripts/verify_month05.sh` | 0 | 114 s | `axioms OK (175 declarations, standard three only)`；全常量 342 个，非标准公理 0 |
| `scripts/verify_month06.sh` | 0 | 183 s | `axioms OK (323 …)`；全常量 523 个，非标准公理 0；白名单外 ATNP 模块 0；`dependency audit OK` |
| `scripts/verify_month07.sh` | 0 | 174 s | `axioms OK (152 within the standard three, 5 with none; 157 declarations)`；全常量 231 个；白名单外 0；`dependency audit OK` |
| `scripts/verify_month08.sh` | 0 | 98 s | `axioms OK (109 …, 2 with none; 111)`；全常量 139 个；四个层白名单外 0；`LandauOscillationStatement` 仅条件使用；`dependency audit OK` |
| `scripts/verify_month09.sh` | 0 | 144 s | `axioms OK (261 …, 5 with none; 266)`；全常量 411 个；八个层白名单外 0；`dependency audit OK` |

「standard three」指 `propext`、`Classical.choice`、`Quot.sound`。日志中 `verify_month06` 出现的 "Error" 字样是声明名 `tendsto_truncError`，不是错误。

## 3. 19 个 Python 脚本（本地实际运行）

运行方式：`timeout 1800 python3 <脚本>`，仓库根目录，Python 3.8.2。

| 脚本 | 返回码 | 耗时 | 状态 | 脚本自身判定 |
|---|---|---|---|---|
| `scripts/month09_postreview_checks.py` | 0 | 0.5 s | 实际运行（自检） | 各项 0 mismatches / 0 failures |
| `scripts/month09_smith_check.py` | 0 | 9.9 s | 实际运行（自检） | `cases 7920 mismatches 0` |
| `scripts/month10_b0_checks.py` | 0 | 29.8 s | 实际运行（自检） | 各项 0 failures |
| `scripts/month10_b1_checks.py` | 0 | 0.5 s | 实际运行（自检） | 各项 0 failures |
| `scripts/month10_trackB_p62.py` | 0 | 41.0 s | 实际运行（无判定） | 打印 \(\lambda(\ell)\) 与截断值 |
| `scripts/month10_w3_c_checks.py` | 0 | 1.6 s | 实际运行（自检） | failures 0 |
| `scripts/explicit_formula_numeric_check.py` | 0 | 20.7 s | 实际运行（自检） | `OK (max |diff| = 5.00e-08)` |
| `Experiments/Month11/r8a_vandermonde_check.py` | 0 | 3.5 s | 实际运行（自检） | `failures: 0` |
| `Experiments/Month11/round_params_check.py` | 0 | 0.1 s | 实际运行（自检） | `total failures: 0 (numerical spot check, not a proof)` |
| `Experiments/Month11/stage_audit_decls.py` | 0 | 2.4 s | 实际运行（自检） | 58 文件 / 1555 顶层声明 / 6 个未证 `Prop` 陈述；`sorry` 0、`axiom` 0；与第十一个月 `StageAudit.md` 数字一致 |
| `Experiments/Month11/yoshida_constants.py` | **首次 1**；重跑 0 | 0.2 s；6.4 s | 实际运行（无判定，逐项与原文印刷值并列） | 首次失败原因：环境缺 `mpmath`（`ModuleNotFoundError`）。用 `apt-get install python3-mpmath`（1.1.0）补环境后重跑，脚本未改。输出与 `Research/External/Yoshida/Verification.md` 第 129 行记录一致（含原文 \(t_1=700\) 笔误） |
| `Experiments/Month12/r8_intake_check.py` | 0 | 29.9 s | 实际运行（自检） | `failures: 0` |
| `Experiments/Month12/r8_reductions_check.py` | 0 | 4.8 s | 实际运行（自检） | `failures: 0`；(g) 精确分数逐行 `p*s <= r*q: True` |
| `Research/Experiments/Month07/Week01/crt_tensor_check.py` | 0 | 0.1 s | 实际运行（无判定） | 打印谱与熵 |
| `Research/Experiments/Month07/Week02/quotient_vs_ptrace.py` | 0 | 0.1 s | 实际运行（无判定） | 打印迹与环映射反例 |
| `Research/Experiments/Month07/Week03/multi_info_check.py` | 0 | 6.3 s | 实际运行（无判定） | 打印障碍阈值 \(m^*\approx10^{126.9}\) |
| `Research/Experiments/Month07/Week04/independent_search.py` | 0 | 5.5 s | 实际运行（自检） | 覆盖图可达性 = 整除，mismatches 0 |
| `Research/Experiments/Month08/Week04/block_lemma_check.py` | 0 | 144.3 s | 实际运行（无判定） | 打印可容许 / 去条件情形的极值与见证 |
| `Experiments/FiniteNetworks/compute_entropy.py` | 0 | 0.1 s | 实际运行（无判定） | 打印有限网络互信息 |

汇总：19 个脚本全部实际运行到结束（其中 1 个在补环境依赖后重跑）；12 个自带判定且判定全部通过，7 个只打印数值。数值脚本是检验，不是证明；「无判定」的 7 个不能作为任何结论的通过证据，只能说明可复现运行。

**环境记录**：本机原无 `mpmath`、`sympy`、`pip`。`mpmath` 经系统包管理器安装，属于本机环境变更，不改仓库。

## 4. 冻结哈希

| 清单 | 结果 |
|---|---|
| `scripts/Month07Final.sha256` | 29 / 29 OK |
| `scripts/Month08Final.sha256` | 4 / 4 OK |
| `scripts/Month09Final.sha256` | 8 / 8 OK |

## 5. 扫描与依赖闭包（分列）

**文本扫描**（`rg`，58 个 `.lean` 文件）：`sorry` 0 个文件；行首 `axiom` 声明 0 个；`native_decide` 0 个文件。`stage_audit_decls.py` 的独立扫描结论相同。文本扫描可能漏掉宏生成的内容，只算机械统计。

**依赖闭包**（Lean 内核层面的证据，来自第 2 节）：verify 脚本里的 `#print axioms` 与全常量扫描，覆盖第 3–9 个月入根模块的声明，结果只出现标准三公理或没有公理；第 6–9 个月的依赖审计脚本确认各层导入闭包内没有白名单之外的 ATNP 模块；`LandauOscillationStatement` 仅作为假设条件出现。这一层证据证明的是「已形式化的命题只依赖标准公理」，**不说明**这些命题与 RH 的数学距离。准确的合并表述（第四周审核）：**项目扫描没有发现新增公理或占位证明，定理依赖只涉及标准三公理（`propext`、`Classical.choice`、`Quot.sound`）或无公理**；不得简写为「所有定理都不依赖任何公理」。

## 6. 本审计不覆盖的内容

- 没有从零重编 Mathlib；依赖产物的正确性以 `lake-manifest.json` 锁定的版本和 CI 为准。
- 没有在第二台机器上复现；独立复现（L3 意义上的独立审计）不属于本周范围。
- 手写证明（H1(\(\mathbb Q\))、`R8_Reductions.md` 命题、`RoundStatement` 有限路线）不在 Lean 中，本审计对它们**不提供任何证据**。

不声称 RH、Weil 正性或「谱 = 零点」；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
