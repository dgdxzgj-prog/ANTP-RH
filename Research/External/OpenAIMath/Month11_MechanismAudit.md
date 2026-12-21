# 外部关键机制审计（第十一个月第二周：A1–A4）

| 项 | 内容 |
|---|---|
| 依据 | [`Month11.md`](../../MonthlyPlans/Month11.md) V1.1 §三；任务单 [`Week02_Tasks.md`](../../MonthlyPlans/Month11/Week02_Tasks.md)（问题在读外部证明前写定，本文只记答案） |
| 外部依据 | `openai/math @ d8a83e95` 只读副本 `/tmp/openai-math-probe`；`ERH/` 指 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/`。不复制、不导入外部代码；外部工具链 v4.34.1，未构建 |
| 接续 | [`PrimeExcess.md`](PrimeExcess.md)（第八、九个月：块引理 3.3、命题 E′、S，§3.8–§3.12）；[`ClaimInventory.md`](ClaimInventory.md)（外部命题编号） |
| 日期 | 2026-12-21 |
| Lean | 本周不新增 |

**三级状态.** 外部声明已读 / 本项目机械核对 / 独立数学验证。本文新增的手写证明在审核前一律记为「手写证明（待审核）」，不自称独立验证完成。外部结果凡未经本项目核对的，写「外部声称，本项目未复核」，不作为本项目的前提。

**边界.** 外部 gain 是几何张量价格之差，不是 von Neumann 熵；不假定二者有任何对应。不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

---

## 0. 本周要查明的链条：结论

\[
\text{非临界零点}\ \xrightarrow{\ \text{①}\ }\ \texttt{Smoothed}\ \xrightarrow{\ \text{②}\ }\ \texttt{BandExcess}\ \xrightarrow{\ \text{③}\ }\ \texttt{Excess}（频繁）\ \xrightarrow{\ \text{④}\ }\ \text{GB-3 上界中的「激活」}
\]

| 环 | 内容 | \(K=\mathbb Q\) 的状态 | 依据 |
|---|---|---|---|
| ①a | H1(\(\mathbb Q\))：\(\mathbb Q\) 的 Gaussian 有限高度显式公式 | **手写证明（本周，待审核）**。经典输入 6 条：4 条 Mathlib v4.37.0 有对应声明，2 条为复分析教材定理（矩形留数定理、对数导数的留数）。**没有卡点**；不需要零点计数，不需要 \(\zeta'/\zeta\) 的增长估计 | §4.2 |
| ①b | H1(\(\mathbb Q\)) ⇒ 固定尺度上一族伸缩区间的正超额（块引理 3.3、命题 E′） | 手写证明，第八个月复审 A−；本周逐步复核，未发现错误 | §4.1 |
| ①c | ⇒ `Smoothed`（命题 S） | 同上 | §4.1 |
| ② | `Smoothed` ⇒ `BandExcess`（`RoundStatement`） | **手写证明要点（本周，待审核）**：随机提升 + Hoeffding + 网格并集界 + 切点分散，全部量级已核对；**缺口**：最后一格与周期回绕的细节、外部 `Fits` 十六条不等式未逐条对照。不依赖 \(\zeta\) | §4.3 |
| ③ | `BandExcess` ⇒ `Scale.Excess`（频繁） | **本项目机械核对**：纯打包（取 \(b=q^t\) 使 \(m=b^J\) 为 \(q\) 的幂；`RegularH` 来自命题 S）。数学内容为零 | §4.4 |
| ④ | `Excess` 在 GB-3 中的作用 | **本项目机械核对**（使用点唯一）+ 手写数学陈述：Liouville 型「高度 vs 局部整除」激活，主项 \(m\log q/d\) 两侧精确相消 | §2 |
| — | GB-3、GB-4 本身（价格上界与构造下界） | 外部声称，本项目未复核；本周只做了价格公理的消融追踪 | §3 |

**对审核问题的直接回答.** 在 \(K=\mathbb Q\) 上，「非临界零点 ⇒ `Smoothed`」现在是一条**完整的手写链**（①a–①c），只依赖经典复分析和 Mathlib 已有的 \(\zeta\) 性质，不依赖任何外部未核验结论；「`Smoothed` ⇒ `BandExcess`」有手写证明要点，剩下的是细节缺口；「`BandExcess` ⇒ `Excess`」是打包。**链条的数学难点全部在 ④ 之后**：GB-3、GB-4（价格的存在性与乘积公式、Dwork 局部整除、几何构造下界），这些本项目都没有复核。外部路线对一般数域还需要 Galois 闭包上的 Frobenius 级数（`Primes/FrobHecke.lean :: frobAnalytic`，PE-6），本文不处理。

**这不是创新.** ①a 的证明结构与外部 `ERH/Primes/Gaussian/Proof.lean` 相同（固定矩形 + Gaussian 核）；②的机制与外部 `Round/` 相同（外部用确定性贪心，这里用概率方法）。本周的工作是**验证**：把外部链条在 \(\mathbb Q\) 上逐步写成本项目可检查的手写证明，并标出每一步的输入。

---

## 1. A1：超额的尺度

### 1.1 三个层次的阈值（\(K=\mathbb Q\)，\(d=1\)）

参数（`ERH/Primes/Scale.lean`）：\(m=b^J\)，\(X=m^2b^{100}\)，\(T=\log X=(2J+100)\log b\)，\(\kappa_J=\frac1{2J+100}\)。权重 \(w(p)=(1-\frac1p)\frac{\log p}p\)，即 \(w(p)\approx\log p/p\)，素数对 \(d\log x/\!\!\ \)（对数测度）的平均密度为 1。

| 层次 | 不等式 | 主项 | 余量 | 余量相对主项 |
|---|---|---|---|---|
| `Smoothed` | \(\sum_pw(p)W(\log p-\log X+\log s)\ge\log q+\frac{2b}m\)，\(\forall s\in H\) | \(\int W\le\log q\)（\(W\) 沿 \(\log q\) 平移和 \(\le1\)） | \(2b/m\) | \(2X^{-\frac12+51\kappa_J}\) |
| `BandExcess` | \(\sum_{p:\,ps/X\in\mathrm{core}}w(p)\ge\log q+\frac bm\)，\(\forall s\in H\) | core 的对数长度 \(\in[\log q-m^{-3},\log q]\) | \(b/m\) | \(X^{-\frac12+51\kappa_J}\) |
| GB-3 中实际消耗（§2） | \(m\cdot\mathrm{core.weight}\ge m\log q+b\) | \(m\log q\) | \(b=m^{1/J}\) | 同上 |

换成 \(\psi\) 的语言：在尺度 \(X\) 附近、对数长度 \(\log q\) 的窗口上，\(\sum_{p}\frac{\log p}p\mathbf 1(\cdot)-\log q\approx\int\frac{d(\psi(x)-x)}x\)，所以余量 \(X^{-\frac12+51\kappa_J}\) 对应 \(\psi(x)-x\) 的相对偏差 \((\psi(x)-x)/x\)。

### 1.2 对四个写定问题的回答

**问题 1（相对 \(\psi\) 型主项的量级）.** 相对偏差 \(X^{-\frac12+51\kappa_J}\)，\(\kappa_J\to0\)（`Selects` 对 \(\forall^\infty J\)）。即：**刚好高于平方根尺度** \(X^{-1/2}\)，高出因子 \(X^{51\kappa_J}=b^{51}\)。

**问题 2（线性主项是否精确相消）.** **是。** 三个层次的主项都是 \(\log q/d\)，被精确减去：

- `Smoothed`：主项来自 \(z=1\) 的极点，\(b_E\,r(1)=\log q\)（H1 的左端第一项），没有近似；
- `BandExcess`：主项是阈值中的常数 \(\log q/d\)；
- GB-3：高度 `height s d C` \(=m\log q/d+C\sqrt{\log m}\)（`ERH/Activation/High/Parameters.lean :: height`），与素数侧 \(m\cdot\log q/d\) 的主项逐项相等（§2）。

这正是第十个月推论 4.2 的 \(\mu=0\)。

**问题 3（是否低阶偏差；与 RH 下误差量级比较）.**

- 是低阶偏差：主项 \(\log q\) 的 \(X^{-\frac12+O(1/J)}\) 倍。
- 与 RH 比较（`Smoothed` 层次、外部所用的 Gaussian \(W\)）。手写推论（由 §4.2 的双边估计，步骤 6–7 给出的是**双边**不等式）：若 \(\zeta\) 在 \(\Re z>\tfrac12\) 无零点，则矩形内只有 \(z=1\) 一个极点，\(S=\varnothing\)，故
  \[
  \Big|\sum_pw(p)W(\log p-T+u)-\log q\Big|\le C\,e^{(-\frac12+3\delta)T}\cdot\log q .
  \]
  命题 S 取 \(\delta=\kappa_J\)，\(3\kappa_J<51\kappa_J\)，所以对大 \(T\) 这小于 \(2b/m=2e^{(-\frac12+51\kappa_J)T}\)：**RH 下，外部的 Gaussian 光滑超额在所有大尺度上不成立；\(\neg\)RH（存在 \(\beta_0>\tfrac12+51\kappa_J\) 的零点）下，它在所有大尺度的一族伸缩上成立（命题 S）。** 所以在 `Smoothed` 层次，阈值是按 RH 校准的。
- `Smoothed` 允许任意（非 Gaussian）的 1-Lipschitz 次概率 \(W\)；任意 \(W\) 下 RH 是否排除 `Smoothed`，本文**未判定**（不影响链条：链条只需要 \(\neg\)RH ⇒ `Smoothed`）。
- `BandExcess` 层次：core 由取整按素数位置自适应选取，可含至多 \(m^{100}\) 个区间。对这样的碎片化集合，RH 的逐点误差 \(O(\sqrt x\log^2x)\) 按区间累加后不能控制到 \(b/m\)。所以 RH 是否排除 `BandExcess`，本文**未判定**；按外部声明，GB-3 + GB-4 合起来推出「正则尺度上最终没有 `Excess`」（外部声称，本项目未复核）。

**问题 4（是否与推论 4.2 同类）. 结论：同类。** 依据：

| 推论 4.2 的判据 | 外部超额 | 符合？ |
|---|---|---|
| \(\mu=0\)：线性主项被精确相消 | 高度主项 \(m\log q/d\) 与素数质量主项 \(m\log q/d\) 精确相等（§2） | 是 |
| 偏差是低阶项，量级由零点决定 | 余量 \(X^{-1/2+O(1/J)}\) 相对；由 \(\beta_0>\tfrac12\) 的零点产生（命题 E′），RH 下 Gaussian 层次不出现 | 是 |
| 在无穷多个尺度上出现（Ω 型存在性，不是一致渐近） | `Excess` 是 `∃ᶠ s in Scale.large`（频繁）；\(\mathbb Q\) 上 `Smoothed` 实际对**一切**大 \(b\) 成立，频繁只来自 \(b\) 须为 \(q\) 的幂（§4.4） | 是（更强） |

**与推论 4.2 的差别**（说明它不在推论 4.2 的「框架」内，但属同一类机制）：

1. 推论 4.2 的框架要求素数信息**只经 \(\psi(n)\)** 进入。外部用的是对数窗口上的加权素数和、Frobenius 类限制（一般 \(K\)）、以及取整后自适应选取的碎片化 core。
2. Ω± 定理（Landau–Ingham、Schmidt）只给某些 \(x\) 上的正偏差，不控制位置。外部需要**单侧**（正）且**在一整族伸缩 \(H\) 上一致**的偏差，这由 Gaussian 显式公式 + 块引理提供（§4.1），不是 Ω± 能给的。
3. 偏差的用途：推论 4.2 讨论的是整数 \(\Delta_n\) 的阿基米德小性；外部用于「高度 vs 局部整除」的激活（§2）。两者形状相同（Liouville 型：非零代数整数的阿基米德大小与局部整除量的比较）。

### 1.3 小结

外部路线在 \(\mu=0\) 的情形工作，零点信息以「无穷多个尺度上、平方根尺度之上的单侧低阶偏差」进入，正是第十个月推论 4.2 指出的必要形式。它绕开推论 4.2 框架限制的方法，是不只经 \(\psi(n)\) 使用素数：用一族伸缩上的光滑和，再取整到碎片化的 band。

---

## 2. A2：超额条件在 GB-3 中的作用

### 2.1 机械追踪（本项目机械核对：子代理文本追踪 + 本人逐行抽查）

| 层 | 位置（`ERH/…`） | 对 excess 的处理 |
|---|---|---|
| 1 | `Activation/Theorem.lean :: arithmeticBound` | 只把参数交给 `estimate` |
| 2 | `Activation/Theorem.lean :: estimate`（`intro excess` 后唯一一次使用：`stage' g excess …`） | 传递 |
| 3 | `Activation/High/Statement.lean :: Law`；`High/Bridge.lean :: law` | 接口，原样传给 `Schedules` |
| 4 | `Activation/High/Schedule.lean :: Schedules`（假设 `BandExcess … wa`，`wa = primeWeight h⁻¹`） | 接口 |
| 5 | `Activation/High/ScheduleProof.lean :: eventually_schedules`（`hex` 只传给阶段 1 的 `seed`；阶段 2、3 的 `propagate` 不接收 `hex`） | 传递 |
| 6 | `Activation/High/Seed.lean :: seed` → `seed_surplus` 的 `enough` 字段 | **唯一的数学使用** |

