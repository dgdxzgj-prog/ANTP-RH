# 研究路线笔记

第 1 周没有开始 A 轨的源码阅读。入口是 Mathlib `RiemannHypothesis` 文档中的 `leanprover-community/riemann-hypothesis`。

## 第 2 周结构笔记

核对日期：2026-12-17。只读了 GitHub 上的 README、`ATTRIBUTION.md` 开头、`CONTENTS.md` 开头、`AGENTS.md`、`src/Statements.lean` 开头、`src/Lib/Analytic/ZeroSymmetry.lean` 开头，以及递归文件树。没有克隆仓库，没有运行 `lake build`，没有运行该仓库的比较器。因此下面的「声称证明」是仓库自述，不是本项目验证过的定理。

### 仓库自述覆盖了什么

https://github.com/leanprover-community/riemann-hypothesis

README 写明：这是社区整理后的可读版本，基于 https://github.com/lsernau/grh-lean 的 `grh/` 在提交 `72fead102f663d5c7a407964a13dc0cf9d977207` 的副本。`original` 分支保存 2026-11-20 从 https://alpo.ge/remark.pdf 取回的首个公开文本。`alpoge` 分支是社区清理那一版的早期进度。

README 称 `src/Main.lean` 证明：

| 名称 | README 中的含义 |
|---|---|
| `riemannHypothesis` | Mathlib 的 `RiemannHypothesis` |
| `riemannZeta_eq_zero_re` | 同一陈述，不引用 Mathlib 的定义名 |
| `LFunction_ne_zero_of_half_lt_re` | Dirichlet \(L(\chi,s)\) 在 \(\operatorname{Re}s>1/2\) 非零，平凡特征在 \(s=1\) 除外 |
| `LFunction_eq_zero_re` | 临界带中的 Dirichlet \(L\) 零点实部为 \(1/2\) |
| `LFunction_eq_zero_re_of_isPrimitive` | 上一条对本原特征的特例 |

`src/Statements.lean` 只 `public import Mathlib`，写出这些命题。`Challenge.lean` 用 `sorry` 占位。README 称比较器检查 `Main.lean` 证明的正是这些陈述，且公理只有 `propext`、`Quot.sound`、`Classical.choice`。比较器没有在本仓库运行。

目录按 README 与文件树：

- `src/Lib`：README 称为文献中已知、Mathlib 尚缺的背景。其中有 adelic、Weil 表示、theta、迹公式、志村簇、p 进 Hodge、类域论等文件。
- `src/New`：论证本身。`CONTENTS.md` 把主不等式放在 `New/Reduction/MainInequality.lean`，半平面形式放在 `New/Reduction/OneSidedBound.lean`。
- `src/Lib/Analytic/ZeroSymmetry.lean` 的文件头实际是 Dirichlet 特征与本原诱导，不是本项目的 \(\xi(s)=\xi(1-s)\)。

`comparator/` 另以 google-deepmind/formal-conjectures 中的 RH 与 GRH 陈述为对照。那是陈述库。本周没有读它的证明。

### 本项目直接复用什么

只复用 Mathlib `v4.37.0` 里已经在本仓库编译通过的对象：

- `riemannZeta`、`completedRiemannZeta`、`completedRiemannZeta₀`
- `completedRiemannZeta_one_sub`、`completedRiemannZeta₀_one_sub`、`riemannZeta_one_sub`
- `Gammaℝ`、`riemannZeta_def_of_ne_zero`
- `riemannZeta_ne_zero_of_one_le_re`、`riemannZeta_eq_zero_iff_of_re_nonpos`
- `zeta_eq_tsum_one_div_nat_cpow`、`differentiableAt_riemannZeta`

`riemannZetaZeros` 只登记在依赖表里，本周的 Lean 文件没有 import `ZetaZeros.lean`。

不 import 上述社区仓库，也不把其中的 `riemannHypothesis` 写入本项目账本。

### 本项目仍要自己做的

- 把 \(\xi\)、\(\Xi\) 定义成研发方案中的规范化，并只在 Mathlib 假设足够的地方证明函数方程和零点对应。这一部分已在 `ATNP/Analysis/CompletedZeta.lean` 完成。
- \(\xi\) 作为整函数在 `s = 0`、`s = 1`、`s = -2n` 的值。未做。
- Weil 显式公式。未做，见 `Research/ProofDependencies.md`。
- 第 3 周的 Hilbert 空间与自伴算子。未开始。
- 上面那个证明的逐行审计。未做。

### OpenAI 文本

公开仓库检索能看到第三方检查或转写，例如 `mrubinst/openai-erh-lean-check`、`LUOLINGc325/quasi-rh-lean`、`DrMurphyIsIn/qrh-debruijn-newman`。它们指向 OpenAI 的扩展黎曼猜想或拟黎曼猜想 Lean 文本，并明确不是本项目这条 RH 证明。本周没有取得 `openai/math` 的源码，也没有编译这些仓库。结论记为未能核对，不采用。它们与 `leanprover-community/riemann-hypothesis` 不是同一个证明。
