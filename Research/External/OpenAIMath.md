# 外部参考审计：`openai/math`（第七个月支线 X）

版本：Week 01（2026-12-19）。**本文件中对外部工作的一切陈述均为「外部声称，本项目未复核」**，除非明确写明「本项目已核对」且只指可机械核对的事实（文件、名称、导入关系）。本项目没有复核其论文的数学论证；不复制其 Lean 代码或定理进入 `ATNP/`；其工具链（Lean `v4.34.1`、Mathlib `d13f23b7`）与本项目（`v4.37.0`）不同，不能导入。

只读副本：`/tmp/openai-math-probe`（`openai/math` 提交 `d8a83e95f2784780115951f4e26343f0de305676`，2026-12-14）、`/tmp/erh-check-probe`（`mrubinst/openai-erh-lean-check` 提交 `d6688059aef3c856f3b6b372d318e895600049f2`）。不进入本仓库。

本项目的立场不变：**本项目自身不声称证明 RH**；前六个月的边界声明全部保留；警告「\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息」保留。

## X1. 从 `Main.lean` 到四个假设：导入图与定义清单（本项目已核对的文件事实）

`lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Main.lean` 的主定理 `dedekindZeta_criticalLine` 的证明是一行：把四个已证命题交给比较定理

```
critical_line_of_comparison Primes.primeTarget hasDigitPrimes arithmeticBound gainLowerBound
```

`riemannHypothesis : _root_.RiemannHypothesis` 由 `CriticalLine.riemannHypothesis dedekindZeta_criticalLine` 得到。

| 角色 | 命题（`Prop` 定义） | 定义位置 | 证明（定理） | 证明位置 |
|---|---|---|---|---|
| 比较定理 | 输入四个命题，输出 `CriticalLine` | — | `critical_line_of_comparison` | `Comparison/CriticalLine.lean`（反证：假设临界线失败，取出域 `K`、Chebotarev、数字素数 `Q`（\(q\ge10^6\)）、上界与下界，矛盾） |
| 素数超额 | `PrimeTarget`：若临界线失败，则存在 Galois 数域 `K`（满足 `Chebotarev K`），对每个素数 `q` 有 Galois 元 `h` 与尺度参数，使 `s.Excess h` 在 `Scale.large q P` 中频繁成立 | `Primes/Target.lean` | `primeTarget` | `Primes/Theorem.lean` |
| 数字素数存在 | `HasDigitPrimes`：每个数域都有任意大的 `DigitPrime` | `Primes/Digit/Defs.lean` | `hasDigitPrimes` | `Primes/Digit/Exists.lean` |
| 算术上界 | `ArithmeticBound`：在素数超额下，对固定参数，任意 admissible 配置的 `gain` 最终有上界 `B` | `Activation/Statement.lean` | `arithmeticBound` | `Activation/Theorem.lean` |
| 构造下界 | `GainLowerBound`：对任意数域与 \(q\ge10^6\) 的数字素数、任意尺度参数与任意一对 cold price，`UnboundedGain` 成立（gain 可任意大） | `Comparison/Gain.lean` | `gainLowerBound` | `Comparison/UnboundedGain.lean` |

定义清单（只记录结构，不复制代码）：

- `DigitPrime K`（`Primes/Digit/Defs.lean`，结构体）：有理素数 `q` 与其上的主素理想 `p`、生成元族 `β j`（生成 `p^j`，在无穷处平衡）、约化映射 `red j : 𝓞 K →+* ZMod (q^j)` 及有界宽度代表元 `rep j`、常数 `C > 0` 与宽度上下界字段。宽度谓词 `WidthLE x h`：在每个复嵌入下 \(\lVert\sigma x\rVert\le e^h\)。
- `View S X`（`Price/View/Defs.lean`，结构体）：每个位点 `s : S` 上 `X` 的一个等价关系（「该位点可得的局部信息」），只在有限多个位点非平凡；偏序为信息强弱。
- `FlexPrice` / `Price` / `ColdPrice`（`Price/Defs.lean`，结构体）：在 `Layout`（位点上的布局）与张量 `T : X → K` 上取值于 `WithBot ℝ` 的「价格」，字段包括：零张量取 \(\bot\)、张量积可加 `val_tmul`、标量 `val_smul`、局部核单调 `mono_kernel`、不交块的直和为 LogSumExp（宽度 `W s`）`direct`；`ColdPrice` 用平面上的高斯平均宽度 `Flat.width` 与平凡绝对值，并要求位置齐次 `hom`。**这些是公理化性质（结构体字段），不是一个具体泛函**；`ArithmeticBound` 断言存在某一对价格，`GainLowerBound` 对任意一对价格断言。
- `Low Q E`（`Comparison/LowSignal.lean`，结构体）：低信号数据（信号 `x : E → 𝓞 K`、宽度、多面体胞、频带等）；`charge` 为其角向积分代价。
- `gain H J V lows y`（`Comparison/Gain.lean`）：\(\big(J.\mathrm{center}(V^{+})-H.\mathrm{center}(V)-\mathrm{charge}\big)/n\)，即每条输出通道的超额价格（excess price per lane）。
- `Admissible`（`Comparison/Gain.lean`，`Prop` 结构）：低信号条件、输出高度 \(\le m\,c+C\sqrt{\log m}\)、标签检验通过。
- `UnboundedGain Q sa H J`：存在 `C`，对任意 `R`，最终（在 `Scale.large` 中）存在 admissible 配置使 `R ≤ gain`。

