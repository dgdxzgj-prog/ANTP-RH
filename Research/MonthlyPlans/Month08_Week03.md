# 第八个月第 3 周任务单：非临界零点与素数超额

依据：[`Month08.md`](Month08.md) §四；第 2 周审核 A−、有条件通过（[`Audit/Month08_Week02.md`](../../Audit/Month08_Week02.md)）。

**日期。**

- 实际执行日期：2026-12-19。
- 原计划周期：2027-07-03 至 2027-07-09（第八个月 2027-06-19 至 2027-07-18）。
- 本周与第 1、2 周一样提前启动；第 4 周是否同步提前，由用户另行决定。
- Git 提交时间是实际执行时间。

## 0. 审核条件的对应

| 审核要求 | 本周处理 |
|---|---|
| 四.1 有限维定义域 | 先修正：`tensorRank`、`flatRank₁/₂/₃` 的定义显式要求 `[Finite α] [Finite β] [Finite γ]`；`TensorSpectrum.md` §6.1 写明适用范围；修正后的模块记入哈希清单 `scripts/Month08Week02.sha256` |
| 四.2 P37 | 保留在 P37，本周不做；展平秩不称谱点 |
| 六 先数学、后接口 | 先写 `PrimeExcess.md`（W08-09–W08-11），回答审核六的五个问题，再写 Lean。Lean 只放不依赖显式公式的初等步骤与未证 `Prop` |
| 六 不把振荡写成超额 | `PrimeExcess.md` 对每条结论标注「Lean 已证 / 手写证明 / 文献，未核对 / 外部声称 / 条件化」；「存在振荡项」与「得到正超额」分列 |
| 三 审计边界 | 周报写明：构建、公理与 CI 的成功是本项目的工程证据，审核者未独立重跑 |

## 1. 范围

- **只做 \(K=\mathbb Q\)**。第 1 周结论：超额一侧可只用 \(\mathbb Q\)（Galois 群平凡，不需要 Chebotarev）。一般数域、Dedekind \(\zeta\)、类域论不在本周范围。
- 外部材料（`openai/math @ d8a83e95`，只读）只用于对照：`ERH/Primes/Dirichlet.lean :: PrimeAnalytic`、`dLog`；`ERH/Primes/Gaussian/Spec.lean :: Gaussian.Explicit`；`ERH/Primes/Select/Statement.lean :: Selects`；`ERH/Primes/Round/Statement.lean :: Smoothed`、`RoundStatement`。外部声称，本项目未复核；不导入、不复制。

## 2. 任务

| 任务 | 内容 | 交付 |
|---|---|---|
| W08-09 | 固定计数函数：\(\psi\)、\(\theta\)、外部权重 \(w(p)=\frac{p-1}{p^2}\log p\) 及其 Dirichlet 级数、窗口和、Gaussian 光滑和；是否含素数幂、是否光滑、误差项定义、参数范围 | `Research/External/OpenAIMath/PrimeExcess.md` §1 |
| W08-10 | 零点贡献：单项振荡；其他零点的抵消；Landau 型定理的精确陈述、工具与 Mathlib 现状；Gaussian 光滑下的支配零点族；正密度引理 | 同上 §2–§3 |
| W08-11 | 可利用形式 \(E\ge cF-R\)：条件完整的命题；与外部阈值、权重、尺度结构的对照；常数是否统一 | 同上 §3–§5 |
| W08-12 | `ATNP/NumberTheory/PrimeExcess.lean`（数论层，只导入 Mathlib）：权重界；\(\psi\to\theta\) 的超额转移（\(\beta>\tfrac12\) 时素数幂可忽略）；频繁超额推出非 \(O(x^\alpha)\)；Landau 型振荡以**未证 `Prop`** 陈述，并给出条件化推论 | 见 §3 |
| 工程 | `verify_month08.sh` 扩充第 3 周；`Month08Axioms.lean`、`Month08AxiomsAll.lean`、`Month08DependencyAudit.lean` 扩充；张量层与数论层分别审计（张量层禁止 ζ；数论层允许 Mathlib 的 `riemannZeta`，禁止 `ATNP.Weil`、`ATNP.Physics`、`BostConnes*`、`ATNP.Tensor`） | `Week03-verify.log` |
| 周报 | `Research/WeeklyReports/Month08/Week03.md` | — |

## 3. 形式化范围（固定）

**定义**：权重 `mertensWeight p`；频繁超额 / 亏损谓词（对 \(\psi\)、\(\theta\)）；未证 `Prop` `LandauOscillationStatement`。

**必做定理**：

1. \(0\le w(p)\le\log p/p\)（\(p\ge1\)）。
2. \(\beta>\tfrac12\) 时 \(2\sqrt x\log x=o(x^\beta)\)，故 \(\psi\) 的频繁超额 \(c\,x^\beta\) 转移为 \(\theta\) 的频繁超额 \(c'x^\beta\)（任意 \(c'<c\)）；亏损方向直接转移（\(\theta\le\psi\)）。
3. 频繁超额 \(c\,x^\beta\)（\(c>0\)）推出 \(\psi(x)-x\ne O(x^\alpha)\)（\(\alpha<\beta\)），对 \(\theta\) 同。
4. 条件化：`LandauOscillationStatement` 与一个 \(\tfrac12<\Re\rho<1\) 的零点推出 \(\theta\) 的双侧频繁振荡与非 \(O(x^\alpha)\)。

**不做**（写入周报与 `OpenProblems.md`）：Landau 定理本身；显式公式（P6）与零点计数（P11）；Gaussian 光滑显式公式；正密度引理的 Lean 证明；从 \(\neg\)RH 推出存在 \(\Re\rho>\tfrac12\) 的零点（需函数方程与平凡零点的分类）；外部带状超额 `BandExcess`。

## 4. 验收

见 `Month08.md` §4.3 的五个问题与审核六的五个问题，在 `PrimeExcess.md` 与周报中逐条回答。另加：`lake build` 通过；新模块零警告；verify 脚本在独立 worktree 上首行为 `commit: <sha>`；CI 成功；新声明只依赖标准三公理；数论层闭包不含 `ATNP.Weil`、`ATNP.Physics`、`BostConnes*`、`ATNP.Tensor`；张量层闭包不含 ζ 与数论层模块。**接口不代替解析证明**：Lean 中没有任何定理无条件地断言素数超额。
