# 第九个月第 2 周周报：Artin–Hasse 系数与 Dwork 局部整除

**日期。** 实际执行 2026-12-20；名义周期 2027-07-26 至 08-01（提前执行）。Git 提交时间为实际执行时间。

第 1 周审核：A−，有条件通过；三处文字修订已完成（`TrackB-Week01.md` 观察 1、`TrackC-Week01.md` 问题 1、`Frobenius.md`），审核意见归档于 [`Audit/Month09_Week01.md`](../../../Audit/Month09_Week01.md)。任务单：[`Month09_Week02.md`](../../MonthlyPlans/Month09_Week02.md)。状态：**待审核**。

29 + 4 个冻结模块（`scripts/Month07Final.sha256`、`scripts/Month08Final.sha256`）未动；`ATNP/Weil/*` 只导入、未修改。外部材料只读使用 `openai/math @ d8a83e9`，不复制、不导入；外部数学结论一律为「外部声称，本项目未复核」，机械核对的事实另行标注。

## 1. 交付

| 任务（审核顺序） | 交付 | 内容 |
|---|---|---|
| 1. 主线 A（W09-06 – W09-08） | `ATNP/NumberTheory/DworkDivisibility.lean`（483 行，40 个命名声明，88 个常量） | Artin–Hasse 系数、\(p\)-整性、整除权重、同余精度增长，见 §2 |
| 主线 A 文档（W09-06 – W09-09） | [`FrobeniusDwork.md`](../../External/OpenAIMath/FrobeniusDwork.md) | 定义与约定；\(v_p\) 约定；Dwork 引理手写证明；权重；张量模型调查；外部陈述对照；独立证明 / 外部依赖分栏 |
| 2. P46 | [`PrimeExcess.md`](../../External/OpenAIMath/PrimeExcess.md) §3.10 | `RoundStatement` 的假设、量词、文件依赖已机械核对；证明未独立验证 |
| 3. P51 | `PrimeExcess.md` §3.11 | 评估：不阻塞逻辑链；保持登记 |
| 4. 主线 B | `ATNP/Weil/MulConvolution.lean`（283 行，29 个命名声明，40 个常量）；[`TrackB-Week02.md`](TrackB-Week02.md) | 乘法卷积、封闭性、Mellin 公式；正性未尝试 |
| 5. 主线 C | [`TrackC-Week02.md`](TrackC-Week02.md) | 逐算子区分形式对称 / 自伴 / 本质自伴 |
| 工程 | verify、公理、依赖审计脚本；`ATNP.lean` | §5 |
| 台账 | `Research/OpenProblems.md`（P46、P51、P55 更新；P56、P57 新增）；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` | — |

## 2. 主线 A：本项目证明的内容

以下都在 `ATNP/NumberTheory/DworkDivisibility.lean` 中，只导入 Mathlib。**独立构造**：系数由本项目自己的递推定义，整性由 Wilson 定理与递推逐项推出；外部 `ArtinHasse.lean` 只在草稿完成后对照陈述（`FrobeniusDwork.md` §6），没有读或改写其证明。

| 对象 | 声明 | 内容 |
|---|---|---|
| 系数 | `ahCoeff`、`ahCoeff_zero`、`ahCoeff_rec`、`ahCoeff_rec_lt_sq` | \(a_0=1\)，\(na_n=\sum_{p^k\le n}a_{n-p^k}\)（由 \(xE_p'=(\sum_kx^{p^k})E_p\)） |
| 闭式 | `ahCoeff_eq_inv_factorial`、`ahCoeff_eq_coeff_exp`、`ahCoeff_self`、`ahCoeff_self_sub_coeff_exp` | \(n<p\)：\(a_n=1/n!\)；\(a_p=(1+(p-1)!)/p!\)，与 \(1/p!\) 恰差 \(1/p\) |
| \(p\)-整性谓词 | `IsPIntegral` 及 9 条封闭性；`isPIntegral_iff_padicValRat` | \(p\nmid\) 约化分母；\(q\ne0\) 时等价于 \(v_p(q)\ge0\) |
| 非平凡性 | `not_isPIntegral_inv_self`、`not_isPIntegral_coeff_exp` | \(1/p\)、\(1/p!\) 不是 \(p\)-整的 |
| **Wilson 一步** | `ahCoeff_self_isPIntegral` | \(a_p\in\mathbb Z_{(p)}\)（`ZMod.wilsons_lemma`） |
| **Wilson 之上** | `ahCoeff_isPIntegral_of_not_dvd`、`ahCoeff_isPIntegral_of_lt` | 整性归约到 \(p\) 的倍数；对每个素数 \(p\)，\(n<2p\) 全部整 |
| 有限实例 | `ahCoeff_two_isPIntegral`、`ahCoeff_three_isPIntegral` | \(p=2\)，\(n\le8\)；\(p=3\)，\(n\le9\)（越过 \(2p\) 与 \(p^2\)；`decide`，不用 `native_decide`） |
| Dwork 输入 | `isPIntegral_pow_pred_div_factorial` | \(p^{n-1}/n!\in\mathbb Z_{(p)}\)，即 \(\exp(px)\in1+px\mathbb Z_{(p)}[[x]]\) |
| 整除权重 | `DivWeightGE`、`divWeightGE_zero`、`.mono`、`.mulVec`、`.mulVec_of_int`、`outerInt`、`.outerInt`、`not_divWeightGE_outerInt` | 非负、单调；整线性映射加上矩阵权重；外积**精确**可加 |
| 同余精度增长 | `pow_dvd_pow_pow_sub_pow_pow`、`DivWeightGE.pow_pow_sub`、`not_pow_dvd_pow_pow_sub_pow_pow`、`two_counterexample` | \(p^j\mid a-b\)（\(j\ge1\)）⇒ \(p^{j+r}\mid a^{p^r}-b^{p^r}\)（任意交换环）；\(p\) 奇、\(p\nmid a\) 时恰好（LTE）；\(p=2\) 反例 |

**手写、未形式化（P57）。** 递推 = \(\exp L_p\)；函数方程 \(E_p(x)^p=E_p(x^p)\exp(px)\)；Dwork 引理（`FrobeniusDwork.md` §3.2 给出完整手写证明）；全部 \(a_n\in\mathbb Z_{(p)}\)。在 \(n=2p\) 处逐项整性失效（需要 \(a_{2p-1}+a_p\equiv0\pmod p\) 的抵消），这正是 Dwork 引理提供的信息。数值证据（\(p\le13\)，\(n\le200\)，Python 精确有理数）不是证明。

**一个观察。** Dwork 引理的关键一步用到「\(\mathbb F_p\) 上 Frobenius 是恒等」——第 1 周判为「不产生信息」的那一类（`ATNP/Tensor/InformationLowerBound.lean :: frobenius_comp_eq`）。它与 \(p\) 次幂展开中的因子 \(p\) 结合，把一阶同余提升为整性。恒等 Frobenius 本身仍不产生多重性。

## 3. 对审核关注点的回答：\(p\)-进赋值的增长变成了什么对象

**对象。** 整数数组 \(T:\iota\to\mathbb Z\)（\(\iota\) 任意，可以是三阶张量的指标集）连同整除权重谓词 `DivWeightGE p k T`。增长表述为数组之间的**关系**：\(w(T-S)\ge j\ge1\Rightarrow w(T^{\circ p^r}-S^{\circ p^r})\ge j+r\)。

**可组合性（Lean）。** 三条规则：整线性映射加上矩阵权重；外积精确相加；逐分量 \(p^r\) 次幂加 \(r\)。张量限制 \((A,B,C)\cdot T\) 是 Kronecker 矩阵作用，故属第一条。

**限制（必须写明）。**

- 前两条规则直接来自 \(v_p\) 的乘法性与超度量不等式，是计划 §1.3 第 2 条所说的初等性质，单独不支撑 Gate C。
- 逐分量 \(p^r\) 次幂不是张量限制，不在 `Restricts` 内；第 3 周须先决定在哪个对象上取 \(p\) 次幂。
- 内容权重对展平秩只给平凡信息（\(\mathbb Q\) 上的秩不受 \(T\mapsto p^kT\) 影响）。真正影响秩的是子式的赋值，而子式在矩阵乘积下的行为需要 Cauchy–Binet，Mathlib v4.37.0 没有（P56）。
- 第七、八月张量模型：第七月是 \(\mathbb C\) 值，无 \(p\)-进赋值；第八月 `Tensor3` 要求域，整数张量须经铸造到 \(\mathbb Q\) 与 `ZMod p` 两条路进入（`FrobeniusDwork.md` §5）。

**结论。** 本周得到一个**可组合的整除对象**，不是一个**张量测量**。它能否影响测量，是第 3、4 周的问题，本周不预设。

## 4. 并行支线与主线 B、C

**P46（推进，未关闭）。** 本项目机械核对：`RoundStatement` 的量词次序（\(\forall q\,J\,\forall^\infty b\,\forall H\)）、假设（\(H\subset[1/b,b]\)，不要求 `RegularH`；\(d\) 可为 0）、余量损失（\(2b/m\to b/m\)）、\(L\)/core 不依赖 \(s\) 的一致性、与本项目命题 S 的衔接（两个「最终」滤子取交）；文件导入闭包不含 \(\zeta\)/L/Frobenius/Gauss（纯组合与实分析）。声明调用层与证明依赖层**未**机械核对（外部工具链 v4.34.1，未构建）；证明的独立数学验证**未做**。`Selects ⇒ Smoothed` 仍条件化于 H1(\(\mathbb Q\))。

**P51（评估完成，保持登记）。** 非有效的步骤在块引理的紧性论证；单一 \(\lambda\) 情形可用均方论证有效化（估计约一周手写），多个 \(\lambda\) 困难。有效化不阻塞任何逻辑链（外部 `Selects` 只需常数存在）。本月不继续。辅助素数的显式上界 \(p\le(k\cdot n!+1)^{\varphi(k)}\)（经 `Polynomial.cyclotomic_eval_le_add_one_pow_totient`）记在 §3.11.3，未进 Lean。

**主线 B。** P55 的形式化部分已解决：`mulConv`、`invol` 是 `WeilTestFunction` 上的运算（封闭）；`testMellin_mulConv`（\(\widehat{g*h}=\widehat g\widehat h\)）、`testMellin_invol`（\(\widehat{\tilde g}(s)=\overline{\widehat g(1-\bar s)}\)）；支撑界；\(b<2a\) 时 `PrimePowerContribution (g*g̃) = 0`；极点项 \(2\mathrm{Re}(\widehat g(0)\overline{\widehat g(1)})\)。右侧 Weil 二次型 \(W(g)=\)`explicitFormulaRHS (g*g̃)` 现在类型正确。正性**未尝试**；小支撑族不含素数信息；`ExplicitFormulaStatement` 未证、未假设。计划偏差：新模块提前到第 2 周（任务单 §5）。

**主线 C。** `multOp`、`bcHam`、`bcUnitaryGroup` 生成元：自伴（Lean），因而本质自伴。平移、伸缩生成元：只有形式对称（P18、P19）。手写实例 \(H_0=H|_{c_{00}}\)：对称、不自伴、本质自伴。有界算子上三者重合；预解式正规不自伴。Mathlib 的 `adjoint` 在定义域不稠密时为 0，且没有本质自伴的定义。没有新的谱联系。

## 5. 工程与审计

| 检查 | 结果 |
|---|---|
| `lake build` | 成功；两个新模块在风格 linter 下零警告（`lake env lean` 亦零警告） |
| 导入 | `DworkDivisibility`：8 个 Mathlib 模块，无 `ATNP`；`MulConvolution`：恰好 4 个（2 个 `ATNP/Weil`、2 个 Mathlib 卷积） |
| 公理 | `Month09Axioms.lean` 102 条 `#print axioms`（99 条在标准三公理内，3 条无公理）；三个第九月模块全部 182 个常量（54 + 88 + 40）只依赖 `propext`、`Classical.choice`、`Quot.sound` |
| 三层依赖（`scripts/Month09DependencyAudit.lean`） | Dwork 层：三层均无 \(\zeta\)/L 常量与任何 `ATNP` 模块。Weil 卷积层：声明调用层与证明依赖层只含 `TestFunctions`、`MellinTransform`、`ExplicitFormula` 与本模块，\(\zeta\) 类常量 0；文件导入层含 `ExplicitFormula` 带入的 \(\zeta\) 模块（9 个 `ATNP` 模块，标为 allowed） |
| 禁用构造 | 无 `sorry`、`axiom`、`native_decide`、`admit`；`DworkDivisibility` 无 `structure`/`class`，整除性不作为字段假定 |
| 冻结清单 | `Month07Final.sha256`（29 个）、`Month08Final.sha256`（4 个）校验通过 |
| 旧月份 | `verify_month03.sh` 至 `verify_month08.sh` 在新根导入下全部 exit 0 |
| `verify_month09.sh` | exit 0 |
| CI | 代码提交 `24d033f`：[run 50581775676](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50581775676) success（含 Month 03–09 七个 verify 步骤） |
| 独立 worktree | 在 `24d033f` 的独立 git worktree 上 `lake build` 后运行 `verify_month09.sh`，两者 exit 0；日志 [`Week02-verify.log`](Week02-verify.log)（首行 `commit: 24d033f…`） |

