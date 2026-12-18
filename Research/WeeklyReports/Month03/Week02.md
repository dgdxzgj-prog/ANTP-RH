# Month 03 · Week 02

状态：复审 <https://chatgpt.com/s/t_6b249346cf808191953854818abbf2c1> 评 **B+（有条件通过）**：数学各项 A（条件定理按条件定理计），`ZeroSumWeightedAbsConv` / `MultiplicityZeroSum` 确认已修复。复审仍列的 P0（根模块导入）经用户确认为误会，不再处理（`ATNP.lean` 第 13–14 行）。复审新增的 P1「正 / 负虚部计数桥接」已在 Week 03 完成（`nontrivialZeroCountingBound_of_positive`，见 `Week03.md` 第二节）。  
初审 <https://chatgpt.com/s/t_6b248db21b5c8191ad92e442ca3996c1> 曾暂定 **B**，下文的修订记录保留。  
实际执行日期：2026-12-18（计划窗口 2027-01-27–02-02，提前启动）。  
依据：[`第三个月开发计划.md`](../../../第三个月开发计划.md) §4 第 2 周；Week01 审核 <https://chatgpt.com/s/t_6b2487b5fd0481919238c94db53283f3> 第五节。  
黎曼猜想没有被证明。Weil 正性没有被证明。**无条件**的无限零点和绝对收敛没有被证明：它依赖一个尚未形式化的计数假设。

## 审核修订（P0 源码一致性）

审核描述的 `ATNP.lean`（没有 `ZeroSumConvergence` 导入）和 `ZeroSum.lean`（没有 `ZeroSumWeightedAbsConv` / `MultiplicityZeroSum`）与提交 `8ba4ac8` 一致，与审核时的 `master`（`dc71c62`）不一致。查证结果：

| 检查 | 在 `dc71c62` 上的结果 |
|---|---|
| `git show dc71c62:ATNP.lean` | 第 13 行 `import ATNP.Weil.ZeroSum`，第 14 行 `import ATNP.Weil.ZeroSumConvergence` |
| `raw.githubusercontent.com/.../master/ATNP.lean`（2026-12-18 01:40 UTC 读取） | 同上，第 13–14 行 |
| `git grep "def ZeroSumWeightedAbsConv\|structure MultiplicityZeroSum" dc71c62` | `ATNP/Weil/ZeroSum.lean:220`、`:281` |
| 循环依赖 | 无：`ZeroSumConvergence` → `ZeroSum` → `QuadraticForm` → `MellinTransform`，单向 |

因此 P0-1、P0-2 不是源码缺失，而是审核读到了 `8ba4ac8` 的缓存快照。类型没有丢失，所以**没有**新增或改写定义。审核要求的语义也已核对：

- `ZeroSumWeightedAbsConv G zeros weight := Summable fun ρ : zeros => (weight ρ.val : ℝ) * ‖zeroPairTerm G ρ.val‖`，与审核给出的表达式逐字一致。
- `MultiplicityZeroSum` 的字段为 `g`（测试函数）、`G`（默认 `testMellin g`）、`zeros`、`weight`、`weightedAbsConv`，权重被保留，`sum` 是带权的 `tsum`。

为避免再次出现快照不一致，本次修订新增两项**独立于周报**的证据：

1. **仓库内验证脚本** `scripts/verify_month03.sh`：先打印所检查的 commit，再检查根导入、类型定义、无 `sorry`/`axiom`，然后 `lake build`、`lake env lean ATNP.lean`，最后用 `scripts/Month03Axioms.lean` 检查 17 个声明的公理，任何一项不符即失败。
2. **CI**：`.github/workflows/lean_action_ci.yml` 在 `lean-action` 构建后运行同一脚本，在 GitHub 的干净 runner 上执行。原来的 `docgen-action` 已移除：仓库没有启用 GitHub Pages，它的部署步骤每次都报 404，使整次运行显示失败，掩盖了 Lean 构建步骤其实成功（例如 `8ba4ac8` 的运行 [50027203435](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50027203435) 中 `lean-action` 一步为 ✓）。

建议复审时用带 SHA 的固定链接读取源码，例如 `https://github.com/dgdxzgj-prog/ANTP-RH/blob/<commit>/ATNP.lean`，不要用 `master` 链接，以免读到缓存。

### 干净构建

| 方式 | 结果 | 边界 |
|---|---|---|
| 全新 `git clone` 到 `/tmp/antp-clean`，`checkout dc71c62`，无 `.lake/build` | `lake build` 成功，7529 个作业（约 35 秒）；`lake env lean ATNP.lean` 成功 | 本项目所有模块从零编译；Mathlib 依赖的 `.olean` 以硬链接复用本机已构建的 `v4.37.0` 产物，**没有**重新编译 Mathlib |
| 本机工作区 `scripts/verify_month03.sh` | 全部通过；17 个声明均只依赖 `propext`、`Classical.choice`、`Quot.sound` | 增量构建 |
| GitHub Actions（新工作流） | 见修订提交对应的运行 | Mathlib 由 runner 按 manifest 拉取，最独立 |

## 主题

计数增长 + Mellin 垂直快速衰减，推出带重数零点和绝对收敛。审核要求分两层做：

1. 抽象定理（不涉及 zeta，不依赖 RH）。
2. 把第二月的 Mellin 一致衰减接进来；**两个**配对因子都要受控。

## 审核评分（t_6b248db2…）

| 项目 | 审核评级 |
|---|---|
| 抽象加权计数定理 / 单位壳层证明 / Mellin 一致衰减 / 配对项双因子控制 | A |
| 条件零点和绝对收敛 | A（条件定理） |
| 无条件计数界 | D（未形式化） |
| 根模块导入、类型依赖链 | D（审核所见快照）→ 本次已给出 `dc71c62` 上的反证与脚本 / CI 证据，待复审 |
| 构建记录与 master 一致性 | C（待复验）→ 同上 |

