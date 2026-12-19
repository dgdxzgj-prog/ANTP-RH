# 外部 ERH 证明：关键风险审查（W08-04）

第八个月第 1 周，2026-12-19。依据 `openai/math @ d8a83e95`。`ERH/` 指 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/`；「论文」指 ERH 论文 `build/main.tex`，附行号。命题编号（CMP-、PE-、TS-、LD-、GB-、DP-）见 [`ClaimInventory.md`](ClaimInventory.md)，结构图见 [`ProofArchitecture.md`](ProofArchitecture.md)。

**证据等级。** 每条结论标明依据：

- **机械**：本项目直接读出的文件事实，包括声明陈述、导入关系和闭包文本扫描；
- **阅读**：本项目阅读论文或 Lean 证明文本后的理解，没有复核证明；
- **外部声称**：本项目未复核。

本文件不判断外部证明是否正确。它回答的是：在进入第 2 周形式化之前，结构上有哪些地方可能出问题，哪些已经排除，哪些仍未知。

所有数学结论均为外部声称，本项目未复核。

---

## 汇总

| # | 风险 | 回答 | 依据 |
|---|---|---|---|
| 1 | 素数超额是否需要额外的均匀性 | **接口层面不需要**：只要求固定参数下沿尺度滤子「最终」成立；内部均匀性（标签、通道、输出数 \(n\)）在上界证明内部，未核对 | 机械 + 阅读 |
| 2 | 参数选择是否依赖未证假设 | **陈述层面没有**：主定理无前提，闭包扫描没有 `axiom` / `sorry`；Lean 的整数化尺度与论文是否等价，未核对 | 机械 |
| 3 | 上下界是否作用于同一张量对象 | **是**：同一对价格 \((H,J)\)、同一个 `gain` 函数，下界构造出的配置正是上界量化的 admissible 配置 | 机械 |
| 4 | 局部域之间的比较是否有严格依据 | **部分回答**：依据是单一的特征 0 价格 \(H\)（定义在 \(\overline{\mathbb Q}\) 上，满足乘积公式）及其在剩余域上的约化 \(J\)；外部 Lean 有证明，与 `[ACH]` 的对应未确认，证明未读 | 机械 + 阅读 |
| 5 | 上下界的归一化是否一致 | **是**：两侧用同一个 `gain`（同一 `center`、`charge`、除以 \(n\)） | 机械 |
| 6 | 最终矛盾是否有循环依赖 | **文件层面没有**：下界与价格存在性的闭包不含 ζ、`PrimeTarget`、比较定理 | 机械 |
| 7 | 论文与 Lean 是否不完全一致 | **有 9 处差异**（§7 表）；都不削弱比较定理，但其中 2 处说明 Lean 证明的结论比论文弱 | 机械 + 阅读 |
| 8 | 是否必须经过一般数域与 Chebotarev；\(K=\mathbb Q\) 能否单独成立 | **零点 → 超额这一侧可以**只用 \(\mathbb Q\)，Chebotarev 退化为初等结论；**上界一侧不能**，即使对 RH 也要向系数域添加根 | 阅读（论文第 1001 行） |
| 9 | 两个界的量词结构是否作用于同一对象 | **相容**（Gate D 预备）；抽象形式见 §9 | 机械 |
| 10 | 价格公理与 Strassen 谱点的精确关系 | 论文：几何泛函 \(p\) 与宽度 \(W(S)>0\) 给出谱点 \(\exp(p/W(S))\)；Lean：`Scaled`（\(p=a\log_2\varphi\)）。Lean 中「价格 ⇒ 谱点」的定理**待确认** | 阅读 |
| 11 | （补充）tag 测试与虚谱代数 | **未能理解** | — |

---

## 1. 素数超额的均匀性

**问题。** 超额 `s.Excess g` 只在某些尺度上成立。上界是否需要它对参数、Frobenius 类或尺度族一致成立？

**接口（机械）。**

- `PrimeTarget` 对固定的 \(g\) 与固定参数 \(P=(J,c)\) 给出 `∃ᶠ s in Scale.large q P, s.Excess g`，即沿尺度滤子「频繁」成立。
- `ArithmeticBound` 对固定的 `sa g C` 给出 `∀ᶠ s in Scale.large q sa, s.Excess g → …`，即「最终」成立的蕴涵。
- 比较定理只在同一个 `(q, sa, g)` 上把二者相交（`ProofArchitecture.md` §2.1 第 8 步）。
- 因此接口上**只需要固定参数下的频繁性**，不需要对 \(g\)、\(P\)、\(q\) 的一致性。

**Chebotarev（机械）。** `ERH/Primes/Chebotarev.lean :: Chebotarev` 是定性的。Lean 注释说明：带上没有一致性，因此数字个数等也没有一致性。上界证明只用到其中两点：

1. `cheb.auxPrime`：给出辅助的完全分裂素数 \(p\)，满足 \(m^2\le\log p\le2m^2\)。
2. `high K cheb q sa C` 的内部使用（未读）。

**内部均匀性（阅读，未核对）。** 论文第 2748–2749 行说：「The number \(n=n(X)\) may grow without restriction. The estimates are uniform over labels, signals and lanes as \(X\to\infty\)」。这项一致性在 `r:bound` 的证明内部，本周没有核对。

**结论。** 接口层面没有隐藏的均匀性要求。内部均匀性登记为 P34 的一部分。

## 2. 参数选择与未证假设

**机械事实。**

- `ERH/Main.lean :: dedekindZeta_criticalLine` 没有前提。
- 四个输入 `primeTarget`、`hasDigitPrimes`、`arithmeticBound`、`gainLowerBound` 都是带证明的定理。
- 主定理闭包（1080 个文件）的文本扫描没有 `axiom`、`sorry`、`native_decide`（`Overview.md` §M8）。
- 参数阈值都是显式数值：\(J\ge10^5\)、\(q\ge10^6\)（`10⁶ ≤ Q.q`），\(b\to\infty\) 由滤子 `Scale.large` 表达。
- 七条「定律」（`Mask.law`、`LocalData.envelope`、`Sensors.law`、`Gain.law`、`Extraction.law`、`LowSensors.law`、`High.law`）在 `arithmeticBound` 中以**已证实例**的形式引入（`ERH/Activation/Theorem.lean` 第 105–111 行），不是假设。

**未核对。**

1. Lean 取 \(m=b^J\)、\(X=m^2b^{100}\)，注释称这等价于把论文的 \(\xi=\delta/1000\) 调成 \(\xi=1/J\)。这一等价未核对。
2. 本项目没有重建外部仓库，没有做内核检查。文本扫描不能排除 `Classical`、`decide` 之外的元编程或 `@[implemented_by]` 一类问题。

**结论。** 陈述层面没有依赖未证假设。

## 3. 是否同一个张量对象

**机械。**

- 在比较定理中，第 5 步由上界选出 \((H,J)\)；第 6 步把**同一对** \((H,J)\) 交给下界，得到 \(C\) 与构造 `build`；第 7 步用这个 \(C\) 实例化上界。
- 下界在每个大尺度上构造出满足 `Admissible Q s C V lows y` 的配置。上界对**所有**满足同一 `Admissible Q s C` 的配置成立。
- 两侧比较的是同一个表达式 `gain H J V lows y`。

论文第 2971–2976 行明确写道：「The same pair of functionals occurs in both statements」。

**结论。** 同一对象，风险排除（陈述层面）。

## 4. 局部域之间的比较

**问题。** 上界需要在多个局部位（各个有限素数与无穷远处）上分别估计，再相加。这种相加是否有严格依据？

**结构（机械）。** 在 `ERH/Activation/Theorem.lean :: arithmeticBound` 中：

1. 由 `ColdPrice.exists_pf` 取 \(H\)：它定义在 `AlgebraicClosure ℚ` 上，在每个嵌入 \(i:K\to\overline{\mathbb Q}\) 处满足乘积公式 `ProductFormulaAt i`。
2. 由 `residue` 取 \(J\)：它是 \(H\) 在数字素数 \(Q\) 的剩余域 `ZMod Q.q` 上的约化（`Extraction.IsReduction`）。
3. 私有引理 `estimate` 在辅助素数 \(p\)（来自 `cheb.auxPrime`）处再取一个约化 \(J'\)。

**论文依据（阅读）。** 论文第 997–1007 行与第 2343–2350 行说明，必须用**一个**在所有扩张中都适用的特征 0 泛函 \(H\)，否则加根之后已选的张量可能不再近似最优。\(H\) 的存在引用 `[ACH]` Theorem A.1。

**未回答。**

- Lean 的 `Price.Height.exists_price`（高度障碍）与 `[ACH]` Theorem A.1 的对应关系；
- 乘积公式在 `estimate` 中如何使用；
- Zariski 闭包上的界（论文引 `[Geom]` Lemmas 2.1–2.3）。

**结论。** 依据的结构清楚（单一 \(H\) 加乘积公式），证明未读，登记为 P35。这一项属于第九个月的 Frobenius / Dwork 研究范围，不阻塞第 2 周。

## 5. 归一化

**机械。** `ERH/Comparison/Gain.lean :: gain` 的定义是

```text
gain H J V lows y = (J.center (V.withFinal lows y) − H.center V − charge lows) / n
```

上下界都对这个函数作陈述。上界的证明（`estimate` 末尾）先 `rw [gain, H.restrict_center, div_le_iff₀]`，再与 \(n\) 相乘比较。没有第二套归一化。

论文式 `r:normalized`（第 2715 行）与此一致（TS-4）。

**结论。** 一致，风险排除。

## 6. 循环依赖

**机械。**

- Lean 的导入图本身无环。这里的实际问题是：下界会不会暗中用到要证的结论，或用到 ζ、素数超额？
- `ProofArchitecture.md` §四的闭包检查显示：`Comparison.UnboundedGain`（下界）、`Activation.Theorem`（上界）、`Price.Global`、`Primes.Digit.Exists` 的导入闭包中，没有任何文件提到 `riemannZeta` / `dedekindZeta`。
- 这些闭包也不导入 `Main`、`CriticalLine`、`Primes.Theorem`、`Primes.Target`、`Gaussian.Proof`、`Select.Proof`、`CriticalStrip`。
- 下界的陈述 `GainLowerBound` 不含 `Excess`、`Chebotarev`。

**局限。** 文件级闭包检查比声明级更粗，「不导入」足以排除依赖。导入了的文件中，是否用到某个声明，本周没有在声明级检查；需要时用 `.olean` 或 `#print axioms` 类工具，但外部工具链 v4.34.1 与本项目不同，本项目不构建外部仓库。

