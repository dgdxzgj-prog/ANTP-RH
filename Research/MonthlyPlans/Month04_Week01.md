# ATNP-RH 第四个月第 1 周研发任务：局部 \(p\)-进数与阿代尔空间

版本 1.0 · 2026年12月18日  
周期：2027-02-19 – 02-25（若提前启动，周报标明「提前启动」）  
依据：[`第四个月开发计划.md`](../../第四个月开发计划.md) §5 第 1 周与 §8 第一批启动任务；[`Month04.md`](Month04.md)；审核意见 <https://chatgpt.com/s/t_6b24ba6b7858819198688109c9aa2958>。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理，不升级。  
**本周完成后停止，提交周报和代码等待独立审核，不自动进入第 2 周。**

---

## 1. 本周目标

建立正确的局部—全局数学对象，并把它们和 Mathlib 已有定义精确对上：

1. \(\mathbb Q_p\)、\(\mathbb Z_p\)、\(p\)-进绝对值及其超度量性质（复用 Mathlib）。
2. \(\mathbb Q\) 的阿代尔环 \(\mathbb A_{\mathbb Q}=\mathbb R\times\prod'_p(\mathbb Q_p,\mathbb Z_p)\)：用 Mathlib `NumberField.AdeleRing ℤ ℚ`，并证明它的有限部分在每个素数处就是 \(\mathbb Q_p\)。
3. 对角嵌入 \(\mathbb Q\hookrightarrow\mathbb A_{\mathbb Q}\)：单射；每个分量是 \(q\) 本身；几乎所有分量落在 \(\mathbb Z_p\)。
4. 乘积公式 \(|q|_\infty\prod_p|q|_p=1\)（\(q\in\mathbb Q^\times\)）。
5. 区分 \(\mathbb A_{\mathbb Q}\)、阿代尔类空间 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\)、伊代尔类群 \(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\)。

本周**不做**：测度（第 2 周）、缩放群、阿代尔类空间的商拓扑或测度构造（第 4 周 / P14）。

---

## 2. Mathlib 对照（已在 v4.37.0 上实测）

| 数学对象 | Mathlib 声明 | 本周用法 |
|---|---|---|
| \(\mathbb Q_p\)、\(\mathbb Z_p\) | `Padic`（`ℚ_[p]`）、`PadicInt`（`ℤ_[p]`，即 `‖x‖ ≤ 1` 的子环） | 复用 |
| \(\lvert p\rvert_p=p^{-1}\) | `Padic.norm_p`、`Padic.norm_p_zpow`、`padicNorm_p_of_prime` | Checks |
| 超度量 | `Padic.nonarchimedean`、`PadicInt.nonarchimedean`、`IsUltrametricDist ℤ_[p]` | 复用 |
| 完备性 | `CompleteSpace ℤ_[p]`、`Padic.complete'` | 复用 |
| \(\mathbb Z_p\) 单位 | `PadicInt.isUnit_iff`（`‖z‖ = 1`）、`PadicInt.mem_nonunits` | 复用 |
| 有理数的 \(p\)-进范数 | `Padic.eq_padicNorm`、`Padic.norm_rat_le_one`、`Padic.norm_int_le_one` | 引理 T3 |
| 阿代尔环 | `NumberField.AdeleRing ℤ ℚ = InfiniteAdeleRing ℚ × FiniteAdeleRing ℤ ℚ` | 别名 |
| 有限阿代尔的受限性 | `FiniteAdeleRing.cofinite_mem_adicCompletionIntegers` | 迁移到 \(\mathbb Z_p\) |
| 素理想 ↔ 素数 | `Rat.HeightOneSpectrum.primesEquiv : HeightOneSpectrum ℤ ≃ Nat.Primes` | 分量索引 |
| \(v\)-进完备化 ↔ \(\mathbb Q_p\) | `Rat.HeightOneSpectrum.adicCompletion.padicEquiv v : v.adicCompletion ℚ ≃A[ℚ] ℚ_[primesEquiv v]`；整数环版本 `adicCompletionIntegers.padicIntEquiv` | 分量 |
| 对角嵌入单射 | `NumberField.AdeleRing.algebraMap_injective ℤ ℚ` | 复用 |
| 乘积公式（位置形式） | `NumberField.prod_abs_eq_one`：\(\prod_{w\mid\infty}w(x)^{m_w}\cdot\prod^f_{w\nmid\infty}w(x)=1\) | T5 的来源 |
| 乘积公式（阿代尔范数） | `NumberField.AdeleRing.norm_algebraMap_eq_one_of_ne_zero`，**只陈述在** `AdeleRing (𝓞 K) K` | T6 需迁移到 `ℤ` |
| 伊代尔、伊代尔类群 | `NumberField.AdeleRing.IdeleGroup`（命名空间内）、`NumberField.IdeleClassGroup ℤ ℚ` | 说明性引用 |

