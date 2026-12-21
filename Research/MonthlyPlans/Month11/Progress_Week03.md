# 第十一个月第三周进度：审计收尾（H1 审核、PE-4c 缺口）与停止报告底稿

| 项 | 内容 |
|---|---|
| 周期 | 计划 2027-01-04—01-10；实际 2026-12-21 执行（待审核） |
| 依据 | 第二周审核 [`Audit/Month11_Week02.md`](../../../Audit/Month11_Week02.md)（A−；Gate 不通过；批准第三、四周进入审计收尾与停止报告）；任务单 [`Week03_Tasks.md`](Week03_Tasks.md)（开工前写定，未改动） |
| Lean | **无改动**；不新增模块 |
| 新路线 | 未启动 |

**边界.** 外部 gain 是几何张量价格之差，不是 von Neumann 熵。不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

## 1. 任务完成情况

| 任务 | 状态 | 交付物 |
|---|---|---|
| T0 审核补正 | 完成 | `Audit/Month11_Week02.md` §六 |
| T1 H1(\(\mathbb Q\)) 审核 | **完成**：H1-a 至 H1-e 均为「通过」或「修订后通过」，修订不改陈述 | [`Month11_H1Review.md`](../../External/OpenAIMath/Month11_H1Review.md) |
| T2 PE-4c 缺口 | **完成**：最后一格、周期回绕补齐；`Fits` 十六条逐项对照 | [`Month11_RoundStatement.md`](../../External/OpenAIMath/Month11_RoundStatement.md)；数值抽查 `Experiments/Month11/round_params_check.py` |
| T3 停止报告底稿 | 完成底稿（第四周定稿） | [`Month11_Conclusion.md`](../Month11_Conclusion.md) |

## 2. 主要结论

**T1：H1(\(\mathbb Q\)).** 第二周证明的每一步在逐项审核下成立。审核做了四处修订，都不改变陈述：
1. 参数条件收拢为一张表（补出 \(x_0=\frac12+\frac\delta2\) 与门槛 \(T_0=\max(\frac2c,\frac{20000b_E}\delta,\frac{\log^+(b_EC_2)}{2\delta})\)），三条边与右线尾部在这同一组条件下重推。
2. 留数集合完整性逐条列出，零点的局部结构改用 Mathlib 声明（`isDiscrete_riemannZetaZeros`、`AnalyticAt.analyticOrderAt_eq_natCast`、`IsCompact.inter_riemannZetaZeros_finite`），并补出 \(r(1)=1\) 的推导（`riemannZeta_residue_one` + 可去奇点定理）。
3. 矩形留数定理不再引用教材：改为 Mathlib 矩形 Cauchy–Goursat 定理、主部相减与一个初等引理（逆时针矩形边界上 \(\oint d\xi/(\xi-z_0)=2\pi i\)，用四段张角之和证明）。
4. 量词与 `Explicit` 原文逐层对照：\(3\delta\to5\delta\) 的余量吸收依赖 \(b_E\) 的常数，所以 \(T_0\) 在 \(b_E\) 之后选取，与「\(\forall b\ \exists A\ \forall^\infty T\)」一致。

**建议关闭 P42 的数学部分**（证据等级：独立数学验证，手写，经一次逐项审核；非 Lean）。由审核决定。

**T2：`RoundStatement`.**
- **最后一格.** 前 \(n-1\) 格宽 \(\eta\in[\frac Bn,\frac Bn+\frac B{2n^2}]\)，最后一格吸收余数，宽度在 \([\frac B{2n},\frac Bn]\)，因此每一格的 core 都不退化。
- **周期回绕.** 切点集合视为 \(\mathbb R\) 中的 \(B\) 周期集合，差集为 \(\{i\eta+kB\}\)。近切点素数分两类处理：
  - 不同切点序号（\(i\ne0\)）：选取 \(\eta\) 时按测度论证排除。
  - 同一序号、不同周期：直接计数，至多 \(\frac{2\log b}B\) 个。
