# Month 04 · Week 02：\(L^2(\mathbb R_{>0},dx/x)\) 与幺正缩放群

状态：**独立审核 <https://chatgpt.com/s/t_6b24d74aeec8819190b58a357314f345> 评 A−，通过并冻结**（无 P0）。审核要求的措辞修订在第 3 周完成，见 §10；修订不改动任何定理与评级。Week01 审核评级 A− 不变。  
实际执行日期：2026-12-18（计划窗口 2027-02-26 – 03-04，**提前启动**）。  
任务单：[`Research/MonthlyPlans/Month04_Week02.md`](../../MonthlyPlans/Month04_Week02.md)（依据月计划第 2 周与 Week01 审核 <https://chatgpt.com/s/t_6b24d0dd3ea481919e0523e8b5fc03fe> 附带的任务单）。  
本周只研究 \(\mathbb R_{>0}\) 上的实数模型。没有构造阿代尔环、阿代尔类空间或伊代尔类群上的测度或动力学；没有证明强连续性（第 3 周）；与 RH、Weil 正性、显式公式无直接推论。

## 证据绑定

| 项 | 值 |
|---|---|
| 代码提交 | `9f20d552463de9988eba5b335c8055e402f12476` |
| CI | [run 50240509284](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50240509284)：success，`headSha` = `9f20d552463de9988eba5b335c8055e402f12476` |
| 构建日志 | [`Week02-verify.log`](Week02-verify.log)：在 `9f20d55` 的干净工作树上运行 `./scripts/verify_month04.sh` 的完整输出（首行打印该 SHA） |

`verify_month04.sh` 通过：`scripts/Month04Axioms.lean` **列出的** 52 个声明（W1 的 23 个 + W2 的 29 个）全部只依赖 `[propext, Classical.choice, Quot.sound]`。这是对脚本所列声明的检查，不是全仓库所有定理的传递依赖审计。`verify_month03.sh` 回归通过。

## 1. 数学对象

\[
H=L^2(\mathbb R_{>0},dx/x),\qquad (U_tf)(x)=f(e^{-t}x),\qquad (T_t\varphi)(u)=\varphi(u-t)\ \text{于}\ L^2(\mathbb R,du).
\]
符号约定 \(U_t=e^{-itH}\)、\(H=-i\,d/du\)，与第三月预备报告的 \(f(e^tx)\) 相反，已在 [`Research/Definitions/Month04_AdelicDynamics.md`](../../Definitions/Month04_AdelicDynamics.md) §2.2 记录。完整数学说明见同文件 §2。

Lean 实现：`multHaar := Measure.map Real.exp volume`，是 \(\mathbb R\) 上集中在 \((0,\infty)\) 的测度。所以 `Lp ℂ 2 multHaar` 就是 \(L^2(\mathbb R_{>0},dx/x)\)。这个选择避免了子类型 `Set.Ioi 0` 上的测度构造；它与 \(\mathbf 1_{x>0}\,dx/x\) 相等已在 Lean 中证明。

## 2. 已证定理

全部为无条件 Lean 定理，三项标准公理。

### `ATNP/Physics/AdelicMeasure.lean`

| 声明 | 内容 | 任务 |
|---|---|---|
| `ATNP/Physics/AdelicMeasure.lean :: multHaar` | \(dx/x\)，定义为 \(\exp_*(du)\) | T1 |
| `ATNP/Physics/AdelicMeasure.lean :: multHaar_eq_withDensity` | \(\texttt{multHaar}=\mathbf 1_{x>0}\,x^{-1}\,dx\)（换元公式） | T1 |
| `ATNP/Physics/AdelicMeasure.lean :: multHaar_Iic_zero`、`ae_multHaar_pos` | \((-\infty,0]\) 零测 | T1 |
| `ATNP/Physics/AdelicMeasure.lean :: measurePreserving_mul_left_multHaar` | \(c>0\) 时 \(x\mapsto cx\) 保 \(dx/x\) | **T1** |
| `ATNP/Physics/AdelicMeasure.lean :: measurePreserving_exp_multHaar`、`measurePreserving_log_multHaar` | 对数坐标两个方向保测 | T3 |
| `ATNP/Physics/AdelicMeasure.lean :: padicUnitBall_eq` | `ℚ_[p]` 的闭单位球就是 `ℤ_[p]` | T4 |
| `ATNP/Physics/AdelicMeasure.lean :: exists_padic_addHaar` | 对 `ℚ_[p]` 的给定（范数）拓扑，在与之兼容的 `MeasurableSpace`、`BorelSpace` 实例下，存在加法 Haar 测度且 \(\mu(\mathbb Z_p)=1\) | T4 |