本人抽查（逐行读）：`Seed.lean` 中 `enough` 的证明（`have he := hex _ (window_covered s hb hx)` 及其后的 `calc`）；`ScheduleProof.lean` 阶段 1 取 gain \(=8\log m\)，条件 \(C\sqrt{\log m}+8\log m\le b\)；`Theorem.lean :: estimate` 中 `excess` 只出现一次；`Schedule.lean :: Surplus` 的 `enough` 字段形状。全部与追踪一致。

### 2.2 数学陈述

记 \(h=m\frac{\log q}d+C\sqrt{\log m}\)（输出张量各分量的对数「house」上界：`WidthLE y h` 指对一切嵌入 \(\sigma\)，\(|\sigma(y)|\le e^h\)，`ERH/Primes/Digit/Defs.lean :: WidthLE`），\(\mathrm{gain}=8\log m\)。阶段 1 的批次窗口中每个点 \(x\)（满足 \(xX\in H\)）：
\[
h+\mathrm{gain}=m\frac{\log q}d+\big(C\sqrt{\log m}+8\log m\big)\ \le\ m\frac{\log q}d+b\ =\ m\Big(\frac{\log q}d+\frac bm\Big)\ \le\ m\cdot\!\!\sum_{p:\ xp\in\mathrm{core}}\!\!w(p),
\]
最后一步就是 `BandExcess` 在 \(s=xX\) 处。这给出 `Surplus.enough`：**新传感器的高度上界加 gain 不超过 \(m\) 倍的素数权重**。之后（`High/Bridge.lean :: gains`）选出 core 中 Frobenius 为 \(h^{-1}\) 的素位，其局部权重之和正是右端，形成 tag-\(m\) 证书，由 `Gain.Law.activation`（在乘积公式假设 `hPF` 下）把阶段 1 的代价封顶为 \(\le\) 初值 \(+1\)。

