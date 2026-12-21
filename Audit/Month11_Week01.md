# 第十一个月第一周成果审核（归档）

归档日期：2026-12-21。审核对象：提交 `662f720`（CI [run 50721396421](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50721396421) success）中的 [`Research/MonthlyPlans/Month11/Progress_Week01.md`](../Research/MonthlyPlans/Month11/Progress_Week01.md)、[`Research/External/Yoshida/Verification.md`](../Research/External/Yoshida/Verification.md)、[`StageAudit_Draft.md`](../Research/MonthlyPlans/Month11/StageAudit_Draft.md)。

## 结论

**A−，有条件通过。** 通过：Yoshida Y1–Y3 原文核查；Y4 证明地位与证据边界的识别；P62 原创性定位修正；阶段总审底稿初稿。需补正四项（见 §五），补正后启动第二周。

## 一、Yoshida 原文核查

- **Y1 归一化：通过。** 逐项对应，阿基米德项的截断极限与常数换算已处理；如实说明依赖原文式 (1.4)，属有依据的手写核对，不是从零独立建立显式公式。
- **Y2 函数空间：通过。** 原文 \(C(a)\) 为闭区间支撑，端点情形直接嵌入 \(C((\log2)/2)\subseteq K((\log2)/2)\)，消除了此前对端点周期延拓的疑虑。
- **Y3 定理陈述：通过，须保留适用范围.** 只适用于 \(k=\mathbb Q\)；只陈述这一个 \(a\)，不能随意推广到更小的 \(a\)；严格正定不等于存在一致常数 \(\mu>0\)。Theorem 2 是完备化空间上对一切 \(a\) 的非退化性与 RH 等价，二者已正确区分。
- **Y4：有条件通过.** 证明最后依赖 10×10（奇）与 200×200（偶）矩阵检验，原文没有矩阵数值、计算精度、区间运算或舍入误差控制，本项目未复现。现有证据只支持：陈述已核对、解析约化已阅读、部分标量常数已数值抽查；最后的矩阵检验仍属原文报告的计算机辅助结果。**不能写成「本项目独立验证了 Yoshida Theorem 1」。**

**P62 措辞须收紧为：** 外部文献已给出回答（Yoshida 1992，Theorem 1 陈述及适用范围已核对；证明最后的有限维矩阵检验缺乏原文数值及误差控制，本项目未复现，因此未完成独立验证）。

## 二、P62 原创性定位

认可「本项目定理 3.2 与 Yoshida Lemma 2 机制相同，独立部分只是显式常数」的修正。定位：小支撑 Weil 正性机制——已有 Yoshida 先例；支撑比 2 的固定窗口——Yoshida Theorem 1 已给出外部结果；\(\ell\le0.085\) 的显式范围、\(\ell\le0.08\) 时的 0.068 下界——项目独立的定量结果；RH 证明价值——尚未建立。同意权重降到 10% 以下，不扩展窗口，不复现 200×200 矩阵；**不删除 P62 的研究记录**。

## 三、阶段总审底稿

框架通过（按路线五栏）。值得保留的约束性判断：Bost–Connes 配分函数等于 \(\zeta(\beta)\) 不意味着谱含零点信息；\(\sqrt{\log m}\) 障碍不能通过改名消除；饱和斜率与外部价格单调方向不同；Frobenius–Dwork 方向没有不可被初等性质替代的核心定理；P62 不含素数信息。尚缺四项：第三至第六个月 `文件 :: 声明` 清单不完整；CMP、PE、TS、LD、GB、DP 未逐条映射；部分模块只列代表性声明；五项特别检查未补齐。**第一周可认定底稿完成，不能认定阶段总审完成。**

## 四、A4 的选择：PE-4 须拆分

同意 PE-4 作为 A4 首选，但须改变验收命题。第八个月的命题 E′、S 仍有条件：依赖 H1(\(\mathbb Q\))（外部 Gaussian 显式公式实例，未独立核验）；从 `Smoothed` 到 `BandExcess` 还需外部 `RoundStatement`；之后到频繁超额的衔接未完成。外部 PE-4 的结构是「有限族 Gaussian 显式公式 ⇒ 加权超额 ⇒ 存在一族正则伸缩区间」，前提含留数条件、共轭对称、实极点留数和为零，结论涉及 \(\forall^\infty J\)、每个 \(q\)、某个正则 \(\mathcal H\) 的量词。A4 改为：

- **PE-4a**：给定非临界零点，能否从 Gaussian 显式公式推出某个有限零点集贡献在一族伸缩区间上的正下界？
- **PE-4b**：能否独立证明 E′、S 所需的 H1(\(\mathbb Q\))，或明确指出仍依赖哪些外部输入？
- **PE-4c**：能否从光滑超额得到基本域上的 `BandExcess`，并明确 `RoundStatement` 的独立证明缺口？

不建议把整个 PE-4 作为一个月内必须独立完成的定理。

## 五、补正项

1. P62 状态措辞进一步区分文献结论与独立验证。
2. 阶段总审补全路线与 Lean 声明清单（第二周）。
3. 第一周交付物补充 Git/CI 证据（提交、CI run、`Verification.md` 与 `StageAudit_Draft.md` 版本、PDF 忽略规则与未提交证据）。
4. A4 由笼统 PE-4 改为 PE-4a、PE-4b、PE-4c。

目录由 `Yoshida1992/` 改为 `Yoshida/` 合理，无需返工。

## 六、第二周启动条件（审核建议）

| 决策项 | 建议 |
|---|---|
| P62 是否关闭 | 原则上同意，保留历史成果与文献核查记录 |
| P62 权重 | 降至 10% 以下 |
| A4 | PE-4，拆为 PE-4a–c |
| 阶段总审 | 继续补全，不提前宣布完成 |
| 新路线 | 暂不启动，等待第二周 Gate |
| Lean | 暂不新增 |

**数学判断.** 本项目已有条件化的「零点 ⇒ 素数超额」推导框架，但未独立打通。第二周要查明：非临界零点 ⇒ 可验证的素数超额 ⇒ 可用于比较定理的算术对象，这条链中哪一步已成立、哪一步仍依赖外部结果。

RH 未由 ANTP-RH 项目证明。

## 七、补正落实（2026-12-21）

| 项 | 落实位置 |
|---|---|
| 1 P62 措辞 | `Research/OpenProblems.md` P62；`Verification.md` §0；`Progress_Week01.md` §2 审核后修订；`PROJECT_STATUS.md` |
| 2 阶段总审 | 第二周任务 W2-5，交付 `StageAudit.md` |
| 3 Git/CI 证据 | `Progress_Week01.md` §6 |
| 4 A4 拆分 | `Research/MonthlyPlans/Month11.md` V1.1 修订记录；第二周任务单 `Research/MonthlyPlans/Month11/Week02_Tasks.md` |