### `ATNP/Physics/UnitaryDilation.lean`

| 声明 | 内容 | 任务 |
|---|---|---|
| `ATNP/Physics/UnitaryDilation.lean :: dilation` | \(U_t\)，类型 `L2mult →ₗᵢ[ℂ] L2mult`（复线性、等距） | **T2** |
| `ATNP/Physics/UnitaryDilation.lean :: coeFn_dilation` | \(U_tf=f(e^{-t}\cdot)\) a.e. | T2 |
| `ATNP/Physics/UnitaryDilation.lean :: norm_dilation`、`inner_dilation` | \(L^2\) 范数保持 \(\|U_tf\|_{L^2(dx/x)}=\|f\|_{L^2(dx/x)}\)（不是逐点 \(\lvert U_tf(x)\rvert=\lvert f(x)\rvert\)）；\(\langle U_tf,U_tg\rangle=\langle f,g\rangle\) | T2 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_zero` | \(U_0=I\) | T2 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_add` | \(U_{t+s}=U_tU_s\) | T2 |
| `ATNP/Physics/UnitaryDilation.lean :: dilation_neg_dilation`、`dilation_dilation_neg` | \(U_{-t}U_t=U_tU_{-t}=I\) | T2 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationEquiv`、`dilationEquiv_symm` | 线性等距同构，逆为 \(U_{-t}\) | T2 |
| `ATNP/Physics/UnitaryDilation.lean :: dilationUnitary`、`dilationUnitary_zero`、`dilationUnitary_add`、`dilationUnitary_neg` | \(U_t\in\mathcal U(L^2)\)；\(U_{-t}=U_t^*\) | **T2** |
| `ATNP/Physics/UnitaryDilation.lean :: dilationHom` | 群同态 \(\mathbb R\to\mathcal U(L^2(\mathbb R_{>0},dx/x))\) | **T2** |
| `ATNP/Physics/UnitaryDilation.lean :: translation`、`coeFn_translation`、`translation_zero`、`translation_add` | 平移群 \(T_t\) | T3 |
| `ATNP/Physics/UnitaryDilation.lean :: logCoord_expCoord`、`expCoord_logCoord` | \(f\mapsto f\circ\exp\) 与 \(\varphi\mapsto\varphi\circ\log\) 互逆 | T3 |
| `ATNP/Physics/UnitaryDilation.lean :: logCoordEquiv` | \(L^2(\mathbb R_{>0},dx/x)\cong L^2(\mathbb R,du)\)：复 Hilbert 空间之间的满射线性等距同构（类型 `≃ₗᵢ[ℂ]`），因而保内积，是酉算子 | **T3** |
| `ATNP/Physics/UnitaryDilation.lean :: logCoord_dilation`、`dilation_eq_conj` | \(VU_t=T_tV\)，\(U_t=V^{-1}T_tV\) | **T3** |

**幺正性是实际证明的。** `dilationUnitary t` 是把已证的线性等距同构 `dilationEquiv t`（线性、保范、逆为 \(U_{-t}\)）经 Mathlib 的 `Unitary.linearIsometryEquiv` 送进 `unitary (L² →L[ℂ] L²)`，不是带 `unitary` 字段的结构体。群律 `dilationUnitary_add` 与 `dilationHom` 都在这个 unitary 群里成立。

**作用在实际的 \(L^2\) 元素上。** 所有算子由 `Lp.compMeasurePreservingₗᵢ` 构造，定义域是整个 \(L^2\)，没有先在连续紧支撑函数上证明再延拓。唯一用到「几乎处处」的地方是 `expCoord_logCoord`：\(\exp\circ\log=\mathrm{id}\) 只在 \((0,\infty)\) 上成立，由 `ae_multHaar_pos` 补上。

## 3. 复用的 Mathlib 声明

`Lp.compMeasurePreservingₗᵢ`、`Lp.compMeasurePreserving_comp_apply`、`Lp.compMeasurePreserving_id_apply`、`Lp.coeFn_compMeasurePreserving`、`Measurable.measurePreserving`、`lintegral_image_eq_lintegral_abs_deriv_mul`、`map_add_right_eq_self`、`measurePreserving_sub_right`、`Unitary.linearIsometryEquiv`、`Unitary.star_eq_inv`、`LinearIsometry.inner_map_map`、`Measure.addHaarMeasure`、`Measure.addHaarMeasure_self`、`IsUltrametricDist.isOpen_closedBall`。全部在 `scripts/Month04MathlibSurvey.lean` 中 `#check`，清单见 [`Research/AdelicPrep/Month04_MathlibSurvey.md`](../../AdelicPrep/Month04_MathlibSurvey.md) §4。Mathlib 没有现成的 \(dx/x\) 测度（`Measure.volumeIoiPow` 的密度是 \(x^n\)）。