**激活的机制（手写解释，不是外部证明的复核）.** 这是 Liouville / 乘积公式型的比较：一个非零代数整数，阿基米德侧大小 \(\le e^h\)，若它在一组素位上的局部整除量之和超过 \(h\)（再加 gain），乘积公式迫使「读出」代价下降。主项 \(m\log q/d\) 两侧精确相等，所以能否激活完全取决于素数和的**低阶超额** \(b\) 是否压过 \(C\sqrt{\log m}+8\log m\)。

### 2.3 反事实：删去 excess

- 阶段 1 的 `Surplus` 无法构造 ⇒ `seed`、`eventually_schedules`、`High.law` 依次失败 ⇒ `estimate` 拿不到高传感器的代价界，GB-3 的上界证明断开。
- 不依赖 excess 的部分：低传感器（`low`，在 `intro excess` 之前）、抽取界（`Extraction.Law`）、`Bridge` 中的 Step 代价引理（条件式：有 Surplus 则代价有界）、阶段 2、3 的 `propagate`（只用 Chebotarev 密度 `Density`，无速率，以及阶段 1 已有的读数）、最后的 `linarith`。
- 外部论文的说法与此一致：构造定理不需要素数超额；只有阶段 1 使用素数和的超额（外部声称；子代理引用论文行号，本人未逐行核对论文）。

### 2.4 一个量级观察（推断，不是结论）

Lean 版阶段 1 只需 \(m\cdot\text{余量}\ge C\sqrt{\log m}+8\log m\)；`BandExcess` 提供的是 \(m\cdot\frac bm=b=m^{1/J}\)。也就是说，**就 `Seed` 而言**，余量 \(\asymp\frac{\log m}m\)（相对 \(X^{-1/2}\log X\)）就够了，远小于 \(b/m\)。这个推断只基于 `Seed.lean` 与 `ScheduleProof.lean` 的结构，没有核对其余参数（如 `hnew` 中的 \(b^2\)）是否另有依赖。若属实，它说明外部路线对 RH 的区分**不来自阈值的幂次大小**（相对 \(X^{-1/2}\log X\) 仍在 RH 的 von Koch 上界 \(X^{-1/2}\log^2X\) 之内），而来自 GB-3 + GB-4 的比较本身。本文不据此下任何结论（第二周审核确认：保留为推断，不升级为普遍结论）。

---

## 3. A3：价格公理消融

### 3.1 结构中存在的字段（外部声明已读：`ERH/Price/Defs.lean`）

`FlexPrice`（`val`、`ultra`、`val_eq_bot`、`val_tmul`、`val_smul`、`mono_kernel`）→ `Price`（加 `width_nonneg`、`width_singleton`、`direct`）→ `ColdPrice`（加 `hom`）。**乘积公式不是字段**，是另一个命题 `ColdPrice.ProductFormulaAt`（`Price/ProductFormula.lean`）。

| 计划用语 | 字段 |
|---|---|
| 零元 | `val_eq_bot`（值为 \(\bot\) 当且仅当张量为 0） |
| 张量积可加 | `val_tmul` |
| 局部映射单调 | `mono_kernel`（纯核、各项 \(v\le1\) 时单调不增） |
| 直和 LogSumExp | `direct`（分块直和 = 宽度 \(W(s)\) 下的 soft-max） |
| 宽度 | `width_nonneg`、`width_singleton` |
| 齐次性 | `hom`（位置伸缩齐次）；`val_smul`（标量：\(\log v(c)\) 平移） |
| 乘积公式 | `ProductFormulaAt`（额外假设） |
| 其他 | `ultra`（绝对值非阿基米德） |

### 3.2 两张清单

方法：子代理在只读副本中做声明级文本 BFS（按命名空间与 `open` 解析名字，限定在 import 闭包内）；本人用独立脚本重算两个根的 import 闭包，并抽查字段定义。

**GB-4（`Comparison/UnboundedGain.lean :: gainLowerBound`）.**