实测发现：直接对 `AdeleRing ℤ ℚ` 套用 Mathlib 乘积公式的证明链会在 `FiniteAdeleRing.coe_norm_eq_inv_abs_norm` 处失败，因为该引理的类型是 `FiniteAdeleRing (𝓞 K) K`。这是本周的实际 Lean 工作点之一。

---

## 3. 任务清单

### W1-T0 调研报告（启动任务 1）· P0

文件：`Research/AdelicPrep/Month04_MathlibSurvey.md`。

- 列出本仓库现有 `ATNP/Physics/HilbertSpace.lean`、`UnitaryFlow.lean`（有限维，保留不动）与第四月新模块的关系。
- 把 §2 的表格扩成全月的盘点（包括第 2–4 周会用到的 `Lp.compMeasurePreservingₗᵢ`、`Filter.Tendsto.compMeasurePreservingLp`、`Lp.norm_fourier_eq`、`mellin_eq_fourier`、`LinearPMap.IsSelfAdjoint`，以及「无 Stone 定理」「`ℚ_[p]` 无 `MeasurableSpace` 实例」两个缺口）。
- 给出第四月最终文件结构；若某个建议文件可以并入别的文件，在此说明。

验收：每个 Mathlib 名称都经 `#check` 实测，不凭记忆。

### W1-T1 依赖图与开放问题（启动任务 2）· P0

- 新建 `Research/ProofDependencies/Month04.md`：M4-01 … M4-11 节点与依赖边；每个节点标「已证 / 条件 / 候选 / 未证 / 实数模型 / 阿代尔结论」。
- `Research/OpenProblems.md`：P13、P14 随本周结果更新。

### W1-T2 数学笔记 · P0

文件：`Research/Definitions/Month04_AdelicDynamics.md` 第 1 节。

1. \(|x|_p=p^{-v_p(x)}\)；强三角不等式；\(\|x\|\ne\|y\|\Rightarrow\|x+y\|=\max\)。
2. 受限直积的定义：除有限多个 \(p\) 外 \(a_p\in\mathbb Z_p\)；为什么不用完整直积（完整直积上乘积公式的范数无意义，且不局部紧）。
3. Mathlib 用 `HeightOneSpectrum ℤ`（\(\mathbb Z\) 的非零素理想）而不是素数作索引，\(v\)-进完备化而不是 `ℚ_[p]` 作分量；说明二者经 `primesEquiv`、`padicEquiv` 对应。
4. 无穷部分：`InfiniteAdeleRing ℚ` 是对 `InfinitePlace ℚ`（只有一个，`Rat.infinitePlace`）的完备化之积，与 \(\mathbb R\) 的对应写出来；若 Lean 中要建立 `InfiniteAdeleRing ℚ ≃ ℝ`，列为 W1-T7。
5. 三个空间对照表：

| 对象 | 定义 | 结构 | Mathlib |
|---|---|---|---|
| \(\mathbb A_{\mathbb Q}\) | 受限直积 | 局部紧拓扑环 | `AdeleRing ℤ ℚ` |
| \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) | \(\mathbb Q^\times\) 乘法作用于加法阿代尔的轨道空间 | 不是群；文献称其为「坏商」（非 Hausdorff），即 Connes 的阿代尔类空间 | 无 |
| \(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\) | 伊代尔群模主伊代尔 | 局部紧 Abel 群，\(\cong\mathbb R_{>0}\times\hat{\mathbb Z}^\times\) | `IdeleClassGroup ℤ ℚ` |

   第二行「非 Hausdorff / 坏商」须给出文献出处（Connes 1999, *Selecta Math.* 5；Connes–Marcolli, *Noncommutative Geometry, Quantum Fields and Motives*, Ch. 2）和可核对的论证；论证若不完整，只能写「文献断言」，不能写成已证。第三行的同构只记录为文献事实（Tate 论文 / Cassels–Fröhlich），本周不形式化。

