# 第十二个月第四周任务单：年度验收

| 项 | 内容 |
|---|---|
| 周期 | 计划 2027-02-10—02-16（月末 02-17—02-18）；实际 2026-12-21 起执行（用户指令「请根据审核意见开展第四周的研究」） |
| 依据 | 第三周审核 [`Audit/Month12_Week03.md`](../../../Audit/Month12_Week03.md)（B+，有条件通过）§四、§六；[`Month12.md`](../Month12.md) V1.0 §七、§八、§九；底稿 [`AnnualReview_Prep.md`](AnnualReview_Prep.md) |
| 前置 | 第三周提交 `82662ea`，CI [run 50775125652](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50775125652) success（本周补记） |
| Lean | 不新增、不修改 `.lean` 文件；`RoundStatement` 形式化（含类型冻结 Gate）不在本月启动 |
| 不做 | 新的数学研究方向；R8 新候选；P63 |

**写定时间.** 本任务单在本周各项工作动笔之前写定，之后不改。

RH 未由本项目证明。

---

## T0 审核后小项

1. `R8_Reductions.md`：命题 2、命题 8 标为关闭（手写，未形式化；命题 2 的假设与参数范围保留；命题 8 不意味着 Siegel 路线解决 R8）。
2. 文档改进建议：脚本 (g) 输出六个「级数和 + 余项」的精确分数及与有理上界交叉相乘的比较；`R8_Reductions.md` §13 记录。
3. `AnnualReview_Prep.md` 四项修订（CI 同步、纳入第三周材料、冻结 ≠ 解决、脚本三态区分）。

## T1 工程全量审计（结果分列，不混写）

1. 本地 `lake build`：记录 Lean 版本、mathlib 提交、Git commit、退出码、耗时；与 CI run 分列。
2. 7 个 verify 脚本：逐个本地运行，记录退出码与关键输出。
3. 19 个 Python 脚本：逐个实际运行，记录退出码、失败数（若脚本报告）、耗时；不能运行或不再适用的写明原因。
4. 冻结清单 29 + 4 + 8。
5. `sorry` / `axiom` / `native_decide` 机械扫描（`Experiments/Month11/stage_audit_decls.py` 或等价命令）；依赖闭包证据以 `#print axioms` 与依赖审计脚本为准，分列。
6. 审计记录写入 `Research/MonthlyPlans/Month12/EngineeringAudit.md`。

## T2 开放问题逐条复核

逐条读 `OpenProblems.md` 最后状态与对应审核归档，给每个问题**唯一的当前状态**（已关闭 / 部分关闭 / 开放 / 暂停 / 冻结），开放者再按「缺数学入口 / 缺证明 / 缺形式化 / 缺文献核对」给主类别。P55、P56 查审核归档；P63 记为冻结。交付 `Research/UnresolvedProblems.md`（不改 `OpenProblems.md` 历史记录）。

## T3 年度报告

`Research/AnnualReview.md`：
1. 成果按 L0–L4 分级；Lean 定理（`文件 :: 声明`）与手写证明（注明审核状态）分表；
2. Gate A–E 逐项「通过 / 未通过 / 未到达」，依据为各月审核归档与本月材料；
3. 年度结论四选一，写明依据；不因工作量、CI 成功或形式化准备而提高证明等级；
4. 下一阶段建议：只给有具体对象的方向，无对象的写「暂停」与重启所需数学输入；`RoundStatement` 形式化按第三周审核的类型冻结 Gate 规划。

## T4 月末

`Audit/Month12.md`（M12-01–08 逐项自评、§九 六问的回答、月度评级建议——由审核决定）；`Progress_Week04.md`；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md`；提交、CI。

## 停止条件

- 审计中发现构建失败、脚本失败或冻结哈希不符：如实记录，不修改冻结模块；能否修复报审核。
- 不启动下一阶段任何工作；第四周与月末材料完成即停，等待审核。
