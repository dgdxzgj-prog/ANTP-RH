# 抽象算术增益与矛盾比较（第八个月第 4 周，W08-13、W08-14、W08-16）

**状态标注。** 本文每条结论都标明来源，三类状态分开，互不替代：

- **外部声明已读**：读了 `openai/math @ d8a83e95` 的陈述或文档，没有核对证明；
- **本项目机械核对**：本项目对外部文本做过逐字或结构上的核对（第 1 周，`IndependentVerification.md`）；
- **独立数学验证**：本项目给出了自己的证明。本周只有 Lean 抽象定理属于这一类，而且它们只涉及逻辑结构。

外部仓库的结论是外部声称，本项目未复核。外部的 gain 是几何张量价格之差，不是 von Neumann 熵；它与第七个月的 \(\Delta I\)、\(e\) 不是同一个对象，本项目不假定二者之间有任何映射。

**本周交付的是逻辑接口，不是算术结论。** 本项目没有构造任何价格、任何张量、任何具体上界或下界。抽象矛盾不能代替具体矛盾；Gate D 的具体部分「未到达」（§6）。

黎曼猜想未由本项目证明。

**第 4 周审核（2026-12-20，[`Audit/Month08_Week04.md`](../../../Audit/Month08_Week04.md)）**：抽象增益定义通过；上下界与抽象矛盾定理通过；本周综合 B+，有条件通过。审核同意 §6 的桥梁评估与停止扩张增益层代码的判断。本文无需修改；块引理的修订在 `PrimeExcess.md` §3.3。

---

## 1. 统一增益对象（W08-13）

### 1.1 外部定义（本项目机械核对，第 1 周）

`ERH/Comparison/Gain.lean :: gain`：

```text
gain H J V lows y = (J.center (V.withFinal lows y) − H.center V − charge lows) / n
```

论文式 `r:normalized`（第 2715 行）与之一致：\(e(T)=\dfrac{J(T^+)-H(T)-\mathcal B_{\rm low}}{n}\)。上界与下界都对这一个函数作陈述，没有第二套归一化（`IndependentVerification.md` §5）。

### 1.2 各分量的类型与含义

| 分量 | 外部对象 | 类型 / 定义域 / 值域 | 状态 |
|---|---|---|---|
| \(T\) | 视图 `V`：数域 \(K\) 上、位于某个布局的标签张量 | 依赖类型的配置数据；下界的存在量词跨越 `(E, ι, n, V, lows, y)` | 外部声明已读 |
| \(T^+\) | `V.withFinal lows y`：在 \(T\) 上加入低位剩余拷贝（位置 \(V_i\)）与最终拷贝（位置 \(D/100\)），在剩余域 `ZMod q` 上取值 | 与 \(T\) 不在同一个域上：\(T\) 在 \(K\) 上，\(T^+\) 在 \(\mathbb F_q\) 上 | 外部声明已读 |
| \(q\) | 数字素数 `Q : DigitPrime K` 的 `Q.q` | 素数；分裂与主理想条件放在 `DigitPrime` 中（`IndependentVerification.md` §7 第 7.3 行）；下界侧要求 \(10^6\le q\) | 机械核对（阈值）；条件的作用未核对 |
| \(H\) | `H : ColdPrice K` | 冷价格：在布局与张量上取值于 `WithBot ℝ`，零张量取 \(\bot\)；字段包括张量积可加、标量、局部核单调、不交直和为 LogSumExp、位置齐次。这些是**结构体字段（公理化性质）**，不是一个具体泛函 | 外部声明已读 |
| \(J\) | `J : ColdPrice (ZMod Q.q)` | 同上，在 \(\mathbb F_q\) 上 | 外部声明已读 |
| `center` | 视图的价格，零张量记 0 | 实数 | 外部声明已读 |
| \(B\) | `charge lows`：低位信号的成本 \(\log q\sum_i\int(V_i\cdot P-h_{K_i}(P))_+\,d\mu\) | 实数；积分号内是正部，故 \(B\ge0\)（外部定义的直接读法，未核对） | 外部声明已读 |
| \(n\) | 输出通道数 | 自然数；`Admissible` 是否蕴含 \(n\ge1\) **未核对**（§4 第 2 项） | 未核对 |
| 归一化 | 除以 \(n\) | 实数除法 | 机械核对 |