**结论。** 文件层面没有循环依赖。

## 7. 论文与 Lean 的差异

| # | 位置 | 论文 | Lean | 影响 |
|---|---|---|---|---|
| 7.1 | 上界 GB-3 | Theorem `r:bound`：对任意 \(H\)（如 `r:input`）与任意相伴 \(J\)，\(e(T)\le o(1)\) | `estimate` 对任意满足乘积公式的 \(H\) 与任意约化 \(J\) 成立，但只证 `gain ≤ 5`；`ArithmeticBound` 打包成 `∃ H J`、`∃ B` | Lean 结论**弱于**论文，对比较定理已足够 |
| 7.2 | 下界 GB-4 | Theorem `r:construction`：对相伴的 \((H,J)\)，\(e\ge\frac{\Delta\log q}{100}A-o(A)\)，\(A=\lfloor\sqrt{\log m}\rfloor\) | `GainLowerBound`：对**任意**一对冷价格，增益可任意大，不给增长率 | 适用范围**强于**论文（不要求相伴），速率**弱于**论文 |
| 7.3 | 超额 PE-1 | \(q\) 在 \(K\) 中完全分裂且有主素理想 | 对任意素数 \(q\) 陈述；分裂、主理想条件放在 `DigitPrime` | 等价重组（未核对） |
| 7.4 | 尺度 PE-2 | \(m\asymp X^{1/2-\delta}\) | \(m=b^J=q^u\)，\(X=m^2b^{100}\)，\(J\ge10^5\) | 注释称等价（未核对，§2） |
| 7.5 | 零点 → 极点 PE-6 | 先把零点转到正规闭包，再取 Frobenius 级数 | 经 `frobZeta` 直接把极点搬到 Frobenius 级数，绕过转移 | 路线不同，结论相同（外部声称） |
| 7.6 | \(q\) 的阈值 | 「sufficiently large fixed \(q\)」，阈值可在选带之前确定 | `10⁶ ≤ Q.q` | 具体化 |
| 7.7 | 超额的出现方式 | 论文以某个尺度序列叙述 | `∃ᶠ s in Scale.large q P`（滤子上频繁） | 等价表述 |
| 7.8 | 价格存在性 TS-2 | 引用 `[ACH]` Theorem A.1 | 仓库内证明 `ColdPrice.exists_pf` ← `Price.Height.exists_price` | 对应**待确认**（P35） |
| 7.9 | 价格 → 谱点 TS-3 | 第 2333–2340 行一句话陈述 | `TensorRate/Basic.lean :: Scaled`、`IsRates` 等；对应定理**待确认** | 第 2 周 W08-06 要澄清 |

