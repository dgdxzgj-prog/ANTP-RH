# ATNP-RH 第四个月第 3 周研发任务：强连续性与 Stone 定理准备

版本 1.0 · 2026年12月18日  
周期：2027-03-05 – 03-11（提前启动）  
依据：[`第四个月开发计划.md`](../../第四个月开发计划.md) §5 第 3 周；Week02 审核 <https://chatgpt.com/s/t_6b24d74aeec8819190b58a357314f345>（Week02 评 **A−**，通过并冻结；附第 3 周任务单）。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。**完成后停止，等待独立审核，不自动启动第 4 周。**

## 1. 目标

核心定理（审核规定的成功条件）：对**整个** \(L^2\)，无条件证明
\[
\lim_{t\to0}\|T_t\varphi-\varphi\|_2=0\quad(\varphi\in L^2(\mathbb R,du)),\qquad
\lim_{t\to0}\|U_tf-f\|_2=0\quad(f\in L^2(\mathbb R_{>0},dx/x)).
\]
Stone 部分只做准备：生成元定义域、形式生成元与自伴生成元的区分、条件接口。审核明确：本周**不**要求、也**不**宣称生成元自伴。

## 2. 任务

| 编号 | 内容 | 优先级 |
|---|---|---|
| W3-T0 | Mathlib 调研：`Lp.compMeasurePreserving_continuous`、平移连续性、\(L^2\) 稠密性、`Tendsto` 与范数收敛接口；给出准确名称、所在文件、全部假设 | P0 |
| W3-T1 | 平移群 \(T_t\) 在 \(L^2(\mathbb R,du)\) 上强连续（整个空间） | P0 |
| W3-T2 | 经 `logCoordEquiv` 搬回：缩放群 \(U_t\) 在 \(L^2(\mathbb R_{>0},dx/x)\) 上强连续（整个空间） | P0 |
| W3-T3 | 说明为什么不能直接把 Mathlib 定理用于 \(dx/x\)（核对前提，给出反例） | P1 |
| W3-T4 | Stone 准备：强连续酉群的抽象接口；生成元定义域与 `LinearPMap`；对称性；Stone 结论写成**未证** `Prop` 接口 | P1 |
| W3-T5 | Week02 审核修订：`exists_padic_addHaar` 表述（P1）、`norm_dilation` 写成 \(L^2\) 范数（P1）、`logCoordEquiv` 为何是酉的（P2）、公理审计范围限定为脚本所列声明 | P1 |
| W3-T6 | 工程：根导入、`#print axioms`、`verify_month04.sh`、CI 绑定 SHA、构建日志、周报、台账 | P0 |

## 3. 验收

- 强连续性对整个 `L2line`、`L2mult` 成立，不是只对测试函数成立；不把稠密子空间上的结论当作整个空间上的结论。
- 新模块独立编译；根模块编译；`lake build`；关键声明 `#print axioms` 只含三项标准公理。
- 不把形式表达式 \(-i\,d/du\) 宣称为自伴算子；Stone 定理不作公理。
- 不涉及阿代尔类空间上的强连续性；与 RH、Weil 正性无直接推论。
