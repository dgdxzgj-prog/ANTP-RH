# 外部 ERH 证明的结构图（W08-02）

第八个月第 1 周，2026-12-19。依据 `openai/math @ d8a83e95` 的只读副本（Lean：`lean/OAI/NumberTheory/ExtendedRiemannHypothesis/`，下文简称 `ERH/`；论文：`preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex`，下文简称「论文」并给出行号）。

**证据等级。** 声明名、陈述文本、导入关系是本项目已核对的机械事实。「该定理已证」是外部声称（本项目做了闭包的文本扫描，没有 `sorry` / `axiom`，但没有重建、没有内核检查、没有复核数学）。「论文与 Lean 对应」只核对了陈述，没有逐步核对证明。文件级导入闭包不等于证明级依赖（同一文件中未被使用的声明也会被计入）。

---

## 一、结论先行：两条独立分支在比较定理处汇合

计划 §2.2 的草图是一条线性链（零点 → 超额 → 张量构造 → 局部整除 → 上下界 → 矛盾）。实际结构不是线性的：

```text
                       ¬CriticalLine
                            │
          ┌─────────────────┴─────────────────┐
          ▼                                   │
   [PE] PrimeTarget                           │
   （零点 → 某 Galois 数域 K、                │
     Chebotarev K、对每个素数 q：             │
     Frobenius 类 h、参数 P，                  │
     超额 s.Excess h 在大尺度上频繁成立）       │
          │                                   │
          │   [DP] HasDigitPrimes ── 取 q ≥ 10⁶ 的数字素数 Q
          │                                   │
          ▼                                   ▼
   [AB] ArithmeticBound                [GL] GainLowerBound
   （存在一对冷价格 H, J：             （对任意一对冷价格 H, J：
     在 s.Excess g 成立的大尺度上，     在所有足够大的尺度上存在
     任意 admissible 配置 gain ≤ B）    admissible 配置，gain ≥ R，R 任意）
     用到：Chebotarev、Dwork 局部        用到：张量谱（TensorRate）、
     整除、乘积公式、价格存在性          几何构造；不用素数超额、不用 ζ
          │                                   │
          └──────────────┬────────────────────┘
                         ▼
        critical_line_of_comparison（同一 H, J、同一族配置）
                         ▼
               矛盾 ⇒ CriticalLine
```

要点：

1. **局部整除（Frobenius / Dwork）只在算术上界分支中出现**，不在「张量构造」与「上下界」之间。几何构造（下界）分支不使用素数超额、Dwork、Chebotarev。
2. **ζ 只经由 `PrimeTarget` 进入。** 两个界、价格存在性、数字素数的导入闭包里没有任何文件提到 `riemannZeta` 或 `dedekindZeta`（§四）。这与 V2.0 §2.6 的三层隔离一致：张量层可以完全不依赖 ζ。
3. **两个界都是无条件定理。** 上界的结论带着前提 `s.Excess g`；把两个界合起来，得到的无条件结论是「在 \(q\ge10^6\) 的数字素数尺度上，超额不能频繁出现」，再由 `PrimeTarget` 推出临界线。因此，全部数学难度都在两个界与 `PrimeTarget` 之中；比较定理本身只是量词组合（与第八个月第 4 周 W08-15 的定位一致）。

---

## 二、Lean 侧依赖图

### 2.1 比较定理（第 0 层）

`ERH/Main.lean :: dedekindZeta_criticalLine` 的证明是
`critical_line_of_comparison Primes.primeTarget hasDigitPrimes arithmeticBound gainLowerBound`。

`ERH/Comparison/CriticalLine.lean :: critical_line_of_comparison` 的证明（反证，逐步）：

| 步 | 取出的对象 | 来自 |
|---|---|---|
| 1 | 假设 `¬CriticalLine` | `Classical.byContradiction` |
| 2 | Galois 数域 `K`、`cheb : Chebotarev K`、`freq` | `excess failure`（`PrimeTarget`） |
| 3 | 数字素数 `Q`，`10⁶ < Q.q` | `digits K 1000000`（`HasDigitPrimes`） |
| 4 | Frobenius 元 `g`、尺度参数 `params`、「超额频繁成立」`often` | `freq Q.q Q.prime_q` |
| 5 | 冷价格 `H : ColdPrice K`、`J : ColdPrice (ZMod Q.q)`、上界 `bound` | `upper K cheb Q`（`ArithmeticBound`） |
| 6 | 尺寸参数 `C`、构造 `build` | `lower K Q large.le params H J`（`GainLowerBound`，**用第 5 步的同一对 H, J**） |
| 7 | 上界常数 `B` 与「最终成立」的 `cap` | `bound params g C`（**用第 6 步的 C 与第 4 步的 g、params**） |
| 8 | 取 `R > B`；在 `build R` 与 `cap` 同时成立、且超额成立的尺度上，`R ≤ gain ≤ B`，矛盾 | `filter_upwards`；`often` 是「频繁」，`build R` 与 `cap` 是「最终」，二者相交非空 |

