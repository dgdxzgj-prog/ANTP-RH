# 第九个月第 2 周任务单：Artin–Hasse 系数与 Dwork 局部整除

| 项 | 内容 |
|---|---|
| 所属计划 | [`Month09.md`](Month09.md) V1.1 §三（W09-06 至 W09-09）、§六（P42、P46、P51）、§7.1、§7.2 第 2 周 |
| 启动 | 2026-12-20（第 1 周审核 A−，有条件通过；三处文字修订已完成并归档于 `Audit/Month09_Week01.md`）。名义周期 2027-07-26 至 08-01，提前执行 |
| 状态 | 执行中 → 完成后停止，等待审核 |

## 1. 审核意见规定的顺序

1. 主线 A：**独立**构造 Artin–Hasse 级数及其系数整除证明，不先照搬外部 Lean 证明（外部文件只在本项目草稿完成后对照**陈述**，C2）；
2. P46：审查 `RoundStatement` 的完整假设、证明依赖与量词；
3. P51：评估有效常数；
4. 主线 B：先解决乘法卷积、测试函数封闭性与 Mellin 变换公式，再尝试正性；
5. 主线 C：继续区分形式对称、自伴与本质自伴，不提前声称新的谱联系。

审核关注点：本周能否把 \(p\)-进赋值的增长推进成第 3 周可用的数学对象。

## 2. 开工核对（计划 C4，编译核对）

| 事项 | 结果 |
|---|---|
| 赋值约定 | `padicValRat.zero : padicValRat p 0 = 0`、`padicValNat p 0 = 0`（数学约定为 \(+\infty\)）。本项目用谓词 `IsPIntegral`、`DivWeightGE` 绕开，不以数值 \(v_p(0)\) 参与任何不等式 |
| 弃用名（C4 遗留） | `sub_one_mul_padicValNat_factorial` 已弃用 → `Nat.Prime.sub_one_mul_multiplicity_factorial`；`padicValNat_factorial_mul` 已弃用 → `multiplicity_factorial_mul`。本模块不使用弃用名 |
| Wilson、LTE | `ZMod.wilsons_lemma`；`Int.emultiplicity_pow_sub_pow`（\(p\) 奇、\(p\mid x-y\)、\(p\nmid x\)） |
| 阶乘赋值 | `multiplicity_factorial_lt_of_ne_zero`（\(v_p(n!)<n\)） |
| 缺口 | Mathlib v4.37.0 **没有** Artin–Hasse 指数、Dwork 引理（→ P57）；没有长方形矩阵的 Cauchy–Binet 公式，只有方阵 `Matrix.det_mul`（→ P56） |
| 卷积（主线 B） | `HasCompactSupport.contDiff_convolution_left`、`HasCompactSupport.convolution`、`MeasureTheory.integral_convolution`、`MeasureTheory.support_convolution_subset` 存在；Mathlib 只有加法群上的卷积，故在对数坐标中卷积 |
| 张量层（W09-09） | `Tensor3` 所在节要求 `[Field K]`，整数张量只能经铸造到 \(\mathbb Q\) 与 `ZMod p` 进入 |

## 3. 形式化范围（固定）

**`ATNP/NumberTheory/DworkDivisibility.lean`**（主线 A）：只导入 Mathlib（8 个模块），不导入 `ATNP` 模块、外部代码、\(\zeta\) 或 L 级数。

| 任务 | 本项目证明的内容 |
|---|---|
| W09-06 | 由递推 \(na_n=\sum_{p^k\le n}a_{n-p^k}\) 定义 `ahCoeff`；\(n<p\) 时 \(a_n=1/n!\)；\(a_p=(1+(p-1)!)/p!\)；\(a_p-1/p!=1/p\)；Wilson ⇒ \(a_p\) \(p\)-整；\(p\nmid n\) 时整性归约到更小指标；\(n<2p\) 全部 \(p\)-整；\(p=2\)（\(n\le8\)）、\(p=3\)（\(n\le9\)）越过 \(2p\)、\(p^2\)（`decide`）；\(\exp(px)-1\) 的系数在 \(p\mathbb Z_{(p)}\)（Dwork 论证的输入） |
| W09-07 | `IsPIntegral p q`（\(p\nmid\) 约化分母）与 `padicValRat` 的等价（\(q\ne0\)）；`DivWeightGE p k T` |
| W09-08 | 权重：非负、单调、整线性映射可加、外积精确可加；同余精度随 \(p\) 次幂迭代线性增长（任意交换环），\(p\) 奇时精确（LTE），\(p=2\) 反例 |

不做（登记）：递推 = \(\exp L_p\) 的形式幂级数等同；函数方程 \(E_p(x)^p=E_p(x^p)\exp(px)\)；Dwork 引理与全部系数整性（P57，手写证明写入文档）；子式权重（P56）。**不以公理或结构体字段假定整除性。**

**`ATNP/Weil/MulConvolution.lean`**（主线 B，计划偏差，见 §5）：导入 `ATNP.Weil.MellinTransform`、`ATNP.Weil.ExplicitFormula` 与两个 Mathlib 卷积模块；不修改 `ATNP/Weil/*`。内容：乘法卷积与对合的定义、封闭性、Mellin 乘法与对合公式、支撑界、小支撑族上素数项为 0、极点项。不含正性。

## 4. 文档交付

| 交付 | 内容 |
|---|---|
| [`FrobeniusDwork.md`](../External/OpenAIMath/FrobeniusDwork.md) | 定义与约定；\(v_p\) 约定；整除结果；Dwork 引理手写证明；权重；W09-09 调查；外部陈述对照；独立证明 / 外部依赖分栏 |
| [`PrimeExcess.md`](../External/OpenAIMath/PrimeExcess.md) §3.10、§3.11 | P46 `RoundStatement` 审查；P51 有效常数评估 |
| [`TrackB-Week02.md`](../WeeklyReports/Month09/TrackB-Week02.md)、[`TrackC-Week02.md`](../WeeklyReports/Month09/TrackC-Week02.md) | 主线 B、C |
| [`Week02.md`](../WeeklyReports/Month09/Week02.md) | 周报 |

## 5. 与计划的偏差

计划 §7.1 把主线 B 的 Lean 模块 `RestrictedGram.lean` 放在第 3 周，第 2 周只交文档。本周新建 `ATNP/Weil/MulConvolution.lean`：P55（乘法卷积与 \(\widehat{g*\tilde g}\) 公式）可以完整形式化，且是第 3 周 Gram 矩阵等式（主线 B 验收第 4 条）的前置。它不是 `RestrictedGram.lean`，不含正性；`RestrictedGram.lean` 是否创建仍由第 3 周任务单决定。

## 6. 工程

`verify_month09.sh` 覆盖两个新模块（关键声明、导入、禁用引用与构造、文档短语、`lake build` 风格警告、`lake env lean`）；`Month09Axioms.lean` 增至 102 行；`Month09AxiomsAll.lean` 增加两个模块；`Month09DependencyAudit.lean` 增加 Dwork 层与 Weil 卷积层（后者文件导入层允许 `ExplicitFormula` 带入的 \(\zeta\) 模块，声明调用层与证明依赖层仍禁止）。`ATNP.lean` 增加两个导入与文档段。
