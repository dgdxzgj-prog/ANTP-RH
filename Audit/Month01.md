# 第一个月验收

日期：2026-12-17。对照 `第一个月开发计划.md` 第 7 节。没有证据的行不标通过。黎曼猜想没有被证明。第一周等级保持 **B**。

## 验收表

| 项目 | 最低标准 | 证据 | 结论 |
|---|---|---|---|
| 工程环境 | Cursor、Lean、Mathlib 能检索、编辑并 `lake build` | `Audit/Verification.md`。最终 `Build completed successfully (7513 jobs)` | 达到 |
| 工程管理 | Git 有初始提交和每日研究记录 | `RESEARCH_LOG.md` 有记录。初始提交 `00574e4` 已推送到 `https://github.com/dgdxzgj-prog/ANTP-RH`（公开）。本机全局作者身份仍未写入 `git config` | 达到 |
| RH 定义 | 标准 zeta 上的 RH 命题，且未把 RH 当作定理 | `ATNP/Basic/RHStatement.lean`，`RHStatement` 的类型是 `Prop` | 达到 |
| 复分析 | 完成函数和零点的基础定义，依赖已列出 | `ATNP/Analysis/`，`Research/ProofDependencies.md` | 达到 |
| Hilbert 空间 | 基本结构与有限维性质已证明 | `ATNP/Physics/HilbertSpace.lean`，含 `hermitian_spectral_theorem` | 达到 |
| 自伴算子 | 自伴性的定义、有限维定理和 Stone 条件已分开 | `UnitaryFlow.lean` 是正向酉群。Stone 定理记为 P8，未形式化 | 达到「分开」这一条。Stone 定理本身未达到 |
| Weil 二次型 | 精确定义及形式化接口；正性未标成已证明 | 测试函数、`mellin` 积分核和实值泛函接口已编译。半双线性法则已单独写出，但只有零形式。完整显式公式的符号、归一化、素数项、Archimedean 项和收敛仍缺。`IsPositive` 对 Weil 型未证明，等级 D | 部分达到 |
| 张量网络 | 至少一个有限维实验模型 | `Experiments/FiniteNetworks/` 有三个实验。C3、C4 有精确反例。这些实验不映射到 Weil 二次型 | 达到。范围限于 \(S=\{2,3,5\}\) 的 8 维模型 |
| 研究审计 | 本月关键定义和定理完成 A–E 审查；现有证明的结构笔记已写 | 本文件、各周周报、`ResearchRoadmap.md`。外部 RH 证明只读了结构，没有编译 | 本仓库定理已分级。外部证明审计未完成 |
| 研究报告 | 月度报告含已证明结果、猜想、缺口和反例 | 周报、`Conjectures.md`、`OpenProblems.md`、实验 3 的反例 | 达到 |

主分支上没有接受带 `sorry` 的证明，也没有与黎曼猜想等价的公理。关键词检索不能代替传递闭包；本月新增定理的 `#print axioms` 只有 `propext`、`Classical.choice`、`Quot.sound`。

## 各周等级

| 周 | 等级 | 说明 |
|---|---|---|
| 第 1 周 | B | 验收时的等级，不因后续工作改写 |
| 第 2 周 | 有条件通过后再补 `classicalXi` | 逐点 `xi` 与整函数在 `s=0`、`s=1` 已分开 |
| 第 3 周 | B | 有限维谱定理 A；Berry–Keating B；Stone D |
| 第 4 周 | B | 审核后的分项：测试函数与 `testMellin` 定义 A；实值泛函接口 A；半双线性 Weil 实例、显式公式、正性、\(\mathcal V\)、测试函数非空均为 D；实验 1、2 为实验记录 A；C3、C4 为 E，且只否定各自的全称命题 |

## 已证明

临界带表述与 Mathlib `RiemannHypothesis` 等价。开临界带上的 zeta 与 `xi` 函数方程、零点对应、`classicalXi` 的整性与无侧条件函数方程、有限维 Hermitian 谱定理、有限维 \(U(t)=\exp(-itH)\) 的酉性与范数连续，都已编译。另有一条条件引理：若实值泛函对全部测试函数都等于同一个映射的范数平方，则该泛函非负。零泛函满足这条假设。公理是 `propext`、`Classical.choice`、`Quot.sound`。

## 猜想与缺口

C0、C1 未证明。C2 的等级是 D：\(Q_W\) 尚未封闭。C3、C4 的等级是 E，反例的量词范围写在实验 2 和实验 3。P6 Weil 公式、P7 临界线上的实值性、P8 Stone、P9 Berry–Keating 的本质自伴，仍然开放。`WeilTestFunction` 的非空、非零、指定支集和拓扑四层都未证明。GitHub Actions 有工作流文件，没有运行记录，状态是未验收。

## 反例

- 逐点 `xi` 在 `s=0` 和 `s=1` 不等于 `classicalXi`。
- C4：Bell 态上 \(S(\mathcal H_2)=1>0=S(\mathcal H_2\otimes\mathcal H_3)\)。否定的是该 8 维空间上「子系统越大熵越大」这个全称命题。
- C3：Bell 态的互信息和为 2、只有一条边；去掉 \(|111\rangle\) 的等权叠加有三条边，互信息和 \(3S\) 满足 \(S<2/3\)。证明见实验 3，使用 \(\ln 2<1\) 和特征多项式的整数核对。否定的是该空间上「边集真包含则互信息和严格增大」这个全称命题。

这些反例都不涉及黎曼猜想本身的真伪。有限网络实验也不被当作 Weil 正性的证据。

## 第四周审核后的分项

审核链接：<https://chatgpt.com/s/t_6b237d803a188191b532796e05bdf59f>。审核结论是第四周整体 **B**。月度表按这次源码修订后的证据填写。

| 项目 | 等级 |
|---|---|
| `WeilTestFunction` 与 `zero_of_nonpos` | A |
| `testMellin` 作为积分定义 | A。解析性质为 D |
| `RealFunctional` | A，作为接口 |
| `HermitianSesquilinearForm` 的 Weil 实例 | D。零形式为 A |
| Weil 显式公式、Weil 正性、\(\mathcal V\) | D |
| 测试函数非空及其余三层 | D |
| 实验 1、2 | A，作为该模型的计算记录 |
| C3、C4 | E |
| 第四周整体 | B |
