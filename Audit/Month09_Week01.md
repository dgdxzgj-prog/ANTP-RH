# 第九个月第 1 周成果审核（归档）

归档日期：2026-12-20。审核对象：代码提交 `95f59f5`（CI [run 50576011916](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50576011916) success）、文档提交 `bbf262b`（CI [run 50576508914](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50576508914) success）、`Research/WeeklyReports/Month09/Week01.md`、`TrackB-Week01.md`、`TrackC-Week01.md`、`Research/Definitions/Month09/Frobenius.md`、`ATNP/NumberTheory/FrobeniusStructure.lean`、`Week01-verify.log`。以下为审核意见整理稿（保留结论与要求，略去引用链接）。

## 结论

**A−，有条件通过，允许启动第 2 周。** 不把全部验收项标为「通过」。本周的主要成果不是发现 Frobenius 放大机制，而是弄清三种局部结构的能力边界：有限域上 Frobenius 是周期置换；\(\mathbb Z/p^r\) 上 \(p\) 次幂映射不是环同态、不是单射，迭代丢失信息；数环中算术 Frobenius 的恒等情形与剩余次数 1 对应。没有把「同余精度增加」误写成「张量多重性增加」。Gate C 仍未通过，RH 未被证明。

## 一、主线 A

| 项 | 判定 | 说明 |
|---|---|---|
| 有限域 Frobenius | 通过 | `pow_pow_eq_self_iff_gcd`、`minimalPeriod_pow_dvd`、`card_fixed_pow_le`、`card_fixed_pow_pow_le`、`exists_pow_ne_self`、`galoisField_two_two_minimalPeriod` 通过；等号 \(p^{\gcd(d,n)}\) 未完成（P52 登记正确）。不必为此提前扩大形式化范围 |
| \(\mathbb Z/p^r\) | 通过 | 本周较强的成果；\(\mathbb Z/9\)、\(\mathbb Z/27\) 是一般定理的有限模型补充。**术语**：此映射不是环同态，文档应始终称「\(p\) 次幂映射」，「Frobenius」只作迭代行为的类比 |
| 数环 Frobenius | 部分通过 | `isArithFrobAt_id_iff` 是本项目的恒等判据；`frobClass`、`frobClass_eq` 主要是 Mathlib 结果的包装。一般情形下 Frobenius 阶 / 轨道长度等于剩余次数、分圆域对应均未形式化 |
| 辅助素数 | 通过（范围有限） | 未把 Dirichlet / Chebotarev 引入基础层；\(p\equiv1\pmod N\) 对应分圆域中的恒等类，不解决非平凡 Frobenius 的辅助素数选择 |

## 二、主线 B

盘点通过。Weil 二次型需要乘法卷积 \(W(g*\tilde g)\)，P55 作为第 2 周前置正确。**修订要求**：「任何从零点侧出发的正性论证都会把 RH 带进来」过强。实际只说明逐项写成 \(m_\rho|G(\rho)|^2\) 的直接论证依赖 RH；零点配对、整体求和等其他途径尚未排除，只是没有建立。小支撑族候选可保留，但文献未核对、未证明正性，本周只完成结构审查。

## 三、主线 C

盘点通过。\(\mathrm{tr}\,e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息的判断正确；自伴、形式对称、预解式紧性的区分正确。**修订要求**：「唯一已构造的无界算子」与表中 `multOp`（权函数无界时也无界）冲突，改为「唯一已具体指定、并作为算术 Hamiltonian 研究的无界算子是 \(H=\log n\)」。继续暂停素数散射合理，不为满足资源比例强行构造算子。

## 四、工程

通过（基于公开证据）：`lake build` 8015 个作业成功；新模块 4 个 Mathlib 导入；33 项公理扫描与 54 个常量全扫描均只含标准三公理；三层依赖审计无禁用依赖；29 + 4 个冻结哈希通过；独立 worktree 日志通过；CI success（约 4 分 49 秒）。**审核边界**：审核者检查了公开源码、脚本、日志与 CI，没有在自己的环境中重新执行 Lean 构建，不应表述为独立复跑通过。

## 五、验收表

| 项目 | 判定 | 说明 |
|---|---|---|
| 有限域 Frobenius | 通过 | 核心定理已形式化 |
| \(\mathbb Z/p^r\) | 通过 | 非单射、非环同态、迭代稳定 |
| 数环 Frobenius | 部分通过 | 一般共轭类主要引用 Mathlib |
| 辅助素数 | 通过 | 仅覆盖 \(1\bmod N\) |
| 主线 B | 通过 | 完成模块盘点，P55 未解决 |
| 主线 C | 通过 | 完成算子盘点，谱与零点未连接 |
| P50 | 部分通过 | 定义与量词部分关闭 |
| P42 | 部分通过 | 外部路线结构已分析，H1(\(\mathbb Q\)) 未核验 |
| P46 | 未完成 | 尚未审查 `RoundStatement` |
| P51 | 未完成 | 有效常数评估未开始 |
| Gate C | 暂不判定 | 没有局部整除到张量测量的定理 |
| 工程验收 | 通过 | 公开证据齐全 |

## 六、进入第 2 周前的修订（第 2 周周报归档前完成，不返工 Lean）

1. 主线 B：「任何零点侧正性论证都依赖 RH」改为「目前的逐项平方正性论证依赖 RH」。
2. 主线 C：「唯一已构造的无界算子」改为「唯一已具体指定的算术 Hamiltonian 无界算子」。
3. Frobenius 文档：\(\mathbb Z/p^r\) 上的映射统一称「\(p\) 次幂映射」，保留其不是环同态的说明。

## 七、第 2 周启动要求（按顺序）

1. 主线 A：独立构造 Artin–Hasse 级数及其系数整除证明；不先照搬外部 Lean 证明。
2. P46：审查 `RoundStatement` 的完整假设、证明依赖与量词。
3. P51：评估有效常数。
4. 主线 B：先解决乘法卷积、测试函数封闭性与 Mellin 变换公式，再尝试正性。
5. 主线 C：继续区分形式对称、自伴与本质自伴，不提前声称新的谱联系。

最值得关注的是：第 2 周能否把 \(p\)-进赋值的增长从独立的数论事实，推进到第 3 周张量多重性研究可用的数学对象。

## 八、项目方的处理记录

- 三处修订已在第 2 周开工时完成：`TrackB-Week01.md` §3 观察 1、`TrackC-Week01.md` §2 问题 1、`Frobenius.md` §3（标题、表格与正文统一为「\(p\) 次幂映射」）。修订处注明「第 1 周审核修订」，保留原意的历史说明。
- 第 1 周周报 §6 中「数域 Frobenius 共轭类」原自判「部分」，与审核一致；P50、P42、P46、P51 的状态按本审核表记录。
- 审核第 3 条「P51：评估第一周的辅助素数与局部整除构造所需的有效常数」：台账 P51 是第八个月块引理 3.3 的有效常数（计划 §六）。第 2 周按台账 P51 评估，并另行记录第 1 周辅助素数构造中的有效界（`Nat.exists_prime_gt_modEq_one` 的证明是否给出显式上界），两者分开写。