另：上界陈述中的价格是 `H.restrict i`，即把 \(\overline{\mathbb Q}\) 上的价格沿嵌入 \(i\) 限制到 \(K\)。论文把 \(H\) 直接视为 \(\overline{\mathbb Q}\) 上的泛函。这只是记号差异。

## 8. 一般数域、Chebotarev 与 \(K=\mathbb Q\)（V2.0 专项 i）

**问题。** 若只想证明 RH（\(K=\mathbb Q\)），这条路线能否避开一般数域与 Chebotarev？

**零点 → 超额一侧（阅读）：可以简化。**

- \(K=\mathbb Q\) 时 Galois 群平凡，\(h=1\)，权重 \(w(p)=\frac{p-1}{p^2}\log p\) 对所有素数求和，不需要 Galois 闭包与类域论（PE-6 整个退化）。
- 实零点：\(\zeta\) 在 \((0,1)\) 中无实零点（外部 `Zeta/RiemannReal.lean :: riemannZeta_real_ne_zero`；也是经典事实），所以只有复零点情形。
- 定性 Chebotarev（LD-3）的两条退化为初等结论：
  - (band) 带上 \(\sum\frac{p-1}{p^2}\log p\) 的下界，即 Mertens 型估计；
  - (auxPrime) 存在素数 \(p\) 满足 \(m^2\le\log p\le2m^2\)，即 Bertrand 型存在性（\(K=\mathbb Q\) 时每个素数都完全分裂）。
