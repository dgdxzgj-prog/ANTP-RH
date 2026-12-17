# 构建与环境记录

记录时间：2026-12-17。

## 环境

| 项目 | 值 |
|---|---|
| elan | 已安装。提示有 4.5.0 可升级，本周没有执行 `elan self update` |
| Lean | `4.37.0`，`x86_64-unknown-linux-gnu`，提交 `8ace68f13a4e75a6379035dc8cb6366221ca8c1d` |
| Lake | `5.0.0-src+8ace68f` |
| 工具链文件 | `leanprover/lean4:v4.37.0` |
| Mathlib | `v4.37.0`，清单修订 `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` |
| Git | `2.47.0` |

`lake +leanprover-community/mathlib4:lean-toolchain new ATNP-RH-init math` 在临时目录生成工程，再把 `lakefile.toml`、`lean-toolchain`、`lake-manifest.json`、`.gitignore` 和 `.github` 移入现有仓库。没有嵌套第二个 `ATNP-RH/`。包名定为 `ATNP`。

## 缓存

`lake exe cache get` 的结果：

```text
Using cache from origin: (some leanprover-community/mathlib4)
No files to download
Already decompressed 9211 file(s)
```

创建工程时的 post-update 已经解开 Mathlib 缓存。`RiemannZeta.olean` 存在，本周没有从源码编译 Mathlib。

## 构建

最终命令：`lake build`。

结果：`Build completed successfully (6615 jobs)`。接受的 Lean 文件中没有 `sorry`。

第 2 周结束时再次执行 `lake build`。结果：`Build completed successfully (7497 jobs)`。`ATNP/Analysis/CompletedZeta.lean` 与 `ZetaBasics.lean` 的新增定理没有 `sorry`。工具链和 Mathlib 版本没有改。

审核补充 `classicalXi` 并加入 `ATNP/Physics/` 之后再次执行 `lake build`。结果：`Build completed successfully (7503 jobs)`。没有 `sorry`。

加入 `hermitian_spectral_theorem` 与 `ATNP/Weil/` 之后再次执行 `lake build`。结果：`Build completed successfully (7513 jobs)`。没有 `sorry`。`#print axioms` 对 `hermitian_spectral_theorem`、`WeilTestFunction.zero_of_nonpos`、`normSquareRepresentation_implies_positive` 仍是 `propext`、`Classical.choice`、`Quot.sound`。

有限网络实验由 `python3 Experiments/FiniteNetworks/compute_entropy.py` 计算。乘积态、Bell 态和 GHZ 态的熵与互信息命中 0、1、2、3 这些精确值。

第四周审核修订后再次执行 `lake build`。结果仍是 `Build completed successfully (7513 jobs)`。新增的 `tsupport_subset_positiveRay`、`diagonal_im_eq_zero`、`zeroRealFunctional_hasNormSquare`、`zeroRealFunctional_isPositive` 的 `#print axioms` 仍是三项标准公理。C3 的发表证明改为实验 3 中的精确计算；特征多项式 \(\lambda^2(\lambda^2-7\lambda+3)\) 与 \(\det(\lambda I-A)\) 在整数 \(\lambda=0,\ldots,11\) 上一致。

## 三种工作方式

本周在同一次执行里按这个顺序做完，没有改 Mathlib 源码：

1. **Plan。** 先检查 elan、Lake、Lean、Git 和磁盘，再决定把工程放进当前仓库。
2. **Ask。** 只读 `Mathlib/NumberTheory/LSeries/RiemannZeta.lean`，抄录 `riemannZeta`、`RiemannHypothesis`、`completedRiemannZeta` 和函数方程的真实名称。
3. **Agent。** 写项目文件、规则和 Lean 证明，并执行 `lake build`。证明失败时按编译器目标修改，没有引入 `sorry`。

## 公理核对

`lake env lean --stdin` 的输出：

```text
'ATNP.mathlib_RH_implies_RHStatement' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.one_half_on_criticalLine' depends on axioms: [propext, Classical.choice, Quot.sound]
```

这三项是 Lean 的标准公理。输出里没有 `sorryAx`，也没有项目自定义公理。`addition_comm` 在 `LeanBasics` 模块内是私有声明，外部 `#print axioms` 看不到它；该文件已通过 `lake build`。

## GitHub Actions（月度审核修订）

公开仓库推送后，Actions 已实际触发。状态与本机 `lake build` 分开记录。

| 运行 | SHA | 工作流 | 结论 | 说明 |
|---|---|---|---|---|
| [49992613827](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/49992613827) | `00574e4` | Create Release | failure | `Add Lean release tag` 退出码 128。`Invalid revision range 0000000..00574e4`。首次推送零哈希。不是 Lean 编译失败 |
| [49992783570](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/49992783570) | `adfb121` | Lean Action CI | failure（整体） | `leanprover/lean-action@v1` 步骤 **success**；`docgen-action` 因 GitHub Pages 未启用导致部署 404。整体未绿 |
| 其他 push 运行 | 见 Actions 页 | Lean Action CI | 进行中或未整体通过 | 不以本机成功代替 CI 成功 |

正确表述：已触发多个运行并记录 SHA；`lean-action` 步骤在 `adfb121` 上成功；整条 Lean Action CI 工作流因 Pages 未通过；Create Release 失败待单独处理。

## 持续集成文件

`lake new math` 带入了 `.github/workflows/lean_action_ci.yml`。本周没有远程仓库，没有运行 GitHub Actions。
