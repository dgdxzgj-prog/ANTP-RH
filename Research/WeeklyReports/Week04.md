# Week 04

状态：第 4 周计划中的定义、接口、有限实验和反例搜索已完成。Weil 正性没有被证明。  
任务：Weil 二次型与有限素数张量网络。  
日期：2026-12-17（实际执行日；对照计划中的 Day 22–30 任务清单，不是日历上的 2027-01-11–01-19）。  
第一周验收仍是 **B**。第 3 周整周仍是 **B**。黎曼猜想没有被证明。

## 日表

| 计划日 | 结果 | 证据 |
|---|---|---|
| 22 测试函数与变换 | 完成。空间是 Mathlib `TestFunction` 在 `(0, ∞)` 上的 \(C^\infty\) 复值函数，变换是 `mellin` | `Research/Definitions.md`，`ATNP/Weil/TestFunctions.lean` |
| 23 素数项、零点项、收敛 | 完成登记。函数空间和 Mellin 约定为已核对；零点求和、素数项、Archimedean 项、极点项、收敛为仍缺条件 | `Research/WeilExplicitFormula.md` |
| 24 三个 Lean 接口 | 完成。`lake build` 成功。正性只作为 `IsPositive`，没有证明，没有 `sorry` | `ATNP/Weil/` |
| 25 \(\mathcal D\)、\(\mathcal V\) | \(\mathcal D\) 取 `WeilTestFunction`。存在性、连续性和完备化未证明，记为 C2 | `Conjectures.md` |
| 26 有限近似与反例 | 完成。搜索范围是 255 个等权叠加。C3 找到反例 | `Experiment03.md`，账本 |
| 27 实验 1 | 完成。\(S=\{2,3,5\}\)，维数 8，乘积态熵为 0 | `Experiment01.md` |
| 28 实验 2 | 完成。Bell 态单点熵 1、1、0，联合熵 0，互信息 2 | `Experiment02.md` |
| 29 实验 3 | 完成。C3、C4 被反例否定，与 Weil 型分开存放 | `Experiment03.md`，`Conjectures.md` |
| 30 月报 | 完成阶段性月报。当时 Git 尚未提交；其后已推送，见文末修订 | `Audit/Month01.md` |

## 已编译的接口

| 名称 | 内容 | 等级 |
|---|---|---|
| `WeilTestFunction` | Mathlib 测试函数在 `(0, ∞)` 上的别名。载体是 `ℝ → ℂ` | A，作为定义 |
| `WeilTestFunction.zero_of_nonpos` | \((-\infty,0]\) 上的零延拓 | A |
| `testMellin` | 调用 `mellin`。收敛、全纯、反演和像空间未证明 | A，作为定义 |
| `RealFunctional` / `TestQuadraticForm` | `WeilTestFunction → ℝ`。类型本身不是二次型 | A，作为接口 |
| `HermitianSesquilinearForm` | 半双线性法则。已构造零形式。Weil 对角未构造 | 接口 A；Weil 实例 D |
| `IsPositive` | `∀ g, 0 ≤ Q g` | 对 Weil 型为 D。零泛函为 A，且是平凡的 |
| `normSquareRepresentation_implies_positive` | 同一个 `V` 对全部 `g` 给出一次范数平方，则泛函非负 | A |
| `HasNormSquareRepresentation` | 存在这样一个 `V` | 零泛函为 A；Weil 型为 D |
| 类型非空（零元素）与典范 LF 拓扑实例 | 已记录；不等于非零测试函数 | A |
| 非零测试函数、指定支集非零、完备化与连续性 | 未证明 | D |

`#print axioms` 对 `zero_of_nonpos`、`tsupport_subset_positiveRay`、`diagonal_im_eq_zero`、`normSquareRepresentation_implies_positive`、`zeroRealFunctional_hasNormSquare`、`zeroRealFunctional_isPositive` 的结果都是 `propext`、`Classical.choice`、`Quot.sound`。

## 审核补充

外部审核见 <https://chatgpt.com/s/t_6b237d803a188191b532796e05bdf59f>。审核把整周定为 **B**。随后按源码做了这些修订：

- `zero_of_nonpos` 写明载体是 `ℝ`，非正实轴上的 0 来自 `TestFunction.zero_on_compl`。
- `TestQuadraticForm` 改记为实值泛函。二次性由 `HermitianSesquilinearForm` 单独记录，并证明对角元的虚部为 0。零形式已构造，避免把未实现的 Weil 型说成这个结构。
- `NormSquareRepresentation.agrees` 的量词是 `∀ g`。右边是 `‖V g‖²`，用 `sq_nonneg` 得到非负。没有减项，也没有级数。零泛函拥有零表示。
- C3 的发表反例改为 Bell 态与七个基向量的等权叠加，互信息和严格小于 2 的证明使用 \(\ln 2<1\) 与特征多项式的整数核对。255 个状态的浮点扫描只保留为搜索记录。
- C3、C4 的 **E** 只否定各自写明的全称命题。
- Weil 显式公式、Weil 正性、\(\mathcal V\) 的存在从原来的笼统 **B** 改为 **D**。整周仍是 **B**：测试函数、Mellin 接口、实值泛函和有限实验之间的边界已经立住。
- 有限张量网络不作为 Weil 正性或黎曼猜想的证据。

## 等级

整周 **B**。显式公式、正性和 \(\mathcal V\) 为 **D**。C3、C4 为 **E**。第一周验收仍是 **B**。

## 构建

审核修订后 `lake build`：`Build completed successfully (7513 jobs)`。工具链仍是 Lean `v4.37.0`，Mathlib `v4.37.0`。

## 后续修订（Git 与月度审核）

写作本周报时，Git 初始提交尚未执行。其后已推送到公开仓库 `https://github.com/dgdxzgj-prog/ANTP-RH`，初始提交为 `00574e4`。本段用于消除与 `RESEARCH_LOG.md` 的表面矛盾：周报正文中「没有提交 Git」只描述写作当时的状态。

月度审核 <https://chatgpt.com/s/t_6b2386cde3f4819188d55be2e5df470a> 要求：本周任务完成不等于日历 Day 30 已到。`Audit/Month01.md` 现记为提前完成的阶段性验收。GitHub Actions 已触发；Lean Action CI 尚未成功验收；Create Release 在首次推送时因零哈希修订范围失败（退出码 128），不是 Lean 编译失败。