- 数字素数（DP-1）平凡：\(\beta_j=q^j\)。

**上界一侧（阅读）：不能完全避开数域。**

- 论文第 1001–1004 行：「Even for RH, the local arguments require us to adjoin roots to the coefficient field. Section `r:rprices` deduces from [ACH, Theorem A.1] a choice of \(H\) over \(\overline{\mathbb Q}\) that works in all these extensions.」
- Lean 中 `ERH/Pressure/Tag/Data.lean :: LocalData` 要求 \(\pi^{p-1}=-p\)、\(s^{p^2}=p^{-(p-1)}\)，它们在 \(\mathbb Q_p\) 的分歧扩张中，不在 \(\mathbb Q\) 中。
- `arithmeticBound` 的价格取在 `AlgebraicClosure ℚ` 上。

**结论。** \(K=\mathbb Q\) 时，论证可以避开 Chebotarev 与类域论，但不能避开：

- 代数数域与 \(p\)-进分歧扩张，用于 Dwork 局部整性；
- \(\overline{\mathbb Q}\) 上的价格及其乘积公式（TS-2）。

因此「\(K=\mathbb Q\) 单独成立」只在素数超额一侧成立，上界一侧本质上需要一般数域。这为第 3 周提供了方向：第 3 周只做 \(\mathbb Q\)，Chebotarev 用初等结论替代。

