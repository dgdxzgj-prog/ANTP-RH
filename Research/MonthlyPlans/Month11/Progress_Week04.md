# 第十一个月第四周进度：审核关闭、R8-A 主项检验、停止报告定稿与月末审计

| 项 | 内容 |
|---|---|
| 周期 | 计划 2027-01-11—01-17，月末 01-18—01-19；实际 2026-12-21 执行（待审核） |
| 依据 | 第三周审核 [`Audit/Month11_Week03.md`](../../../Audit/Month11_Week03.md)（A−，有条件通过）；任务单 [`Week04_Tasks.md`](Week04_Tasks.md)（开工前写定，未改动） |
| Lean | **无改动**；不新增模块 |
| 新路线 | 未启动 |

**边界.** 外部 gain 是几何张量价格之差，不是 von Neumann 熵。不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

## 1. 任务完成情况

| 任务 | 状态 | 交付物 |
|---|---|---|
| T0 审核补正 | 完成 | `Audit/Month11_Week03.md`；`Progress_Week03.md` §4（`4f02bb1` → run 50742873142）；`Month11_RoundStatement.md` §4 第 8 步 |
| T1 P42、P46、状态页 | 完成 | `Research/OpenProblems.md`；`Month11_H1Review.md` §0、`Month11_RoundStatement.md` §0 审核状态行；`PROJECT_STATUS.md` |
| T2 R8-A | 完成：F1 **停止**（停止条件 1） | [`R8A_MainTerm.md`](R8A_MainTerm.md)；`Experiments/Month11/r8a_vandermonde_check.py` |
| T3 停止报告定稿 | 完成 | [`Month11_Conclusion.md`](../Month11_Conclusion.md) |
| T4 月末审计 | 完成（待审核） | [`Audit/Month11.md`](../../../Audit/Month11.md) |

## 2. 主要结论

**T0 量词说明.** `RoundStatement` 的证明按 \(\forall q,J\ \forall^\infty b\ \forall H,d,w\ \exists L,\mathrm{core}\ \forall s\) 逐层列出依赖：
- \(b_0\) 只依赖 \((q,J)\)；
- 格宽 \(\eta\) 与网格只依赖 \((q,J,b)\)，在 \(H,d,w\) 之前选定；
- \(L\)、core 依赖 \((H,d,w,W)\)，不依赖 \(s\)；
- \(d\) 的取值不被使用（允许 \(d=0\)）；\(H\) 可空；
- 概率空间有限，存在性是有限和的初等推论；Hoeffding 不等式列为经典输入。

**T1.** P42 数学部分关闭，P46 中「`Smoothed` ⇒ `BandExcess`」一环关闭，均按审核口径记为手写、**已审核、未形式化**；比较端仍开放。状态页把两份手写证明单列，不与 Lean 定理混列。

**T2 R8-A（手写，待审核）.** 族 F1 是整数节点的 Vandermonde 行列式 \(\prod_{i<j}(x_j-x_i)\)，包括以 band 中素数为节点的情形。
- 阿基米德一侧：任何高度上界都 \(\ge\log|\Delta|\ge\sum_{k<D}\log k!\)。
- 局部一侧：抽屉计数给出 \(v_p(\Delta)\ge\frac{D^2}{2p}-\frac D2\)；超额只通过 \(C(s)=\sum_{p\in\mathrm{core}}\frac{\log p}p\) 进入。由 Chebyshev 界（Mathlib `primorial_le_four_pow`），\(C(s)\le\log4\,(1+4\log b)\)。
- 统一抽屉下界在 core 素数 \(p\ge X/b^2\) 上非零，需 \(D>X/b^2\)。此时两侧主项系数之差 \(\ge(2J+90)\log b\)，**不相消**，统一抽屉计数方案停止，不进入 R8-B。（审核后修订：\(D>\min P(s)\) 只是统一保证的门槛，不是实际整除为正的必要条件；含误差项的完整比较见命题 4′；特殊节点未排除。）
- 原因是结构性的：整数节点的每次 \(p\) 进重合都逐对付出 \(\ge\log p\)，而 core 素数只占 \(\log|\Delta|\) 主项的 \(O(1/J)\)。
- 两个主项相消的变体（等差节点；对一切素数取局部）中，超额都不进入。
- 第二个族须满足三条：阿基米德上界来自解析小性；超额进入非零性或局部下界；core 素数承担主项的固定比例。本周不尝试。