量词次序：\(K\) 与 \(g\) 由零点决定；\(Q\) 由 \(K\) 决定；\((H,J)\) 由 \(K,Q\) 决定（上界侧存在量词）；\(C\) 由 \((K,Q,\text{params},H,J)\) 决定（下界侧存在量词）；\(B\) 由 \(C\) 决定（上界侧，`∀ sa g C, ∃ B`）。下界对任意 \((H,J)\) 成立，所以可以在上界选出的那一对上实例化；上界对任意 \(C\) 成立，所以可以在下界选出的 \(C\) 上实例化。**量词结构相容，两个界作用于同一个对象**（详见 `IndependentVerification.md` 第 9 项）。

### 2.2 分支 [PE]：零点 → 素数超额

`ERH/Primes/Target.lean :: PrimeTarget`（陈述），`ERH/Primes/Theorem.lean :: primeTarget`（证明）。证明内部：

```text
primeTarget
├── violating_field（私有）：由函数方程反射，得到某数域 k 的零点 ρ，1/2 < Re ρ < 1
│     └── existsContinuation（Dedekind ζ 的延拓）
├── exists_top_field（私有）：k 的 Galois 闭包 K ⊂ ℂ
├── frobAnalytic K（Primes/FrobHecke.lean）：每个 Frobenius 权重的 Dirichlet 级数有亚纯延拓与留数结构
│     ├── classFieldTheory（LFunction/ClassFieldTheory.lean，仓库内证明，结论 CFT.Full）
│     ├── frobExpansion（Frobenius 权重展开为 Hecke 特征）
│     └── hecke_hasResidues
├── chebotarev K ha（Primes/ChebotarevProof.lean）：由 FrobAnalytic 推出定性 Chebotarev
└── excess_of_zero（私有）
      ├── residue_sum_zero_iff / frobZeta：把 k 的零点转为某个 Frobenius 级数的极点
      ├── riemannZeta_real_ne_zero（Zeta/RiemannReal.lean）：实零点情形的符号
      ├── selects（Primes/Select/Proof.lean，陈述 Selects）← Gaussian.explicit（Primes/Gaussian/Proof.lean）
      └── frequently_of_smoothed ← round_statement（Primes/Round/Proof.lean，陈述 RoundStatement）
```

导入闭包 168 个文件；含 `ChebotarevProof`、`LFunction/ClassFieldTheory`、`Primes/Gaussian/*`（7 个）；不含张量、价格、Dwork 文件。

### 2.3 分支 [DP]：数字素数

`ERH/Primes/Digit/Defs.lean :: HasDigitPrimes`、`DigitPrime`；`ERH/Primes/Digit/Exists.lean :: hasDigitPrimes`，由 `exists_digit_prime_uniform` 得到。闭包 61 个文件，不含 ζ、Chebotarev、张量。

### 2.4 分支 [AB]：算术上界（含局部整除）

`ERH/Activation/Statement.lean :: ArithmeticBound`；`ERH/Activation/Theorem.lean :: arithmeticBound`（上界常数为 5）。证明内部：

```text
arithmeticBound
├── 七条「定律」（均为仓库内定理）：
│     Mask.law；LocalData.envelope（Pressure/Theorem.lean，由 phaseLaw、Mask.law）；
│     Sensors.law；Gain.law；Extraction.law；LowSensors.law Transfer.transfer；High.law
├── ColdPrice.exists_pf（Price/Global.lean）：在 ℚ 的代数闭包上存在满足乘积公式的冷价格 H
│     └── Price.localProductFormula ← Price.Height.exists_price（Price/Height/Close.lean）
│           └── heightObstruction（Transcendence/Schanuel/TensorPrice 等）
├── residue：由乘积公式得到剩余域 ZMod q 上的约化价格 J（Extraction.IsReduction）
└── estimate（私有）：在 s.Excess g 成立的大尺度上 gain (H.restrict i) J … ≤ 5
      ├── High.Law（Activation/High/Statement.lean）：用 Chebotarev K 与超额，给高位传感器的覆盖
      ├── LowSensors.Law：低位传感器
      ├── Extraction.Law.extract：从传感器覆盖恢复带最终拷贝的标签张量
      └── cheb.auxPrime：辅助完全分裂素数 p，log p ∈ [m², 2m²]
```

