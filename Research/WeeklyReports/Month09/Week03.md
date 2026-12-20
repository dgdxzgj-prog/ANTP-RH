# 第九个月第 3 周周报：子式权重与张量多重性（P56）

**日期。** 实际执行 2026-12-20；名义周期 2027-08-02 至 08-08（提前执行）。Git 提交时间为实际执行时间。

第 2 周审核：A−，有条件通过，无需返工，允许进入第 3 周；审核意见归档于 [`Audit/Month09_Week02.md`](../../../Audit/Month09_Week02.md)。任务单：[`Month09_Week03.md`](../../MonthlyPlans/Month09_Week03.md)。状态：**已审核（B+，有条件通过；两处表述已修订）**，审核意见归档于 [`Audit/Month09_Week03.md`](../../../Audit/Month09_Week03.md)。

29 + 4 个冻结模块（`scripts/Month07Final.sha256`、`scripts/Month08Final.sha256`）未动；`ATNP/Weil/*` 只导入、未修改；第 2 周的 `MulConvolution.lean` 已审核，未改动（新建模块）。外部 `openai/math` 本周未使用；外部数学结论一律为「外部声称，本项目未复核」。

## 1. 交付

| 任务（审核顺序） | 交付 | 内容 |
|---|---|---|
| 1. 主线 A（W09-10 – W09-14，P56） | `ATNP/Tensor/TensorMultiplicity.lean`（490 行，61 个命名声明）；[`TensorMultiplicity.md`](../../Definitions/Month09/TensorMultiplicity.md) | 子式权重、Cauchy–Binet、秩判据、模 \(p\) 秩下降、标签、反例，见 §2 |
| 2. P57 | 任务单 §2 | Dwork 引理**不进入**本周依赖链；所需系数范围为空 |
| 3. 主线 B | `ATNP/Weil/RestrictedGram.lean`（171 行，16 个命名声明）；[`TrackB-Week03.md`](TrackB-Week03.md) | 先阿基米德项，再 Gram 形式；无正性 |
| 4. 主线 C | [`TrackC-Week03.md`](TrackC-Week03.md) | 预解式紧 / 热半群迹类 / 迹 = \(\zeta(\beta)\) 三问分开 |
| 5. P46 | [`PrimeExcess.md`](../../External/OpenAIMath/PrimeExcess.md) §3.12 | 不关闭；H1(\(\mathbb Q\)) 与 `RoundStatement` 分表 |
| 工程 | verify、公理、依赖审计脚本；`ATNP.lean` | §5 |
| 台账 | `Research/OpenProblems.md`（P37、P46、P55、P56、P57 更新；P58、P59 新增）；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` | — |

## 2. 主线 A：本项目证明的内容

全部在 `ATNP/Tensor/TensorMultiplicity.lean`（张量层：只导入冻结的 `ArithmeticTensorSpectrum` 与 3 个 Mathlib 模块；不导入 `ATNP.NumberTheory.*`）。

| 对象 | 声明 | 内容 |
|---|---|---|
| **子式权重（整除谓词表达）** | `MinorDvd` | \(d\) 整除全部 \(r\times r\) 子式；\(w_p^{(r)}\ge k\iff\) `MinorDvd (p^k) r`。Lean 没有数值函数 \(w_p^{(r)}\)（审核修订） |
| 退化情形 | `minorDvd_zero_iff`、`minorDvd_zero_iff_forall_pow`、`minorDvd_size_zero_iff`、`minorDvd_of_card_lt` | \(w=\infty\iff\) 全部子式为 0 \(\iff\forall k\)；\(r=0\) 时 \(d\mid1\)；\(r\) 超过行数时空真 |
| 基本性质 | `MinorDvd.dvd`、`.submatrix`、`minorDvd_submatrix_equiv_iff`、`.succ`、`.mono`、`.transpose` | 对 \(d\)、\(r\) 单调（Laplace）；子矩阵；重新标号不变；转置 |
| **Cauchy–Binet（未求和）** | `det_mul_eq_sum_fun` | \(\det(XY)=\sum_f(\prod_iY_{f(i)i})\det X_{\cdot f}\)，任意交换环 |
| 乘积与限制 | `submatrix_mul_submatrix`、`MinorDvd.mul_right/mul_left/mul_mul`、`iflat₁/₂/₃_iRestrict`、`IntRestricts.minorDvd₁/₂/₃` | 子式权重在整数矩阵乘积与**整数张量限制**下单调，三个展平都成立。（审核修订：保持的是固定阶数 \(r\) 的整除条件；限制若改变 \(\mathbb Q\) 秩，不能推出相对自身 \(\mathbb Q\) 秩的模 \(p\) 下降，见 `TensorMultiplicity.md` §4） |
| 内容 vs 子式 | `minorDvd_pow_of_dvd_entries`、`minorDvd_zero_ones` | 元素被 \(d\) 整除 ⇒ 子式被 \(d^r\) 整除；反之不成立 |
| **秩判据** | `exists_linearIndependent_rows`、`le_rank_iff_exists_det_ne_zero`、`rank_lt_iff_det_eq_zero` | 域上 \(\mathrm{rank}<r\iff\) 全部 \(r\times r\) 子式为 0 |
| **局部整除 ⇔ 秩下降** | `rank_map_zmod_lt_iff`、`rank_map_rat_lt_iff`、`rank_map_zmod_le_rank_map_rat`、`rank_map_zmod_lt_rank_map_rat_iff` | \(\mathrm{rank}_{\mathbb F_p}<\mathrm{rank}_{\mathbb Q}=r\iff p\) 整除全部 \(r\times r\) 子式 |
| 张量版 | `castT`、`flatRank₁/₂/₃_castT`、`flatRank₁/₂/₃_castT_zmod_lt_iff`、`_zmod_le`、`_zmod_lt_iff_minorDvd` | 三个展平秩的同一结论 |
| 反例 | `localDvdTensor`、`localDvdTensor_dvd`、`flatRank₁_castT_localDvdTensor`、`flatRank₁_localDvdTensor_eq`、`castT_zmod_pow`、`castT_zmod_natCast_mul`、`flatRank₁_castT_rat_mul`、`not_natCast_dvd_one` | 局部整除成立而测量不变；\(x\mapsto x^p\) 不改变约化；\(p\cdot T\) |
| 标签 | `digitEncode`、`digitEncode_val`、`digitEncode_injective`、`digit_collision` | 数字位双射；无约束时碰撞 |

**对审核问题的回答：子式权重能否控制秩或其他已有测量.** 能控制展平秩的模 \(p\) 下降，且是当且仅当：\(w_p^{(r)}\ge1\)（\(r\) 为 \(\mathbb Q\) 上的展平秩）恰好等价于模 \(p\) 展平秩 \(<r\)。更高的值 \(w_p^{(r)}\ge2\) 模 \(p\) 秩看不到（对应 Smith 标准形的不变因子，手写）。对张量秩、Strassen 谱点：没有结论。

**必须写明的限制.**

- 这是**第 4 周候选 1**（约化与秩下降），本周提前证明。它的整除输入是 \(p\mid\det\)，**不经过 Frobenius，也不经过 Dwork**。它是否满足 Gate C「Frobenius / Dwork 产生约束」的要求，**月末判断，不默认满足**。
- 它是经典线性代数事实的形式化，不是新数学；价值在于得到了一个对限制单调、对局部整除精确敏感的具体测量。
- 张量积下的多重性（P37）与直和、张量积下的子式权重（P58）**未证**。本周的测量结论都关于单个张量。
- 计划 §4.4「若只能证明因子数量增加而不能证明测量变化，不判 Gate C 通过」：本周证明的是**测量变化**（秩下降）及其精确条件，不是因子数量的增加；但它与 Frobenius / Dwork 无关，所以 Gate C 仍不判定。

## 3. P57：Dwork 引理不进入依赖链

张量层不能导入数论层（C8），`ahCoeff`、`DivWeightGE` 不可见；本周的整除输入来自整数行列式，数字位来自 Mathlib。依赖审计（`scripts/Month09DependencyAudit.lean`「TensorMultiplicity layer」）的三层闭包中，`ATNP` 模块只有 `ArithmeticTensorSpectrum` 与本模块。所需系数范围为**空集**。反过来，本周也没有给 Dwork 引理找到用途——若 Gate C 要求 Dwork 产生约束，需要计划候选 3 那样的另一条路线，本周没有。

## 4. 主线 B、C 与 P46

**主线 B（`TrackB-Week03.md`）.** 先写出 \(W(g)\) 的四个组成部分：极点项 \(2\,\mathrm{Re}(\widehat g(0)\overline{\widehat g(1)})\)（Lean）；素数项为实数（Lean）、逐项为 \(\sum\Lambda(n)2\,\mathrm{Re}f(n)\)（手写）；阿基米德常数项 \(-(\log4\pi+\gamma)\|g\|_2^2\le0\)（Lean：`mulConv_invol_self_one`、`archimedeanConstant_pos`、`archimedeanConstTerm_self_nonpos`）；积分项共轭对称（Lean），且 \(\ge-(\pi/2+\log2)\|g\|_2^2\)（手写，Cauchy–Schwarz \(|f(x)|\le x^{-1/2}f(1)\)）；零点项未涉及。再讨论 Gram：`weilGram` Hermitian（`weilGram_swap`）、对角为实（`weilGram_self_im`）、小支撑分解（`weilGram_self_of_small_support`）。展开等式 \(W(\sum c_ig_i)=c^*Mc\) 未证（P59）；正性未陈述。手写观察：阿基米德项的下界在小支撑族上推不出正性（极点项 \(<2\|g\|_2^2\)）。与第十一个月 `GramPositivity.lean` 的关系：后者在零点侧，二者只在 `ExplicitFormulaStatement` 下相等。

**主线 C（`TrackC-Week03.md`）.** 预解式紧（Lean `isCompactOperator_bcResolvent`），但不是 Hilbert–Schmidt、不是迹类，它的任何幂也不是（手写）；\(e^{-\beta H}\) 迹类当且仅当 \(\beta>1\)（手写；Mathlib 无迹类定义，Lean 只有可和性）；\(\beta>1\) 时迹为 \(\zeta(\beta)\)（数值等式 Lean `ofReal_bcPartition_eq_riemannZeta`），\(\beta\le1\) 无迹。三问互不蕴含。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。

**P46（`PrimeExcess.md` §3.12）.** 不关闭。H1(\(\mathbb Q\)) 与 `RoundStatement` 分表，各列「外部声明已读 / 本项目机械核对 / 独立数学验证」与尚缺项（外部证明依赖闭包、完整证明构造、独立验证）。本周两项都没有新的核验工作。

## 5. 工程与审计

| 检查 | 结果 |
|---|---|
| `lake build` | 成功；两个新模块在风格 linter 下零警告（`lake env lean` 亦零警告） |
| 导入 | `TensorMultiplicity`：恰好 4 个（`ATNP.Tensor.ArithmeticTensorSpectrum` + 3 个 Mathlib）；`RestrictedGram`：恰好 1 个（`ATNP.Weil.MulConvolution`） |
| 公理 | `Month09Axioms.lean` 179 条 `#print axioms`（176 条在标准三公理内，3 条无公理）；五个第九月模块的全部常量（54 + 88 + 40 + 73 + 36 = 291）只依赖 `propext`、`Classical.choice`、`Quot.sound` |
| 三层依赖 | TensorMultiplicity 层：三层均无 \(\zeta\)/L 常量；`ATNP` 模块只有 `ArithmeticTensorSpectrum` 与本模块（无 `NumberTheory`）。Weil Gram 层：声明调用层与证明依赖层只含 `TestFunctions`、`MellinTransform`、`ExplicitFormula`、`MulConvolution` 与本模块，\(\zeta\) 类常量 0；文件导入层的 \(\zeta\) 模块来自 `ExplicitFormula`（allowed） |
| 禁用构造与引用 | 无 `sorry`、`axiom`、`native_decide`、`admit`、`structure`、`class`；`TensorMultiplicity` 无 `NumberTheory`/`Frobenius`/`Dwork`/`ahCoeff`/`DivWeightGE`；`RestrictedGram` 无 `ExplicitFormulaStatement`、`PosSemidef`、`PosDef` |
| 冻结清单 | `Month07Final.sha256`（29 个）、`Month08Final.sha256`（4 个）校验通过 |
| 旧月份 | `verify_month03.sh` 至 `verify_month08.sh` 在新根导入下全部 exit 0 |
| `verify_month09.sh` | exit 0 |
| CI | 代码提交 `e588f24`：[run 50587174246](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50587174246) success（含 Month 03–09 七个 verify 步骤） |
| 独立 worktree | 在 `e588f24` 的独立 git worktree 上 `lake build` 后运行 `verify_month09.sh`，两者 exit 0；日志 [`Week03-verify.log`](Week03-verify.log)（首行 `commit: e588f24…`） |