## 9. 量词结构（V2.0 专项 ii，预备 Gate D）

**机械**（`ProofArchitecture.md` §2.1）。量词次序如下：

1. \(K\) 与 \(g\) 由零点决定，\(Q\) 由 \(K\) 决定。
2. 上界给出 \(\exists(H,J)\)。
3. 下界 \(\forall(H,J)\,\exists C\)，在上界选出的那一对上实例化。
4. 上界 \(\forall C\,\exists B\)，在下界给出的 \(C\) 上实例化。
5. 取 \(R>B\)，「频繁 ∧ 最终 ∧ 最终」非空，导出矛盾。

**细化（本次核对，机械）。** 上界内部的 `estimate` 对**任意**满足乘积公式的 \(H\) 与其任意约化 \(J\) 成立，\(B=5\) 不依赖 \(C\)。所以即使把上界改写成 \(\forall(H,J)\) 相伴、\(\exists B\,\forall C\)，比较也同样成立。`∃ H J` 只是打包方式，不是比较定理成立的必要条件。

**第 4 周 W08-15 的抽象形式（草稿，未形式化）。** 设：

- \(x\) 是价格对；
- \(c\) 是尺寸参数；
- \(A(x,c,s)\) 是尺度 \(s\) 上的 admissible 配置集；
- \(E(s)\) 是超额；
- \(G\) 是增益；
- \(\mathcal F\) 是尺度滤子。

则

\[
\Big(\exists x,\ \forall c,\ \exists B,\ \forall^{\mathcal F}s,\ E(s)\to\forall y\in A(x,c,s),\ G(y)\le B\Big)
\wedge
\Big(\forall x,\ \exists c,\ \forall R,\ \forall^{\mathcal F}s,\ \exists y\in A(x,c,s),\ R\le G(y)\Big)
\wedge
\Big(\exists^{\mathcal F}s,\ E(s)\Big)
\ \Longrightarrow\ \bot .
\]

这一步只用滤子论证，不含任何数学难点；Gate D 判断的是这种形式能否在本项目自己的对象上实现。

**结论。** 量词结构相容，两个界作用于同一对象。

## 10. 价格与 Strassen 谱点（V2.0 专项 iii）

**论文（阅读，第 2328–2340 行）。**

- 每个位点视为一方，「限制」\(A\le B\) 指局部线性映射把 \(B\) 变为 \(A\)。
- Strassen 谱点是到 \(\mathbb R_{\ge0}\) 的保序函数，保持零、单位、乘积与直和。
- 对有限位点集 \(S\)（正直径）与任意几何张量泛函 \(p\)，\(T\mapsto\exp(p(T)/W(S))\) 是 \(S\) 上的谱点；与 `[Geom]` §2 的底 2 约定相差 \(p/\log2\)。

**逐条对应（阅读，本项目整理）。** 下表中 \(f(T)=\exp(p(T)/W)\)，\(W=W(S)>0\)：

| 谱点公理 | 价格规则（TS-1） | 对应 |
|---|---|---|
| \(f(0)=0\) | `val = ⊥ ↔ T = 0` | \(\exp(-\infty)=0\) |
| \(f(1)=1\) | 单位的值为 0（论文第 2298 行：「Additivity gives value zero for the unit」） | \(\exp(0)=1\) |
| \(f(x\otimes y)=f(x)f(y)\) | `val_tmul` 可加 | 指数化 |
| \(f(x\oplus y)=f(x)+f(y)\) | `direct`：\(\mathrm{soft}_W(a,b)=W\log(e^{a/W}+e^{b/W})\) | \(\exp(\mathrm{soft}_W/W)=e^{a/W}+e^{b/W}\)，正是直和可加 |
| 限制下单调 | `mono_kernel`（纯核、整元素的局部映射不增） | 冷价格（平凡绝对值）下所有非零标量都「整」，故一般局部映射下不增 |
| \(f\ge0\) | 值域 `WithBot ℝ` | 自动 |

