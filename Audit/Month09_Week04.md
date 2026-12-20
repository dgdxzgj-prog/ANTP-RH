# 第九个月第 4 周与月末成果审核（归档）

归档日期：2026-12-20。审核对象：代码提交 `e5c98f3`（CI [run 50593863775](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50593863775) success）、补记提交 `8d186cb`（CI [run 50602737233](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50602737233) success）、`Research/WeeklyReports/Month09/Week04.md`、`TrackB-Week04.md`、`TrackC-Week04.md`、`Audit/Month09.md`、`ATNP/Tensor/KroneckerRank.lean`、`ATNP/Tensor/LocalGlobalGain.lean`、`ATNP/Weil/GramExpansion.lean`、`Week04-verify.log`。以下为审核意见整理稿：保留结论与要求，不是原文逐字转录。

## 结论

**第 4 周：A−，通过。第九个月：按阶段性完成归档；核心目标未通过，Gate C 未通过。** 无需返工现有 Lean 模块。**暂停启动第十个月**，等待 P61 研究方向决策。

## 一、分线判定

| 方向 | 判定 |
|---|---|
| 主线 A（张量 / Frobenius） | 部分通过 |
| 主线 B（Weil Gram） | 部分通过 |
| 主线 C（算术谱模型） | 通过 |
| 工程 | 通过 |
| Gate C | 未通过 |
| Gate D | 未到达 |
| RH | 未完成；RH 未由本项目证明 |

## 二、开放问题

- P37：**展平部分可以关闭**；Strassen 谱部分不能关闭（归入 P39）。
- P59：可以关闭。
- P60：保持开放。关闭条件为下列四项**全部**完成：
  1. 完整的数学证明；
  2. Smith 标准形的形式化；
  3. Kronecker 积下不变因子组合公式的证明；
  4. 精确子式权重公式的最终形式化。

## 三、必须修订的两处

1. **第 3 周等级不一致.** 审核者记忆中第 3 周为 A−，项目文档为 B+。审核建议：以已归档的 `Audit/Month09_Week03.md` 为正式依据，统一第 3 周等级。
2. **Smith 公式数值核对出现两个数字.** 任务单写 2056 例，周报写 7920 例。须在脚本或审计记录中区分。

## 四、下一阶段

第十个月不得以继续堆积 Lean 代码开始，先做方向决策（P61）：

| 方向 | 内容 | 审核意见 |
|---|---|---|
| A | 保留 C6，继续寻找 Frobenius 改变域上张量测量的机制 | 判断为非常困难 |
| B | 扩展测量 | **推荐** |
| C | 放弃 Frobenius 放大 | 作为储备 |

方向 B 的新测量不能只是把旧量改名为「增益」。它必须具备：

1. 张量积下的良好行为；
2. 与高度相容的归一化；
3. 非平凡的上界与下界；
4. 与第八个月 `ArithmeticGain` 接口的严格联系。

主线 C：保留算子作为算术谱模型，**不再作为零点谱候选**；只有出现新结构时才继续。

## 五、项目方的处理记录

- **第 3 周等级（修订 1）.** 已核对：`Audit/Month09_Week03.md` 的结论为「B+，有条件通过」，第 3 周审核原文标题亦为「第九个月第三周成果审核 B+」；项目内全部文档（`Week03.md`、`Week04.md`、`Audit/Month09.md` §4.1、`PROJECT_STATUS.md`、`RESEARCH_LOG.md`）均记为 B+。按审核建议以归档为准，**第 3 周正式等级为 B+**，文档无需改动；此处与 `Audit/Month09.md` §11 记录这一统一。
- **Smith 核对数字（修订 2）.** 7920 例（0 个不符）是 `scripts/month09_smith_check.py` 的可复现输出，是唯一的正式记录（本次重跑：`cases 7920 mismatches 0`）。2056 来自一次早期探索运行，脚本未保存，不可复现，**不作证据**。已在脚本头部注释、任务单 `Research/MonthlyPlans/Month09_Week04.md` §5 第 4 项加注说明；脚本头部与 `Research/OpenProblems.md` P60 写明「有限样本核对，不是证明」与上述四项关闭条件。
- **项目方自查发现的表述过宽（主动修订）.** 月末文档把「域上的展平秩对 Frobenius 迭代不变」写成了一般陈述；它只对 `frobPair` 族是 Lean 定理（`ATNP/Tensor/LocalGlobalGain.lean :: flatRank₁_castT_rat_frobPair`、`flatRank₁_castT_zmod_frobPair`，docstring 本身已限定该族，冻结模块未改）。数值反例：Hadamard 幂 \((1+x_iy_j)^{p^r}\) 的 \(\mathbb Q\) 秩为 \(p^r+1\)、\(\mathbb F_p\) 秩为 2，模 \(p\) 亏量随 \(r\) 增长；但非 \(p\) 幂指数 \(k\equiv1\pmod{p-1}\) 给出同样的秩对，所以这不是 Frobenius 特有的效应，Gate C 判定不变（`scripts/month09_postreview_checks.py` 检查 1，有限样本）。已收窄：`Audit/Month09.md` 结论句与 §1 障碍 1、§10；`Week04.md` 一句话与 §3；`TensorMultiplicity.md` §12 第 2、4 项并加第 5 项。这一发现支持审核「方向 A 非常困难」的判断。
- **开放问题.** P37 展平部分关闭、Strassen 部分并入 P39；P59 关闭；P60 写入四项关闭条件；P61 写入方向 B 的四项要求并指向方向建议文档。
- **第十个月.** 未启动。方向建议（决策文档，不是计划）：[`Research/MonthlyPlans/Month10_Proposal.md`](../Research/MonthlyPlans/Month10_Proposal.md)。
- Lean 未改动；冻结清单（第七月 29、第八月 4、第九月 8 个模块）未动。
- 审计边界：审核者未重跑 Lean。RH 未由本项目证明。
