# Month 04 · Week 01：局部 \(p\)-进数与 \(\mathbb Q\) 的阿代尔环

状态：独立审核 <https://chatgpt.com/s/t_6b24d0dd3ea481919e0523e8b5fc03fe> 评 **A−，正式通过**（无 P0）。审核的两项 P1、一项 P2 在 Week02 处理，见 [`Week02.md`](Week02.md) §6。前三个月的冻结评级不变。  
实际执行日期：2026-12-18（计划窗口 2027-02-19 – 02-25，**提前启动**）。  
任务单：[`Research/MonthlyPlans/Month04_Week01.md`](../../MonthlyPlans/Month04_Week01.md)；月计划：[`第四个月开发计划.md`](../../../第四个月开发计划.md)。  
本周结果与黎曼零点、Weil 正性、显式公式或 RH 没有任何直接推论。本周没有定义阿代尔类空间 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\)，也没有定义任何测度。

## 证据绑定

| 项 | 值 |
|---|---|
| 代码提交 | `017d3e2c6a883d4510d67b7b731aed0f726bb568` |
| CI | [run 50231634312](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50231634312)：success，`headSha` = `017d3e2c6a883d4510d67b7b731aed0f726bb568` |
| 复核命令 | `./scripts/verify_month04.sh`（打印所检查的提交；根导入、`sorry`/axiom 扫描、`lake build`、`lake env lean ATNP.lean`、逐模块独立编译、调研名称 `#check`、公理计数） |

本地在 `017d3e2` 的工作树上运行 `verify_month04.sh` 全部通过：23 个声明，全部只依赖 `[propext, Classical.choice, Quot.sound]`，没有 `sorryAx`。`verify_month03.sh` 回归通过。

## 1. 数学目标与定义