## 6. 第 2 周验收（计划 §3.4）

| 验收项 | 结果 |
|---|---|
| Artin–Hasse 级数的定义与系数约定明确 | 达到：\(a_0=1\)、递推、与 \(\exp L_p\) 的关系（手写）分开写明 |
| 至少一组非平凡的系数整除结果（Wilson 那一步以上） | 达到：\(n<2p\) 对一切素数；\(p=2,3\) 越过 \(2p\)、\(p^2\)。全部系数整**未**在 Lean 中证明（P57） |
| \(v_p\) 的定义域、归一化与特殊情况完整 | 达到（`FrobeniusDwork.md` §2）：\(\mathbb N,\mathbb Z,\mathbb Q\)；\(v_p(0)\) 的 Mathlib 约定与数学约定冲突以谓词处理；\(p\) 非素数；\(k=0\)；\(p=2\) |
| 至少一个非平凡的权重正性或可加性定理 | 达到：外积精确可加（含下界的精确性）；同余精度线性增长与 LTE 精确性。前者初等，后者有算术内容 |
| 明确列出本项目独立证明 / 依赖外部 Dwork 定理 | 达到（`FrobeniusDwork.md` §7）。本项目的 Lean 定理不依赖外部任何结论 |
| 不以公理或结构体字段假定整除性 | 达到（verify 检查） |