## 6. 第 3 周验收（计划 §4.4）

| 验收项 | 结果 |
|---|---|
| 标签空间与编码映射有严格定义 | 达到：`digitEncode`（双射，定义域与值域写明）；碰撞与退化写明 |
| 输入独立性的数学条件明确 | 达到（`TensorMultiplicity.md` §6）：独立性依赖于域；\(\mathbb Q\) 上独立而模 \(p\) 相关的精确障碍是 \(p\mid d_r\)。Lean：重新标号不变 |
| 至少一个非平凡多重性定理 | **部分**：单个张量上「局部整除 ⇔ 展平秩下降」与「子式权重在整数限制下单调」（Lean）。张量积下的多重性（P37）未证 |
| 退化情形有反例或排除条件 | 达到：Lean 6 组，文档 3 组（`TensorMultiplicity.md` §8） |
| 不把普通张量维数等同于 Strassen 谱测量 | 达到：展平秩仍称部分公理函数 |
| 不把 Frobenius 恒等式解释为信息增益 | 达到：`castT_zmod_pow` 作为反例 |

月度验收：M09-05、M09-06 本周有证据；M09-07 的候选 1 已证但 Gate C 不判定；M09-08 中 P46 状态分表；M09-10（主线 B）有 Gram 形式、无正性；M09-11（主线 C）回答三问。**Gate C 本周不判定。**