- \(|x|_p=p^{-v_p(x)}\)，\(\mathbb Q_p\)、\(\mathbb Z_p\) 均用 Mathlib 定义，不重定义。
- \(\mathbb A_{\mathbb Q}=\mathbb R\times\prod'_p(\mathbb Q_p,\mathbb Z_p)\) 用 Mathlib `AdeleRing ℤ ℚ`。Mathlib 以 `HeightOneSpectrum ℤ` 为索引、以 \(v\)-进完备化为分量；本周把它们对应到素数 \(p\) 与 `ℚ_[p]`。
- 详细数学说明（受限直积的理由、索引对应、无穷部分、三空间对照）见 [`Research/Definitions/Month04_AdelicDynamics.md`](../../Definitions/Month04_AdelicDynamics.md) §1。

## 2. 已证定理

全部为无条件 Lean 定理，三项标准公理。

### `ATNP/Physics/Padic.lean`

| 声明 | 内容 | 任务 |
|---|---|---|
| `ATNP/Physics/Padic.lean :: padicNorm_eq_one_of_not_dvd` | \(p\nmid\) 分子、\(p\nmid\) 分母 \(\Rightarrow|q|_p=1\) | T3 |
| `ATNP/Physics/Padic.lean :: finite_setOf_padicNorm_ne_one` | \(q\ne0\Rightarrow\{p:|q|_p\ne1\}\) 有限 | T3 |
| `ATNP/Physics/Padic.lean :: eventually_padicNorm_eq_one` / `eventually_padicNorm_le_one` | 几乎所有 \(p\) 处 \(|q|_p=1\) / \(\le1\) | T3 |
| `ATNP/Physics/Padic.lean :: setOf_padicNorm_zero_ne_one_infinite` | \(q=0\) 时该集合无限（前提必要） | T3 Checks |
| `ATNP/Physics/Padic.lean :: padicNorm_natCast_eq_inv_pow` | \(|n|_p=p^{-v_p(n)}\) | T5 |
| `ATNP/Physics/Padic.lean :: finprod_padicNorm_natCast` | \(\prod^f_p|n|_p=n^{-1}\)（\(n\ne0\)） | T5 |
| `ATNP/Physics/Padic.lean :: padicNorm_abs` | \(||x||_p=|x|_p\) | T5 |
| `ATNP/Physics/Padic.lean :: rat_product_formula` | \(|q|\cdot\prod^f_p|q|_p=1\)（\(q\ne0\)） | **T5** |

T5 选路线 B（素因子分解）：分子、分母分别用 `finprod_padicNorm_natCast`，再相除。理由：路线 A 需要把 `FinitePlace ℚ` 与素数、`padicNorm` 对上，这正是 T6 要做的工作；先用 B 得到经典形式，再在 T6 中复用它，可以避免重复。

### `ATNP/Physics/Adeles.lean`

| 声明 | 内容 | 任务 |
|---|---|---|
| `ATNP/Physics/Adeles.lean :: RatAdele` / `RatFiniteAdele` | `abbrev` 为 `AdeleRing ℤ ℚ` / `FiniteAdeleRing ℤ ℚ` | T4 |
| `ATNP/Physics/Adeles.lean :: RatIdeleClassGroup` | `abbrev` 为 `IdeleClassGroup ℤ ℚ`；文档注释写明它**不是**阿代尔类空间 | T8 |
| `ATNP/Physics/Adeles.lean :: ratAdele_algebraMap_injective` | 对角嵌入单射 | T4 |
| `ATNP/Physics/Adeles.lean :: primeIdeal` / `finiteAdeleComponent` | 按素数取分量，值在 `ℚ_[p]` | T4 |
| `ATNP/Physics/Adeles.lean :: finiteAdeleComponent_algebraMap` | 对角元 \(q\) 的 \(p\)-分量就是 `(q : ℚ_[p])` | T4 |
| `ATNP/Physics/Adeles.lean :: norm_finiteAdeleComponent_algebraMap` | 该分量的范数是 `padicNorm p q` | T4 |
| `ATNP/Physics/Adeles.lean :: eventually_norm_finiteAdeleComponent_le_one` | **任一**有限阿代尔几乎所有分量 `‖a_p‖ ≤ 1` | **T4 受限性** |
| `ATNP/Physics/Adeles.lean :: primeIdeal_asIdeal` | `(primeIdeal p).asIdeal = (p)` | T6 |
| `ATNP/Physics/Adeles.lean :: absNorm_primeIdeal` | `absNorm (primeIdeal p) = p` | T6 |
| `ATNP/Physics/Adeles.lean :: adicAbv_primeIdeal_natCast_prime` | 素数 \(\ell\) 处 Mathlib 的 \(v\)-进绝对值等于 \(|\ell|_p\) | T6 |
| `ATNP/Physics/Adeles.lean :: adicAbv_primeIdeal_eq_padic` | `adicAbv ℚ (primeIdeal p) = Rat.AbsoluteValue.padic p`（同一绝对值，不只是等价） | T6 |
| `ATNP/Physics/Adeles.lean :: norm_embedding_primeIdeal` / `norm_ratFiniteAdele_algebraMap_apply` | 对角元在每个 \(v\) 处的局部范数是 `padicNorm (primesEquiv v) q` | T6 |
| `ATNP/Physics/Adeles.lean :: ratFiniteAdele_norm_algebraMap` | \(|q|\cdot\|q\|_{\mathbb A_f}=1\)（\(q\ne0\)） | **T6** |
| `ATNP/Physics/Adeles.lean :: ratAdele_norm_algebraMap_eq_one` | \(\|q\|_{\mathbb A_{\mathbb Q}}=1\)（\(q\ne0\)），用 Mathlib 在 `AdeleRing ℤ ℚ` 上的范数 | **T6** |
| `ATNP/Physics/Adeles.lean :: ratInfiniteAdeleEquivReal` | `InfiniteAdeleRing ℚ ≃+* ℝ` | **T7** |
| `ATNP/Physics/Adeles.lean :: ratInfiniteAdeleEquivReal_algebraMap` | 该同构把对角元 \(q\) 映到 \(q\) | T7 |

T6 的路线：任务单给出的两条路线中，选了「用本仓库分量与 T5 重证」。核心一步是 `adicAbv_primeIdeal_eq_padic`：在素数上比对 Mathlib 的 \(v\)-进绝对值（以 `absNorm v` 为底）与 Ostrowski 的 \(p\)-进绝对值，用 `Nat.recOnMul` 推到 \(\mathbb N\)，再用 `Rat.AbsoluteValue.eq_on_nat_iff_eq` 推到 \(\mathbb Q\)。之后用 `finprod_comp_equiv primesEquiv` 重新索引，套用 `rat_product_formula`。没有使用 `𝓞 ℚ ≃+* ℤ` 迁移。

## 3. 复用的 Mathlib 声明（不自证）

`Padic.norm_p`、`Padic.nonarchimedean`、`Padic.add_eq_max_of_ne`（任务单的 `padic_norm_add_eq_max_of_ne` 改为引用此声明，不自证）、`Padic.eq_padicNorm`、`PadicInt.norm_le_one`、`AdeleRing.algebraMap_injective`、`FiniteAdeleRing.cofinite_mem_adicCompletionIntegers`、`FiniteAdeleRing.algebraMap_apply`、`FiniteAdeleRing.norm_eq_finprod_of_isUnit`、`AdeleRing.norm_def`、`InfiniteAdeleRing.coe_norm_eq_abs_norm`、`Rat.HeightOneSpectrum.primesEquiv`、`Rat.HeightOneSpectrum.span_natGenerator`、`Padic.adicCompletionEquiv`、`PadicInt.coe_adicCompletionIntegersEquiv_symm_apply`、`FinitePlace.norm_embedding`、`HeightOneSpectrum.adicAbv_def`、`intValuation_singleton`、`adicAbv_coe_eq_one_iff`、`Ideal.absNorm_span_singleton`、`Rat.AbsoluteValue.padic_eq_padicNorm`、`Rat.AbsoluteValue.eq_on_nat_iff_eq`、`InfinitePlace.Completion.ringEquivRealOfIsReal`、`Rat.isReal_infinitePlace`、`RingEquiv.piUnique`。完整清单与 `#check` 证据：[`Research/AdelicPrep/Month04_MathlibSurvey.md`](../../AdelicPrep/Month04_MathlibSurvey.md)、`scripts/Month04MathlibSurvey.lean`。

## 4. 编译与公理

- `lake build`：成功（7907 jobs），新模块无警告。
- `lake env lean ATNP.lean`、`lake env lean ATNP/Physics/Padic.lean`、`lake env lean ATNP/Physics/Adeles.lean`：各自独立成功。
- `scripts/Month04Axioms.lean`：23 个 `#print axioms`，23 个全部为三项标准公理；脚本同时核对声明数等于 `#print axioms` 行数，防止漏打印。
- 无 `sorry`，无 `axiom`，无新增假设接口。
- `ATNP.lean` 新增 `import ATNP.Physics.Padic`、`import ATNP.Physics.Adeles`；CI 在保留第三月步骤的同时新增 `verify_month04.sh`。

## 5. Checks

以下都是 Lean `example`，随模块编译：

| Check | 位置 | 结果 |
|---|---|---|
| \(\lvert3\rvert_3=1/3\)、\(\lvert1/3\rvert_3=3\)、\(\lvert2\rvert_3=1\) | `ATNP/Physics/Padic.lean` Checks | 通过 |
| \(\lvert12/35\rvert_5=5\) | 同上 | 通过 |
| \(\lvert12/35\rvert\cdot\prod^f_p\lvert12/35\rvert_p=1\) | 同上（`rat_product_formula`） | 通过 |
| \(\lVert x\rVert\ne\lVert y\rVert\Rightarrow\lVert x+y\rVert=\max\)（`ℚ_[p]`） | 同上（`Padic.add_eq_max_of_ne`） | 通过 |
| \(q=1/2\) 的有限阿代尔在 \(p=2\) 处分量范数为 2（不在 \(\mathbb Z_2\)） | `ATNP/Physics/Adeles.lean` Checks | 通过 |
| \(\lVert12/35\rVert_{\mathbb A_{\mathbb Q}}=1\) | 同上 | 通过 |
| `absNorm (primeIdeal p) = p` | 同上 | 通过 |

只在数学上说明、未在 Lean 中做的 Checks：\(12/35\) 的 \(|q|_p\ne1\) 恰在 \(p\in\{2,3,5,7\}\)（\(|q|_2=1/4\)、\(|q|_3=1/3\)、\(|q|_5=5\)、\(|q|_7=7\)，有限部分乘积 \(35/12\)）；\((1/p)_p\) 不是有限阿代尔。

## 6. 开放问题

- **P13**（阿代尔缩放动力学与 Stone 前置）：W1 底层对象已建好；缩放作用、测度、生成元未开始。Mathlib 没有 Stone 定理（检索方式见调研 §2.4），不作公理。
- **P14**（\(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 的商结构与测度）：本仓库不定义该空间。「商拓扑非 Hausdorff」只记为**文献断言**（Connes 1999；Connes–Marcolli 2008, Ch. 2），没有完整证明。
- 名称更正：计划中的 `LinearPMap.IsSelfAdjoint` 在 Mathlib 中不存在；无界算子的自伴性用通用的 `IsSelfAdjoint`（`LinearPMap.isSelfAdjoint_def`）。计划文件、`Month04.md`、`OpenProblems.md` 已更正。

## 7. 失败尝试与原因

| 尝试 | 结果 | 原因 / 处理 |
|---|---|---|
| 直接套用 Mathlib 的 `AdeleRing.norm_algebraMap_eq_one_of_ne_zero` 证明链 | 失败 | `FiniteAdeleRing.coe_norm_eq_inv_abs_norm` 只对 `FiniteAdeleRing (𝓞 K) K` 陈述。改为自证局部范数等式后重证 |
| 以 `‖(q : (primeIdeal p).adicCompletion ℚ)‖` 陈述局部范数 | 类型不匹配 | 完备化是域，`(q : _)` 被解析为 `Rat.cast`，而不是 completion 的嵌入。改为用 `FinitePlace.embedding` 和 `algebraMap ℚ RatFiniteAdele q v` 陈述 |
| 在 `toNNReal (absNorm_ne_zero v)` 内 `rw [absNorm_primeIdeal]` | motive 不类型正确 | 证明项依赖被改写的项。改用 `simp [absNorm_primeIdeal]` |
| `example` 中写 `⟨2, Nat.prime_two⟩` 作为素数 | `Fact` 实例无法合成 | 匿名构造被解析为 `Subtype`，不是 `Nat.Primes`。改为加类型标注，并用 `.trans` 避免改写 |
| 调研时 `#check` `Filter.Tendsto.compMeasurePreservingLp`、`MeasureTheory.Lp.norm_fourier_eq` | 初次失败 | 名称正确，但不在 `import ATNP` 的闭包内；调研脚本补上对应 import |

## 8. 按任务单 §5 自评（待审核）

| 项目 | 要求 | 本周 |
|---|---|---|
| \(p\)-进结构 | 复用 Mathlib；T3 引理编译；Checks 成立 | 达成 |
| 阿代尔环 | 特化；按素数取分量；对角分量引理 | 达成 |
| 受限性 | `eventually_norm_finiteAdeleComponent_le_one` | 达成 |
| 乘积公式 | T5 经典形式 | 达成 |
| 阿代尔范数乘积公式 | T6（A− 加分项） | 达成（`ratAdele_norm_algebraMap_eq_one`） |
| 三空间区分 | 对照表与非 Hausdorff 理由；Lean 中无混用 | 对照表已写；非 Hausdorff 只到**文献断言**；Lean 中未定义类空间 |
| 工程 | 独立编译；三项公理；无 `sorry`；CI 绑定同一 SHA | 达成（run 50231634312，同一 SHA） |

T7（P2，可选）也已完成。按任务单的验收表，本周落在 B+ 以上，并达成 A− 加分项。三空间一项的非 Hausdorff 部分只做到文献断言，这一点请审核判断是否影响评级。

## 9. 第 2 周入口（不自动启动）

\(dx/x\) 测度与缩放算子：在 \(\mathbb R_{>0}\) 上建立 \(L^2(\mathbb R_{>0},dx/x)\)，对数坐标 \(x=e^u\) 给出到 \(L^2(\mathbb R,du)\) 的酉同构，定义 \(U_tf(x)=f(e^{-t}x)\) 并证明线性、保范、群律（M4-04、M4-05），候选工具 `MeasureTheory.Lp.compMeasurePreservingₗᵢ`。阿代尔侧的测度（M4-03）受 `ℚ_[p]` 无 `MeasurableSpace` 实例的限制，需先做调研。**本周到此停止，等待独立审核。**

## CI

代码提交 `017d3e2` 的 [run 50231634312](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50231634312) 结论 success；`Root module, sources, and axiom audit (Month 03)` 与 `(Month 04)` 两步均 success。本周报所在的文档提交不改 Lean 源码。