月度验收：M09-03、M09-04 本周有证据；M09-08 中 P46 推进、P51 评估完成、P42 本周无新工作；M09-09 本周完成；M09-10（主线 B）有卷积层，无正性；M09-11（主线 C）回答问题 3。**Gate C 本周不判定**：本周没有任何「局部整除 ⇒ 张量测量」的结果。

## 7. 新开放问题

- **P56** 子式权重：\(r\times r\) 子式的最小 \(p\)-进赋值在矩阵乘积与张量积下的行为；需要 Cauchy–Binet（Mathlib v4.37.0 无长方形版本）。
- **P57** Dwork 引理与 Artin–Hasse 系数的全部 \(p\)-整性；前置：递推 = \(\exp L_p\) 的形式幂级数等同、函数方程。

## 8. 没有做、也不声称的内容

- 不声称 Artin–Hasse 系数全部 \(p\)-整已形式化；Dwork 引理只有手写证明。
- 不声称整除权重已影响任何张量测量；不把同余精度增长解释为信息增益。外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假定任何映射。
- 不声称 Weil 正性或显式公式；`ExplicitFormulaStatement` 未证、未假设。小支撑族不含素数信息。
- 不声称 RH 或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
- `RoundStatement` 的证明没有独立数学验证；外部声称，本项目未复核。
- 审计边界：审核者没有重跑 Lean；本周的编译、公理与依赖结论来自本机与 CI。

## 9. 自评

**A−（待用户审核）。**

做得好的方面：Artin–Hasse 系数完全独立构造，Wilson 一步之上给出对一切素数的一般结论；找到逐项整性在 \(n=2p\) 的确切失效点并给出 Dwork 引理的完整手写证明；对审核关注点给出具体对象与三条可组合规则，同时写明它为何还不是测量（P56）；主线 B 把 P55 的形式化部分全部完成。

不足：全部系数整性未形式化（P57）；权重的可加性仍属初等性质；P46 只到机械核对；主线 B 提前建模块属计划偏差；主线 C 的本质自伴实例只是手写。

## 10. 补记（提交后）

代码提交 `24d033f` 的 CI [run 50581775676](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50581775676) success；独立 worktree 日志 [`Week02-verify.log`](Week02-verify.log) 已加入仓库（本补记提交只改文档与日志）。

## 11. 下一步

**停止，等待用户审核。** 审核通过后写第 3 周任务单（辅助素数、数字位与张量多重性；主线 B 的阿基米德项与 Gram 矩阵定义；主线 C 的紧性与迹类），再启动第 3 周。