**T3、T4.** 停止报告定稿。月末审计 M11-01 至 M11-08 全部达到，其中 M11-02 有条件，M11-07 按「Gate 不通过：停止报告」达到。另含六问、两份证明与 R8-A 的反向审计、全月 CI、计划与实际日期。自评 B+，以审核为准。

## 3. 证据类型（分列）

| 类型 | 内容 |
|---|---|
| 手写（已审核、未形式化） | H1(\(\mathbb Q\))；`RoundStatement`（本周补量词说明） |
| 手写（本周，待审核） | R8-A 引理 1–3、命题 4 与 §5 结构说明 |
| 本项目机械核对 | Mathlib `Mathlib/NumberTheory/Primorial.lean :: primorial_le_four_pow`（在 mathlib `b19a33db` 源码中检索到，根命名空间） |
| 数值核对（不是证明） | `r8a_vandermonde_check.py`：引理 1（\(D\le3000\) 与 200 组随机节点）、引理 3（Chebyshev 网格）、引理 2（300 组节点 × 素数 \(<60\)），0 失败 |
| 外部声称，本项目未复核 | GB-3、GB-4、TS-2、LD-1、LD-2、PE-6；插值行列式的 Schwarz 引理机制（§6 只作为第二个族的要求提及） |

## 4. 工程

| 提交 | 内容 | CI |
|---|---|---|
| `4f02bb1` | 第二周审核归档与第三周交付物 | [run 50742873142](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50742873142) success（本周补记） |
| `5369ad1` | 第三周审核归档、第四周交付物与月末审计 | [run 50747269649](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50747269649) success（审核后补记） |
| `7dff501` | 第四周审核归档与 R8-A 边界补正 | [run 50753779858](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50753779858) success（第十二个月预案提交时补记） |

- 冻结清单：`sha256sum -c` 三个清单 29 + 4 + 8 = 41 项全部 OK。本周无 `.lean` 改动。
- 新脚本 `Experiments/Month11/r8a_vandermonde_check.py`：只做数值比较，不读写仓库文件。

## 5. 与计划的偏差

1. 计划周期 2027-01-11—01-19，实际 2026-12-21 执行，原因是用户当日审核后指令启动。
2. **验证时间压缩**：R8-A 是作者本人的计算，没有第二位读者；两份已审核证明仍无第二位独立人类读者。
3. 计划 §五 原定的 `ProofAudit.md` 在 Gate 不通过时不适用；对两份手写证明的反向审计写入 `Audit/Month11.md` §4。

## 6. 需要审核决定

1. R8-A 对 F1 的停止判定是否成立。
2. R8 是否尝试第二个族；不尝试则 R8 记为「仍缺乏数学入口」。
3. 第十一个月月度等级；P62 支线是否正式关闭。
4. 两份已审核手写证明是否进入 Lean 形式化（须用户批准，本月未启动）。

## 7. 审核结果与补正（2026-12-21）

第四周审核 [`Audit/Month11_Week04.md`](../../../Audit/Month11_Week04.md)：**B+，有条件通过；月度等级 B+.**

| 决定 | 内容 |
|---|---|
| R8-A | 有条件通过，限于通用抽屉计数主项方案。补正：§0 限定段；§4 统一抽屉下界 \(m_p(D)\)，\(D>\min P(s)\) 改述为统一保证的门槛；命题 4 降格为形式主项系数比较；新增命题 4′（含误差项的完整比较）；脚本 (d) 项，0 失败 |
| R8 | 不尝试第二族；当前仍缺乏具体数学入口，研究暂停；F1 的通用抽屉计数方案已停止，第二族未构造、未检验 |
| P62 | 研发支线正式关闭，保留 Yoshida 原文矩阵检验未复现的限制 |
| Lean | 本月不批准；`RoundStatement` 为下一阶段优先候选，H1 先取得第二位独立人类读者审阅 |
| 工程 | `5369ad1` → run 50747269649 success 已补；M11-08 在本次修订提交的 CI 补齐前保持有条件通过 |

RH 未由本项目证明。