导入规模（本项目对源文件 `import` 行的机械统计）：`Main` 在仓库内的导入闭包含 1080 个 `OAI.*` 模块（`ExtendedRiemannHypothesis` 下约 630 个，`Transcendence` 约 370 个，另有 `LinearAlgebra.SpectralBooks`、`Probability.Perceptron`、`Analysis.AffineBernstein`），外部只依赖 Mathlib 与 Lean 核心；`lakefile` 中二十余个第三方 git 依赖不在 `Main` 的闭包内（属于仓库其他目录）。

第三方检查（`mrubinst/openai-erh-lean-check` 自述，外部声称）：1083 个模块编译，`#print axioms` 仅标准三项，`leanchecker` 重放通过，比较器两题通过，多个独立内核接受导出证明；完整构建最大常驻内存约 7.7 GB，152 核墙钟 7.5 分钟（`build.time`：用户态 CPU 6449 s）。

## X2. 概念对照表（六行；只比较定义与假设，不凭名称）

| 项 | `openai/math`（外部声称，本项目未复核） | ANTP-RH（本项目） |
|---|---|---|
| 核心对象 | 数域整数环上的**放置张量**（`Layout` 上的 `T : X → K`）、位点局部视图 `View`、共享标签（同一标签在多个位点上被读取）；张量系数在 `𝓞 K` 或 `ZMod q`，**不是**量子态 | 有限维 Hilbert 空间 \(\bigotimes_i\ell^2(\mathbb Z/a_i)\) 中的向量与密度矩阵（`SiteIdx`、`pureState`、`reducedStateDep`）；系数在 \(\mathbb C\)，归一化、半正定 |
| 增益定义 | `gain` = 每条输出通道的超额**价格**：输出视图的 cold price 减输入价格减低信号 charge，再除以通道数；价格由一组公理（张量积可加、局部核单调、直和为 LogSumExp、宽度为高斯平均宽度）刻画 | 计划中的 \(\Delta I(T)=\sum_oS(\rho_o)-S(\rho_O)\)（多体互信息），\(e=\Delta I/\lvert O\rvert\)；**Week 03 才定义**，目前只有其组成部分（约化态、熵） |
| 基本量 | 价格（`WithBot ℝ` 值），与几何宽度、二进制对数（标签取值数）相关；论文摘要称共享标签的代价为点集凸包半周长乘以取值数的二进制对数（外部声称） | von Neumann 熵 \(S(\rho)=-\operatorname{Tr}\rho\log\rho\)（第六月 `entropy`） |
| 下界来源 | `GainLowerBound`：显式构造（数字素数的 Frobenius / 幂结构、低信号、标签检验），给出任意大的 gain；与 `ArithmeticBound`（素数超额下 gain 有界）矛盾，从而推出临界线 | 尚无下界。本月 Week 03 的 P0 是**维数障碍** \(e(T)\le\max_o\log d_o\)：局部维数有界时任何随 \(m\) 无界的下界都不可能成立 |
| 形式化工具链 | Lean `v4.34.1`、Mathlib `d13f23b7`；约 1080 个模块的 `Main` 闭包 | Lean / Mathlib `v4.37.0`；第七月新模块只依赖 Mathlib 与第六月 `DensityMatrix` |
| 本项目状态 | 未复核论文论证；本机重建 `Main` 成功、主定理三项标准公理（X3，机械复现，不是论证复核）；不导入、不复制。比较器只说明最终 Lean 陈述与 Mathlib `RiemannHypothesis` 一致 | 有限维模型已建（Week 01）；信息增益与维数障碍待 Week 03 |

**映射问题。** 「几何张量增益（价格）与量子信息增益（熵）之间是否存在映射」是第八个月或更长期的问题，本月**不预先认定其存在**。目前可以确定的差异：外部的价格是满足一组公理的任意泛函（定理对所有或某一对价格陈述），而熵是一个具体泛函；外部张量的系数在数域整数环中，没有内积与正性；外部的「位点」是平面上的点，宽度是几何量，本项目的位点是素数，维数是 \(p\)。维数障碍的路线（局部维数有界 ⇒ \(e\) 有界）与外部设置中共享标签取值数随尺度增长（约 \(2^n\) 量级）在形式上一致，**只作对照记录，不作推论**。

## X3. 本地重建可行性（限时 2 小时）

