# 第十个月第 1 周成果审核（归档）

归档日期：2026-12-20。审核对象：提交 `4c23819`（CI [run 50610927351](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50610927351) success）中的 [`Research/WeeklyReports/Month10/Week01.md`](../Research/WeeklyReports/Month10/Week01.md)、[`Research/Definitions/Month10_SaturatedSlope.md`](../Research/Definitions/Month10_SaturatedSlope.md)、[`TrackB-Week01.md`](../Research/WeeklyReports/Month10/TrackB-Week01.md)、[`Research/MonthlyPlans/Month10.md`](../Research/MonthlyPlans/Month10.md)。以下为审核意见整理稿：保留结论、评分与要求，不是原文逐字转录。审核依据是 GitHub master 上的文档；本周没有新增 Lean 源码，审核未重新运行 Lean。

## 结论

**第十个月第 1 周：A−，通过。** B-0 九项任务达到手写证明验收标准；P62 取得独立数学进展；工程执行符合计划。无需返工现有数学成果，不新增 Lean 模块。

**B-1：有条件启动。** 先完成算术假设 \(\mathcal H\) 的精确定义和非循环性审查，再正式启动三个候选的研究。第二周禁止提前编写 Lean；没有完整数学证明，就按计划提交失败报告。

## 一、评分

| 项目 | 等级 | 结论 |
|---|---|---|
| T1–T2 定义与饱和指数 | A | 通过 |
| T3 张量积可加性 | A− | 通过 |
| T4 直和公式 | A | 通过 |
| T5 整数限制 | A | 通过 |
| T6 高度上下界 | A | 通过 |
| T7 `ArithmeticGain` 接口 | A | 通过 |
| T8 量词设计 | B+ | 通过，需明确反证含义 |
| T9 中国剩余定理基线 | A | 通过 |
| P62 Weil 正性 | A− | 有实质进展 |
| 工程与证据管理 | A | 通过 |

## 二、逐项意见摘要

- **T1–T2.** \(G(M)=[L^{\mathrm{sat}}:L]\) 成立；边界情形（行相关、零行、重复行、零秩、零列、空子式、非零最高阶子式的存在）处理完整。398 例数值是实现核对，不替代 Smith 标准形的证明。本周不形式化符合计划，不扣分。
- **T3.** 正秩时 \(\iota(M\otimes N)=\iota(M)+\iota(N)\) 成立，零秩因子须排除（报告已说明）。**建议**：正式归档时把三步分别写成引理——矩阵（含长方形）Smith 标准形、左右幺模变换、幺模矩阵的 Kronecker 积仍幺模。
- **T4.** 直和下秩加权平均，通过。
- **T5.** 保秩条件必须保留（反例 \(\mathrm{diag}(1,p)\)）；\(\iota\) 不是 Strassen 谱点、不是有理等价不变量，概念边界合理。
- **T6.** \(0\le\iota\le h+\tfrac12\log\rho\le h+\tfrac12\log n\) 成立，且 \(\rho\) 版本比原计划更紧；Sylvester–Hadamard 矩阵 \(g_2=0\) 说明上界可达。
- **T7.** \(\iota=(\log\mathrm{covol}L-\log\mathrm{covol}L^{\mathrm{sat}})/\rho\)，`charge` 取 \(\rho(h+\tfrac12\log n)\) 时 `configGain` \(=g_2\)。这只是实例化已有抽象接口，没有证明原先设想的算术超额存在。
- **T8（本次审核最重要的问题）.** 由 \(\sum_S\iota_p\le\iota\) 与 T6，\(g_2^S(M)\le g_2(M)\le0\) 对一切正秩整数矩阵成立，所以不存在无条件满足 \(g_2^S>0\) 的整数矩阵。B-1 的目标「\(\mathcal H\Rightarrow g_2^S>0\)」只在反证意义下合法，结论是 \(\neg\mathcal H\)。\(\mathcal H\) 必须是独立、精确、非平凡的数学假设，不能定义为 \(g_2^S(M)>0\)。张量幂 \(g_2(M^{\otimes s})=s\,g_2(M)\) 论证正确，但只能用于反证 \(\mathcal H\)，不能解释为发现了正增益。**裁定**：量词设计在逻辑上成立，但 B-1 的算术假设尚未建立；这不是 B-0 的失败，而是第二周须先解决的问题。
- **T9.** 中国剩余定理基线 \(g_2\to-\tfrac12\log2\) 阻止了把「多个素数同时整除」误判为突破；标量不变、张量幂不改符号、直和不制造正超额、第九月 Frobenius 族不能直接解决问题，均正确。
- **P62.** 显式 Hermitian 形式与小支撑正性定理（\(b/a\le e^{0.08}\Rightarrow W(g)\ge0.068\|g\|^2\)）可分别记录为已完成成果；报告未把它扩大为完整 Weil 正性。正定性依赖函数族线性无关，不能无条件推广。数值至 \(\ell\le0.5\) 为正不证明整个 \(\ell<\log2\) 区间。不含素数信息，不是 RH 的新证据。
- **工程.** 0 个 Lean 新模块，符合计划；冻结模块未改；外部文献未作证明前提；无 RH 声称。已有 Lean 引理的复用属于证明依据，不等于本周新定理已形式化。

## 三、启动第二周前须完成的修订（四项）

1. 在 `Month10_SaturatedSlope.md` §8 加醒目结论：\(\forall M,\ g_2^S(M)\le0\)；B-1 只能尝试证明 \(\mathcal H\) 蕴含不可能的严格正值。
2. 第二周开始时写明 \(\mathcal H\) 的完整命题、量词和独立数学依据；不能把目标结论定义为 \(\mathcal H\)。
3. 说明矩阵构造规则、参数、素数集合和尺度之间的依赖关系；不能根据需要的素数集合事后调整矩阵。
4. P62：把 Gram 正半定与线性无关时正定分别陈述，并写明 \(b/a\le e^{0.08}\) 的适用条件。

## 四、第二周方向建议

不平均分配三个候选，按数学价值排序：

| 优先级 | 候选 | 主要研究目标 |
|---|---|---|
| P0 | Artin–Hasse Hankel 矩阵 | 局部系数整性与行列式整除的联系 |
| P1 | Frobenius 扭曲 Vandermonde | 是否存在非平凡的行列式估计 |
| P2 | Kummer 二项式矩阵 | 进位结构能否给出固定规则下的局部下界 |

第九个月已有 Frobenius 精度增长的反例和高度代价分析，第二周不重复初等升幂实验。Artin–Hasse 方向的链条是「系数 → Hankel 行列式 → 局部整除 → 不可突破的高度上界」，最后一步是关键。每个候选须填写对照表：固定规则（是否不依赖事后选择的素数集合）、秩（能否证明最高阶子式非零）、局部下界、高度、超额（是否真的推出矛盾）、假设（是否独立且非循环）。

## 五、落实

四项修订与 \(\mathcal H\) 的定义见任务单 [`Research/MonthlyPlans/Month10_Week02.md`](../Research/MonthlyPlans/Month10_Week02.md) §1–§2；B-1 的手写分析见 [`Research/Definitions/Month10_B1_Excess.md`](../Research/Definitions/Month10_B1_Excess.md)。

RH 未由本项目证明。