| 字段 | 使用 | 见证（`文件 :: 声明`） |
|---|---|---|
| `val_eq_bot` | 是 | `Price/View/API.lean :: Price.cost_map_eq_bot`（← `ColdPrice.read_ne_bot` ← `finiteRead` ← `Resonance.pulse`） |
| `val_tmul` | 是 | `Price/View/API.lean :: Price.cost_tmul`（← `DigitSum.price_diagonal`） |
| `val_smul` | 是（一处） | `Price/Basic.lean :: FlexPrice.val_const` |
| `mono_kernel` | 是 | `Price/View/API.lean :: FlexPrice.val_le_of_ires`（← `finiteRead`） |
| `ultra` | 是 | `Price/View/API.lean :: FlexPrice.integral_bot` |
| `width_nonneg` | 是 | `Price/Sum.lean :: Price.val_sum_le` |
| `width_singleton` | 是 | `Price/Joint/Split.lean :: Price.real_between` |
| `direct` | 是 | `Price/Sum.lean :: Price.val_label_soft`（← `DigitSum.price_diagonal`） |
| `hom` | 是 | `Price/View/Move.lean :: ColdPrice.cost_hom`（← `finiteRead`） |
| **乘积公式** | **否** | `Price/ProductFormula.lean` 不在 GB-4 的 import 闭包中（本人独立重算确认）。**这是可靠的否定**：import 闭包之外的声明不可能被使用 |
| `SpectralPrice`（外部另一个类） | 是 | `Reflection/Mirror/Main.lean :: mirrorBound`（本人确认 GB-4 闭包含 `SpectralPrice` 模块，GB-3 闭包不含） |

**GB-3（`Activation/Theorem.lean :: arithmeticBound`）.** 分「构造 \(H,J\)」与「上界论证」两部分。

| 字段 | 构造 | 上界论证 | 备注 |
|---|---|---|---|
| `val_eq_bot`、`val_tmul`、`val_smul`、`mono_kernel`、`ultra`、`width_nonneg`、`width_singleton`、`direct` | 是 | 是 | 见证见子代理清单，例如上界侧 `Price/Sum.lean :: Price.val_label_soft`、`Price/Basic.lean :: FlexPrice.val_tpi` |
| `hom` | 是 | **仅间接** | 上界论证中未发现对 \(H\)、\(J\) 直接取 `hom`；只在构造辅助的极限价格时出现 |
| **乘积公式** | 是（`Theorem.lean :: residue` 构造 \(J\)） | **是**（`estimate` 的 `hPF` 传入 `High.Law`、`Sensors.Law`、`Gain.Law`） | 本人逐行确认 `Theorem.lean` 中 `hPF` 的出现位置 |
| `SpectralPrice` | 否 | 否 | import 闭包不含 |

### 3.3 结论与局限

**三级用语（第二周审核后统一）.** 本节只用三种说法，不混用：(i) **import 闭包可达**——声明所在文件在根的传递 import 闭包中；(ii) **证明项中实际调用**——声明出现在根的证明项（展开后）的常量集合中；(iii) **逻辑上不可删除**——去掉它根定理不再可证。本周的证据只到 (i) 与声明级文本 BFS（介于 (i)、(ii) 之间的近似，不是 (ii)）；(ii) 需要外部工具链构建后收集常量，(iii) 需要消融实验，本周都没有做。上面两张表中的「是」一律读作「声明级文本 BFS 可达」。

- **区分「存在」与「使用」**：两张清单里，9 个结构字段**都在声明级文本 BFS 闭包中出现**；没有一个字段可以确定为「未在证明项中调用」。唯一可靠的差别是**乘积公式**：GB-3 中它在证明项中被调用（`Theorem.lean` 中 `hPF` 的出现位置本人逐行确认，属 (ii) 的局部核对）；GB-4 中它 **import 闭包不可达**，因此不可能被调用（(i) 层面的可靠否定）。乘积公式对 GB-3 是否**逻辑上不可删除**，本周未判定。
- 与 §2 一致：GB-3 的激活（Liouville 型）正是乘积公式起作用的地方；GB-4 是纯几何构造，不碰乘积公式。
- 局限：声明级追踪是文本 BFS，「可达」不等于「逻辑必需」，可能多收也可能漏收（`simp` 集、类型类实例、结构投影）。确定的答案需要外部工具链构建后用 `#print axioms` / 常量收集，本周未做。只有「乘积公式不在 GB-4 的 import 闭包中」这一条否定结论是可靠的。**本节不是完整的公理消融证明**（第二周审核 §一）。

---

## 4. A4：PE-4 的独立审计

### 4.1 PE-4a：有限零点集贡献的正下界（复核第八个月块引理 3.3、命题 E′）

**确切陈述**（\(K=\mathbb Q\)；条件化于 H1(\(\mathbb Q\))，H1 本身见 §4.2）。设 \(\zeta(\rho_0)=0\)，\(\tfrac12<\beta_0<1\)，\(\gamma_0>0\)。

- 量词次序：\(\forall\delta\in(0,\min(\tfrac1{1000},\tfrac{\beta_0-1/2}{10}))\)，\(\exists c\)（足够小，使 \(E_0:=E_c(\rho_0)>-\tfrac12+5\delta\)），\(S\) 由 H1 给出，\(\exists L_1,\tau,\ell\)（只依赖 \(\{(1-\beta_z,\gamma_z)\}_{z\in S^+}\)），\(\forall b_E>0\)，\(A\) 由 H1 给出，\(\exists T_0\)，\(\forall T\ge T_0\)，\(\forall k\ge0\)（\((k+1)L_1\le\delta T\)），\(\exists I_k\subset[kL_1,(k+1)L_1]\)，\(|I_k|=\ell\)，\(\forall u\in I_k\)，\(\forall R\ge\delta T/10000\)：
  \[
  \sum_pw(p)W(\log p-T+u)\mathbf 1_{|\log p-T+u|\le R}-b_E\ \ge\ \tau\,|r(\rho_0)A(\rho_0)|\,e^{E_0T}.
  \]
- 常数依赖：\(L_1,\tau,\ell\) 依赖 \(S\)（从而依赖 \(\delta,c,\rho_0\)），不依赖 \(b_E,T,k\)；\(T_0\) 依赖一切前述量。\(L_1,\tau\) **不有效**（紧性论证）；单项情形有效（\(\tau=\tfrac12e^{-2\pi|\lambda|/\gamma}\)，\(\ell=\pi/(3\gamma)\)），\(n\ge2\) 的有效版本未做（P51）。

**逐步复核（本周，本人重新推导）.**

