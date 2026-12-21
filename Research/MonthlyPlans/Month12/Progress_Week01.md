# 第十二个月第一周进度：R8 入口审查、H1 阅读指南、`RoundStatement` 准备（第一部分）

| 项 | 内容 |
|---|---|
| 周期 | 计划 2027-01-20—01-26；实际 2026-12-21 执行（用户指令「CI 完成后启动第一周的研发工作」），待审核 |
| 依据 | [`Month12.md`](../Month12.md) V1.0 §二、§三、§五；任务单 [`Week01_Tasks.md`](Week01_Tasks.md)（开工前写定，未改动） |
| 前置 | V1.0 提交 `1c78760`，CI [run 50760866914](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50760866914) success（本周补记） |
| Lean | **无改动**（D3）。Mathlib 声明类型用仓库外临时文件打印，不提交 |

**边界.** 本周的数学结论是关于假设 `BandExcess` 本身与三类小性来源的命题；推论 5、注 6 以 RH 或已审核手写证明为前提，是强度定位，不是 RH 的证明或证据。不声称 RH、Weil 正性或「谱 = 零点」；\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。外部 `openai/math` 的数学结论：外部声称，本项目未复核；外部 gain 是几何张量价格之差，不是 von Neumann 熵。**RH 未由本项目证明。**

## 1. 任务完成情况