## 7. 新开放问题

- **P58** 子式权重在直和与张量积下的行为；按子集求和的长方形 Cauchy–Binet。
- **P59** 受限 Gram 形式的展开等式（半双线性与 `explicitFormulaRHS` 的线性）。

P55 的剩余项本周完成，建议关闭（待审核确认）；P56 主体完成，剩余部分移入 P58。

## 8. 没有做、也不声称的内容

- 不声称 Frobenius 或 Dwork 产生了本周的约束；不声称 Gate C 通过。
- 不声称张量积多重性（P37）或直和、张量积下的子式权重公式（P58）。
- 不声称子式权重是谱点、渐近量或熵。外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假定任何映射。
- 不声称 Weil 正性或显式公式；`ExplicitFormulaStatement` 未证、未假设；Gram 形式的正性未陈述。
- 不声称预解式迹类；不把热半群的迹类性质推广到预解式。
- 不声称 RH 或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
- P46、P42 不关闭；`RoundStatement` 与 H1(\(\mathbb Q\)) 的证明没有独立数学验证；外部声称，本项目未复核。
- 审计边界：审核者没有重跑 Lean；本周的编译、公理与依赖结论来自本机与 CI。

## 9. 自评

**A−（待用户审核）。**

做得好的方面：按审核要求定义了真正的测量候选（子式权重），而不是改名内容权重；退化情形逐条成定理；自证未求和 Cauchy–Binet 并得到限制单调性；证明「局部整除 ⇔ 展平秩下降」的精确等价，并给出计划指定的「局部整除而测量不变」反例；主线 B 先算阿基米德项并得到常数项的符号与积分项的单侧界；主线 C 三问分开。

不足：本周的主定理是经典线性代数，不经过 Frobenius / Dwork，Gate C 的核心问题没有推进；张量积多重性（P37）与 P58 未做；主线 B 的展开等式（P59）与正性未做；P46 本周没有新的核验。

## 10. 补记（提交后）

代码提交 `e588f24` 的 CI [run 50587174246](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50587174246) success；独立 worktree 日志 [`Week03-verify.log`](Week03-verify.log) 已加入仓库（本补记提交只改文档与日志）。

## 11. 下一步

**停止，等待用户审核。** 审核通过后写第 4 周任务单：月末判断候选 1 是否满足 Gate C；尝试候选 2（全局累计）与候选 3（Frobenius 迭代与权重，唯一真正经过 Frobenius / Dwork 的路线）；与 `ArithmeticGain` 接口比较；月末审计。