- 修订后的误差预算与外部 `Fits.errors` 逐项相同。
- **`Fits` 十六条**：14 条用途相同；`tilt` 是外部指数矩方法特有，本文不需要；`union_bd` 在本文换成 Hoeffding 形式。本文另有两条外部没有单列的条件。
- **自评**：`RoundStatement` 的手写证明完整（待审核）。

**第一段链条（\(\mathbb Q\)）.** 若 T1、T2 审核通过，「非临界零点 ⇒ `BandExcess`」在 \(\mathbb Q\) 上成为本项目独立的手写证明。这是外部零点端的重建：验证，不是创新。第二段「素数超额 ⇒ 几何价格激活与最终矛盾」本项目没有独立成果（停止报告 §2）。

**T3.** 停止报告底稿把全部成果分为五类，链条分两段列出，并写出一个候选研究问题（不经外部价格，由带状素数超额直接构造「高度 < 局部整除」的非零整数对象）。候选问题的第一步是对具体候选族检验主项是否精确相消；停止条件写在底稿 §3。是否采用由审核决定。

## 3. 证据类型（分列）

| 类型 | 内容 |
|---|---|
| 手写证明（本周，待审核） | H1(\(\mathbb Q\)) 逐项审核与两处替代论证（`Month11_H1Review.md` §3、§6）；`RoundStatement` 完整证明（`Month11_RoundStatement.md` §2–4） |
| 本项目机械核对 | Mathlib 声明名（在 mathlib `b19a33db` 源码中逐一检索）；外部 `Explicit`、`RoundStatement`、`Band`、`RegularL`、`Fits` 的原文（只读副本，逐行读）；声明扫描脚本改进后重新生成，数字不变（原因已核对） |
| 数值抽查（不是证明） | `round_params_check.py`：16 组 \((q,J,b)\) × 15 项条件，0 失败 |
| 外部声称，本项目未复核 | GB-3、GB-4、TS-2、LD-1、LD-2、PE-6；外部 `Round/Mesh.lean` 网格构造的证明细节（只读了声明） |

## 4. 工程

| 提交 | 内容 | CI |
|---|---|---|
| `47b9ce1` | 第二周交付物 | [run 50726129091](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50726129091) success（本周补记于 `Progress_Week02.md`） |
| `4f02bb1` | 第二周审核归档、补正与第三周交付物 | [run 50742873142](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50742873142)（#105）success，4 分 51 秒（第四周补记；提交时写作「提交后补记」，审核指出该次 CI 已成功） |

- 冻结清单：`sha256sum -c` 三个清单 29 + 4 + 8 = 41 项全部 OK。本周无 `.lean` 改动。
- 声明扫描脚本 `Experiments/Month11/stage_audit_decls.py` 的改进：
  - 嵌套块注释改用计深度的扫描器剔除；
  - `axiom` 计数能识别带修饰符的写法；
  - 附录末尾写入生成元数据（Git commit、脚本 SHA-256、58 个文件的路径与 SHA-256）。
- 新脚本 `Experiments/Month11/round_params_check.py`：只做对数形式的数值比较，不读写仓库文件。

## 5. 与计划的偏差

1. 计划周期 2027-01-04—01-10，实际 2026-12-21 执行，原因是用户当日审核后指令启动。
2. **验证时间压缩**：T1、T2 都是作者本人的逐项复查，没有第二位独立读者。`Month11_H1Review.md` §7 写明了建议审核重点看的位置（初等引理、截断第 3 步）。
3. T3 只交底稿，按任务单第四周定稿。

## 6. 需要审核决定

1. H1(\(\mathbb Q\)) 审核（T1）是否通过；通过则关闭 P42 的数学部分。
2. `RoundStatement` 手写证明（T2）是否通过；通过则 P46 中「`Smoothed` ⇒ `BandExcess`」一环关闭，\(\mathbb Q\) 上第一段链条成为完整的手写证明。
3. 停止报告 §3 的候选研究问题是否采用。

RH 未由本项目证明。