局部整除：`Pressure/Tag/Dwork.lean`（「Dwork 斜率」：以 \((p-1)/p^2\) 缩放后 Dwork 分裂函数整）、`Pressure/Tag/ArtinHasse.lean`、`Pressure/Tag/Data.lean :: LocalData`（数据 \(\pi^{p-1}=-p\)，\(s^{p^2}=p^{-(p-1)}\)，降低单位 `beta = c·(p−1)/p²·log p`）。它们经 `Pressure/Tag/*` → `LocalData.envelope` 进入上界。

导入闭包 487 个文件：含 `Pressure` 119、`Transcendence/Tensor` 116、`Transcendence/Schanuel` 38、Dwork 1、ArtinHasse 1；**不含 `TensorRate`（Strassen 谱点）**，不含 ζ。

### 2.5 分支 [GL]：几何构造（下界）

`ERH/Comparison/Gain.lean :: GainLowerBound`、`UnboundedGain`；`ERH/Comparison/UnboundedGain.lean :: gainLowerBound`：

```text
gainLowerBound
└── DigitSum.unboundedGain_of_digitCircuits（DigitSum/UnboundedGain.lean：各精度层的读数逐层望远镜求和）
      └── hasDigitCircuits = Clock.digit Fan.splitting Resonance.pulse Q hq sa H J
            ├── Resonance.pulse（Resonance/：单个数字的脉冲构造）
            ├── Fan.splitting（Reflection/Fan/：按方向拆分信号）
            └── Clock.digit（Clock/：高位数字的积分电路）
```

导入闭包 557 个文件：含 `TensorRate` 45（Strassen 谱点、谱空间）、`SpectralPrice` 6、`Pressure` 83、`Probability/Perceptron` 36；**不含 Dwork、ArtinHasse、Chebotarev、ζ**。

### 2.6 闭包统计（本项目脚本，文件级）

| 入口 | 闭包文件数 | TensorRate | SpectralPrice | Dwork | ArtinHasse | ChebotarevProof | CFT | Gaussian | Schanuel | Transcendence/Tensor | Pressure |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `primeTarget` | 168 | 0 | 0 | 0 | 0 | 1 | 1 | 7 | 0 | 0 | 0 |
| `hasDigitPrimes` | 61 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `arithmeticBound` | 487 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 38 | 116 | 119 |
| `gainLowerBound` | 557 | 45 | 6 | 0 | 0 | 0 | 0 | 0 | 13 | 17 | 83 |
| `ColdPrice.exists_pf` | 241 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 38 | 116 | 0 |
| `critical_line_of_comparison` | 40 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 6 | 2 |
| `Main`（全部） | 1080 | — | — | — | — | — | — | — | — | — | — |

---

## 三、论文侧依赖图

论文目录（`main.tex` 行号）：

| 部分 | 章节 | 行 | 在证明中的作用 |
|---|---|---|---|
| — | Introduction；Outline of the proof of RH | 85；530 | 导言与 \(K=\mathbb Q\) 的思路（Stepanov–Bombieri 类比、Vandermonde、矩阵秩 → 张量泛函、阿代尔比较） |
| Part I From zeros to a finite comparison | A persistent excess of primes | 1533 | Theorem `a:oneinterval`、Def `a:regular`、**Lemma `a:target`**、Prop `a:orders`、显式公式 `a:explicit`、**Lemma `a:weighted`** |
| | Tensor functionals and the product formula | 2167 | 放置张量、两类泛函（§`r:prices`）、与 Strassen 谱的联系、**Theorem `r:input`** |
| | Two bounds for the excess per output | 2665 | 增益 `r:normalized`、预算、虚谱代数 `r:axioms`、**Def `r:admissible`**、**Theorem `r:bound`**、**Theorem `r:construction`**、主定理的推出（第 3013 行） |
| Part II Copies, powers and geometric tensor functionals | Reading a finite value；Pressure and masks for symmetric algebras；Radial probes | 3053；3607；4566 | 张量泛函的工具 |
| Part III Multiplicity and the product formula | Frobenius and the pressure of a product；From spectral cuts to finite certificates；The activation inequality for powers；From prime excess to exact copies | 4985；5501；5813；6227 | **证明 `r:bound`**（Frobenius、Dwork 级数、激活不等式；`r:boost` 在第 6492 行） |
| Part IV The construction from independent digits | Multiplicity and the contribution of one digit；Combining the digits | 6878；7134 | **证明 `r:construction`**（§`a:assembly`） |
| Part V Reflection and the construction of a digit | 四节 | 7541–9085 | 单个数字的构造 |
| Part VI The high digits | 两节 | 9979；10427 | 高位数字 |
| — | Primes in short intervals | 11479 | 主定理的**推论**（GRH 下短区间素数），不在证明链上 |