## 第一层：抽象定理 — A

文件 `ATNP/Weil/ZeroSumConvergence.lean`（代码提交 `81562bb`，此后 Lean 源码未再改动；行号对 `dc71c62` 同样成立）。

| 对象 | 行 | 含义 |
|---|---|---|
| `WeightedCountingBound Z w C d` | 45 | 任意落在 \(\lvert\operatorname{Im}\rho\rvert\le n\) 内的有限片，总权重 \(\le C(n+1)^d\) |
| `RapidDecayOn Z F K m` | 50 | \(\lVert F\rho\rVert\,(1+\lvert\operatorname{Im}\rho\rvert)^m\le K\) |
| `weightedSummable_of_countingBound_of_decay` | 89 | 取 \(m=d+2\) 时，\(\sum_{\rho\in Z} w(\rho)\lVert F\rho\rVert<\infty\) |
| `ZeroSumWeightedAbsConv.of_countingBound_of_decay` | 149 | 同一结论，用零点和的术语表述 |
| `WeightedCountingBound.of_finite` | 158 | 有限集满足 0 次计数界（健全性检查） |

证明按单位壳层 \(n\le\lvert\operatorname{Im}\rho\rvert<n+1\) 分组。每层权重 \(\le C(n+2)^d\le 2^dC(n+1)^d\)，每项 \(\le K(n+1)^{-(d+2)}\)，所以每层贡献 \(\le 2^dCK/(n+1)^2\)。对任意有限子集的部分和一致有界，再由 `summable_of_sum_le` 得到可和。

计数界写在**有限片**上，所以不需要先证明高度切片有限。整个论证不涉及零点实部，与 RH 无关。

## 第二层：Mellin 接入 — A

| 对象 | 行 | 含义 |
|---|---|---|
| `mellin_bound_rescale` | 180 | 把第二月的 \(C(1+\lvert t/2\pi\rvert^m)^{-1}\) 换成 \((1+\lvert t\rvert)^m\) 权：常数乘 \(2^m(2\pi)^m\) |
| `rapidDecayOn_zeroPairTerm_testMellin` | 209 | 若 \(Z\) 中各点实部都在 \([0,1]\)，配对项 \(G(\rho)\overline{G(1-\overline\rho)}\) 对任意阶 \(m\) 满足 `RapidDecayOn` |

审核提醒的细节在这里处理：\(\rho\) 与 \(1-\overline\rho\) 的虚部相同，实部分别是 \(\operatorname{Re}\rho\) 和 \(1-\operatorname{Re}\rho\)，都落在 \([0,1]\)。因此 `exists_uniform_vertical_decay_bound g 0 1 m` 对两个因子都适用：第一个因子给出 \(m\) 阶衰减，第二个因子由同一常数 \(C\) 一致有界。没有把单个因子的衰减当作整个配对项的收敛。

## 条件 zeta 桥接 — B（条件定理）

| 对象 | 行 | 状态 |
|---|---|---|
| `nontrivialZeroSet` | 245 | \(\{\rho \mid \texttt{NontrivialZero}\ \rho\}\) |
| `NontrivialZeroCountingBound C d` | 254 | **假设**：以 `zeroMultiplicity` 为权的多项式计数界。**未证明** |
| `nontrivialZeroSum_weightedAbsConv_of_countingBound` | 260 | 在该假设下，对任意 Weil 测试函数，带重数配对和绝对收敛 |
| `nontrivialMultiplicityZeroSum` | 269 | 在同一假设下构造的 `MultiplicityZeroSum`（全体非平凡零点，带重数） |

经典 Riemann–von Mangoldt 公式 \(N(T)=\frac{T}{2\pi}\log\frac{T}{2\pi}-\frac{T}{2\pi}+O(\log T)\) 不依赖 RH，可推出取 \(d=2\) 的计数界。这一推导**没有**在本仓库或 Mathlib `v4.37.0` 中形式化。所以条件定理不能当作无条件定理引用。

## 数学边界（不变）

- 抽象定理“计数增长 + 快速衰减 ⇒ 绝对收敛”不依赖 RH。
- 非平凡零点带重数绝对收敛依赖 `NontrivialZeroCountingBound`；Riemann–von Mangoldt 公式及其到该假设的推导都未形式化。
- 条件绝对收敛**不等于**经典 Weil 显式公式的零点项已经建立。
- RH 没有被证明；Weil 正性没有被证明；经典显式公式没有完整形式化。

## 未完成与下一步

| 项目 | 状态 |
|---|---|
| \(N(T)=O(T\log T)\) 或任意多项式计数界的形式化 | 未做（M3-3：B/D） |
| 用截断极限表达无限和（`tendsto` 接口） | 未做；Week 03/04 视需要补 |
| 共轭 / 函数方程配对下和的重排 | 绝对收敛已保证可重排；共轭对称与重数不变已在 Week 03 证明（`ZeroSymmetry.lean`） |

## 构建与公理

- 干净克隆 `dc71c62`：`lake build` 成功（7529 个作业），`lake env lean ATNP.lean` 成功。
- `scripts/verify_month03.sh`：`#print axioms` 覆盖 Week 01–02 共 17 个声明，只依赖 `propext`、`Classical.choice`、`Quot.sound`。无 `sorryAx`，无新增 axiom。计数假设以定理**参数**形式出现，不是 axiom。
- 本修订提交只改文档、脚本和 CI，不改 `ATNP/` 下的 Lean 源码。

日志：`Audit/logs/month03_week02_build_axioms.md`。