## 4. 编译与公理

- `lake build` 成功；`AdelicMeasure.lean`、`UnitaryDilation.lean` 独立编译成功，无警告。
- 根模块 `ATNP.lean` 新增 `import ATNP.Physics.AdelicMeasure`、`import ATNP.Physics.UnitaryDilation`，`lake env lean ATNP.lean` 成功。
- `scripts/Month04Axioms.lean` 新增 29 条 `#print axioms`；合计 52 条，全部三项标准公理；脚本核对条数一致。范围只限这 52 个列出的声明。
- 无 `sorry`，无 `axiom`。

## 5. 文件名说明

计划建议 `AdelicMeasure.lean` 与 `UnitaryDilation.lean`，本周沿用。需要说明的是：`AdelicMeasure.lean` 只含**局部**测度（实位的 \(dx/x\) 与单个 \(\mathbb Q_p\) 的 Haar 测度），模块文档写明其中没有 \(\mathbb A_{\mathbb Q}\)、类空间或伊代尔类群上的测度。

## 6. Week01 审核意见的处理

| 审核项 | 处理 |
|---|---|
| P1 明确阿代尔范数的定义来源 | `ATNP/Physics/Adeles.lean` 模块文档新增「Which norm」一节：`‖·‖` 是 Mathlib `FiniteAdeleRing` / `AdeleRing` 自带的 `Norm` 实例（单位处为局部范数之积，否则为 0），是 \(\mathbb A_{\mathbb Q}\) 上的函数，不是测度，也不构造阿代尔类空间上的任何东西 |
| P1 非 Hausdorff 不进入 Lean 验收 | 保持为开放问题。`Research/OpenProblems.md` P14 写明：在商拓扑、\(\mathbb Q^\times\) 作用、轨道空间拓扑、所依赖假设四项写清之前，不形式化、不作为本项目定理 |
| P2 局部—全局回归表 | 在 `ATNP/Physics/Padic.lean` 的 Checks 中新增 Lean `example`，随每次构建重复核对，见下表 |

\(q=12/35\) 回归表（全部是 Lean `example`）：

| 量 | 值 | 来源 |
|---|---|---|
| \(\lvert q\rvert_2\) | \(1/4\) | `ATNP/Physics/Padic.lean` Checks |
| \(\lvert q\rvert_3\) | \(1/3\) | 同上 |
| \(\lvert q\rvert_5\) | \(5\) | 同上（W1 已有） |
| \(\lvert q\rvert_7\) | \(7\) | 同上 |
| \(\lvert q\rvert_{11}\) | \(1\) | 同上（其余素数的代表） |
| \(\prod^f_p\lvert q\rvert_p\) | \(35/12\) | 同上（由 `rat_product_formula` 推出） |
| \(\lvert q\rvert\cdot\prod^f_p\lvert q\rvert_p\) | \(1\) | 同上（W1 已有） |
| \(\|q\|_{\mathbb A_{\mathbb Q}}\) | \(1\) | `ATNP/Physics/Adeles.lean` Checks（W1 已有） |