本机：6 核、7 GB 内存、11 GB swap。第三方报告的完整构建峰值常驻内存约 7.7 GB（152 核）。尝试方式：只读副本中 `lake update`（拉取依赖、应用补丁）→ `lake exe cache get` → `lake build OAI.NumberTheory.ExtendedRiemannHypothesis.Main`，整体 `timeout 7200`。

**本地重建失败只说明当前环境下构建未完成，不构成对外部证明的否定**；以第三方检查报告为准。

**X3 结果（2026-12-19，本项目机械复现，仅限下列事实）：**

| 步骤 | 结果 |
|---|---|
| `lake update`（安装 `v4.34.1`、拉取依赖、应用 `patches/` 中的兼容补丁） | 成功，12 分 14 秒 |
| `lake exe cache get`（Mathlib `d13f23b7` 缓存） | 成功，1 分 36 秒 |
| `lake build OAI.NumberTheory.ExtendedRiemannHypothesis.Main` | **成功**，`Build completed successfully (10003 jobs)`（含 Mathlib 缓存命中），墙钟 56 分 01 秒，用户态 CPU 190 分钟；构建日志中无 `sorry` 警告；未出现内存不足（峰值期间 swap 用量约 2 GB） |
| 合计 | 约 70 分钟，在 2 小时上限内 |
| 本地 `#print axioms` | `riemannHypothesis` 与 `dedekindZeta_criticalLine` 均只依赖 `[propext, Classical.choice, Quot.sound]` |
| 本地 `#check` / `#print` | `riemannHypothesis : RiemannHypothesis`；该环境中 `RiemannHypothesis` 展开为 \(\forall s,\ \zeta(s)=0\to\neg(\exists n,\ s=-2(n+1))\to s\ne1\to\operatorname{Re}s=\tfrac12\)（Mathlib 定义） |
| 外部仓库工作树 | 构建后 `git status` 为空（补丁只作用于 `.lake/packages` 中的第三方依赖） |

**这些结果的含义与边界。** 本机复现了第三方报告中的两项可机械检查的事实：`Main` 闭包在该工具链下可构建，主定理只用三项标准公理且陈述为 Mathlib 的 `RiemannHypothesis`。本项目**没有**运行 `leanchecker` 重放、比较器或独立内核检查；**没有**复核论文的数学论证，也没有核对论文与 Lean 开发的逐步对应。`#print axioms` 不代替正确性审查（与本项目对自身代码的要求相同）。因此对外部结论的引用仍写作「外部声称；第三方检查报告 + 本项目本地重建与公理检查通过；论证未经本项目复核」。本项目自身**仍不声称证明 RH**，前六个月的全部边界声明与警告「\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息」不变。

## X4. 供决策 D1 的摘要

1. **可确定的事实**：仓库、论文、`Main.lean` 的主定理与四个假设的结构如 X1 所列；比较器题面用的是 Mathlib 的 `RiemannHypothesis`；第三方报告称内核与多个独立检查器接受；本机重建 `Main` 成功，主定理只依赖三项标准公理、陈述为 Mathlib 的 `RiemannHypothesis`（X3）。
2. **未确定的部分**：本项目没有复核论文论证，也没有逐步核对论文与 Lean 开发的对应；这里的一切数学结论都只能写成「外部声称」。
3. **与本项目的关系**：研发方案 §4.4 的 \(\lfloor\sqrt{\log m}\rfloor\) 与双边夹逼来自该工作，但其 gain 是几何张量价格，不是 von Neumann 熵（X2）。本项目「把信息泛函实现为真正的量子信息量」的任务因此是一个**新问题**，而不是对外部结论的复述。
4. **对第七个月的影响**：本月数学主线（有限维模型、整除结构、\(\Delta I\) 与维数障碍）在任一选择下都有意义，Week 01 不需要因外部工作改动。
5. **需要用户决定（D1）**：第八个月起是否 (a) 维持「证明 RH」作为项目目标的表述并以外部工作为参照，(b) 把目标改为「外部几何增益的量子信息实现及其障碍」，或 (c) 其他方向。本文件不替用户作此决定。

**D1 结果（2026-12-19）。** 用户以 [`研发方案V2.0.md`](../../研发方案V2.0.md) 作出决定：外部算术张量路线作为独立研究与独立审计对象进入主线 A；Weil 正性（主线 B）与阿代尔算子（主线 C）独立保留；有限维 von Neumann 熵增长目标降为基础研究支线。外部材料的地位不变：外部声称，本项目未复核；不复制、不导入。第八个月第 1 周起本文件迁入 `Research/External/OpenAIMath/Overview.md`。补充核对（2026-12-19，机械事实）：论文 `main.tex` 写明其构造建立在 Strassen 张量渐近谱之上；ERH Lean 目录 910 个文件约 7.8 万行，含 `Pressure/Tag/Dwork.lean`、`Primes/ChebotarevProof.lean`。