| 任务 | 状态 | 交付物 |
|---|---|---|
| T1 R8 入口审查（E4 公共检验 + S-1、S-2、S-3 统一填写表 + Gate 建议） | **完成（待审核）** | [`R8_Intake.md`](R8_Intake.md)；数值核对 `Experiments/Month12/r8_intake_check.py` |
| T2 H1(\(\mathbb Q\)) 第二读者材料 | **完成** | [`Research/External/OpenAIMath/H1_ReaderGuide.md`](../../External/OpenAIMath/H1_ReaderGuide.md) |
| T3 `RoundStatement` 形式化准备 第 1、2、5 条 | **完成**；第 3、4、6、7 条按计划留到第二、三周 | [`Research/External/OpenAIMath/RoundStatement_FormalizationPrep.md`](../../External/OpenAIMath/RoundStatement_FormalizationPrep.md) |
| T4 工程 | **完成** | 本文件；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md`；冻结清单核对；提交与 CI |

## 2. 主要结论

### 2.1 搜索结果（不是定理）

S-1（插值行列式）、S-2（Siegel 引理）、S-3（显式 Padé）三类来源本周都没有给出满足 E1–E7 的对象：

| 来源 | 结论 | 卡点或归约 |
|---|---|---|
| S-1 | 本周内未能写出满足 E1 的完整定义 | 整数节点的阿基米德下限与 X1 相同（命题 7(a)）；素数节点的指数行，节点整除由行因子构造付费，落入 X6（命题 7(b)） |
| S-2 | 归约到 X6（局部一侧） | 命题 8：同余格中整除对一切向量成立；超额只能进入非零性，卡在零点估计 |
| S-3 | 本周内未能写出满足 E1 的完整定义 | 命题 9：经典构造的 \(v_p\) 只由 \((n,p)\) 决定；单个 \(s\) 被命题 2 排除，固定区间 \(\theta\) 线性统计属 X2 的输入形状 |

「本周没有找到」不等于「不存在」；命题 7–9 只覆盖写明的子类。

### 2.2 数学成果（完整手写证明，待审核）

E4 的公共检验先于逐类审查完成，结论三类共用（`R8_Intake.md` §2）：

1. **引理 1**：素数 \(p\ne p'\le N\) 时 \(|\log p'-\log p-kB|>\frac1{4N}\)。
2. **命题 2、推论 2′**：\(H\) 的对数直径 \(\le\varepsilon_0=\frac1{16U}\) 时，`RegularL` 与 `BandExcess` 无条件可同时满足。只在单个 \(s\) 上使用 `BandExcess` 的论证都不能导出矛盾；第十一个月 F1 因此有第二个失败原因。
3. **命题 3**：\(d\ne1\) 时 `BandExcess` 对一切 \(H\) 无条件可满足；只有 \(d=1\) 有意义。
4. **命题 4**：对伸缩参数平均后，`BandExcess` 只剩一个 \(\psi\) 型窗口超额。
5. **推论 5（以 RH 为假设）**：\(H\) 含对数长度 \(\ell>C_1Bb^{-50}\log^2U\) 的区间时，`BandExcess`（\(d=1\)）不成立。在这类 \(H\) 上回答了 `Month11_MechanismAudit.md` §1.2 问题 3。
6. **注 6**：在 H1(\(\mathbb Q\))、命题 S、`RoundStatement` 三份已审核手写证明的前提下，R8 的目标陈述与 RH 等价——R8 不是更弱的中间目标。
7. **必要条件 R-1—R-5**（`R8_Intake.md` §2.7）。
8. **命题 7–9**：三类来源各一个子类的归约，较初等。

**未解决.** 对数长度在 \(\varepsilon_0\) 与 \(C_1Bb^{-50}\log^2U\) 之间的 \(H\) 上，`BandExcess` 能否无条件满足，本周未判定。

### 2.3 Gate M12-E 建议（由审核决定）

**无候选通过**。R8 记为「数学入口仍然缺失（第十二个月入口审查，三类经典小性来源均未给出满足判据的对象）」。逐条依据见 `R8_Intake.md` §7；不以「值得进一步研究」放行，不扩大来源池。

### 2.4 T2、T3

- **H1 阅读指南**：阅读顺序、参数表、重点核对位置、修订记录、读者反馈格式。H1 的状态不因指南而改变；读者由用户安排（D4）。
- **`RoundStatement` 准备**：陈述冻结（§1）、定义清单（§2）、Hoeffding 相关 Mathlib 声明的完整类型与假设（§5.1–5.4），以及有限概率空间（`PMF.toMeasure`、`Measure.pi`）如何满足 `IsProbabilityMeasure` 与 `iIndepFun`。打印所用 mathlib 为 `b19a33db`；所列声明只依赖三项标准公理。H1 引用的 11 个 Mathlib 声明名逐个确认存在。

## 3. 证据类型（分列）

| 类型 | 内容 |
|---|---|
| 手写证明（待审核） | 引理 1；命题 2、推论 2′、命题 3、命题 4、推论 5、注 6；命题 7–9 |
| 本项目机械核对 | Mathlib 声明的完整类型与公理（`lake env lean` 打印，仓库外临时文件）；H1 引用的 11 个声明名存在；冻结清单 29 + 4 + 8 哈希 |
| 数值核对（不是证明） | `Experiments/Month12/r8_intake_check.py` (a)–(e)，0 失败，约 13 秒 |
| 外部文献，本项目未复核 | Mertens 定理、素数定理、von Koch 界（RH 下）、广义 Vandermonde 与 Schur 多项式恒等式、Kummer 定理、Minkowski / Siegel 引理 |
| 外部声称，本项目未复核 | 外部 `openai/math` 的 GB-3、GB-4（命题 2 只说明短 \(H\) 上假设无内容，不说明外部路线有误） |

## 4. 工程

| 提交 | 内容 | CI |
|---|---|---|
| `1c78760` | 第十二个月计划 V1.0 | [run 50760866914](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50760866914) success（本周补记） |
| 本周提交 | 第一周交付物 | 提交后由下一次提交补记 |

冻结清单 `scripts/Month07Final.sha256`（29）、`Month08Final.sha256`（4）、`Month09Final.sha256`（8）哈希一致。未提交 `Audit/week01_review_og.jpg` 与任何 PDF。

## 5. 与计划的偏差

1. 实际执行日期 2026-12-21，早于计划周期 2027-01-20—01-26；按 V1.0 表头，两者分列。
2. 推导与核对在一天内完成，审核用时被压缩；命题 7(b) 初稿「\(v_{p_i}(V)=0\)」被脚本 (e) 的反例（节点 3、5、103）否定，已改正并在正文注明。
3. 无其他偏差：任务单与 §二 未改动，来源池未扩大。

## 6. 需要审核决定的事项

1. **Gate M12-E**：是否同意「无候选通过」，R8 按上述措辞记录。
2. **第二、三周改配**（`Month12.md` §一：30% 的一半用于把排除论证写成手写命题并接受审核，另一半并入年度验收）。排除论证部分有两个可选重点：
   - 把命题 2—注 6 与命题 7–9 整理为独立文档（如 `R8_Reductions.md`），补齐出处与细节，供审核；
   - 研究 §2.2 的未解决区间（\(\varepsilon_0\) 到 \(C_1Bb^{-50}\log^2U\)），即中等长度 \(H\) 上 `BandExcess` 能否无条件满足。
3. **是否把上述未解决区间登记为 `OpenProblems.md` 新条目**。
4. `RoundStatement` 准备第 3、4、6、7 条按计划在第二、三周继续，每周不超过 1/5。

第一周到此停止，等待审核。**RH 未由本项目证明。**