## 7. 开放问题

审核要求单独记录、不混入实数模型的四项，已在 `Research/OpenProblems.md` 中分列：

| 编号 | 问题 | 状态 |
|---|---|---|
| P15 | 阿代尔环 \(\mathbb A_{\mathbb Q}\) 上的测度 | 未构造；W2 只有局部结论 |
| P14 | 阿代尔类空间上的商测度 | 未构造；空间本身不定义 |
| P16 | \(p\)-进分量的可测结构 | Mathlib 无实例；W2 以实例参数处理 |
| P17 | 完整阿代尔缩放群 | 未开始（W4，M4-10） |

P13 更新为：实数模型上的幺正缩放群已完成，强连续性与生成元留给第 3 周。

## 8. 失败尝试与原因

| 尝试 | 结果 | 原因 / 处理 |
|---|---|---|
| `Real.hasDerivAt_exp` | 未知常量 | 所在文件 `Mathlib.Analysis.SpecialFunctions.ExpDeriv` 未导入；补 import |
| `ae_multHaar_pos` 用 `simpa [not_lt]` | 类型不匹配 | `ae_iff` 给出 `{a | a ≤ 0}` 而非 `Iic 0`；改为 `convert … using 2` 加 `ext` |
| `dilationUnitary_neg` 先乘 `star` 再改写 | 改写失败 | 改为在 unitary 群中用 `Unitary.star_eq_inv` 与 `eq_inv_of_mul_eq_one_left` |
| `rw [compMeasurePreserving_congr_fun … (funext Real.log_exp)]` | 模式不匹配 | `funext` 推出的函数是 `fun x => log (exp x)`，目标是 `log ∘ exp`；用 `show Real.log ∘ Real.exp = id` 标注 |
| 把 `L2mult` 写成普通 `abbrev` | 编译失败 | 依赖不可计算实例；改为 `noncomputable abbrev` |
| 调研中 `MeasureTheory.Measure.map_add_right_eq_self` | 未知常量 | 它是类 `IsAddRightInvariant` 的字段，导出名为 `MeasureTheory.map_add_right_eq_self` |
| 以为 `Mathlib/NumberTheory/Padics/Measure/` 提供 `ℚ_[p]` 的测度 | 否 | 该目录是 \(p\)-进分布（`AbstractMeasure`），与测度论测度无关 |

## 9. 第 3 周入口（不自动启动）

强连续性 \(\lim_{t\to0}\|U_tf-f\|=0\)：候选工具 `MeasureTheory.Lp.compMeasurePreserving_continuous`（W2 已 `#check`），需要逐条核对它的前提，并经 `logCoordEquiv` 在 \(L^2(\mathbb R,du)\) 的平移群上证明后搬回。之后做 Stone 定理三层处理与生成元 \(H=-i\,d/du\) 的定义域研究。**本周到此停止，等待独立审核。**

## CI

代码提交 `9f20d55` 的 [run 50240509284](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50240509284) 结论 success；`Root module, sources, and axiom audit (Month 03)` 与 `(Month 04)` 两步均 success。本周报所在的文档提交不改 Lean 源码。

## 10. 审核后修订（第 3 周完成）

依据 Week02 审核 <https://chatgpt.com/s/t_6b24d74aeec8819190b58a357314f345>（A−，无 P0）。只改措辞，不改定理。

| 优先级 | 审核项 | 修订 |
|---|---|---|
| P1 | `exists_padic_addHaar` 的「任意 Borel 可测结构」过宽 | §2 表格改为「对给定拓扑，在与之兼容的 `MeasurableSpace`、`BorelSpace` 实例下」；`Research/Definitions/Month04_AdelicDynamics.md` §2.5 同步 |
| P1 | `norm_dilation` 易被读成逐点绝对值不变 | §2 表格写明是 \(L^2(dx/x)\) 范数保持 |
| P2 | `logCoordEquiv` 称为酉同构 | §2 表格补充：复 Hilbert 空间之间的满射线性等距同构，因而是酉算子 |
| — | 「52 个声明全部三项标准公理」 | 证据绑定段与 §4 限定为脚本列出的声明，不是全仓库传递依赖审计 |