| 步 | 内容 | 复核 |
|---|---|---|
| 展开 | \(\Re(a_ze^{(z-1)(T-u)+\frac{cT}2(z-1)^2})=|a_z|e^{E_c(z)T}e^{\lambda_zu}\cos(\gamma_zu-\theta_z(T))\)，\(E_c(z)=(\beta-1)+\frac c2((1-\beta)^2-\gamma^2)\)，\(\theta_z(T)=\gamma(1-c(1-\beta))T+\arg a_z\) | 重算 \((z-1)(T-u)=(-\lambda+i\gamma)(T-u)\) 与 \(\frac{cT}2(z-1)^2=\frac{cT}2(\lambda^2-\gamma^2-2i\lambda\gamma)\)：实部与相位一致 |
| \(S\) 无实点 | \(r(x)=0\) 对实 \(x\in(\tfrac12,1)\)（\(\zeta(\sigma)<0\)，`PrimeExcess.md` §1.4） | 成立 |
| 块引理 1 | \(2n\) 个 \(e^{\lambda_jv}\cos\gamma_jv,\ e^{\lambda_jv}\sin\gamma_jv\) 线性无关 | 成立（\(\gamma_j>0\)、数对两两不同 ⇒ \(\lambda_j\pm i\gamma_j\) 两两不同） |
| 块引理 2 | \(V\setminus\{0\}\) 中元素在 \([0,L_1]\) 上必取负值 | 成立：反设得 \(\varphi\ge0\) 于 \([0,\infty)\)，最大 \(\lambda\) 组的三角多项式 \(P\not\equiv0\) 均值为 0、在任意长窗口取到 \(\le-\tau_P\)，压过 \(O(e^{-\mu v})\) 余项 |
| 块引理 3 | \(m(b,\theta)=\max_{[0,L_1]}f\) 在紧集 \(\{\max b=1\}\times\mathbb T^n\) 上连续且 \(>0\) | 成立；\(\max b=1\) 排除 \(b=0\) 是一致性的关键 |
| 块引理 4 | \(\ell=\min(\tau/\Lambda,L_1/2)\)，最大值点 \(v^*\) 一侧放得下长度 \(\ell\) 的区间 | 成立（第八个月审核后的修订版本） |
| E′ 归一化 | 块 \(k\) 内按 \(N_k=\max_z|a_z|e^{E_c(z)T+\lambda_zkL_1}\) 归一化，\(N_k\ge a_*e^{E_0T}\)（\(\lambda_{\rho_0}>0\)，\(k\ge0\)） | 成立 |
| 误差 | H1 的误差 \(e^{(-\frac12+5\delta)T}\) 对 \(|u|\le\delta T\) 一致；\(E_0>-\tfrac12+5\delta\) | 成立 |

**PE-4a 结论.** 「给定非临界零点，Gaussian 显式公式中有限零点集贡献 \(M_T(u)\) 在每个长度 \(L_1\) 的块中有长度 \(\ell\) 的伸缩区间上 \(\ge2\tau a_*e^{E_0T}\)」：**手写证明，第八个月复审通过（A−），本周逐步复核未发现错误**。条件化于 H1(\(\mathbb Q\))；H1(\(\mathbb Q\)) 本周已有手写证明（§4.2），所以在审核确认 §4.2 后，PE-4a 成为**无外部前提的手写结果**。

### 4.2 PE-4b：H1(\(\mathbb Q\)) 的手写证明

> **审核状态（2026-12-21，`Audit/Month11_Week02.md` §二）：暂缓最终通过，P42 不关闭。** 第三周逐项审核（同一组参数下的边界常数、留数集合完整性、素数截断的一致性、误差吸收与量词顺序、文献出处）见 [`Month11_H1Review.md`](Month11_H1Review.md)；本节正文保持第二周提交时的版本。

**陈述**（外部 `ERH/Primes/Gaussian/Spec.lean :: Explicit` 对 \(\mathbb Q\) 单元素族的实例；外部声明已读）。记 \(w(p)=(1-\frac1p)\frac{\log p}p\)，\(r\) 为 \(D(z)=\sum_pw(p)p^{1-z}\) 的留数函数（\(r(1)=1\)，\(r(\rho)=-m_\rho\)，其余为 0）。对一切 \(\delta\in(0,\tfrac1{1000})\)、一切 \(\rho\)（\(\tfrac12+10\delta<\Re\rho<1\)，\(r(\rho)\ne0\)），对一切 \(c\in(0,\delta^2/10^{12}]\)：存在有限集 \(S\ni\rho\)（共轭封闭，\(S\subset\{\tfrac12<\Re z<1\}\)，\(S\) 上 \(r\ne0\)），使对每个 \(b_E>0\) 存在 \(A\)（\(S\) 上 \(A\ne0\)，\(A(\bar z)=\overline{A(z)}\)，实点处 \(A>0\)），并且对一切充分大的 \(T\) 存在 \(W\ge0\)（1-Lipschitz，沿 \(b_E\) 平移和 \(\le1\)），使对一切 \(|u|\le\delta T\)、\(R\ge\delta T/10000\)：
\[
b_E+\sum_{z\in S}\Re\Big(r(z)A(z)\,e^{(z-1)(T-u)+\frac{cT}2(z-1)^2}\Big)-e^{(-\frac12+5\delta)T}\ \le\ \sum_{p:\ |\log p-T+u|\le R}w(p)\,W(\log p-T+u).
\]

**记号.** \(v>0\)，\(t\in\mathbb R\)：核 \(K_{v,t}(z)=\exp\big((z-1)t+\frac v2(z-1)^2\big)\)（整函数）；\(z=x+iy\) 时 \(|K_{v,t}(z)|=\exp\big((x-1)t+\frac v2((x-1)^2-y^2)\big)\)。Gaussian 密度 \(\varphi_v(x)=(2\pi v)^{-1/2}e^{-x^2/(2v)}\)。窗口条件：\(v=cT\)，\(|t-T|\le2\delta T\)，\(cT\ge2\)。误差率 \(\mathrm{err}(T)=e^{(-\frac12+3\delta)T}\)。

**证明.** 每一步标注：**手写已证**（本文给出完整论证）/ **经典**（教材定理或 Mathlib 已有声明）/ **卡点**。

