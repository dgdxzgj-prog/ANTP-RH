# ATNP-RH 第七个月第 4 周任务单：整合、冻结与月末审计

版本 1.0 · 2026年12月19日（第 3 周独立复核 A−、通过、允许启动第 4 周；复核归档 `Audit/Month07_Week03.md`；**提前启动** 2026-12-19）  
周期：2027-06-10 – 06-18（名义）  
依据：[`第七个月开发计划.md`](../../第七个月开发计划.md)（版本 1.1）§4 第 4 周、§5、§11；`Audit/Month07_Week03.md` 第三、四、十节。  
状态：**已完成**（代码 `019ea1b`，CI run 50475246940 success）；周报 `Research/WeeklyReports/Month07/Week04.md`、月末审计 `Audit/Month07.md`。**停止，等待独立审核与月末验收**。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。23 个冻结模块、第 1 周模块、第 2 周两模块不改。

## 0. 复核意见的处理

| 复核条目 | 处理 |
|---|---|
| 二 学术性质：「本项目首次形式化」，不称「首次证明」 | 周报、月末审计、台账统一使用「标准定理（多体次可加性）的本项目首次形式化」 |
| 三 \(e\le\max_o\log d_o\) 的空集表述 | `InformationLowerBound.lean` 模块文档、`Research/InformationGain.md` 改为：\(O\ne\varnothing\) 时 \(e\le\max_o\log d_o\)；任意 \(O\) 时 \(e\le\log(\sup_od_o)\)，空集上确界约定为 0。只改文档，不改陈述；改后两模块哈希写入第 3 周清单 |
| 四 主模型 Chebyshev 障碍（手算，P31） | 试形式化（W4-T2）：Mathlib `Mathlib.NumberTheory.Chebyshev` 有 `Chebyshev.theta_ge` 与 `theta_eq_log_primorial`，不依赖 L 级数。成功则作为第 4 周的整合定理单独成模块，并由依赖审计确认闭包无禁用项；失败则保持手算 |
| 十.1 冻结与复核 | W4-T3、W4-T4 |
| 十.2 障碍台账三分 | 月末审计 §障碍台账 |
| 十.3 第八个月方向 | 月末审计 §第八个月建议（只给建议，不启动） |

## 1. 任务

| 编号 | 内容 | 优先级 |
|---|---|---|
| W4-T1 | 归档第 3 周复核；第 3 周模块文档的空集表述修订 | P0 |
| W4-T2 | `ATNP/Tensor/MainModelObstruction.lean`：`eventually_log_le_mul_sqrt`、`eventually_theta_ge`、`gainRate_le_log_primeMod`、`not_sqrt_log_lower_bound_primeMod`（主模型 \(m=n\#\)：不存在 \(c>0,N_0\) 使 \(n\ge N_0\) 时 \(e(\rho_n)\ge c\sqrt{\log n\#}\)）。不新增定义 | P1 |
| W4-T3 | 冻结：`scripts/Month07Week03.sha256`（第 3 周两模块，修订后）；月末总清单 `scripts/Month07Final.sha256`（23 个历史模块 + 第七月 6 个模块 = 29），verify 检查 | P0 |
| W4-T4 | 整合检查：根导入、无循环依赖（`lake build` 即检查）、`#print axioms`、全常量扫描、依赖闭包（含定理证明），新模块的导入白名单；Mathlib 依赖中名称含 `zeta` / `lseries` 的常量与 `NumberTheory.LSeries` 模块仍须为 0 | P0 |
| W4-T5 | 依赖图：`scripts/Month07DependencyGraph.lean` 对每个主定理列出其闭包中的第七月声明（含证明），输出归档到月末审计 | P0 |
| W4-T6 | 有限维反例的独立搜索：`Research/Experiments/Month07/Week04/`（标准库）：对本月每条主定理做随机反例搜索（应找不到）；对「下界」类陈述做极值搜索（有界维数下 \(e\) 的上确界） | P0 |
| W4-T7 | 逐条对照计划 §4 陈述与 Lean 定理（是否表达原命题） | P0 |
| W4-T8 | `Audit/Month07.md` 月末审计：交付清单、证据、对照表、障碍台账三分、未完成任务、支线 X 复核、D1、第八个月建议 | P0 |
| W4-T9 | 周报、`InformationGain.md`、`OpenProblems.md`、台账 | P0 |

## 2. 不做

- 不新增信息增益定义；不修改 \(\Delta I\)、\(e\) 的定义。
- 不形式化相对熵、强次可加性、数据处理不等式。
- 不构造放大通道。
- 不启动第八个月。

## 3. 风险

| 风险 | 防范 |
|---|---|
| Chebyshev 模块的依赖闭包触及禁用项（名称含 `zeta` 等） | 依赖审计实测；若触及，删去该模块、保持手算 |
| 冻结总清单与周清单不一致 | verify 同时检查两者 |
