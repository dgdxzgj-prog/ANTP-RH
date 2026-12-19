# 第八个月第 2 周前置核验：价格 → Strassen 谱点

日期：2026-12-19（实际执行）。依据第 1 周审核（`Audit/Month08_Week01.md` §五）。对象：`openai/math @ d8a83e95` 只读副本。`ERH/` 指 `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/`，`Transcendence/` 指 `lean/OAI/NumberTheory/Transcendence/`。

**证据等级。** 下文「机械」指本项目直接读出的声明、陈述、证明文本与导入关系；「外部声称」指该定理已证（本项目未构建、未做内核检查、未复核证明）。本项目没有导入或复制任何外部文件。

---

## 结论

| 问题 | 回答 |
|---|---|
| Q1 外部 Lean 中「价格 ⇒ `Scaled`」的具体定理 | **找到，有两条路径，对应两种不同的「价格」**：(A) ERH 价格 → `ERH/SpectralPrice/TensorPrice.lean :: Price.toRates`；(B) Schanuel 张量价格 → `ERH/TensorRate/FullWidth.lean :: Full.scaled`、`Full.rates` |
| Q2 `Scaled`、`TensorRate`、`ColdPrice` 的精确定义 | 已读（§2），逐项与 Strassen 定义对照 |
| Q3 冷价格下 `mono_kernel` 能否推出一般局部映射单调 | **能**。外部引理 `ERH/Price/Basic.lean :: FlexPrice.val_le_of_res` 正是这一步：平凡绝对值下 \(v(c)\le1\) 对所有 \(c\) 成立，`mono_kernel` 的整性条件自动满足，而 `Layout.Res` 恰是「各位点局部线性映射之积」 |

**第 2 周的命名约束由此确定。** 本项目在第 2 周的形式化中区分三种对象：

- **谱点**：取值在 \(\mathbb R_{\ge0}\)、满足全部谱点公理的函数；
- **对数谱点（价格尺度）**：\(a\log_2\varphi\) 的形式，即外部 `Scaled`；
- **部分公理函数**：只满足部分谱点公理的函数。

外部的 ERH 价格只有经过 `toRates` 才成为**一族**对数谱点：对每个有限位点子集 \(s\) 分别取 \(W(s)\) 归一化。它本身不是谱点。

---

## 1. Q1：两条路径

### 1.1 两种「价格」

外部仓库中有两个不同的 `Price`，第 1 周没有区分，本次核对后确认：

| | ERH 价格 | Schanuel 张量价格 |
|---|---|---|
| 位置 | `ERH/Price/Defs.lean :: FlexPrice`、`Price W v`、`ColdPrice K` | `Transcendence/Schanuel/TensorPrice/Basic.lean :: IsPrice`、`Price K S` |
| 取值 | `WithBot ℝ`（零张量为 \(\bot\)），自然对数 | `ℝ`（零张量约定为 0），以 2 为底 |
| 宽度 | 外加函数 \(W:\mathrm{Finset}\,S\to\mathbb R\)（平面上取 `Flat.width`） | 由价格自身定义：`width g = p (label g (Fin 2))` |
| 直和 | **公理** `direct`：块状和取 `soft (W s)` | **没有直和公理**；改用渐近交易公理 `tx`（`AsymptoticOrder`），直和律是导出的 |
| 局部映射 | `mono_kernel`（纯核、元素 \(v\le1\)） | `res`：`x.Res y → p y ≤ p x` |
| 用途 | 比较定理中的 \(H\)、\(J\)（`ColdPrice`） | 谱空间理论（`TensorRate`） |

### 1.2 路径 A：ERH 价格（平凡绝对值）→ 对数谱点族

`ERH/SpectralPrice/TensorPrice.lean`（机械）：

- `public def Price.toRates (p : Price W (trivAV K)) : Rates K S := ⟨_, p.quoteVal_isRates⟩`。
- 私有 `quoteVal`：把 `val` 下降到格式等价商 `Obj K S`。良定性来自 `val_le_of_res` 的双向使用。
- 私有 `quoteVal_point`：对非空 `s : Finset S` 且 \(W(s)>0\)，
  \[
  x\mapsto\exp\!\Big(\frac{\mathrm{val}(x|_s)}{W(s)}\Big)\quad(\bot\mapsto0)
  \]
  是 `IsPoint`（位点集为 \(s\)）。逐字段的证明：
  - `res` ← `quoteVal_res`（即 `val_le_of_res`）；
  - `mul` ← `val_tmul`；
  - `one` ← `val_one`；
  - `direct` ← 价格的 `direct` 公理加 `expBot_soft`。