**与第七个月的区别。** 第七个月的 \(\Delta I=\sum_oS(\rho_o)-S(\rho_O)\) 是密度矩阵的熵差，恒 \(\ge0\)，并且受维数障碍 \(e\le\max_o\log d_o\) 约束（`ATNP/Tensor/InformationLowerBound.lean :: gainRate_le_log_max`）。外部 gain 是两种价格之差减去成本，可以为负（§4 第 1 项），也没有维数障碍。二者不混同。

### 1.3 本项目的抽象（独立数学验证，Lean）

`ATNP/Tensor/ArithmeticGain.lean` 只保留算术形状，把价格、张量、可容许性都抽象掉：

- `ATNP/Tensor/ArithmeticGain.lean :: normalizedGain`：\((j,h,B,n)\mapsto(j-h-B)/n\)，\(n\in\mathbb N\) 强制转换到 \(\mathbb R\)；Lean 约定 \(x/0=0\)。
- `ATNP/Tensor/ArithmeticGain.lean :: configGain`：给定基价格 \(H:X\to\mathbb R\)、增广价格 \(J:X'\to\mathbb R\)、配置空间 \(Y\) 上的 `base : Y → X`、`aug : Y → X'`、`charge : Y → ℝ`、`n : Y → ℕ`，令 \(G(y)=\) `normalizedGain (J (aug y)) (H (base y)) (charge y) (n y)`。

对应关系：\(X\) 对应 \(K\) 上的视图，\(X'\) 对应 \(\mathbb F_q\) 上的视图，`base` 对应 \(y\mapsto V\)，`aug` 对应 \(y\mapsto\) `V.withFinal lows y`，\(H,J\) 对应 `center` 复合价格。价格取值于 \(\mathbb R\) 而非 `WithBot ℝ`，即已经采用「零张量记 0」的约定。下界侧跨越不同类型 \((E,\iota,n)\) 的配置，在抽象中用一个 \(\Sigma\) 类型作为 \(Y\)。

性质（全部无条件，`ArithmeticGain.lean`）：

| 声明 | 内容 |
|---|---|
| `normalizedGain_zero_outputs` | \(n=0\) 时增益为 0 |
| `normalizedGain_le_iff` | \(n>0\) 时 \(G\le U\iff j-h-B\le nU\)（外部上界证明的 `div_le_iff₀` 一步） |
| `le_normalizedGain_iff` | \(n>0\) 时 \(L\le G\iff nL\le j-h-B\) |
| `normalizedGain_neg_iff` | \(n>0\) 时 \(G<0\iff j<h+B\) |
| `normalizedGain_anti_charge` | 对 \(B\) 单调不增 |
| `normalizedGain_shift`、`normalizedGain_smul` | 价格平移、缩放的效果 |

---

## 2. 上下界接口与假设清单（W08-14）

### 2.1 抽象接口（Lean，`ATNP/Tensor/GainContradiction.lean`）

数据：价格对 \(x:P\)，尺寸参数 \(c:C\)，尺度 \(s:S\) 及其滤子 \(F\)，配置 \(y:Y\)，可容许集 `adm x c s`，增益 \(G\,x\,y\)，超额谓词 \(E\,s\)。

\[
\textbf{UpperBound:}\quad \exists x,\ \forall c,\ \exists B,\ \forall^{\!F} s,\ E(s)\Rightarrow\forall y\in\mathrm{adm}(x,c,s),\ G(x,y)\le B,
\]
\[
\textbf{LowerBound:}\quad \forall x,\ \exists c,\ \forall R,\ \forall^{\!F} s,\ \exists y\in\mathrm{adm}(x,c,s),\ R\le G(x,y).
\]

两个界都以显式假设（`Prop` 定义）出现，不是公理。

### 2.2 假设清单

| 项目 | 上界（外部 `ArithmeticBound`） | 下界（外部 `GainLowerBound`） | 本项目抽象 |
|---|---|---|---|
| 所需假设 | Galois 数域 \(K\)；定性 `Chebotarev K`；数字素数 \(Q\) | 数域 \(K\)；数字素数 \(Q\)，\(10^6\le q\) | 无：两个界都是假设 |
| 是否使用超额 | **是**：结论内部带前提 `s.Excess g` | **否**：陈述不含 `Excess`、`Chebotarev`（机械核对） | `UpperBound` 带 \(E\)；`LowerBound` 的定义**没有** \(E\) 参数 |
| 参数范围 | \(\forall\) `sa g C`；尺度 \(s\) 沿 `Scale.large Q.q sa` 最终成立 | \(\forall\) `sa`；同一滤子 `Scale.large Q.q sa` | 同一个滤子 \(F\)；`sa`、\(g\) 在外部固定 |
| 非零性 / 正性 | \(n>0\) 用于 `div_le_iff₀`（未核对 `Admissible` 是否保证） | 构造出的配置 \(n\) 由构造给出 | `normalizedGain_le_iff` 显式要求 \(0<n\) |
| 常数 | Lean：\(B=5\)，与 \(C\) 无关；论文：\(e\le o(1)\) | Lean：只证「可任意大」；论文：\(e\ge\frac{\Delta\log q}{100}\lfloor\sqrt{\log m}\rfloor-o(\cdot)\) | 只需「有界」对「任意大」 |
| 局部域信息 | **需要**：\(H\) 在 \(\overline{\mathbb Q}\) 上满足乘积公式，\(J\) 是其约化；辅助完全分裂素数 \(p\)；Dwork 局部数据与七条定律（`ProofArchitecture.md` §2.4；P35） | 需要数字素数的 Frobenius / 幂结构（构造内部，未读） | 无 |
| 张量独立性 | 未读 | 未读（构造用到的张量独立性未核对） | 无 |
| 量词 | **存在**一对价格 | **任意**一对价格 | 同左 |

### 2.3 状态

两个外部界：外部声明已读，证明只读到入口层（`ClaimInventory.md` GB-3、GB-4）。本项目没有它们的任何证明，也没有任何具体实例；见 §6。

---

## 3. 量词结构与外部比较定理的对应（W08-14）

### 3.1 抽象矛盾定理（独立数学验证，Lean）

- `ATNP/Tensor/GainContradiction.lean :: gain_contradiction_pointwise`：\(g\le U\)、\(L\le g\)、\(U<L\) ⇒ `False`。
- `ATNP/Tensor/GainContradiction.lean :: eventually_not_excess`：`UpperBound` 与 `LowerBound` ⇒ \(\forall^F s,\ \neg E(s)\)。
- `ATNP/Tensor/GainContradiction.lean :: gain_contradiction`：再加 \(\exists^F s,\ E(s)\) ⇒ `False`。
- `ATNP/Tensor/GainContradiction.lean :: gain_contradiction_configGain`：同一陈述，其中 \(G\) 是价格对 \(x=(H,J)\) 的 `configGain`。

### 3.2 证明步骤与外部 `critical_line_of_comparison` 的逐步对应

外部步骤见 `ProofArchitecture.md` §2.1（本项目机械核对）。

| 抽象证明 | 外部第几步 | 量词如何相遇 |
|---|---|---|
| 从 `UpperBound` 取出 \(x\) | 第 5 步：`upper K cheb Q` 给出 \((H,J)\) | 上界侧 \(\exists x\) |
| 把**同一个** \(x\) 交给 `LowerBound`，取出 \(c\) | 第 6 步：`lower … params H J` 给出 \(C\) | 下界对 \(\forall x\) 成立，故可在上界选出的 \(x\) 上实例化 |
| 把 \(c\) 交给上界，取出 \(B\) | 第 7 步：`bound params g C` 给出 \(B\) | 上界对 \(\forall c\) 成立 |
| 取 \(R=B+1\)，下界给出最终成立的构造 | 第 8 步：取 \(R>B\) | 下界对 \(\forall R\) 成立，且 \(c\) 在 \(R\) 之前选定 |
| 两个「最终」相交，与「频繁」相交非空 | 第 8 步：`filter_upwards` | 频繁 ∩ 最终 ≠ ∅ |

抽象中的滤子 \(F\) 与谓词 \(E\) 对应外部第 4 步取出的 `params` 与 \(g\)：\(F=\) `Scale.large Q.q params`，\(E=\) `fun s => s.Excess g`。外部上界对 \(\forall\) `sa g` 成立，比较定理只用到 `sa = params` 与这一个 \(g\)；抽象接口是这一特化。

### 3.3 必要的次序

上述每一处次序都不可交换。§4 第 6–8 项给出 Lean 中的具体实例，说明三种弱化下三个假设可以同时成立，因此矛盾消失：

1. 下界中 \(\exists c\,\forall R\) 换成 \(\forall R\,\exists c\)：`swappedLower_consistent`；
2. 下界只频繁成立（而非最终成立）：`frequentLower_consistent`；
3. 上下界用不同的可容许集：`separateAdmissible_consistent`。

---

## 4. 条件审查（W08-16）

| # | 检查项 | 结论 | 证据 |
|---|---|---|---|
| 1 | \(G\) 是否可能为负 | **可以**。\(n>0\) 时 \(G<0\iff J(T^+)<H(T)+B\)。比较定理不需要符号：上界的 \(B\) 可为任意实数 | `normalizedGain_neg_iff` |
| 2 | \(n=0\) | Lean 约定下 \(G=0\)。这样的配置在 \(R>0\) 时不能作为下界的见证；若被上界量化，只迫使 \(B\ge0\)。但「\(G\le U\iff j-h-B\le nU\)」要求 \(n>0\)。外部 `Admissible` 不蕴含 \(n\ge1\)，但外部上下界都在量词中要求 `[NeZero n]`（第九个月第 1 周机械核对，§4.2） | `normalizedGain_zero_outputs`、`normalizedGain_le_iff` |
| 3 | 空张量、退化张量 | 外部零张量的价格为 \(\bot\)，`center` 记 0（外部声明已读）。此时 \(G=(J(T^+)-B)/n\)。`Admissible` 不排除退化输出；两个界都要求 \(E\) 非空（第九个月第 1 周机械核对，§4.2） | `ClaimInventory.md` TS-4 |
| 4 | \(q\) 是否必须为素数 | 抽象定理不涉及 \(q\)。外部：\(J\) 定义在 `ZMod Q.q` 上，价格要求域，故 \(q\) 为素数；上界还需要 `DigitPrime` 的分裂与主理想条件，下界需要 \(q\ge10^6\) | 机械核对（阈值） |
| 5 | 测量不定义 | 价格取值于 `WithBot ℝ`；外部声称只有零张量取 \(\bot\)。本项目抽象取 \(\mathbb R\) 值，即采用 `center` 的约定 | 外部声明已读 |
| 6 | 量词次序（\(c\) 与 \(R\)） | 交换后三个假设可同时成立，矛盾消失 | `swappedLower_consistent` |
| 7 | 下界最终 / 频繁 | 下界只频繁成立时，可以恰好落在超额不成立的尺度上，矛盾消失 | `frequentLower_consistent` |
| 8 | 上下界是否同一对象、同一参数范围 | 必须同一个 `adm`、同一个 \(G\)、同一个 \(F\)。用不同的可容许集时矛盾消失。外部：同一对价格、同一 `Admissible Q s C`、同一 `gain`（机械核对） | `separateAdmissible_consistent`；`IndependentVerification.md` §3 |
| 9 | 下界是否暗用目标结论 | Lean：`LowerBound` 的定义没有 \(E\) 参数，句法上不能使用超额。外部：`GainLowerBound` 的陈述不含 `Excess`、`Chebotarev`；文件导入闭包不含 ζ、主定理、素数超额模块（文件导入层，`IndependentVerification.md` §6）。**声明调用层与证明依赖层未检查** | 定义；外部文件闭包 |
| 10 | 上界是否真正使用超额 | **必须使用**。不用超额的上界与下界在任何非平凡滤子上不相容；所以任何具体上界的证明都必须真正用到超额，否则它与下界一起会推出矛盾 | `not_unconditionalUpper_and_lower` |
| 11 | 假设是否空洞 | 不空洞：没有超额时，两个界可以同时成立；矛盾只来自它们与频繁超额的合取 | `upper_lower_consistent_without_excess` |
| 12 | 滤子的非平凡性 | 「频繁」在 \(\bot\) 上为假，故 \(\exists^F E\) 自动推出 \(F\ne\bot\)，不需要额外假设；不用超额的版本显式要求 `F.NeBot` | `gain_contradiction`、`not_unconditionalUpper_and_lower` |
| 13 | 参数增长是否相容 | 抽象版本只需「有界」对「任意大」。论文版本：上界 \(o(1)\)，下界 \(\asymp\frac{\Delta\log q}{100}\sqrt{\log m}\)，在同一尺度族上比较（外部声称）。第七个月已证 \(\sqrt{\log m}\) 增长在 von Neumann 熵模型中不可能（`ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod`）；外部增长发生在几何价格中，二者不矛盾，也不互相支持 | `ClaimInventory.md` GB-2 |
| 14 | 超额谓词与第 3 周结论的关系 | 抽象 \(E\) 是不透明谓词。外部的 \(E\) 是 `s.Excess g`（带状超额）。第 3 周的命题 E′ 与命题 S 条件化于 H1(ℚ)，最远只到外部 `Smoothed`，到 `BandExcess` 还需要外部 `RoundStatement`（未复核）。**命题 E′ 不作为本周任何上界或下界的输入** | `PrimeExcess.md` §3.4、§3.5 |

### 4.2 P50 审查（第九个月第 1 周，2026-12-20）

在只读副本 `d8a83e9` 中按声明名逐字段读了 `ERH/Comparison/Gain.lean :: Admissible`、`gain`、`UnboundedGain`、`GainLowerBound`，`ERH/Activation/Statement.lean :: ArithmeticBound`，`ERH/Price/View/Cost.lean :: Price.center`，`ERH/Price/View/Defs.lean :: View.center`。第九个月计划 C1：上游 `25d68c0` 的 ERH 目录与 `d8a83e9` 逐字节相同，结论对两版都适用。状态：**本项目机械核对**（逐字读定义与量词），不是独立数学验证。

| 问题 | 结论 | 依据（声明名） |
|---|---|---|
| `Admissible` 是否要求 \(n\ge1\)、\(E\) 非空 | **不要求**。`Admissible Q s C V lows y` 只有三个字段：`low`（低位信号条件）、`height`（每个输出的宽度 \(\le s.m\cdot Q.c+C\sqrt{\log s.m}\)）、`tag`（标签测试）。其文档写明「We always use finite nonempty `E`, positive `n`, though not needed as parameters in the definition itself」 | `Admissible` |
| 上界是否只量化 \(n\ge1\)、\(E\) 非空的配置 | **是**。`ArithmeticBound` 的最内层量词是 `∀ {E} [Finite E] [Nonempty E] {ι} [Fintype ι] {n} [NeZero n] …, Admissible … → gain … ≤ B` | `ArithmeticBound` |
| 下界的见证是否满足 \(n\ge1\)、\(E\) 非空 | **是**。`UnboundedGain` 的存在量词显式给出 `(_ : Nonempty E)`、`(_ : NeZero n)` | `UnboundedGain` |
| `center` 何时取约定值 0 | `Price.center V := (p.cost V.center 1).unbotD 0`：在中心化视图上、系数全为 1 的张量的价格；文档称「A real number when X nonempty; we use the dummy real value 0 if X empty」。两个界都要求 \(E\) 非空，故在比较中用到 `H.center V` 时，按外部文档不会落到约定值。`V.withFinal lows y` 的标签类型同为 \(E\)。「\(X\) 非空时价格不是 \(\bot\)」是外部文档的说法，本项目未核对其证明 | `Price.center`、`View.center` |
| 是否排除零张量、退化配置 | `center` 用的是全 1 系数，\(E\) 非空时张量不为零（定义层面）。`Admissible` **不**排除输出 \(y\equiv0\)、单个输出、单点 \(E\) 等退化配置；`height` 对 \(y=0\) 自动成立。这些配置被上界一并量化，不影响上界的逻辑形状；它们能否作为下界见证取决于其增益，属于外部构造（未核对） | `Admissible`、`gain` |
| 上界证明中 `div_le_iff₀` 一步的前提 | 需要 \(0<n\)，由 `[NeZero n]` 提供；与本项目 `normalizedGain_le_iff`（要求 \(0<n\)）一致。本项目 `normalizedGain_zero_outputs`（\(n=0\) 时为 0）在外部两个界中都不会被触发 | `ArithmeticBound`；`ATNP/Tensor/ArithmeticGain.lean` |

**P50 处理**：定义与量词部分关闭（本项目机械核对）。剩余部分——`cost` 只在空标签时为 \(\bot\) 的证明、退化配置能否成为下界见证——属于外部价格理论与外部构造，并入 P47、P49，不单独保留。上表第 2 行改写了本节表格第 2、3 项中的「未核对」。

### 4.1 数值合理性检查（可选项，标准库）

`Research/Experiments/Month08/Week04/block_lemma_check.py`（输出 `block_lemma_check.log`），按 `PrimeExcess.md` 引理 3.3 的陈述重写，不复用旧脚本。对若干 \((\lambda_j,\gamma_j)\) 组合，用随机搜索在 \(\{\max b=1\}\times\)环面上找 \(\max_{[0,L]}f_{b,\theta}\) 的最小值：

| 情形 | \(L=1\) | \(L=5\) | \(L=20\) |
|---|---|---|---|
| 数对两两不同、\(\gamma>0\)（三项） | \(+0.78\) | \(+2.91\) | \(+124.8\) |
| \(\lambda\) 相同、\(\gamma\) 相近（\(1.0\)、\(1.1\)） | \(-1.87\) | \(-0.09\) | \(+2.78\) |
| 去掉 \(\gamma>0\)（\(\gamma=0\)） | \(-1\) | \(-1\) | \(-1\) |
| 去掉两两不同（重复数对） | \(-0.15\) | \(0\) | \(+0.03\) |

显式见证：\(\lambda=0.3\)、\(\gamma=0\)、\(\theta=\pi\) 时 \(f(v)=-e^{0.3v}\)，在 \([0,20]\) 上最大值为 \(-1\)；重复数对、\(b=(1,1)\)、\(\theta=(0,\pi)\) 时 \(f\equiv0\)。

读法：

- 两个假设（\(\gamma_j>0\)、数对两两不同）各自必要：去掉任一个，结论失败。
- \(\gamma\) 相近时短区间上会出现负值，说明 \(L_1\) 必须足够长，量级约为 \(2\pi/\min|\gamma_j-\gamma_k|\)。这与引理中 \(L_1\) 只依赖数对、不有效的说法一致。
- 局限：随机搜索给出的是真实下确界的**上方**估计（重复数对一行在 \(L=20\) 处为 \(+0.03\)，而真实值为 0，就说明了这一点）。所以正值不证明任何东西，只是没有发现反例。这不是证明，也不是独立数学验证。

---

## 5. 与第 3 周审核的衔接

- 审核八.5：命题 E′ 不接入 Lean。本周 Lean 只有张量层的抽象接口，闭包不含素数、零点或 ζ（`scripts/Month08DependencyAudit.lean` 检查）。
- 审核四：本周「以抽象增益接口和矛盾逻辑为主」。抽象定理是后续证明的接口，不是研究创新点（`Month08.md` W08-15）。

---

## 6. 桥梁评估（审核四：「如果这个桥梁无法成立，就应当及时调整算术张量路线」）

要把抽象定理实例化为一个具体矛盾，需要以下四件事全部成立。本项目的现状：

| # | 需要的输入 | 外部 | 本项目 |
|---|---|---|---|
| 1 | 具体价格对 \((H,J)\)：满足价格公理的冷价格，\(H\) 在 \(\overline{\mathbb Q}\) 上满足乘积公式，\(J\) 为其约化 | `ColdPrice.exists_pf`（经 `[ACH]` Theorem A.1，外部声称） | **无**（P35、P47） |
| 2 | 具体上界：超额 ⇒ 增益有界（桥梁本身） | `arithmeticBound`（Chebotarev、辅助素数、Dwork 局部数据、七条定律，外部声称） | **无**（P34、P48） |
| 3 | 具体下界：任意价格对的增益可任意大 | `gainLowerBound`（数字素数、时钟、扇出、共振，外部声称） | **无**（P36、P49） |
| 4 | 频繁超额 | `primeTarget`（外部声称） | 条件化：命题 S 依赖 H1(ℚ)（P42）与外部 `RoundStatement`；Landau 路线只给振荡（P41） |

**判断。**

- 桥梁（第 2 项）在本项目中**没有建立**，也没有部分结果。它依赖的局部域工具（乘积公式、Dwork 斜率、约化）属于第九个月 Frobenius / Dwork 的范围，本月没有开始。
- 抽象接口本身已经确定，并且经过条件审查：同一对象、同一参数、量词次序固定、下界不使用超额、上界必须使用超额。
- 本项目没有理由继续扩大形式化代码：在第 1–3 项出现任何具体数学输入之前，新增 Lean 模块只会是同一抽象接口的重述。这一判断写入 `Audit/Month08.md` 的 D8-C。

---

## 7. 不声称

- 不声称已证明任何具体增益上界或下界；不声称本项目复现了外部 `ArithmeticBound`、`GainLowerBound` 或 `critical_line_of_comparison`。
- 不声称命题 E′ 或命题 S 已经通过审核，也不把它们用作增益的输入。
- 不声称外部 gain 与 von Neumann 熵、与第七个月的 \(\Delta I\) 有任何关系。
- 不声称 RH、Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- 黎曼猜想未由本项目证明。