**Lean（机械）。** `ERH/TensorRate/Basic.lean :: IsPoint` 是谱点公理（非负、零、单位、限制单调、乘法、块状直和可加）；`Scaled p` 表示 \(p\equiv0\)，或 \(p=a\log_2\varphi\)（\(\varphi\) 为谱点，\(a>0\)）。由上表可知，\(a=W/\log 2\) 时 \(p=a\log_2\varphi\) 等价于 \(\varphi=\exp(p/W)\)。

**未回答。**

1. Lean 中「冷价格 ⇒ `Scaled`」是哪条定理，即论文那句话的形式化位置。
2. 反方向：每个谱点是否来自某个几何价格。论文没有这样声称，本项目也不假定。
3. 「冷」（平凡绝对值）与 `mono_kernel` 的「纯核、整元素」条件在一般局部映射下的精确关系：上表最后一行是本项目的理解，待第 2 周核对。
4. 底域：\(H\) 在特征 0（\(\overline{\mathbb Q}\)），\(J\) 在 \(\mathbb Z/q\)。Strassen 谱依赖底域，第 2 周 W08-06 需区分。

**第 2 周前置核验补注（2026-12-19）。**

- 第 1 条已回答：`ERH/SpectralPrice/TensorPrice.lean :: Price.toRates`。
- 第 3 条已回答：`ERH/Price/Basic.lean :: FlexPrice.val_le_of_res`，即平凡绝对值下对一切限制单调。
- 第 2 条仍未回答。
- 详见 `Research/WeeklyReports/Month08/Week02_Precheck.md`。

**结论。** 精确关系是「几何价格除以宽度再取指数 = 谱点」：价格是**对数尺度**的谱点，宽度 \(W(S)\) 是换底因子。这只是论文层面的对应；Lean 定位待第 2 周完成。这与第七个月的 von Neumann 熵 \(\Delta I\) 无关，不假定二者之间存在映射。

## 11. 补充：tag 测试与虚谱代数（未能理解）

`Admissible` 的第三条（`ERH/Comparison/TagTest.lean`；论文 Definition `r:axioms`，第 2820 行）要求每个输出在 \(s(P)=1\) 的每个动量处通过 tag \(m\)，且对每个虚谱代数与每个通过初始条件的测试都成立。

**本周只读了定义，数学意义没有理解。** 具体包括：

- 为什么需要这一条；
- 它在上界中排除了什么；
- 下界构造（Clock / Resonance）如何满足它。

**影响。**

- 不影响第 2 周（张量谱基础，不涉及 admissible）。
- 影响第 4 周 W08-14：抽象上下界接口必须把「admissible」当作不透明的集合 \(A(x,c,s)\)，不能声称理解其内容。

登记为 P36。

---

## 第 2 周的进入条件

计划 §2.3 要求：「如果关键定义或证明条件尚未理解，先解决，不进入第 2 周的形式化」。第 2 周（W08-05–W08-08）所需的定义及其状态如下：

| 第 2 周需要 | 状态 |
|---|---|
| 张量、限制预序、单位张量、直和、张量积 | 已理解（TS-1、TS-3；论文第 2245–2340 行） |
| Strassen 谱点定义 | 已理解（§10） |
| 价格公理与谱点的对应 | 论文层面已理解（§10 表）；Lean 定位待确认，作为 W08-06 的第一项任务 |
| 与第七个月 \(\Delta I\) 的区分 | 已明确（TS-4） |

未理解的部分（§4 局部比较的证明、§11 tag 测试、上界的七条定律）都**不在第 2 周范围内**。本周判断：第 2 周的前提已满足。是否启动由用户审核决定。

## 新登记的开放问题

在 `Research/OpenProblems.md` 续编：

- **P34**：上界内部的均匀性（§1）；
- **P35**：局部比较与价格存在性的证明及与 `[ACH]` 的对应（§4、§7.8）；
- **P36**：tag 测试与虚谱代数的数学意义（§11）。