### W1-T3 Lean：`ATNP/Physics/Padic.lean` · P0

只写特化引理，不重定义 \(\mathbb Q_p\)。目标声明（名称可调整，开工前先确认 Mathlib 没有同名或等价结果）：

| 目标 | 内容 | 难度 |
|---|---|---|
| `padic_norm_add_eq_max_of_ne` | `‖x‖ ≠ ‖y‖ → ‖x + y‖ = max ‖x‖ ‖y‖`（若 Mathlib `IsUltrametricDist` 已有，改为引用并记录） | 低 |
| `padic_norm_rat_eq_one_of_not_dvd` | \(q\ne0\)，\(p\nmid\) 分子、\(p\nmid\) 分母 \(\Rightarrow\|q\|_p=1\) | 中 |
| `finite_setOf_padicNorm_ne_one` | \(q\ne0\Rightarrow\{p\text{ 素}:\ |q|_p\ne1\}\) 有限（\(\subseteq\) 分子分母的素因子） | 中 |
| `eventually_padicNorm_le_one` | 由上，\(q\) 在几乎所有 \(p\) 处属于 \(\mathbb Z_p\) | 低 |

Checks（写进周报并尽量做成 `example`）：
- \(|p|_p=p^{-1}\)、\(|1/p|_p=p\)、\(|2|_3=1\)。
- \(q=12/35\)：\(|q|_p\ne1\) 恰在 \(p\in\{2,3,5,7\}\)。
- \(q=0\) 时有限性结论不成立（每个 \(p\) 都有 \(|0|_p=0\ne1\)），所以 \(q\ne0\) 是必要前提。

### W1-T4 Lean：`ATNP/Physics/Adeles.lean`（结构部分）· P0

| 目标 | 内容 | 难度 |
|---|---|---|
| `RatAdele`、`RatFiniteAdele` | `abbrev` 为 `AdeleRing ℤ ℚ`、`FiniteAdeleRing ℤ ℚ` | 低 |
| `ratAdele_algebraMap_injective` | 对角嵌入单射（引用 `AdeleRing.algebraMap_injective ℤ ℚ`） | 低 |
| `finiteAdeleComponent a p : ℚ_[p]` | 按素数 \(p\) 取分量：`padicEquiv` ∘ `a (primesEquiv.symm p)` | 中 |
| `finiteAdeleComponent_algebraMap` | 对角元 \(q\) 在 \(p\) 处的分量就是 `(q : ℚ_[p])`（`padicEquiv` 是 `ℚ`-代数同构） | 中 |
| `eventually_norm_finiteAdeleComponent_le_one` | 任一有限阿代尔几乎所有分量满足 `‖a_p‖ ≤ 1`（从 `cofinite_mem_adicCompletionIntegers` 经两个等价迁移） | 中高 |

Checks：
- \(q=1/2\)：在 \(p=2\) 处分量范数为 2，不在 \(\mathbb Z_2\)；在其余 \(p\) 处范数为 1。
- 全部分量取 \(1/p\) 的「向量」\((1/p)_p\) 不满足受限条件，因此不是有限阿代尔。这一点用数学说明即可，Lean 中不必构造。

### W1-T5 Lean：乘积公式（经典形式）· P1

目标：`rat_product_formula`：对 \(q\in\mathbb Q^\times\)，
\[
|q|\cdot\prod_{p}{}^{f}\,|q|_p=1,
\]
其中 \(\prod^f\) 是 `finprod`，\(|q|_p\) 用 `padicNorm p q`（或 `‖(q : ℚ_[p])‖`）。

路线（二选一，周报记录选择与理由）：
- A：从 `NumberField.prod_abs_eq_one`（\(K=\mathbb Q\)）出发，把 `InfinitePlace ℚ` 的唯一元素与 \(|\cdot|\) 对上，把 `FinitePlace ℚ` 与素数、`padicNorm` 对上。
- B：直接用素因子分解 \(q=\pm\prod p^{v_p(q)}\)，\(|q|_p=p^{-v_p(q)}\)。

Checks：\(q=12/35\) 时 \(|q|=12/35\)；\(|q|_2=1/4\)、\(|q|_3=1/3\)、\(|q|_5=5\)、\(|q|_7=7\)，其余 \(p\) 为 1；有限部分乘积 \(35/12\)，与 \(|q|\) 相乘为 1。

### W1-T6 Lean：阿代尔范数乘积公式（`ℤ` 版本）· P1

