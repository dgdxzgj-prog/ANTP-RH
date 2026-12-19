# 第八个月第 1 周任务单：外部证明结构与关键命题审计

依据：[`Month08.md`](Month08.md) §二（用户 2026-12-19 指示「启动第八个月第一周」，视为批准该计划与本周启动）。名义周期 2027-06-19 – 06-25，提前执行。

**本周不写 Lean 代码，不新增 `ATNP/` 模块。** 外部材料只读使用 `/tmp/openai-math-probe`，不复制进本仓库。外部结论一律记为「外部声称，本项目未复核」；「本项目已核对」只指文件、名称、导入关系、陈述文本等可机械核对的事实。

| 任务 | 内容 | 交付 |
|---|---|---|
| W08-01 | 重新核对上游 HEAD；论文目录与 SHA-256；外部工具链与依赖；主定理导入闭包规模；论文与 Lean 的对应表；`OpenAIMath.md` 迁移 | `Research/External/OpenAIMath/Overview.md` |
| W08-02 | 从 `dedekindZeta_criticalLine` 反向的依赖图，论文侧与 Lean 侧分别建图，每个箭头落到定理 / 声明 | `Research/External/OpenAIMath/ProofArchitecture.md` |
| W08-03 | 关键命题清单（素数超额、张量谱测量、局部整除、增益上下界 + 比较） | `Research/External/OpenAIMath/ClaimInventory.md` |
| W08-04 | 风险审查 1–10（含 V2.0 专项 i–iii） | `Research/External/OpenAIMath/IndependentVerification.md` |
| 周报 | 本周结论、未理解的部分、是否具备进入第 2 周的条件 | `Research/WeeklyReports/Month08/Week01.md` |

方法：

1. 导入闭包用脚本解析 `import` / `public import` / `import all` 行（文件级），按证明入口分别计算；文件级导入不等于证明级依赖，结论中注明。
2. 对闭包做文本扫描（`axiom`、`sorry`、`native_decide`，先去掉注释）；文本扫描不代替内核检查。
3. 论文侧读 `build/main.tex`（`paper.pdf` 的源文件），记录章节、标签、引用的其他外部预印本。
4. 每个命题记录 Lean 陈述的量词结构，并与论文陈述逐项比较。

验收见 `Month08.md` §2.3。关键定义未理解时不进入第 2 周。

**执行状态（2026-12-19）**：四项任务与周报完成，见 [`../WeeklyReports/Month08/Week01.md`](../WeeklyReports/Month08/Week01.md)。等待用户审核，第 2 周未启动。
