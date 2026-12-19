# 第八个月第 2 周周报：Strassen 张量谱基础与有限模型

**日期。**

- 实际执行日期：2026-12-19。
- 原计划周期：2027-06-26 至 2027-07-02（第八个月 2027-06-19 至 2027-07-18）。
- 本周属提前启动；第 3、4 周是否同步提前，由用户另行决定。
- Git 提交时间为实际执行时间，不代表计划周期。

依据：第 1 周独立审核 A−、有条件通过（[`Audit/Month08_Week01.md`](../../../Audit/Month08_Week01.md)）；用户指示「请根据审核意见并结合第八个月的计划启动第 2 周的研发」。  
任务单：[`Research/MonthlyPlans/Month08_Week02.md`](../../MonthlyPlans/Month08_Week02.md)。前置核验：[`Week02_Precheck.md`](Week02_Precheck.md)。  
状态：**独立审核 A−，有条件通过**（归档 [`Audit/Month08_Week02.md`](../../../Audit/Month08_Week02.md)）。审核后修订（第 3 周开始时完成）：`tensorRank`、`flatRank₁/₂/₃` 的定义显式要求三个指标类型有限（审核四.1）；乘法性与直和可加性保留在 P37，展平秩不称谱点（审核四.2）。原状态：等待用户审核。第 1 周的四份研究材料没有重写，只追加了补记（`ClaimInventory.md` TS-3、`IndependentVerification.md` §10）。

## 1. 交付