目标：`ratAdele_norm_algebraMap_eq_one`：\(q\ne0\Rightarrow\)`‖algebraMap ℚ (AdeleRing ℤ ℚ) q‖ = 1`。

难点：Mathlib 的 `FiniteAdeleRing.coe_norm_eq_inv_abs_norm` 只对 `FiniteAdeleRing (𝓞 K) K` 成立。需要证明 `FiniteAdeleRing ℤ ℚ` 上的同一等式：要么用 `Rat.IsIntegralClosure.intEquiv`（`𝓞 ℚ ≃+* ℤ`）迁移，要么直接用 T4 的分量与 T5 的乘积公式重证。若一周内做不完，降级为 P2 并在周报说明卡点，不用条件接口冒充。

### W1-T7 Lean：无穷部分与 \(\mathbb R\) · P2（可选）

`InfiniteAdeleRing ℚ` 与 `ℝ` 的环同构（或至少范数保持的对应）。若 Mathlib 已有（例如经 `Rat.infinitePlace` 的完备化），只记录引用。

### W1-T8 伊代尔类群的说明性引用 · P2

在 `Adeles.lean` 中给出 `IdeleClassGroup ℤ ℚ` 的别名与文档注释，写明它**不是**阿代尔类空间。本周不定义 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\)，也不定义其上的任何测度。

### W1-T9 工程 · P0

- `ATNP.lean` 增加两个 import（模块稳定后）。
- `scripts/Month04Axioms.lean`：本周新声明的 `#print axioms`。
- `scripts/verify_month04.sh`：沿用 `verify_month03.sh` 的结构（打印提交、根导入、`sorry`/axiom 扫描、`lake build`、`lake env lean ATNP.lean`、逐模块独立编译、公理计数，展平输出后再计数）；CI 接入，第三月脚本保留。
- 提交使用一次性作者信息；CI 绑定同一 SHA。

### W1-T10 周报 · P0

`Research/WeeklyReports/Month04/Week01.md`，并更新 `Research/WeeklyReports/README.md` 表格。内容包括：
- 数学目标与严格定义；
- 已证明定理，用 `文件路径 :: 声明名` 引用；
- 复用的 Mathlib 声明清单（与自证部分分开列）；
- Lean 编译结果与公理依赖；
- Checks 结果；
- 开放问题（P13、P14）；
- 失败尝试与原因；
- 第 2 周入口（`dx/x` 测度与缩放算子）。

---

## 4. 建议日程

| 日 | 任务 |
|---|---|
| Day 1 | T0 调研报告；T1 依赖图 |
| Day 2 | T2 数学笔记（含三空间对照与非 Hausdorff 论证） |
| Day 3 | T3 `Padic.lean` |
| Day 4 | T4 `Adeles.lean` 结构部分 |
| Day 5 | T5 经典乘积公式 |
| Day 6 | T6 阿代尔范数乘积公式（或记录卡点）；T7/T8 视进度 |
| Day 7 | T9 工程、T10 周报；提交并停止 |

---

## 5. 验收标准

| 项目 | 要求 | 等级 |
|---|---|---|
| \(p\)-进结构 | 复用 Mathlib；T3 引理编译；Checks 成立 | B |
| 阿代尔环 | `AdeleRing ℤ ℚ` 特化；按素数取分量；对角分量引理 | B |
| 受限性 | `eventually_norm_finiteAdeleComponent_le_one` 已证 | B+ |
| 乘积公式 | T5 经典形式已证 | B+ |
| 阿代尔范数乘积公式 | T6 已证 | A− 加分 |
| 三空间区分 | 数学笔记有对照表与非 Hausdorff 理由；Lean 中无混用 | 必须 |
| 工程 | 新模块独立编译；三项标准公理；无 `sorry`；CI 绑定同一 SHA | 必须 |

本周预期等级 **B**；T4 受限性与 T5 都完成可争 **B+**。

---

## 6. 本周禁止事项

- 不重定义 \(\mathbb Q_p\)、\(\mathbb Z_p\)、阿代尔环或伊代尔类群。
- 不把有限多个素数上的结构说成完整阿代尔环。
- 不把 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 与 `IdeleClassGroup ℤ ℚ` 混用，也不在本周给前者定义测度。
- 不为任何未证事实添加公理或 `sorry`；做不完的目标如实降级。
- 不声称本周结果与黎曼零点、Weil 正性或 RH 有任何直接推论。