- 私有 `quoteVal_isRates`：对每个 `s`，或者 \(W(s)>0\)，此时 \(p/\ln2=W(s)\log_2\varphi_s\)，`Scaled` 的右支，\(a=W(s)\)；或者 \(W(s)=0\)（或 \(s=\varnothing\)），此时所有非零张量价格为 0（`quoteVal_zero`），`Scaled` 的左支。
- `toRates_apply`：数值为 `p.real L t / Real.log 2`（自然对数换成比特）。
- `toRates_width`：宽度一致。
- 另有 `toTensorPrice`（只对**非数域** \(K\)，如有限域），经 `ERH/TensorRate/BaseChange.lean :: priceCorrespondence`（已证定理，不是假设）把 ERH 价格转成 Schanuel 张量价格。下界中 \(J\)（在 `ZMod q` 上）经此转换（`ERH/Reflection/Mirror/Bound.lean` 第 78 行）。

这就是论文第 2333–2340 行「\(T\mapsto\exp(p(T)/W(S))\) 是谱点」的形式化位置。精确形式是对每个有限位点子集 \(s\) 分别成立，并且要求 \(W(s)>0\)。

### 1.3 路径 B：Schanuel 张量价格 → `Scaled`

`ERH/TensorRate/FullWidth.lean`（机械）：

- `Full.isPoint (hp : p.width id = 1) : IsPoint p.ρ`，其中 \(\rho=2^p\)（零张量取 0）。直和可加 `direct` 不是公理，由 `Full.add` 得到。`Full.add` 的证明：
  1. 对 \((x+y)^n\) 用二项展开与 `sandwich`（价格的 `ρ_sum`，来自 `tx`）得到 \(\mathrm{value}(x+y)^n\le(n+1)(\mathrm{value}\,x+\mathrm{value}\,y)^n\) 及其反向；
  2. 再用 `remove_linear`（\(a^n\le(n+1)b^n\ \forall n\Rightarrow a\le b\)）去掉多项式因子。

  这是 Strassen 理论中标准的「张量幂技巧」。
- `Full.scaled : Scaled p`（需 `[Finite S]`）：宽度为 0 时价格恒为 0（`collapsed`）；宽度 \(w>0\) 时取 `normalized`（\(p/w\)），得到谱点 \(\varphi=2^{p/w}\)，\(p=w\log_2\varphi\)。
- `Full.rates : IsRates p`：对每个有限子集拉回后应用 `scaled`。

### 1.4 在证明中的位置（机械，文件级）

| 入口 | 闭包含 `SpectralPrice/TensorPrice` | 含 `TensorRate/FullWidth` | 含 `TensorRate/Basic` |
|---|---|---|---|
| `Main`（1080 个文件） | 是 | 是 | 是 |
| `Comparison.UnboundedGain`（下界，557 个） | 是 | 是 | 是 |
| `Activation.Theorem`（上界，487 个） | 否 | 否 | 否 |
| `Price.Global`（价格存在，241 个） | 否 | 否 | 否 |

即「价格 ⇒ 谱点」只在**下界**分支中被使用，与第 1 周的观察（TS-3 只在下界闭包）一致。这是文件导入层的结论。`toRates` / `toTensorPrice` 在下界中被调用的位置（`SpectralPrice/Specialization.lean`、`SpectralPrice/Reveal.lean`、`Reflection/Mirror/Bound.lean`）属于声明调用层，本次只做了文本检索。

## 2. Q2：精确定义与 Strassen 定义的对照

### 2.1 张量对象

- `Transcendence/Tensor/Layout.lean :: Layout S X`：格式 \(X\)（有限型）上，每个位点 \(s\in S\) 有一个等价关系 `rel s`，表示「在位点 \(s\) 看来相同的指标」。一个**放置张量**是 `(L : Layout S X, T : X → K)`。每个位点上可以有多条腿，同一位点的腿视为一方。
- `Obj K S`（`Transcendence/Schanuel/TensorPrice/Tensor.lean`）：`Raw K S` 对「格式同构」与「所有零张量」取商。乘法 `*` 是张量积（`tmul`），`1` 是标量 1。
- 与 Strassen 的对照：Strassen 的 \(k\) 方张量是 \(V_1\otimes\cdots\otimes V_k\) 中的元素，取同构类。这里以位点集 \(S\) 为「方」，每方的空间是该位点上各腿的张量积。

### 2.2 限制

`Layout.Res L T M U`：存在 \(f:X\times Y\to K\)，`(L.prod M).Pure f`，且 \(U(y)=\sum_xT(x)f(x,y)\)。其中 `Pure`：
\[
f(x,y)=c\prod_{i\in s}f_i(x,y),
\]
每个 \(f_i\) 只依赖位点 \(i\) 上的坐标。即**各方独立的线性映射之张量积**，与 Strassen 的限制 \(S\le T\)（存在 \(A_i\) 使 \(S=(A_1\otimes\cdots\otimes A_k)T\)）一致。注意方向：`x.Res y` 表示 \(x\) 限制为 \(y\)，即 \(y\le x\)。

### 2.3 谱点 `IsPoint f`（`ERH/TensorRate/Basic.lean`）

