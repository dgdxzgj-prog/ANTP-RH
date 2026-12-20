# 第九个月第 3 周任务单：子式权重与张量多重性（P56）

| 项 | 内容 |
|---|---|
| 所属计划 | [`Month09.md`](Month09.md) V1.1 §四（W09-10 至 W09-14）、§六（P46）、§7.1、§7.2 第 3 周 |
| 启动 | 2026-12-20（第 2 周审核 A−，有条件通过，无需返工；审核意见归档于 [`Audit/Month09_Week02.md`](../../Audit/Month09_Week02.md)）。名义周期 2027-08-02 至 08-08，提前执行 |
| 状态 | 执行中 → 完成后停止，等待审核 |

## 1. 审核意见的五项要求与落实

| # | 审核要求 | 落实 |
|---|---|---|
| 1 | 主线 A：定义真正的张量测量候选，**不把 `DivWeightGE` 改名为多重性**；研究 \(w_p^{(r)}(T)=\min v_p(\det M)\)；处理零子式、空集、矩阵尺寸与退化情形；研究 Cauchy–Binet 下的行为，判断是否控制秩或其他已有测量 | 新模块 `ATNP/Tensor/TensorMultiplicity.lean`：谓词 `MinorDvd`（\(w_p^{(r)}\ge k\iff\) `MinorDvd (p^k) r`）；退化情形逐条成定理；未求和 Cauchy–Binet；整数限制下单调；**控制模 \(p\) 展平秩的下降**（当且仅当）。`DivWeightGE` 未改动、未改名、未导入（数论层不可导入）。文档 [`TensorMultiplicity.md`](../Definitions/Month09/TensorMultiplicity.md) |
| 2 | P57：明确 Dwork 引理是否进入第 3 周依赖链；若只需有限个系数，写明范围 | **不进入**。本周依赖链不需要任何 Artin–Hasse 系数（范围为空）。理由与机械证据见 §2 |
| 3 | 主线 B：先算阿基米德项，写出 \(W(g)\) 的全部组成，再讨论有限 Gram 矩阵 | [`TrackB-Week03.md`](../WeeklyReports/Month09/TrackB-Week03.md) §1 先写四个组成部分与阿基米德项，§3 才讨论 Gram 矩阵；Lean `ATNP/Weil/RestrictedGram.lean` |
| 4 | 主线 C：区分预解式是否紧、\(e^{-\beta H}\) 何时迹类、其迹是否等于 \(\zeta(\beta)\)；不把热半群迹类推广到预解式 | [`TrackC-Week03.md`](../WeeklyReports/Month09/TrackC-Week03.md) 三节分写；§2 末专门说明二者不互推 |
| 5 | P46：不因机械核对关闭；继续要求外部证明依赖闭包、完整证明构造与独立验证；H1(\(\mathbb Q\)) 与 `RoundStatement` 分开核验 | [`PrimeExcess.md`](../External/OpenAIMath/PrimeExcess.md) §3.12：两项分表，各列三级状态与尚缺项；P46、P42 保持开放。本周无新的核验工作（如实记录） |

审核重点：第 3 周主要精力放在 P56 与张量多重性的定义上。

## 2. P57 判定：Dwork 引理不进入第 3 周依赖链

- **层次.** `TensorMultiplicity` 是张量层模块，按计划 C8 不能导入 `ATNP.NumberTheory.*`；Artin–Hasse 系数 `ahCoeff` 与 `DivWeightGE` 都在数论层（`ATNP/NumberTheory/DworkDivisibility.lean`），本周模块看不到它们。
- **数学.** 本周的整除输入是「\(p\) 整除某些整数子式」，来自整数矩阵的行列式；数字位编码只用 Mathlib 的 `finFunctionFinEquiv`。没有任何一步用到 Artin–Hasse 系数、Dwork 引理或 Frobenius。
- **机械证据.** `scripts/Month09DependencyAudit.lean`「TensorMultiplicity layer」：三层依赖中的 `ATNP` 模块只有 `ATNP.Tensor.ArithmeticTensorSpectrum` 与本模块；`verify_month09.sh` 检查本模块代码中没有 `NumberTheory`、`Frobenius`、`Dwork`、`ArtinHasse`、`ahCoeff`、`DivWeightGE`。
- **所需系数范围.** 空集。第 2 周已证的范围（\(n<2p\)；\(p=2\) 时 \(n\le8\)；\(p=3\) 时 \(n\le9\)）本周不使用。
- **后果.** 本周的结论与 P57 是否解决无关；反过来，本周也没有给 Dwork 引理找到用途。若第 4 周要满足 Gate C「Frobenius / Dwork 产生约束」，需要另一条把 Dwork 引入测量的路线（计划候选 3），本周没有。

## 3. 开工核对（Mathlib v4.37.0，编译核对）

