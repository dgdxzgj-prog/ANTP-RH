# 外部 ERH 证明：关键命题清单（W08-03）

第八个月第 1 周，2026-12-19。依据 `openai/math @ d8a83e95`。路径中 `ERH/` 指 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/`；「论文」指 ERH 论文 `build/main.tex`，附行号。

**字段约定。**

- **形式化状态**：「外部 Lean 有陈述与证明」只表示外部仓库中存在对应的声明及证明文本（闭包文本扫描无 `sorry` / `axiom`），**不表示本项目复核了证明**；「待确认」表示论文与 Lean 的对应本周没有核对清楚。
- **独立验证状态**：本项目自己的验证。本周只做到「陈述已读」（读了陈述并与论文比较）或「未验证」；没有一条达到「已验证」。
- **ANTP-RH 状态**：已完成 / 可复现（有明确的最小可做版本）/ 待研究 / 暂不采用。

所有数学结论均为外部声称，本项目未复核。

---

## A. 比较与顶层（CMP）

### CMP-1 主定理（ERH）

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Theorem `r:main`（第 104 行）；`ERH/Main.lean :: dedekindZeta_criticalLine`；`ERH/Rational.lean :: CriticalLine` |
| 定义 | `CriticalLine`：对每个数域 \(K\)，存在整函数 \(g\)，\(g(1)\ne0\)，\(\Re s>1\) 时 \(g(s)=(s-1)\zeta_K(s)\)，且 \(0<\Re s<1\)、\(g(s)=0\) 时 \(\Re s=1/2\) |
| 前提 | 无 |
| 结论 | `CriticalLine`；`riemannHypothesis : RiemannHypothesis`（Mathlib 形式）为其 \(K=\mathbb Q\) 推论 |
| 依赖 | CMP-2、PE-1、DP-1、GB-3、GB-4 |
| 形式化状态 | 外部 Lean 有陈述与证明 |
| 独立验证状态 | 陈述已读；第三方报告的内核检查见 `Overview.md` X3（外部声称） |
| ANTP-RH 状态 | 暂不采用（本项目不声称 RH） |

### CMP-2 比较定理

| 字段 | 内容 |
|---|---|
| 来源 | 论文第 3013–3021 行；`ERH/Comparison/CriticalLine.lean :: critical_line_of_comparison` |
| 定义 | 无新定义 |
| 前提 | `PrimeTarget`、`HasDigitPrimes`、`ArithmeticBound`、`GainLowerBound` 四个 `Prop` |
| 结论 | `CriticalLine` |
| 依赖 | 只有量词与滤子（`Filter.Frequently` 与 `Filter.Eventually` 相交非空） |
| 形式化状态 | 外部 Lean 有陈述与证明（约 15 行） |
| 独立验证状态 | 陈述与证明已逐行读（`ProofArchitecture.md` §2.1） |
| ANTP-RH 状态 | **可复现**：抽象形式即第 4 周 W08-15 的矛盾比较定理；须保留「频繁 ∧ 最终 ⇒ 非空」与量词次序 |

---

## B. 素数超额（PE）

### PE-1 素数超额引理

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Lemma `a:target`（第 1686 行）；`ERH/Primes/Target.lean :: PrimeTarget`；证明 `ERH/Primes/Theorem.lean :: primeTarget` |
| 定义 | `PrimeTarget := ¬CriticalLine → ∃ K（Galois 数域）, Chebotarev K ∧ ∀ q 素数, ∃ h ∈ Gal(K/ℚ), ∃ P : ScaleParams, ∃ᶠ s in Scale.large q P, s.Excess h` |
| 前提 | 某个数域的 \(\zeta_K\) 在开临界带中有偏离临界线的零点 |
| 结论 | 存在 Galois 数域 \(K\)；对每个素数 \(q\)，存在 Frobenius 元 \(h\) 与固定参数 \(P=(J,c)\)，使超额在任意大的尺度上成立（「频繁」，不是「最终」） |
| 依赖 | PE-2、PE-3、PE-4、PE-5、PE-6、LD-3（Chebotarev） |
| 形式化状态 | 外部 Lean 有陈述与证明 |
| 独立验证状态 | 陈述已读；证明结构读到私有引理一级 |
| ANTP-RH 状态 | 待研究（第 3 周 W08-09–W08-12）。本项目 Lean 中只能以未证 `Prop` 出现 |

与论文的差异（陈述层面）：论文要求 \(q\) 在 \(K\) 中完全分裂且有主素理想；Lean 对任意素数 \(q\) 陈述，分裂 / 主理想条件放到 `DigitPrime`（DP-1）。论文 \(m\asymp X^{1/2-\delta}\)；Lean 取 \(m=b^J\)、\(X=m^2b^{100}\)、\(J\ge10^5\)，注释称这是把 \(\xi=\delta/1000\) 调成 \(\xi=1/J\) 的等价调整（未核对）。

### PE-2 正则尺度与超额的定义

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Definition `a:regular`（第 1619 行）、式 `a:excess`（第 1691 行）；`ERH/Primes/Scale.lean :: Scale`、`RegularL`、`RegularH`、`BandExcess`；`ERH/Primes/Excess.lean :: Scale.Excess` |
| 定义 | 尺度：整数 \(b\ge2\)，\(m=b^J=q^u\)，\(X=m^2b^{100}\)；带 \(L\supset L^\circ\subset[1/b,b]\)（\(L\) 是 \(q^{\mathbb Z}\) 的基本域，对数长度 \(\log q\)，至多 \(m^{100}\) 个区间，\(L^\circ\) 是修剪核）；带 \(\mathcal H\subset[1/b,b]\)，区间数介于 \(c\log m\) 与 \(c^{-1}\log m\) 之间，每段对数长度 \(\ge c\)。超额 `BandExcess`：对一切 \(s\in\mathcal H\)，\(\sum_{p:\,sp/X\in L^\circ}w(p)\ge\frac{\log q}{d}+\frac bm\)，权重 \(w=\) `primeWeight h⁻¹` \(=\mathrm{mass}\cdot\frac{p-1}{p^2}\log p\) |
| 前提 | — |
| 结论 | — |
| 依赖 | `Primes/Band.lean :: Band`（区间有限并、对数长度、基本域） |
| 形式化状态 | 外部 Lean 有定义 |
| 独立验证状态 | 定义已读 |
| ANTP-RH 状态 | 待研究：第 3 周 W08-09 需固定本项目自己的计数函数；外部权重是 \(\frac{p-1}{p^2}\log p\)（约 \(\log p/p\)），不是 \(\psi(x)\) 的 \(\Lambda(n)\) |

量级说明（本项目阅读，未复核）：主项 \(\log q/d\) 是 Mertens 型和在对数长度 \(\log q\) 的带上的期望值；阈值 \(b/m=m^{-1+1/J}\)，相对于 \(X\approx m^{2+100/J}\) 约为 \(X^{-1/2+O(1/J)}\)。即**超额阈值恰在平方根误差之上**：RH 成立时误差为 \(X^{-1/2}\) 量级（论文 (`a:averaged`)），零点 \(\beta>1/2\) 给出 \(X^{\beta-1}\) 量级的振荡。

### PE-3 显式公式（Gaussian 光滑，有限族）

| 字段 | 内容 |
|---|---|
| 来源 | 论文式 `a:explicit`（第 1836 行）；`ERH/Primes/Gaussian/Proof.lean :: explicit`（结论 `Gaussian.Explicit w r`） |
| 定义 | `PrimeAnalytic w r d`（`Primes/Dirichlet.lean`）：权重的 Dirichlet 级数有留数结构 `HasResidues`，在 \(\Re z=1\) 上除 \(z=1\)（值 \(1/d\)）外为 0，\(0\le w(p)\le\log p/p\) |
| 前提 | 有限族 \(G\)，每个 \(g\) 满足 `PrimeAnalytic (w g) (r g) d` |
| 结论 | 有限高度的 Gaussian 显式公式（素数和 = 主项 + 零点（极点）项 + 余项） |
| 依赖 | 矩形围道（`Primes/Gaussian/Contour.lean` 等） |
| 形式化状态 | 外部 Lean 有陈述与证明 |
| 独立验证状态 | 只读了入口 |
| ANTP-RH 状态 | 待研究。本项目 `ATNP/Weil/ExplicitFormula.lean :: ExplicitFormulaStatement` 仍是未证 `Prop`（P6）；外部的「有限族抽象显式公式」形式值得第 3 周对照 |

### PE-4 加权超额（选择零点）

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Lemma `a:weighted`（第 1884 行）；`ERH/Primes/Select/Statement.lean :: Selects`；证明 `Select/Proof.lean :: selects` |
| 定义 | `Smoothed b m q H d w`（`Round/Statement.lean`）：存在非负、1-Lipschitz、沿 \(\log q\) 平移的和 \(\le1\) 的权 \(W\)，使对一切 \(s\in\mathcal H\)，加权素数和 \(\ge\log q/d+2b/m\) |
| 前提 | 有限族满足 Gaussian 显式公式；\(r_g(1)=1/d\)；共轭对称；实极点处留数和为 0（论文 `a:realclass`）；存在 \(1/2<\Re z<1\) 的极点 |
| 结论 | 对充分大的 \(J\) 与每个 \(q>1\)，存在 \(g\) 与 \(c>0\)，使对充分大的 \(b\) 存在正则 \(\mathcal H\) 满足 `Smoothed` |
| 依赖 | PE-3 |
| 形式化状态 | 外部 Lean 有陈述与证明 |
| 独立验证状态 | 陈述已读 |
| ANTP-RH 状态 | 待研究（第 3 周核心）：这一步处理振荡变号——Gaussian 方差 \(\propto\log X\) 压制高虚部零点，取振荡为正且至少半振幅的区间（论文第 686–696 行） |

### PE-5 舍入（光滑超额 → 基本域上的超额）

| 字段 | 内容 |
|---|---|
| 来源 | 论文第 697–706 行（随机选代表元）；`ERH/Primes/Round/Statement.lean :: RoundStatement`；证明 `Round/Proof.lean :: round_statement` |
| 前提 | \(q>1\)，\(J\ge10^5\)，\(\mathcal H\subset[1/b,b]\)，\(0\le w(p)\le\log p/p\)，`Smoothed` |
| 结论 | 对充分大的 \(b\)：存在正则 \(L\supset L^\circ\)，`BandExcess` 成立 |
| 依赖 | `Round/Sampling.lean` 等（概率论证的确定化） |
| 形式化状态 | 外部 Lean 有陈述与证明 |
| 独立验证状态 | 陈述已读 |
| ANTP-RH 状态 | 待研究 |

### PE-6 由零点得到 Frobenius 级数的极点（含 Galois 闭包）

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Proposition `a:orders`（第 1727 行）及第 1765–1830 行；`ERH/Primes/Theorem.lean`（私有 `violating_field`、`exists_top_field`、`residue_sum_zero_iff`、`excess_of_zero`）；`Primes/FrobHecke.lean :: frobAnalytic`；`LFunction/ClassFieldTheory.lean :: classFieldTheory` |
| 前提 | 数域 \(k\) 的 \(\zeta_k\) 在带中有偏离零点 |
| 结论 | 在 \(k\) 的 Galois 闭包 \(K\) 上，某个 Frobenius 权重的 Dirichlet 级数在 \(\rho\)（\(1/2<\Re\rho<1\)）有非零留数 |
| 依赖 | 类域论（仓库内证明）、Hecke 特征展开 |
| 形式化状态 | 外部 Lean 有陈述与证明（Lean 注释：绕过论文中零点向正规闭包的转移，直接把极点经 `frobZeta` 搬到 Frobenius 级数上） |
| 独立验证状态 | 只读了入口 |
| ANTP-RH 状态 | 暂不采用（一般数域与类域论超出本项目范围；\(K=\mathbb Q\) 见 `IndependentVerification.md` 第 8 项） |

---

## C. 张量谱测量与价格（TS）

### TS-1 价格公理（几何张量泛函）

| 字段 | 内容 |
|---|---|
| 来源 | 论文 §`r:prices`（第 2245–2326 行）；`ERH/Price/Defs.lean :: FlexPrice`、`Price`、`ColdPrice` |
| 定义 | `FlexPrice S v`：对每个布局 \(L\)（位点 → 腿）与张量 \(T\) 给值 `val L T : WithBot ℝ`；\(v\) 非阿基米德；`val = ⊥ ↔ T = 0`；张量积可加 `val_tmul`；标量 `val (c•T) = log v(c) + val T`；**局部映射单调**（纯核且元素 \(v\le1\) 时不增）。`Price W v` 另加：宽度 \(W(\{a\})=0\)、\(W\ge0\)；**直和律** `direct`：块状不交的和取 `soft (W s)`（宽度 \(w\) 的 LogSumExp，\(w=0\) 时取 max）。`ColdPrice K`：平面上的 `Price`，平凡绝对值，加**正齐次性** `hom`（位置放大 \(a\) 倍，值乘 \(a\)） |
| 前提 | — |
| 结论 | — |
| 依赖 | `Transcendence/Tensor/Flat/Defs`（`Layout`、`Plane`、`Flat.width`） |
| 形式化状态 | 外部 Lean 有定义 |
| 独立验证状态 | 定义已读，与论文 §`r:prices` 的四条规则逐条对上（零 ↦ \(-\infty\)；张量积可加；局部映射不增；直和取 \(\mathrm{soft}_{W(S)}\)；几何泛函一次齐次） |
| ANTP-RH 状态 | **可复现**（第 2 周候选）：公理本身是有限维、不依赖 ζ 的定义，可在本项目以独立定义重写；不得照抄 |

### TS-2 价格的存在性与乘积公式（阿代尔比较）

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Theorem `r:input`（第 2360 行），证明引用 `[ACH]` Theorem A.1(1)–(3)；`ERH/Price/Global.lean :: ColdPrice.exists_pf`、`Price.localProductFormula`；`ERH/Price/ProductFormula.lean :: ProductFormulaAt`、`ProductFormula` |
| 定义 | `ProductFormulaAt H i`：对每个非零整张量 \(T\)、有限位集 \(s\)、\(t>0\)，存在各位处的样本价格 \(P_v\)，使 \(0\le\sum_v n_v(P_v(T)-H(T))+t\cdot\mathrm{arch}(T)\) |
| 前提 | \(A\) 为特征 0、在 \(\mathbb Q\) 上代数的域 |
| 结论 | 存在 `H : ColdPrice A` 满足 `ProductFormula` |
| 依赖 | `Price.Height.exists_price`（高度障碍，`Transcendence/Schanuel`） |
| 形式化状态 | 外部 Lean 有陈述与证明；与 `[ACH]` 的对应**待确认** |
| 独立验证状态 | 陈述已读 |
| ANTP-RH 状态 | 暂不采用（依赖高度理论与超越数论库，闭包 241 个文件） |

### TS-3 价格与 Strassen 谱点

| 字段 | 内容 |
|---|---|
| 来源 | 论文 §`r:prices` 末「Connection with the asymptotic spectrum」（第 2328–2340 行）；`ERH/TensorRate/Basic.lean :: IsPoint`、`Point`、`Scaled`、`IsRates`；`ERH/TensorRate/Spectrum.lean :: semiringSpectrum` |
| 定义 | 谱点 `IsPoint f`：\(f\ge0\)，\(f(0)=0\)，\(f(1)=1\)，限制下单调（\(x\) 限制为 \(y\) 则 \(f(y)\le f(x)\)），乘法 \(f(xy)=f(x)f(y)\)，块状直和可加。`Scaled p`：\(p\equiv0\)，或存在谱点 \(\varphi\) 与 \(a>0\) 使 \(p=a\log_2\varphi\) |
| 前提 | 有限非空位点集 \(S\)，正直径 |
| 结论 | 论文：对几何泛函 \(p\)，\(T\mapsto\exp(p(T)/W(S))\) 是 \(S\) 上的 Strassen 谱点；平面因此成为谱空间（`[Geom]` §2） |
| 依赖 | `Transcendence/Schanuel/TensorPrice` |
| 形式化状态 | 外部 Lean 有定义与结构定理；`semiringSpectrum` 为谱点刻画。论文中「价格 → 谱点」这句话与 Lean 中哪条定理一一对应：**待确认** |
| 独立验证状态 | 定义已读 |
| ANTP-RH 状态 | **可复现**（第 2 周 W08-06、W08-07）：限制预序、单位张量、乘法、直和、谱点公理都是有限维定义 |

**第 2 周前置核验补注（2026-12-19）**：「待确认」已解除。形式化位置是 `ERH/SpectralPrice/TensorPrice.lean :: Price.toRates`（平凡绝对值的 ERH 价格 → 对每个有限位点子集 \(s\)，\(W(s)>0\) 时 \(\exp(\mathrm{val}/W(s))\) 为 `IsPoint`）。另一条路径 `ERH/TensorRate/FullWidth.lean :: Full.scaled` 针对的是另一种价格（`Transcendence/Schanuel/TensorPrice :: Price`）。详见 `Research/WeeklyReports/Month08/Week02_Precheck.md`。

注意：TS-3 的文件只在**下界分支**的闭包中出现（`ProofArchitecture.md` §2.6），上界与价格存在性不导入 `TensorRate`。

### TS-4 增益（每通道超额价格）

| 字段 | 内容 |
|---|---|
| 来源 | 论文式 `r:normalized`（第 2715 行）；`ERH/Comparison/Gain.lean :: gain`、`View.withFinal`；`ERH/Comparison/LowSignal.lean :: charge` |
| 定义 | \(e(T)=\frac{J(T^+)-H(T)-\mathcal B_{\rm low}}{n}\)。Lean：`gain H J V lows y = (J.center (V.withFinal lows y) - H.center V - charge lows) / n`；`center` 为视图（标签张量）的价格（零张量记 0）；\(T^+\) 为加入低位剩余拷贝（位置 \(V_i\)）与最终拷贝（位置 \(D/100\)）；`charge` \(=\log q\sum_i\int(V_i\cdot P-h_{K_i}(P))_+\,d\mu\) |
| 前提 | — |
| 结论 | — |
| 依赖 | TS-1 |
| 形式化状态 | 外部 Lean 有定义 |
| 独立验证状态 | 定义已读，与论文一致 |
| ANTP-RH 状态 | 待研究（第 4 周 W08-13）。**这是几何张量价格之差，不是 von Neumann 熵**；与第七个月 \(\Delta I\) 无映射 |

---

## D. 局部整除（LD）

### LD-1 Dwork 斜率（局部整性）

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Part III「Frobenius and the pressure of a product」（第 4985 行起）；`ERH/Pressure/Tag/Dwork.lean`、`ArtinHasse.lean`、`Data.lean :: LocalData` |
| 定义 | `LocalData R K p`：环同态 \(\varphi:R\to K\)，\(\pi\in K\) 满足 \(\pi^{p-1}=-p\)，\(s\in K\) 满足 \(s^{p^2}=p^{-(p-1)}\)；降低单位 `beta = c·(p−1)/p²·log p` |
| 前提 | \(K\) 特征 0，非阿基米德绝对值 \(v\)，\(v(p)<1\) |
| 结论 | （文件文档）以精确斜率 \((p-1)/p^2\) 缩放后，Dwork 分裂函数 \(\exp(\pi(SX-S^pX^p))\) 的级数整 |
| 依赖 | Artin–Hasse 指数 |
| 形式化状态 | 外部 Lean 有陈述与证明（本周只读了文件头） |
| 独立验证状态 | 未验证 |
| ANTP-RH 状态 | 待研究（第九个月，不在本月范围） |

### LD-2 局部整除 → 上界（相位约化与包络律）

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Part III；`ERH/Pressure/Theorem.lean :: LocalData.phaseLaw`、`LocalData.envelope`；接口 `Pressure/Tag/Law.lean :: PhaseLaw`、`Pressure/Exchange/Law.lean :: EnvelopeLaw` |
| 定义 | 「热—冷」压力比较；`Good` 权重（可约化为整因子、代价可忽略） |
| 结论 | 沿 tag 证书的相位约化；热—冷包络比较 |
| 依赖 | LD-1、`Pressure/Mask` |
| 形式化状态 | 外部 Lean 有陈述与证明 |
| 独立验证状态 | 只读了接口文档 |
| ANTP-RH 状态 | 待研究（第九个月） |

### LD-3 定性 Chebotarev

| 字段 | 内容 |
|---|---|
| 来源 | 论文第 1565 行、第 1772–1778 行；`ERH/Primes/Chebotarev.lean :: Chebotarev`；`Primes/ChebotarevProof.lean`（由 `FrobAnalytic` 推出） |
| 定义 | `Chebotarev K` 两条：(band) 对每个 \(g\) 与带 \(B\)，若 \(c<B.\mathrm{logLength}/d\)，则 \(s\to0^+\) 时最终 \(c\le\) 带上加权素数和；(auxPrime) \(m\to\infty\) 时最终存在完全分裂素数 \(p\) 满足 \(m^2\le\log p\le2m^2\) |
| 结论 | 无一致性（Lean 注释：带中无一致性，因此数字个数等也无一致性） |
| 形式化状态 | 外部 Lean 有陈述与证明 |
| 独立验证状态 | 陈述已读 |
| ANTP-RH 状态 | \(K=\mathbb Q\) 时两条都是初等结论（Mertens 型下界；Bertrand 型存在性），**可复现**；一般 \(K\) 暂不采用 |

---

## E. 增益上下界（GB）

### GB-1 Admissible 配置（tag 测试）

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Definition `r:admissible`（第 2903 行）、虚谱代数 Definition `r:axioms`（第 2820 行）；`ERH/Comparison/Gain.lean :: Admissible` |
| 定义 | 三条：低位信号满足 `LowOK`（预算 \(\le n\cdot m^2b^{50}\)，个数与各参数 \(\le m^C\)）；输出高度 `WidthLE (y j e) (m·c + C·√(log m))`；tag 测试：对每个虚谱代数与通过初始条件的测试，每个输出在 \(s(P)=1\) 的每个动量处通过 tag \(m\) |
| 依赖 | `Comparison/TagTest.lean`、`SpectralAlgebra` |
| 形式化状态 | 外部 Lean 有定义（注释列出相对论文的调整） |
| 独立验证状态 | 定义已读；tag 测试的数学意义尚未理解（`IndependentVerification.md` 第 11 项） |
| ANTP-RH 状态 | 待研究 |

### GB-2 高度预算中的 \(\sqrt{\log m}\)

| 字段 | 内容 |
|---|---|
| 来源 | 论文第 708–725 行、第 3023–3033 行；`Admissible.height` |
| 内容 | 输出高度允许 \(m\cdot\log q/d+C\sqrt{\log m}\)；\(A=\lfloor\sqrt{\log m}\rfloor\) 个额外数字的增益在下界侧产生；上界侧超额 \(m^\xi\) 吸收 \(o(\log m)\) 的余量 |
| ANTP-RH 状态 | 这是研发方案 V1.0 §4.4 中 \(\lfloor\sqrt{\log m}\rfloor\) 的来源（第七个月 X4 已记）。第七个月已证该增长在 von Neumann 熵模型中不可能（`ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod`）；外部的增长发生在几何张量价格中，二者不矛盾 |

### GB-3 算术上界

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Theorem `r:bound`（第 2977 行），Part III 证明；`ERH/Activation/Statement.lean :: ArithmeticBound`；证明 `ERH/Activation/Theorem.lean :: arithmeticBound` |
| 定义 | `ArithmeticBound := ∀ K（Galois）, Chebotarev K → ∀ Q : DigitPrime K, ∃ H : ColdPrice K, ∃ J : ColdPrice (ZMod Q.q), ∀ sa g C, ∃ B, ∀ᶠ s in Scale.large Q.q sa, s.Excess g → ∀ admissible (V, lows, y), gain H J V lows y ≤ B` |
| 前提 | Galois 数域、定性 Chebotarev、数字素数；结论内部带前提「超额」 |
| 结论 | **存在**一对价格，使超额尺度上 admissible 配置的增益最终有界（Lean 取 \(B=5\)） |
| 依赖 | TS-2、LD-1、LD-2、LD-3、七条定律（`ProofArchitecture.md` §2.4） |
| 形式化状态 | 外部 Lean 有陈述与证明；**Lean 证常数界 5，论文证 \(e\le o(1)\)**，Lean 注释明确只取常数界。内部私有引理 `estimate` 对任意满足乘积公式的 \(H\) 与其任意约化 \(J\) 成立，\(B=5\) 不依赖 \(C\)（`IndependentVerification.md` 第 9 项） |
| 独立验证状态 | 陈述已读；证明只读到 `estimate` 一层 |
| ANTP-RH 状态 | 待研究（第 4 周只建立抽象上界接口，不假定成立） |

### GB-4 几何构造下界

| 字段 | 内容 |
|---|---|
| 来源 | 论文 Theorem `r:construction`（第 2988 行），Parts IV–VI 证明；`ERH/Comparison/Gain.lean :: GainLowerBound`、`UnboundedGain`；证明 `ERH/Comparison/UnboundedGain.lean :: gainLowerBound` |
| 定义 | `GainLowerBound := ∀ K, ∀ Q : DigitPrime K, 10⁶ ≤ Q.q → ∀ sa H J, UnboundedGain Q sa H J`；`UnboundedGain := ∃ C, ∀ R, ∀ᶠ s in Scale.large Q.q sa, ∃ admissible (E, ι, n, V, lows, y), R ≤ gain H J V lows y` |
| 前提 | 数字素数 \(q\ge10^6\)；**不需要** Galois、Chebotarev、超额 |
| 结论 | 对**任意**一对冷价格，增益可任意大（论文：\(e\ge\frac{\Delta\log q}{100}A-o(A)\)，\(\Delta=\frac12\int_2^3(1+t^2)^{-3/2}dt\)） |
| 依赖 | TS-1、TS-3、`Clock.digit`、`Fan.splitting`、`Resonance.pulse`、`DigitSum.unboundedGain_of_digitCircuits` |
| 形式化状态 | 外部 Lean 有陈述与证明；**Lean 只证「可任意大」，不给增长率** |
| 独立验证状态 | 陈述已读；证明只读到入口 |
| ANTP-RH 状态 | 待研究（第 4 周只建立抽象下界接口） |

---

## F. 数字素数（DP）

### DP-1 数字素数存在

| 字段 | 内容 |
|---|---|
| 来源 | 论文第 1771–1778 行（Hilbert 类域、Chebotarev）与「Widths and representatives」；`ERH/Primes/Digit/Defs.lean :: DigitPrime`、`HasDigitPrimes`；证明 `Primes/Digit/Exists.lean :: hasDigitPrimes` |
| 定义 | `DigitPrime K`：有理素数 \(q\)、其上主素理想 \(\mathfrak p\)，生成元 \(\beta_j\)（生成 \(\mathfrak p^j\)，在无穷处平衡：每个嵌入下 \(e^{jc-C}\le|\sigma\beta_j|\le e^{jc+C}\)，\(c=\log q/[K:\mathbb Q]\)），约化 `red j : 𝓞 K →+* ZMod (q^j)`（核为 \(\mathfrak p^j\)）及有界宽度代表元 |
| 结论 | 每个数域有任意大的数字素数 |
| 形式化状态 | 外部 Lean 有陈述与证明（闭包 61 个文件，不含 Chebotarev 证明文件） |
| 独立验证状态 | 陈述已读 |
| ANTP-RH 状态 | \(K=\mathbb Q\) 时平凡（\(\beta_j=q^j\)，`red j` 为 `ZMod` 约化），**可复现** |

---

## 汇总

| 类 | 条目 | 外部 Lean 有陈述与证明 | 本项目「陈述已读」 | 本项目已验证 | ANTP-RH 可复现 |
|---|---|---|---|---|---|
| CMP | 2 | 2 | 2 | 0 | CMP-2 |
| PE | 6 | 6（PE-2 为定义） | 6 | 0 | — |
| TS | 4 | 4（TS-1、TS-4 为定义） | 4 | 0 | TS-1、TS-3 |
| LD | 3 | 3 | 2 | 0 | LD-3（仅 \(K=\mathbb Q\)） |
| GB | 4 | 3（GB-2 为说明） | 4 | 0 | — |
| DP | 1 | 1 | 1 | 0 | DP-1（仅 \(K=\mathbb Q\)） |

没有一条达到「本项目已验证」。可复现项全部是定义或量词层面的，不含外部路线的数学难点（PE-1、PE-4、GB-3、GB-4、TS-2、LD-1）。