论文的推出（第 3013–3021 行）：若有零点偏离临界线，Lemma `a:target` 给出满足超额的正则数据（\(q\) 可任意大）；按 Theorem `r:input` 固定 \(H\)，按 Lemma `r:residue` 固定 \(J\)；把 Theorem `r:bound` 用到 Theorem `r:construction` 的族上；后者 \(e(T)\to+\infty\)（因 \(A=\lfloor\sqrt{\log m}\rfloor\to\infty\)），前者 \(\limsup e(T)\le0\)，矛盾。

论文对外部预印本的依赖（Lean 侧在仓库内证明，对应关系未核对）：Theorem `r:input` 的证明引用 `[ACH]` Theorem A.1(1)–(3)；几何泛函的宽度公式、联合凸性、Zariski 闭包引用 `[Geom]`（Theorem 5.3、Lemma 3.2、Prop 3.3、Lemmas 2.1–2.3）。

---

## 四、ζ 与两个界的隔离（本项目已核对）

| 闭包 | 导入 `Main` / `Comparison.CriticalLine` / `Primes.Theorem` / `Primes.Target` / `Gaussian.Proof` / `Select.Proof` / `LFunction.CriticalStrip` | 闭包中提到 `riemannZeta` 或 `dedekindZeta` 的文件数 |
|---|---|---|
| `Activation.Theorem`（上界） | 无 | 0 |
| `Comparison.UnboundedGain`（下界） | 无 | 0 |
| `Price.Global`（价格存在） | 无 | 0 |
| `Primes.Digit.Exists`（数字素数） | 无 | 0 |

文件级无循环：两个界的证明不导入主定理、零点或显式公式模块。注意 `ArithmeticBound` 的**陈述**引用 `Scale.Excess`（素数权重之和），这是素数计数，不是 ζ。

---

## 五、两条分支之间的耦合点

两条分支独立证明，只通过以下共同对象连接。这些是第 2–4 周最需要理解的接口：

| 耦合对象 | 上界侧如何使用 | 下界侧如何使用 |
|---|---|---|
| 冷价格对 \((H,J)\) | 存在：\(H\) 在 \(\overline{\mathbb Q}\) 上满足乘积公式，\(J\) 是其模 \(q\) 约化 | 任意：对所有冷价格成立 |
| 尺度 `Scale q P`（\(b,m=b^J=q^u\)，带 \(L\supset L^\circ\)、\(\mathcal H\)） | 用 `s.Excess g`（\(L^\circ\) 上的加权素数和超过 \(\log q/d+b/m\)） | 只用带的几何（论文第 1703 行：「构造只用带的长度、间隙与覆盖性质」） |
| `Admissible Q s C V lows y` | 对所有 admissible 配置给上界 | 构造一个 admissible 配置 |
| 高度预算 \(m\cdot c+C\sqrt{\log m}\)（`Admissible.height`） | 素数侧主项 \(m\log q/d\) 与超额 \(m^{\xi}\) 吸收它 | 留出 \(A=\lfloor\sqrt{\log m}\rfloor\) 个额外数字，产生增长的增益 |
| 权重 \(d_p\log p=\frac{p-1}{p^2}\log p\) | 素数超额的权重（`Primes/Dirichlet.lean :: dLog`）恰好等于 Dwork 斜率给出的局部降低单位（`LocalData.beta` 中的 \((p-1)/p^2\cdot\log p\)） | 不使用 |

最后一行是外部路线中「局部整除 ↔ 素数计数」的具体连接：每个素数 \(p\) 在张量泛函中能「节省」的量由 Dwork 级数的整性斜率决定，而素数超额正是以同一权重计数。这一点本项目只核对了公式文本，没有核对其证明。

---

## 六、本周未能完成或未理解的部分

1. 上界内部七条「定律」的证明（Pressure、Sensor、Activation 约 2.5 万行）没有逐条阅读，只读了陈述与文档字符串。
2. 下界内部（Clock、Resonance、Reflection 约 2.4 万行）只读到入口层。
3. `Price.Height.exists_price` 的高度障碍论证与论文所引 `[ACH]` Theorem A.1 之间的对应未核对。
4. 虚谱代数（论文 Def `r:axioms`）与 tag 测试的数学意义只读了定义，尚未形成自己的理解（见 `IndependentVerification.md` 第 11 项）。

这些不影响本周交付的结构图，但第 2–4 周凡涉及它们的地方都必须先补读，不能凭名称推断。