| 字段 | 含义 | Strassen 定义 |
|---|---|---|
| `nonneg` | \(f\ge0\) | 值在 \(\mathbb R_{\ge0}\) |
| `zero` | \(f(0)=0\) | 半环同态保 0 |
| `one` | \(f(1)=1\) | 归一化 \(f(\langle1\rangle)=1\) |
| `res` | `x.Res y → f y ≤ f x` | 单调 |
| `mul` | \(f(xy)=f(x)f(y)\) | 保乘法 |
| `direct` | 在每个位点上「可读出块号」的块状和上可加 | 保直和 |

由 `one` 与 `direct` 推出 \(f(\langle r\rangle)=r\)。这一点外部 `Full.nat` 在宽度 1 时给出类似结论，本项目第 2 周可独立证明。

**结论**：`IsPoint` 是 Strassen 谱点在放置张量上的版本，底域 \(K\) 为任意域。`Point K S` 为其子类型。

### 2.4 `Scaled`、`IsRates`

- `Scaled p := (∀ x, p x = 0) ∨ ∃ φ : Point K S, ∃ a > 0, ∀ x, p x = a * logb 2 (φ x)`。即 \(p\) 为零函数，或为某个谱点的正倍数对数（比特）。在零张量处，\(\log_2 0=0\)（Lean 约定），与价格的零约定一致。
- `IsRates p := ∀ s : Finset S, Scaled (p ∘ Obj.map val)`，即对每个有限子集，限制到 \(s\) 后是 `Scaled`。

### 2.5 `ColdPrice`

`ColdPrice K := Price Flat.width (trivAV K)` 加正齐次性 `hom`，即位置放大 \(a\) 倍时值乘 \(a\)。其中：

- `trivAV K` 是平凡绝对值（\(v(0)=0\)，其余为 1）；
- `Flat.width` 是平面有限点集的宽度函数；
- 冷价格是 ERH 价格的特例，路径 A 适用。

## 3. Q3：`mono_kernel` 与一般局部映射单调性

- `FlexPrice.mono_kernel`：若核 \(f\) 是 `(L.prod M).Pure`，且对所有 \(i\) 有 \(v(f\,i)\le1\)，且 \(U(y)=\sum_xT(x)f(x,y)\)，则 `val M U ≤ val L T`。
- `ERH/Price/Basic.lean :: FlexPrice.val_le_of_res`（机械）：对 `P : FlexPrice S (trivAV K)` 与任意 `L.Res T M U`，有 `P.val M U ≤ P.val L T`。证明只有三行：`Layout.res_iff` 取出纯核，再用 `mono_kernel hf (fun _ => trivAV_le_one _) h`。
- 因此在**平凡绝对值**下，`mono_kernel` 的整性条件 \(v(f\,i)\le1\) 对所有核自动成立，**对一切限制（一般局部线性映射之积）单调**。这正是谱点的 `res` 字段所需；`quoteVal_point.res` 就是这样得到的。
- 非平凡绝对值（\(p\)-进位上的局部价格）只对整核单调。这类价格**不**经 `toRates` 成为谱点，外部也没有这样声称。

## 4. 对第 1 周材料的修正与补充

1. `ClaimInventory.md` TS-3 的「待确认」解除：形式化位置是路径 A，即 `ERH/SpectralPrice/TensorPrice.lean :: Price.toRates`，配合私有 `quoteVal_point`、`quoteVal_isRates`。
2. `IndependentVerification.md` §10 的未回答第 1、3 条已回答；第 2 条（反方向：每个谱点是否来自几何价格）仍未回答，外部也不声称；第 4 条（底域）见 `TensorSpectrum.md`。
3. 第 1 周把「价格」当作一个概念。实际上有两种价格（§1.1），比较定理中的 \(H\)、\(J\) 是 ERH 价格。
4. 依赖图三层（审核四.2）：本文件的结论分属三层。§1.4 的表是**文件导入层**；`toRates` 的调用位置是**声明调用层**（文本检索）；**证明依赖层**未做。

## 5. 对本项目第 2 周的约束

- 本项目不导入、不复制以上任何外部文件。第 2 周用 Mathlib 的 `TensorProduct` 或坐标数组**独立定义**张量与限制，不使用外部的 `Layout`、`Obj`。
- 外部路径 B 的直和可加性依赖渐近交易公理与张量幂技巧，路径 A 的谱点依赖价格的直和公理。本项目第 2 周**不定义价格**，也不把任何谱点公理写成 `axiom` 或结构体的假设字段后称为已证。
- 命名：只在 Lean 中证明了全部谱点公理之后，才称某个函数为「谱点」。展平秩在数学上满足全部谱点公理（经典事实），但它只是渐近谱中的个别点；第 2 周只形式化其中可做的部分，因此在本项目中称为「部分公理函数」（任务单 §3）。
