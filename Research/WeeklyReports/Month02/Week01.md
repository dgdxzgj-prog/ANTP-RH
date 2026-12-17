# Month 02 · Week 01

状态：第 1 周 P0 任务——非零 Weil 测试函数构造——已完成。  
日期：2026-12-17（实际执行；对照计划窗口 2026-12-21–12-27）。  
第一月验收仍冻结为 **B**。黎曼猜想没有被证明。Weil 正性没有被证明。`testMellinConvergent` 仍未证明。

## Mathlib 检索

| 名称 | 结果 | 用途 |
|---|---|---|
| `ContDiffBump` | 找到 | `Analysis/Calculus/BumpFunction/Basic.lean` |
| `ContDiffBump.hasCompactSupport` | 找到（需有限维） | 实直线上成立 |
| `ContDiffBump.contDiff` | 找到 | 任意 `n : ℕ∞`，含 `⊤` |
| `exists_contDiff_tsupport_subset` | 找到 | 备选构造；本周用显式 bump |
| `Complex.ofRealCLM` | 找到 | 实 bump 复值化 |
| `HasCompactSupport.comp_left` | 找到 | 复值化保持紧支 |
| `tsupport_comp_subset` | 找到 | 支集包含关系 |
| `TestFunction` 结构体 | 找到 | 直接组装 `toFun` / `contDiff'` / `hasCompactSupport'` / `tsupport_subset'` |

## 构造

中心在 `1` 的实 bump：

\[
\texttt{standardRealBump}:\quad r_{\mathrm{in}}=\tfrac12,\quad r_{\mathrm{out}}=\tfrac34.
\]

拓扑支集是闭球 \([1/4,7/4]\subset(0,\infty)\)。复值化

\[
\texttt{standardComplexBump}=\texttt{Complex.ofRealCLM}\circ\texttt{standardRealBump}
\]

装入 `nonzeroWeilTestFunction : WeilTestFunction`。

## 已证明定理

| 定理 | 结论 | 等级 |
|---|---|---|
| `standardRealBump_one` | bump 在 `1` 处等于 `1` | A |
| `standardComplexBump_contDiff` | 复值 bump 为 `C^∞` | A |
| `standardComplexBump_hasCompactSupport` | 紧支 | A |
| `nonzeroWeilTestFunction_one` | 测试函数在 `1` 处为 `1` | A |
| `nonzeroWeilTestFunction_ne_zero` | 该测试函数不是零 | A |
| `exists_pos_ne_zero_nonzeroWeilTestFunction` | 存在 \(x>0\) 使 \(g(x)\ne 0\) | A |
| `nonzeroWeilTestFunction_tsupport_subset_Icc` | 支集 ⊆ `[1/4, 7/4]` | A |
| `nonzeroWeilTestFunction_tsupport_away_from_zero` | 支集上每点 ≥ `1/4` | A |
| `exists_nonzero_WeilTestFunction` | 存在非零 Weil 测试函数 | A |

`#print axioms` 均为 `propext`、`Classical.choice`、`Quot.sound`。无 `sorry`。

## 与类型非空的区别

| 陈述 | 状态 |
|---|---|
| `WeilTestFunction.nonempty`（零元素） | 第一月已证，A |
| `exists_nonzero_WeilTestFunction` | 本周已证，A |
| 任意指定紧集上的非零构造（一般存在性） | 仍开放；本周只给一个显式例子 |
| 完备化 / LF 拓扑上的连续性 | 仍为 D |
| `testMellinConvergent` | 仍未证明，留给第 2 周 |

## 构建

`lake build`：`Build completed successfully (7513 jobs)`。

## 等级

本周非零测试函数构造：**A**。整周目标达到。不把本周成果写成 Mellin 收敛或 Weil 正性。
