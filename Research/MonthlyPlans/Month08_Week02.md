# 第八个月第 2 周任务单：Strassen 张量谱测量基础

依据：[`Month08.md`](Month08.md) §三；第 1 周审核 A−、有条件通过（[`Audit/Month08_Week01.md`](../../Audit/Month08_Week01.md)）。前置核验已完成：[`Week02_Precheck.md`](../WeeklyReports/Month08/Week02_Precheck.md)。

**日期。**

- 实际执行日期：2026-12-19。
- 原计划周期：2027-06-26 至 2027-07-02（第八个月 2027-06-19 至 2027-07-18）。
- 本周与第 1 周一样提前启动；第 3、4 周是否同步提前，由用户另行决定。
- Git 提交时间是实际执行时间。

## 0. 审核条件的对应

| 审核要求 | 本周处理 |
|---|---|
| 五 W08-06 前置：定位 Price → `Scaled`；读定义；`mono_kernel` | 已完成，见 `Week02_Precheck.md`（`ERH/SpectralPrice/TensorPrice.lean :: Price.toRates`；`ERH/Price/Basic.lean :: FlexPrice.val_le_of_res`） |
| 五 W08-07.1 分别定义张量秩与谱测量 | Lean 中分别定义 `tensorRank`（经单位张量的限制）与 `flatRank₁/₂/₃`（展平矩阵秩），二者之间只有已证的不等式 |
| 五 W08-07.2 简单张量与非简单张量比较 | 简单张量 \(u\otimes v\otimes w\)；非简单：单位张量 \(\langle2\rangle\)（GHZ）与 W 张量 |
| 五 W08-07.3 有限模型命名 | 本周对象统一称为「三阶有限维张量的有限模型」；不出现「Strassen 谱」作为本项目对象的名称 |
| 五 W08-08 形式化约束 | 不导入、不复制外部文件；不写 `axiom`；不用 `structure` 或 `class` 的字段假设谱点性质；数学定义先写入 `TensorSpectrum.md` |
| 五 结束时的三分回答 | 周报必须写明：本项目的测量是谱点、对数谱点，还是部分公理函数（见 §3） |
| 四.2 依赖图三层 | 本周 Lean 审计报告「文件导入层 / 声明调用层 / 证明依赖层」三层；外部材料只到前两层 |

## 1. 任务

| 任务 | 内容 | 交付 |
|---|---|---|
| W08-05 | 三阶张量 \(T\in K^{\alpha}\otimes K^{\beta}\otimes K^{\gamma}\)（坐标数组）；限制 \(S\le T\)（三个局部线性映射）；张量积（Kronecker）；直和；单位张量 \(\langle r\rangle\)；区分矩阵秩、张量秩、边界秩、渐近秩、谱点 | `Research/External/OpenAIMath/TensorSpectrum.md` §1–§3 |
| W08-06 | Strassen 谱点定义；张量积与直和下的行为；底域差异；外部两种价格与谱点的对照（引用前置核验） | 同上 §4–§5 |
| W08-07 | 最小模型：展平秩 \(\mathrm{rk}_i\)（\(i=1,2,3\)）作为具体测量；张量秩作为对照；简单张量、\(\langle r\rangle\)、W 张量的计算 | 同上 §6 |
| W08-08 | `ATNP/Tensor/ArithmeticTensorSpectrum.lean`（张量层，只导入 Mathlib） | 见 §2 |
| 工程 | `scripts/verify_month08.sh`、`Month08Axioms.lean`、`Month08AxiomsAll.lean`、`Month08DependencyAudit.lean`；CI 新步骤；独立 worktree 日志 | `Research/WeeklyReports/Month08/Week02-verify.log` |
| 周报 | `Research/WeeklyReports/Month08/Week02.md` | — |

## 2. 形式化范围（固定）

**定义**：

- `Tensor3 K α β γ`；
- 单模乘积 `mode₁/₂/₃`；
- `Restricts`（\(S\le T\)）；
- `unitTensor ι`；
- `simpleTensor u v w`；
- `flat₁`；
- 循环换模 `rotate`；
- `flatRank₁/₂/₃`；
- `tensorRank`（\(\langle r\rangle\) 限制为 \(T\) 的最小 \(r\)）；
- 具体张量 `wTensor`。

**必做定理**（「非平凡」指不是定义展开）：

1. 限制是预序：自反、传递（单模乘积的结合与交换）。
2. 展平秩在限制下单调：\(S\le T\Rightarrow\mathrm{rk}_i(S)\le\mathrm{rk}_i(T)\)，\(i=1,2,3\)。
3. 单位张量的归一化：\(\mathrm{rk}_i\langle r\rangle=r\)。
4. 秩的下界：\(\mathrm{rk}_i(T)\le\mathrm{R}(T)\)；且 \(\mathrm{R}(T)\) 有限（每个张量都是某个单位张量的限制）。
5. 单位张量的序：\(\langle r\rangle\le\langle s\rangle\iff r\le s\)，\(\mathrm{R}\langle r\rangle=r\)。
6. 低维：简单张量 \(\mathrm R\le1\)；\(\langle2\rangle\) 不是简单张量的限制（\(\mathrm R\langle2\rangle=2\)）；W 张量 \(2\le\mathrm R(W)\le3\)，三个展平秩均为 2。

**不做**（写入周报与 `OpenProblems.md`）：

- 展平秩的乘法性与直和可加性。数学上是经典事实；Mathlib v4.37.0 没有 `rank` 的 Kronecker 乘积公式与分块对角公式。
- \(\mathrm R(W)=3\)。
- 边界秩、渐近秩、渐近谱。
- 张量积与直和在 Lean 中的定义与单调性（若时间允许再做，不列入验收）。
- 任何价格定义。

## 3. 命名规则（本周起）

| 名称 | 条件 | 本周对象 |
|---|---|---|
| 谱点 | 证明了全部谱点公理：非负、零、单位、单调、乘法、直和可加 | 无（Lean 中没有对象满足全部已证条件） |
| 对数谱点 | 某个谱点的正倍数对数 | 无 |
| 部分公理函数 | 只证明了部分公理，须列出已证与未证 | \(\mathrm{rk}_i\)：已证零、单位张量归一化、单调；未证（经典成立）乘法、直和可加。张量秩 \(\mathrm R\)：单调、单位归一化已证，**不是**谱点：一般不乘法，文献反例为 \(\mathrm R(W)=3\) 而 \(\mathrm R(W\otimes W)\le8<9\)（Christandl–Jensen–Zuiddam 2018；Chen–Friedland 2018 称等于 8；本项目未核对） |

## 4. 验收

见 `Month08.md` §3.3。另加：`lake build` 通过；verify 脚本在独立 worktree 上首行为 `commit: <sha>`；CI 新步骤成功；全部新声明只依赖标准三公理；依赖闭包不含 ζ、L 级数、`ATNP.Weil`、`BostConnes*`、`ATNP.Physics`，也不含第七个月的熵层（本周与第七个月模块相互独立）。