| 步 | 内容 | 标注 |
|---|---|---|
| 0 | 经典输入：(C1) \(\zeta\) 在 \(\mathbb C\setminus\{1\}\) 全纯，\(s=1\) 处单极点、留数 1（Mathlib `differentiableAt_riemannZeta`、`riemannZeta_residue_one`）；(C2) \(\Re s>1\) 时 \(-\zeta'/\zeta=\sum\Lambda(n)n^{-s}\)（`LSeries_vonMangoldt_eq_deriv_riemannZeta_div`）；(C3) \(\Re s\ge1\) 时 \(\zeta(s)\ne0\)（`riemannZeta_ne_zero_of_one_le_re`）；(C4) \(\zeta(\bar s)=\overline{\zeta(s)}\)（`riemannZeta_conj`）；(C5) 非零亚纯函数的零点孤立，\(m\) 阶零点处 \(f'/f\) 有单极点、留数 \(m\)（Ahlfors, *Complex Analysis*, 第 4 章；章节号凭记忆，未核对）；(C6) 矩形留数定理（同上，第 4 章「留数定理」节；Mathlib v4.37.0 只有矩形 Cauchy 定理 `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`，`Analysis/Complex` 下无留数定理） | 经典（C1–C4 本项目机械核对了 Mathlib 声明名；C5、C6 文献） |
| 1 | **延拓.** \(D(z)=G(z)-G(z+1)\)，\(G(z)=\sum_p\log p\,p^{-z}\)；\(-\zeta'/\zeta=G+H_2\)，\(H_2(z)=\sum_p\sum_{k\ge2}\log p\,p^{-kz}\) 在 \(\Re z>\tfrac12\) 绝对收敛。故在 \(\Re z>\tfrac12\) 上 \(D=-\zeta'/\zeta-H_2-G(\cdot+1)\) 亚纯，极点只在 \(z=1\)（留数 \(+1\)）与 \(\zeta\) 的零点 \(\rho\)（留数 \(-m_\rho\)），全是单极点。\(r(\bar z)=\overline{r(z)}\)（C4） | 手写已证（`PrimeExcess.md` §1.3，用 C1、C2、C5） |
| 2 | **Gaussian 反演.** 对实数 \(x\)，\(\frac1{2\pi}\int_{\mathbb R}e^{(1-z)x}K_{v,t}(z)\big|_{z=2+iy}dy=\varphi_v(x-t)\)。令 \(s=1+iy\)，指数为 \(-\frac v2y^2+iy(v+t-x)+\frac v2+(t-x)\)；Gaussian 积分 \(\int e^{-\frac v2y^2+i\beta y}dy=\sqrt{2\pi/v}\,e^{-\beta^2/(2v)}\)（Mathlib `integral_cexp_quadratic`）给出 \(\sqrt{2\pi/v}\exp\big(-\frac{(v+t-x)^2}{2v}+\frac v2+t-x\big)=\sqrt{2\pi/v}\,e^{-(t-x)^2/(2v)}\) | 手写已证（初等计算 + Gaussian 积分） |
| 3 | **右线上交换求和与积分.** \(\sum_pw(p)\varphi_v(\log p-t)=\frac1{2\pi}\int D(2+iy)K_{v,t}(2+iy)\,dy\)。Fubini 条件：\(\sum_p\int|w(p)p^{-1-iy}||K|dy=\mu_2\int|K|dy<\infty\)，\(\mu_2:=\sum_pw(p)/p\le\sum_p\log p/p^2<\infty\)，\(|K(2+iy)|=e^{t+\frac v2(1-y^2)}\) 可积 | 手写已证 |
| 4 | **选矩形与 \(S\).** 取 \(x_0\in(\tfrac12,\tfrac12+\delta)\)，\(L=\max(|\Im\rho|,\sqrt{32/c})\)，紧集 \(Q=[x_0,1]\times[-L-1,L+1]\) 中 \(\zeta\) 只有有限个零点（C5）。取 \(a\in(x_0,\tfrac12+\delta)\) 避开这些零点的实部，\(H\in(L,L+1)\) 避开它们的 \(|\Im|\)。令 \(S=\{\zeta(z)=0:\ a\le\Re z<1,\ |\Im z|\le H\}\)。则 \(S\) 有限；\(\rho\in S\)（\(\Re\rho>\tfrac12+10\delta>a\)，\(|\Im\rho|\le L<H\)）；共轭封闭（C4）；\(S\subset\{\tfrac12<\Re<1\}\)；\(S\) 上 \(r=-m_z\ne0\)；矩形 \(B=[a,2]\times[-H,H]\) 内 \(D\) 的极点恰为 \(S\cup\{1\}\)（\(\Re\ge1\) 无零点，C3），边界上无极点；\(cH^2\ge32\) | 手写已证 |
| 5 | **留数定理.** \(\frac1{2\pi i}\oint_{\partial B}D\,K_{v,t}=\sum_{z\in S\cup\{1\}}r(z)K_{v,t}(z)\) | 经典（C6） |
| 6 | **边界估计**（窗口条件下，常数不依赖 \(T,t\)）。(a) 左边 \(x=a\)：\((a-1)t\le(-\tfrac12+\delta)(1-2\delta)T\le(-\tfrac12+2\delta)T\)，\(\frac v2(a-1)^2\le\frac{cT}8\le\frac{\delta T}8\)，故 \(|K|\le\mathrm{err}(T)\)；\(D\) 在这条紧线段上连续（无极点），有界。(b) 上下边 \(y=\pm H\)，\(x\in[a,2]\)：\((x-1)t\le t\le\frac32T\)，\(\frac v2((x-1)^2-H^2)\le\frac{cT}2-16T\)，故 \(|K|\le e^{(2-16)T}\le\mathrm{err}(T)\)；\(D\) 有界。(c) 右线尾部 \(|y|>H\)：\(|D(2+iy)|\le\mu_2\)；\(cy^2\ge32\) 与 \(cT\ge2\) 给出 \(\frac{cT}2y^2\ge8T+\frac{y^2}2\)，故 \(|K|\le e^{t+\frac{cT}2-8T}e^{-y^2/2}\le\mathrm{err}(T)e^{-y^2/2}\)。合起来：\(\big|\sum_pw(p)\varphi_v(\log p-t)-\sum_{z\in S\cup\{1\}}r(z)K_{v,t}(z)\big|\le C_1\,\mathrm{err}(T)\)（**双边**） | 手写已证（初等不等式） |
| 7 | **素数端截断.** 设 \(D_0=\delta T/20000\)，\(|\log p-t|=|d|\ge D_0\)。由 \(c\le\delta^2/10^{12}\)：\(\frac{D_0^2}{2cT}\ge1250\,T\)，故 \(\frac{d^2}{2cT}\ge1250\,T\,r^2\)（\(r=|d|/D_0\ge1\)），而 \(\log p+(\tfrac12-3\delta)T\le t+|d|+T\le rT+3T\le4Tr^2\)。又 \(2\pi v\ge1\)。所以 \(\varphi_v(\log p-t)\le p^{-1}\mathrm{err}(T)\)，窗口外素数的总贡献 \(\le\mu_2\,\mathrm{err}(T)\)。于是对任何包含 \(\{|\log p-t|<D_0\}\) 的有限素数集 \(\mathcal P\)：\(\sum_{z\in S\cup\{1\}}\Re\big(r(z)K_{v,t}(z)\big)\le\sum_{p\in\mathcal P}w(p)\varphi_v(\log p-t)+C_2\,\mathrm{err}(T)\) | 手写已证 |
| 8 | **对周期光滑.** 固定 \(b_E>0\)，\(|u|\le\delta T\)，\(R\ge\delta T/10000\)，\(t_0=T-u\)。对 \(y\in[0,b_E]\)，\(t=t_0+y\) 满足窗口条件（\(T\ge b_E/\delta\)）；\(\mathcal P=\{|\log p-t_0|\le R\}\) 包含 \(\{|\log p-t|<D_0\}\)（\(T\ge20000b_E/\delta\)）。把第 7 步对 \(y\) 在 \([0,b_E]\) 上积分：\(\int_0^{b_E}K_{v,t_0+y}(z)dy=K_{v,t_0}(z)A(z)\)，\(A(z):=\int_0^{b_E}e^{(z-1)y}dy\)；\(\int_0^{b_E}\varphi_v(\log p-t_0-y)dy=W(\log p-t_0)\)，\(W(x):=\int_0^{b_E}\varphi_v(x-y)dy\)。\(z=1\) 项为 \(r(1)\cdot b_E\cdot1=b_E\)。最后 \(b_EC_2\,\mathrm{err}(T)\le e^{(-\frac12+5\delta)T}\)（\(T\) 大） | 手写已证 |
| 9 | **\(A\)、\(W\) 的性质.** \(A(z)=\frac{e^{(z-1)b_E}-1}{z-1}\)（\(z\ne1\)）；\(A(z)=0\) ⇒ \((z-1)b_E\in2\pi i\mathbb Z\setminus\{0\}\) ⇒ \(\Re z=1\)，故 \(S\) 上 \(A\ne0\)；\(A(\bar z)=\overline{A(z)}\)；实 \(x\) 处被积函数为正，\(A(x)>0\)。\(W\ge0\)；\(|W'(x)|=|\varphi_v(x)-\varphi_v(x-b_E)|\le(2\pi v)^{-1/2}\le1\)，1-Lipschitz；\(\sum_{k\in F}W(x+kb_E)=\sum_{k\in F}\int_{x+(k-1)b_E}^{x+kb_E}\varphi_v\le\int\varphi_v=1\) | 手写已证 |

∎

**量词核对.** \(S\) 依赖 \((\delta,\rho,c)\)（经 \(a,H\)），不依赖 \(b_E,T\)；\(A\) 只依赖 \(b_E\)；\(W\) 只依赖 \((b_E,cT)\)，不依赖 \(u,R\)；\(T\) 的门槛依赖 \((\delta,c,b_E)\) 与 \(C_1,C_2\)。与 `Explicit` 的次序 \(\delta\to\rho\to\forall^{\to0^+}c\to\exists S\to\forall b_E\to\exists A\to\forall^\infty T\to\exists W\to\forall u,R\) 一致（本证明对**一切** \(c\in(0,\delta^2/10^{12}]\) 成立，强于「最终」）。

**常数的有效性.** \(C_1\) 含 \(D\) 在矩形三条边上的上界，依赖 \(\zeta\) 在 \(\{\Re=a\}\)、\(\{|\Im|=H\}\) 上与零点的距离；可原则上计算，但本文不给数值。它不影响任何量词。

**PE-4b 结论.** H1(\(\mathbb Q\)) **可以独立证明**，本周写出手写证明（待审核）。仍依赖的输入只有经典结果 C1–C6，**没有外部未核验输入，没有卡点**。不需要零点计数、\(\zeta'/\zeta\) 在横线上的增长估计（Titchmarsh 类）、零点密度估计：固定高度矩形的横边由 Gaussian 因子 \(e^{-\frac{cT}2y^2}\) 压制（\(cH^2\ge32\)）。这一结构与外部 `Gaussian/Proof.lean`、`Contour.lean` 相同（外部声明已读）；本文是对 \(\mathbb Q\) 情形的逐步验证，不是新方法。P42 的数学部分可在审核确认后关闭。

### 4.3 PE-4c：`Smoothed` ⇒ `BandExcess`（`RoundStatement`）

> **审核状态（2026-12-21）：完整证明未通过，缺口识别通过。** 第三周补缺口（最后一格、周期回绕）与 `Fits` 十六条逐项对照见 [`Month11_RoundStatement.md`](Month11_RoundStatement.md)；本节正文保持第二周提交时的版本。

**陈述**（外部声明已读，`ERH/Primes/Round/Statement.lean :: RoundStatement`；量词与假设的机械核对见 `PrimeExcess.md` §3.10）：\(\forall q>1,\ J\ge10^5\)，\(\forall^\infty b\)（\(m=b^J\)），\(\forall H\subset[1/b,b]\)、\(d\)、\(0\le w(p)\le\log p/p\)：`Smoothed b m q H d w` ⇒ \(\exists L,\mathrm{core}\)：`RegularL b m q L core` ∧ `BandExcess b m q H core d w`。

**独立证明要点（概率方法；本周手写，待审核）.** 记 \(B=\log q\)，对数坐标 \(y_p(s)=\log p-\log X+\log s\)，\(s\in H\) 时 \(\log s\in[-\log b,\log b]\)。

| 步 | 内容 | 量级核对 | 标注 |
|---|---|---|---|
| R1 | **相关素数.** `Smoothed` 只看 \(|y_p|\le\frac{\log b}2\)，于是 \(p\in[X/b^2,Xb^2]\)：个数 \(\le U=Xb^2\)；相邻素数对数间隔 \(\ge\frac1{p+1}\ge\frac1U\)（不用素数定理）；单个权重 \(\le\frac{\log p}p\le M:=\frac{b^3}X\)（\(\log U\le b\)） | — | 手写已证 |
| R2 | **网格与随机提升.** 把对数圆 \(\mathbb R/B\mathbb Z\) 分成 \(n=Xb^4\) 格（宽 \(\approx B/n<1/(2U)\)：每个提升格至多含一个相关素数）。对第 \(i\) 格独立地随机选提升 \(k\)，概率 \(\pi_{i,k}=W(c_i+kB)\)（\(c_i\) 为格内一点；\(\sum_k\pi_{i,k}\le1\)，剩余概率给任一位于 \([-\log b,\log b]\) 的默认提升）。\(L\) = 所选提升格之并（指数化后），自动是基本域、对数长度恰为 \(B\)、\(\subset[1/b,b]\)（\(4B\le\log b\)），区间数 \(\le n=m^2b^{104}\le m^{100}\) | \(W\) 1-Lipschitz：格内近似误差每个素数 \(\le B/n\)，总计 \(\le(4\log b+O(1))B/n\ll b/m\) | 手写已证 |
| R3 | **core.** 每格两端各去掉 \(\delta'=m^{-32}\)。core 的对数长度 \(\ge B-2n\delta'=B-2m^{-30}b^{104}\ge B-m^{-3}\)；core 的 \(m^{-100}\) 邻域在 \(L\) 内部（\(m^{-100}<\delta'\)） | 已核对 | 手写已证 |
| R4 | **单个伸缩的集中性.** 固定 \(s\)，各格的贡献独立、取值于 \([0,M]\)。期望 \(\ge\) `Smoothed` 的和 \(-\) R2 误差 \(-\) 近切点素数的损失。Hoeffding：偏离 \(\lambda=\frac b{4m}\) 的概率 \(\le\exp\big(-\frac{2\lambda^2}{nM^2}\big)=\exp\big(-\frac{X}{8m^2b^8}\big)=\exp(-b^{92}/8)\) | 已核对（\(X/m^2=b^{100}\)） | 经典（Hoeffding 不等式）+ 手写 |
| R5 | **对一切 \(s\in H\) 一致.** 取 \(\log s\) 的间隔 \(\delta'\) 的网，点数 \(\le2m^{32}\log b+1\)；并集界 \(2m^{32}\log b\cdot e^{-b^{92}/8}<1\)（\(b\) 大，\(J\) 固定）。网点之间 \(\log s\) 移动 \(\le\delta'\)，只有距切点 \(\le3\delta'\) 的素数可能进出 core | \(m^{32}=b^{32J}\)，被 \(e^{b^{92}/8}\) 压过 | 手写已证 |
| R6 | **切点分散.** 需要：对每个伸缩，距切点 \(\le3\delta'\) 的相关素数个数很少（每个至多损失 \(M\)；允许总数到 \(\frac{b}{4mM}=\frac{mb^{98}}4\)）。等宽格（步长 \(d\approx B/n\)）时，这等价于 \(\{y_p\bmod d\}\) 在圆 \(\mathbb R/d\mathbb Z\) 上 \(6\delta'\)-分离；对一对素数，坏的 \(d\) 构成总测度 \(\lesssim\delta'\log n\) 的集合；对 \(U^2\) 对求和，坏集测度 \(\lesssim U^2\delta'\log n=m^{-28}b^{204}\log n\ll B/n\)，故存在好的 \(d\)，此时**每个伸缩至多一个**素数近切点，损失 \(\le M\) | 已核对量级 | 手写论证要点；**缺口**：\(B\) 不是 \(d\) 的整数倍时最后一格的处理、周期回绕处的切点 |
| R7 | **合计.** 余量：`Smoothed` 给 \(2b/m\)；损失 \(\frac b{4m}\)（Hoeffding）\(+3M\)（切点、网间移动）\(+\) R2 误差 \(\le\frac bm\)。得 `BandExcess` 的 \(\frac{\log q}d+\frac bm\) | \(M=b^3/X\ll b/m\) | 手写已证 |

**PE-4c 结论.** `RoundStatement` 是**纯组合 / 概率**的引理，不涉及 \(\zeta\)、L 函数或素数定理（素数只作为对数间隔 \(\ge1/U\)、权重 \(\le M\) 的有限点集出现），可以独立证明。本周写出证明要点并核对了全部量级；**缺口**：R6 中最后一格与周期回绕的细节没有写出；外部 `Round/Numerics.lean :: Fits` 的十六条不等式没有逐条对照（本文用自己的参数，与外部一致之处：\(n=Xb^4\)、\(\delta'=m^{-32}\)、\(U=Xb^2\)、\(M=b^3/X\)、网点数 \(2\log b/\delta'+1\)）。等级：手写证明要点（待审核），不是独立验证完成。外部用确定性贪心（`Round/Choice.lean :: choose_options`，指数矩的悲观估计）代替概率空间，数学上等价于这里的 R4–R5。

### 4.4 `BandExcess` ⇒ `Excess` 的衔接（第八个月未处理）

外部 `ERH/Primes/Theorem.lean :: frequently_of_smoothed`（private；本人逐行读）：取 \(b=q^t\)，则 \(m=b^J=q^{tJ}\) 满足 `Scale` 的 `m_pow`；`RoundStatement` 与 `Selects` 的「最终」滤子沿 \(t\to\infty\) 取交；用 `RoundStatement` 给出的 \((L,\mathrm{core})\) 与 `Selects` 给出的 \(H\)（含 `RegularH`）组装 `Scale`；`Scale.Excess` 按定义就是该 `BandExcess`（`Primes/Excess.lean`）。

**结论（本项目机械核对）.** 这一环没有数学内容，是打包。结论从「对一切大 \(b\)」变成「频繁」，原因只是 `Scale` 要求 \(m\) 是 \(q\) 的幂。

---

## 5. 对后续的意义（供 Gate 使用，不是新路线）

1. 在 \(\mathbb Q\) 上，零点端（①②③）可以完全由本项目手写证明，剩余缺口是 R6 的细节。外部路线的数学难点全部在比较端：GB-3（价格的存在性、乘积公式、Dwork 局部整除、Chebotarev 密度）与 GB-4（几何构造下界）。
2. A1 的回答「同类」说明：第十个月推论 4.2 对「零点入口必须是什么形状」的判断，与外部路线的实际做法一致。外部路线绕开推论 4.2 的框架限制，靠的是两件本项目此前没有的东西：在一族伸缩上一致的单侧偏差（显式公式 + 块引理），以及把它变成局部整除量的价格 / 乘积公式机制（GB-3）。
3. A3 显示乘积公式是 GB-3 与 GB-4 唯一可靠的区别。本项目第十个月方向 B 的饱和斜率 \(\iota\) 不满足乘积公式，单调方向也与价格相反（定理 5.1、推论 5.2）。所以任何「替代价格」的候选都必须先回答乘积公式从哪里来。

## 6. 不声称

- 不声称外部 `Explicit`、`RoundStatement`、`Selects`、GB-3、GB-4 已由本项目复核；本文对 \(\mathbb Q\) 给出的是手写证明（H1）与证明要点（`RoundStatement`），待审核。
- 「非临界零点 ⇒ `Smoothed`」不是 RH 的证明，也不是 RH 的证据；外部主定理的比较端（GB-3、GB-4）本项目未复核。
- 外部 gain 是几何张量价格之差，不是 von Neumann 熵；不假定二者有任何对应。
- 不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