| 任务 | 交付 |
|---|---|
| 审核归档 | [`Audit/Month08_Week01.md`](../../../Audit/Month08_Week01.md)；`Week01.md` 只改日期与状态 |
| 前置核验（审核五，第一项） | [`Week02_Precheck.md`](Week02_Precheck.md) |
| W08-05 / 06 / 07 数学材料 | [`Research/External/OpenAIMath/TensorSpectrum.md`](../../External/OpenAIMath/TensorSpectrum.md) |
| W08-08 Lean | `ATNP/Tensor/ArithmeticTensorSpectrum.lean`（根导入 `ATNP.lean` 已加） |
| 工程 | `scripts/verify_month08.sh`、`scripts/Month08Axioms.lean`、`scripts/Month08AxiomsAll.lean`、`scripts/Month08DependencyAudit.lean`；CI 步骤「Month 08」；独立 worktree 日志 `Week02-verify.log` |
| 台账 | `Research/OpenProblems.md` P37–P40；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` |

## 2. 前置核验结论

| 问题 | 结论 | 状态 |
|---|---|---|
| 外部「价格 ⇒ `Scaled`」的 Lean 定理 | 找到，两条路径：ERH 价格 → `ERH/SpectralPrice/TensorPrice.lean :: Price.toRates`；Schanuel 张量价格 → `ERH/TensorRate/FullWidth.lean :: Full.scaled`、`Full.rates` | 外部声明已读；本项目机械核对（声明、陈述、证明文本、导入关系）；独立数学验证：无 |
| `Scaled`、`TensorRate`、`ColdPrice` 的定义 | 已逐字段与 Strassen 定义对照（前置核验 §2） | 本项目机械核对 |
| `mono_kernel` 能否推出一般局部映射单调 | 平凡绝对值下能：`ERH/Price/Basic.lean :: FlexPrice.val_le_of_res`；非平凡绝对值下只对整核单调 | 本项目机械核对 |

修正第 1 周：外部有两种不同的「价格」，第 1 周没有区分（前置核验 §1.1）。ERH 价格本身**不是**谱点；它对每个有限位点集 \(s\)（\(W(s)>0\)）给出一个对数谱点。

## 3. Lean 结果

`ATNP/Tensor/ArithmeticTensorSpectrum.lean`：只导入 `Mathlib.LinearAlgebra.Matrix.Rank`；没有 `axiom`、`sorry`、`native_decide`、`structure`、`class`；71 个声明，模块 90 个常量全部只依赖标准三公理。

任务单 §2 的必做定理：

| # | 内容 | 声明 |
|---|---|---|
| 1 | 限制是预序 | `Restricts.refl`、`Restricts.trans`（经 `mode₁_mode₁` 等结合 / 交换律） |
| 2 | 展平秩单调 | `flatRank₁_le_of_restricts`、`flatRank₂_le_of_restricts`、`flatRank₃_le_of_restricts` |
| 3 | 单位张量归一 | `flatRank₁_unitTensor`、`flatRank₂_unitTensor`、`flatRank₃_unitTensor`（\(=|\iota|\)） |
| 4 | \(\mathrm{rk}_i\le\mathrm R\)，\(\mathrm R\) 有限 | `flatRank₁_le_tensorRank`（及 ₂、₃）；`exists_restricts_unitTensor` |
| 5 | \(\langle r\rangle\le\langle s\rangle\iff r\le s\)，\(\mathrm R\langle r\rangle=r\) | `restricts_unitTensor_iff`、`tensorRank_unitTensor` |
| 6 | 低维例子 | `tensorRank_simpleTensor_le`、`flatRank₁_simpleTensor_le`、`not_restricts_unitTensor_two_simpleTensor`、`flatRank₁_wTensor`（及 ₂、₃）、`two_le_tensorRank_wTensor`、`tensorRank_wTensor_le_three` |

另有：`flatRank₁_zero`（及 ₂、₃）、`tensorRank_zero`、`tensorRank_le_of_restricts`。

审核五 W08-07 的三条要求：

1. 张量秩 `tensorRank` 与测量 `flatRank₁/₂/₃` **分别定义**，二者之间只有已证的不等式。
2. 简单张量与两个非简单张量（\(\langle2\rangle\)、\(W\)）都有比较。
3. 本周对象统称「三阶有限维张量的有限模型」，模块文档与 `TensorSpectrum.md` §6.1 都写明它不是 Strassen 渐近谱。

审核五 W08-08 的四条约束：

1. 不导入外部文件：`verify_month08.sh` 检查导入白名单。
2. 不复制外部证明：本模块用坐标数组与矩阵，不用外部的 `Layout` / `Obj`；代码中禁止出现 `ERH`、`Schanuel`、`IsPoint`、`Scaled`、`Price`。
3. 不把谱点性质写成公理：没有 `axiom`、`structure`、`class`。
4. 数学定义先写入 `TensorSpectrum.md` §1–§3，再形式化。

## 4. 三分回答（审核五「结束时」）

> 本项目定义的测量究竟是 Strassen 谱点、谱点的对数，还是仅仅满足部分谱点公理的函数？

| 对象 | 回答 |
|---|---|
| 展平秩 \(\mathrm{rk}_1,\mathrm{rk}_2,\mathrm{rk}_3\)（本项目的测量） | **仅满足部分谱点公理的函数。** Lean 已证：非负、零、\(\langle r\rangle\mapsto r\)、限制单调。未形式化：乘法、直和可加。数学上二者成立（`TensorSpectrum.md` §6.3 手写证明），所以它在数学上是 Strassen 谱点；但本项目按命名规则，在第 5、6 条形式化之前**不**称其为谱点 |
| 张量秩 \(\mathrm R\)（对照） | **仅满足部分谱点公理的函数**，且数学上**不是**谱点：不乘法（\(\mathrm R(W\otimes W)\le8<9\)），直和一般不可加（Shitov 2019）。均为文献，未核对 |
| 谱点的对数 | 本项目**没有**这样的对象。外部 ERH 价格（经 `toRates`）与 Schanuel 价格（经 `Full.scaled`）属于这一类，但那是外部声称，本项目未复核，与本项目的对象之间没有建立任何映射 |

## 5. 依赖层次（审核四.2）

`scripts/Month08DependencyAudit.lean` 分三层报告，数字来自本地运行：

| 层 | 结果 |
|---|---|
| 文件导入层 | 传递导入闭包 3659 个模块；其他 `ATNP` 模块 0 个；L 级数 / ζ 模块 0 个 |
| 声明调用层（只沿类型与定义体） | 闭包 1683 个常量；禁用常量 0 个 |
| 证明依赖层（再沿定理证明） | 闭包 15791 个常量；禁用常量 0 个；其中唯一的 `ATNP` 模块是本模块；正向对照 `Matrix.rank_mul_le_left`、`Matrix.rank_mul_le_right`、`Matrix.rank_one`、`Matrix.rank_vecMulVec_le`、`Nat.sInf_mem`、`Fin.castLE_injective` 都在其中 |

禁用项：ζ / L 级数（名称与 Mathlib 模块）、`ATNP.Weil`、`ATNP.Physics`、`BostConnes*`、第六、七个月的张量层（密度矩阵、熵、信息增益、CRT 模型）。本周模块与第七个月模块互相独立。

外部材料只到前两层：文件导入层为脚本解析（前置核验 §1.4），声明调用层为文本检索。外部的证明依赖层**未做**。

## 6. 状态等级

本周材料中的三种外部状态保持分开：

- **外部声明已读**：读到了外部仓库中的声明与陈述。
- **本项目机械核对**：本项目直接从文件读出声明、陈述、证明文本与导入关系；不含构建或内核检查。
- **独立数学验证**：本项目独立给出数学论证。

本周外部材料中没有一条达到「独立数学验证」。本项目自己的结论另分「Lean 已证」「手写证明」「文献，未核对」（`TensorSpectrum.md` 开头）。

## 7. 验收（任务单 §4）

| 验收项 | 结果 |
|---|---|
| 前置核验先于形式化 | 完成 |
| 任务单 §2 必做定理 1–6 | 完成（§3） |
| `lake build` 通过；新模块零警告 | 完成（本地）。构建输出中的警告全部来自冻结模块 `ATNP/Physics/ArithmeticHamiltonian.lean`，本周未改 |
| 29 个冻结模块不变 | `sha256sum -c scripts/Month07Final.sha256` 通过 |
| 全部新声明只依赖标准三公理 | 71 / 71 个声明；模块 90 个常量 |
| 依赖闭包无 ζ、L 级数、`ATNP.Weil`、`BostConnes*`、`ATNP.Physics`、第七个月熵层 | 三层均为 0 |
| verify 脚本在独立 worktree 上首行为 `commit: <sha>` | 完成：`Week02-verify.log` 首行 `commit: 0bc1396…`，exit 0 |
| CI 新步骤成功 | [run 50495067678](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50495067678) success（§10） |
| 历史验证脚本（第三至七个月）仍通过 | 本地全部 exit 0 |

## 8. 没有做的内容

- 展平秩的乘法性与直和可加性；张量积与直和的 Lean 定义（P37）。
- \(\mathrm R(W)=3\)（P38）。
- 边界秩、渐近秩、子秩、渐近谱、对偶定理（P39）。
- 外部「价格 ⇒ 对数谱点」的独立数学验证；外部证明依赖层；外部 `Obj K S` 与本项目 `Tensor3` 的对应（P40）。
- 任何价格定义。

## 9. 不声称

- 不声称本项目构造了 Strassen 渐近谱或其中的点，不声称展平秩在 Lean 中是谱点。
- 外部数学结论一律为「外部声称，本项目未复核」，除非上文标明为本项目机械核对。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵；本周的展平秩、张量秩与第七个月的 \(\Delta I\)、\(e\) 之间不假定任何映射。
- 不声称 RH、Weil 正性、显式公式或「谱 = 零点」，也不声称 Spec(H) 含 \(\zeta\) 零点信息。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

## 10. 提交与 CI

- 代码提交 `0bc1396`；CI [run 50495067678](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50495067678) success（`headSha` 一致，第三至八个月六个验证步骤均 success，含新步骤「Month 08」）。
- 独立 worktree（检出 `0bc1396`，重建 ATNP）运行 `scripts/verify_month08.sh`，exit 0；日志 [`Week02-verify.log`](Week02-verify.log)，首行 `commit: 0bc1396814abc314c24f505db70e15117e954128`。
- 本节补记为只改文档的后续提交。

## 11. 自评

**A−（待用户审核）。**

做得好的方面：

- 前置核验在形式化之前完成，并区分了外部两种价格；
- 测量与张量秩分别定义，三分回答有 Lean 与文献两侧的依据；
- 依赖审计分三层报告，并加入正向对照。

不足：

- 谱点公理只形式化了 1–4，乘法与直和可加停在手写证明；
- 张量积、直和没有 Lean 定义；
- \(\mathrm R(W)=3\) 与所有文献值都未核对；
- 外部材料的证明依赖层仍未做。

## 12. 下一步

**停止，等待用户审核本周报、任务单、前置核验与 `TensorSpectrum.md`。** 第 3 周（非临界零点与素数超额）是否启动、是否提前，由用户决定。

仍待用户决定的事项：

- 计划 §〇 C5：开放问题是否单列 `UnresolvedProblems.md`；本周续编 P37–P40。
- 第七个月月末最终验收。
- R20。