| 事项 | 结果 |
|---|---|
| 行列式多重线性 | `Matrix.detRowAlternating`、`MultilinearMap.map_sum`、`MultilinearMap.map_smul_univ` 存在；由此自证未求和 Cauchy–Binet |
| 长方形 Cauchy–Binet（按子集求和） | **没有**；本周不证（P58） |
| 秩与子矩阵 | `Matrix.rank_submatrix_le`、`Matrix.rank_of_isUnit`、`Matrix.rank_transpose`、`LinearIndependent.rank_matrix`、`Matrix.finrank_span_range_row`、`Matrix.rank_mul_eq_right_of_det_ne_zero` 存在；`exists_linearIndependent'` 取线性无关的行 |
| 弃用名 | `linearIndependent_rows_iff_isUnit` 已弃用 → `linearIndependent_row_iff_isUnit`；`push_neg` 已弃用 → `push Not` |
| 模 \(p\) | `ZMod.intCast_zmod_eq_zero_iff_dvd`；`Field (ZMod p)` 需导入 `Mathlib.Algebra.Field.ZMod`；`ZMod.pow_card` 在 `Mathlib.FieldTheory.Finite.Basic` |
| 数字位 | `finFunctionFinEquiv`、`finFunctionFinEquiv_apply` |
| Kronecker 积的秩、分块对角的秩 | **没有**（P37 仍开放） |
| 迹类算子 | **没有**（主线 C 只能写文档） |
| 主线 B | `Complex.conj_tsum`、`integral_complex_ofReal`、`integral_add_right_eq_self`、`Real.one_half_lt_eulerMascheroniConstant`、`Real.two_le_pi`；`Real.pi_gt_three` 不在 Weil 的导入闭包中 |

## 4. 形式化范围（固定）

**`ATNP/Tensor/TensorMultiplicity.lean`**（主线 A，张量层）：导入 `ATNP.Tensor.ArithmeticTensorSpectrum`（冻结，只导入）与 `Mathlib.Algebra.Field.ZMod`、`Mathlib.FieldTheory.Finite.Basic`、`Mathlib.Algebra.BigOperators.Fin`。

| 任务 | 内容 |
|---|---|
| W09-10 | `digitEncode`（双射）、`digitEncode_val`、`digitEncode_injective`、`digit_collision` |
| W09-11 | 重新标号不变 `minorDvd_submatrix_equiv_iff`；独立性条件写在文档（依赖于域） |
| W09-12 | 单个张量的测量结论：未求和 Cauchy–Binet、整数限制下子式权重单调、展平秩模 \(p\) 下降 ⇔ 子式整除。张量积下的多重性（P37）**不做** |
| W09-13 | 限制：Lean；子矩阵：Lean；直和、张量积：只写手写结论（P58） |
| W09-14 | `localDvdTensor`（局部整除而测量不变）、`castT_zmod_pow`、`castT_zmod_natCast_mul`、`flatRank₁_castT_rat_mul`、`minorDvd_zero_ones`、`digit_collision`；其余反例写入文档 |

**`ATNP/Weil/RestrictedGram.lean`**（主线 B）：只导入 `ATNP.Weil.MulConvolution`。`weilGram` 的定义、各项共轭对称、Hermitian、对角实性、\(f(1)=\|g\|_2^2\)、常数项 \(\le0\)、小支撑分解。**不含正性**；`ExplicitFormulaStatement` 不假设。

## 5. 与计划的偏差

1. **第 4 周候选 1 提前到第 3 周证明.** 计划 §5.2 把「约化与秩下降」列为第 4 周的候选桥梁 1。本周研究子式权重时它是自然的终点，故一并证明（`rank_map_zmod_lt_rank_map_rat_iff`、`flatRank₁/₂/₃_castT_zmod_lt_iff_minorDvd`）。必须写明：它**不经过 Frobenius 或 Dwork**；它是否满足 Gate C 由月末判断，不能默认满足（计划 §5.2 末段）。
2. **`RestrictedGram.lean` 已创建.** 计划 §7.1 规定只在有可形式化内容时创建。本周的可形式化内容：Gram 形式的 Hermitian 性、对角实性、阿基米德常数项的符号、小支撑分解。正性没有。
3. **W09-12 的张量积多重性（P37）未做**，计划 §4.4 允许如实记录。

## 6. `RestrictedGram.lean` 与第十一个月 `GramPositivity.lean` 的关系

V2.0 第十一个月的 `ATNP/Weil/GramPositivity.lean` 以第三个月的 `weilQuadraticForm`（零点侧）为对象。本周的 `weilGram` 是显式公式右侧的 Gram 形式；两者只在 `ExplicitFormulaStatement` 成立时相等，而本项目未证、未假设该命题。所以 `RestrictedGram.lean` 不是 `GramPositivity.lean` 的提前版本；第十一个月若用它，只能作为右侧的计算工具，并显式带上 `ExplicitFormulaStatement`。详见 `TrackB-Week03.md` §4。

## 7. 文档交付

| 交付 | 内容 |
|---|---|
| [`TensorMultiplicity.md`](../Definitions/Month09/TensorMultiplicity.md) | 定义与退化情形；Cauchy–Binet；秩判据；标签与数字位；输入独立性；多重性；反例；与 Gate C 的关系 |
| [`TrackB-Week03.md`](../WeeklyReports/Month09/TrackB-Week03.md)、[`TrackC-Week03.md`](../WeeklyReports/Month09/TrackC-Week03.md) | 主线 B、C |
| [`PrimeExcess.md`](../External/OpenAIMath/PrimeExcess.md) §3.12 | P46 与 H1(\(\mathbb Q\)) 分开的状态表 |
| [`Week03.md`](../WeeklyReports/Month09/Week03.md) | 周报 |

## 8. 工程

`verify_month09.sh` 覆盖两个新模块（关键声明、导入、禁用引用与构造、文档短语、`lake build` 风格警告、`lake env lean`）；`Month09Axioms.lean`、`Month09AxiomsAll.lean`、`Month09DependencyAudit.lean` 扩展（张量层只允许 `ArithmeticTensorSpectrum`；Weil Gram 层同 Weil 卷积层，白名单加 `MulConvolution`）。`ATNP.lean` 增加两个导入与文档段。
