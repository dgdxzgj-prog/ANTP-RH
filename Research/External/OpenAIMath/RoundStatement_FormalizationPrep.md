# `RoundStatement` 形式化准备

| 项 | 内容 |
|---|---|
| 依据 | [`Month12.md`](../../MonthlyPlans/Month12.md) V1.0 §五；第十一个月月末审核（`RoundStatement` 为下一阶段优先形式化候选） |
| 被形式化的证明 | [`Month11_RoundStatement.md`](Month11_RoundStatement.md)（手写，已审核、未形式化） |
| 本月范围 | **只做准备，不写 `.lean`**（D3）。本文件是文档，不是形式化成果 |
| 进度 | 第一周：§1 陈述冻结、§2 定义清单、§5 Mathlib 声明核对。§3 依赖表、§4 中间引理清单、§6 模块拆分与风险、§7 不做事项留到第二、三周 |
| 工具链 | Lean `v4.37.0`；mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` |

**边界.** `RoundStatement` 是纯组合 / 概率引理，不涉及 \(\zeta\)、L 函数或素数定理。它不是 RH 的证明，也不是证据。外部代码只读，不复制、不导入；外部定义只用于对照（外部声明已读）。**RH 未由本项目证明。**

## 1. 陈述冻结（2026-12-21）

以 `Month11_RoundStatement.md` §1 与 §4 第 8 步为准。冻结后若修改，须在本节末尾登记修改内容与原因。

**拟形式化的陈述.** 对一切整数 \(q>1\) 与 \(J\ge10^5\)，存在 \(b_0=b_0(q,J)\)，使对一切整数 \(b\ge b_0\)，令 \(m=b^J\)、\(X=m^2b^{100}\)，下述成立。对一切 band \(H\)、一切 \(d\in\mathbb N\)、一切 \(w:\text{素数}\to\mathbb R\)，若
- \(H\subseteq[1/b,b]\)，
- 对一切素数 \(p\)，\(0\le w(p)\le\frac{\log p}p\)，
- `Smoothed b m q H d w`，

则存在 \(L\)、core，使 `RegularL b m q L core` 且 `BandExcess b m q H core d w`。

**量词次序与依赖**（照录 `Month11_RoundStatement.md` §4 第 8 步）：

| 层 | 对象 | 只依赖 |
|---|---|---|
| 1 | \(b_0\) | \((q,J)\) |
| 2 | \(X,U,M,n,\delta'\)；相关素数集 \(\mathcal R\) | \((J,b)\) |
| 2 | 格宽 \(\eta\)、网格、切点集合、可用提升 \(\mathcal K\) | \((q,J,b)\) |
| 3 | `Smoothed` 的见证 \(W\) | \((H,d,w)\) |
| 3 | 提升的分布；网 \(\mathcal N\)；选定的提升，从而 \(L\)、core | \((H,d,w,W)\) 与第 2 层；不依赖 \(s\) |
| 4 | \(s\in H\) 处的不等式 | 以上全部 |

**形式化时须保持的三点**（同上文说明 1–3）：
1. \(d\) 的取值不被使用，\(d=0\) 时 \(\frac{\log q}d=0\)（Lean 实数除法约定）；
2. \(H\) 可以为空；
3. 概率空间有限。

**冻结后的修改记录.** 无。

## 2. 定义清单（本项目独立命名，未写代码）

下表的名称是拟用名，位置待 §6 决定；数学内容按 `Month11_RoundStatement.md` §1。「与外部的已知差异」一列只记录读外部声明时注意到的差别（外部声明已读，未复核外部证明）。

| 拟用名 | 数学定义 | 与外部的已知差异 |
|---|---|---|
| `Band` | 有限个闭区间 \([\alpha_i,\beta_i]\)，\(0<\alpha_i<\beta_i\)，两两至多在端点接触 | 外部 `Band.lean` 同样要求非退化；外部注释说明 Lean 版去掉了论文中的间隙长度下界等条件（`PrimeExcess.md` §3.10）。本项目只按 Lean 版陈述 |
| `Band.logLength` | \(\sum_i(\log\beta_i-\log\alpha_i)\) | — |
| `IsFundamentalBand q L` | 对一切 \(x>0\) 存在 \(n\in\mathbb Z\) 使 \(xq^n\in L\)，且 `logLength L = log q` | 外部把它写在 `RegularL` 内部 |
| `RegularL b m q L core` | \(L\subseteq[1/b,b]\)；区间数 \(\le m^{100}\)；`IsFundamentalBand q L`；core \(\subseteq L\)；core 中每点的 \(m^{-100}\) 邻域（加法意义）在 \(L\) 的内部；core 的对数长度 \(\ge\log q-m^{-3}\) | 外部 `buffer` 的写法 \(m^{-100}<\delta/b\) 与本文 (F15) 差一个因子 2（`Month11_RoundStatement.md` §5 第 15 行）；本文未追到外部证明内部 |
| `PeriodicSubprob B W` | \(W\ge0\)；\(W(x)\le W(y)+|x-y|\)；对一切 \(x\) 与有限 \(F\subset\mathbb Z\)，\(\sum_{k\in F}W(x+kB)\le1\) | 外部把这三条写在 `Smoothed` 内部 |
| `Smoothed b m q H d w` | 存在满足 `PeriodicSubprob (log q) W` 的 \(W\)，使对一切 \(s\in H\)：\(\frac{\log q}d+\frac{2b}m\le\sum_pw(p)\,\mathbf 1\big[|y_p|\le\frac{\log b}2\big]\,W(y_p)\)，\(y_p=\log p-\log X+\log s\) | 外部的和是对一切素数的 `tsum`（有限支撑）；本项目拟用有限和，须证明支撑有限（只有 \(p\in\mathcal R\) 的项非零） |
| `BandExcess b m q H core d w` | 对一切 \(s\in H\)：\(\frac{\log q}d+\frac bm\le\sum_{p:\ (s/X)p\in\mathrm{core}}w(p)\) | 同上，和的支撑有限 |

**本项目额外需要的定义**（外部 `Round/` 目录中有对应物，但本项目按自己的证明命名）：
- 网格 M：格宽 \(\eta\)、切点 \(\theta_j\)、格 \(I_{j,k}\)；
- 切点集合 \(\mathcal C\)；
- 相关素数集 \(\mathcal R\)；
- 可用提升 \(\mathcal K\)；
- 得分 \(\mathrm{Score}(\tau)\)。

## 5. Mathlib 声明的完整核对（第一周）

**方法.** 在仓库外的临时文件中 `import` 相应 Mathlib 模块，用 `#check @声明名` 打印完整类型，`#print axioms` 打印公理依赖（`lake env lean`，本项目工具链）。临时文件不提交。以下类型照录输出，只调整了换行。

### 5.1 Hoeffding 引理

```
@ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero :
  ∀ {Ω : Type u_1} {mΩ : MeasurableSpace Ω} {μ : MeasureTheory.Measure Ω} {X : Ω → ℝ}
    [MeasureTheory.IsProbabilityMeasure μ] {a b : ℝ},
  AEMeasurable X μ →
  (∀ᵐ (ω : Ω) ∂μ, X ω ∈ Set.Icc a b) →
  ∫ (x : Ω), X x ∂μ = 0 →
  ProbabilityTheory.HasSubgaussianMGF X ((‖b - a‖₊ / 2) ^ 2) μ
```

文件 `Mathlib/Probability/Moments/SubGaussian.lean`。公理依赖：`propext`、`Classical.choice`、`Quot.sound`。

同文件的推论 `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` 去掉了均值为 0 的假设，结论是中心化变量 \(X-\mu[X]\) 的同一参数。本证明用这一条更直接：

```
@ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc :
  ∀ {Ω} {mΩ} {μ} {X : Ω → ℝ} [MeasureTheory.IsProbabilityMeasure μ] {a b : ℝ},
  AEMeasurable X μ → (∀ᵐ ω ∂μ, X ω ∈ Set.Icc a b) →
  ProbabilityTheory.HasSubgaussianMGF (fun ω => X ω - ∫ x, X x ∂μ) ((‖b - a‖₊ / 2) ^ 2) μ
```

### 5.2 Hoeffding 不等式

```
@ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun :
  ∀ {Ω : Type u_1} {mΩ : MeasurableSpace Ω} {μ : MeasureTheory.Measure Ω}
    {ι : Type u_2} {X : ι → Ω → ℝ},
  ProbabilityTheory.iIndepFun X μ →
  ∀ {c : ι → NNReal} {s : Finset ι},
  (∀ i ∈ s, ProbabilityTheory.HasSubgaussianMGF (X i) (c i) μ) →
  ∀ {ε : ℝ}, 0 ≤ ε →
  μ.real {ω : Ω | ε ≤ ∑ i ∈ s, X i ω} ≤ Real.exp (-ε ^ 2 / (2 * ↑(∑ i ∈ s, c i)))
```

公理依赖同上。注意：
- 这条声明**不要求** `IsProbabilityMeasure`；概率测度的假设只出现在 5.1 的 Hoeffding 引理中。
- 结论是**上尾** \(\{\varepsilon\le\sum X_i\}\)。第 6 步需要的是下尾 \(\{\mathrm{Score}<\mathbb E\,\mathrm{Score}-\frac b{2m}\}\)，须对 \(-Y_j\) 应用。

`HasSubgaussianMGF` 是结构，两个字段：
- `integrable_exp_mul : ∀ t, Integrable (fun ω => exp (t * X ω)) μ`；
- `mgf_le : ∀ t, mgf X μ t ≤ exp (c * t ^ 2 / 2)`。

### 5.3 有限乘积概率空间与独立性

```
@ProbabilityTheory.iIndepFun_pi :
  ∀ {ι : Type u_1} [Fintype ι] {Ω : ι → Type u_2} {mΩ : (i : ι) → MeasurableSpace (Ω i)}
    {μ : (i : ι) → MeasureTheory.Measure (Ω i)} [∀ i, MeasureTheory.IsProbabilityMeasure (μ i)]
    {𝓧 : ι → Type u_3} [(i : ι) → MeasurableSpace (𝓧 i)] {X : (i : ι) → Ω i → 𝓧 i},
  (∀ i, AEMeasurable (X i) (μ i)) →
  ProbabilityTheory.iIndepFun (fun i ω => X i (ω i)) (MeasureTheory.Measure.pi μ)
```

文件 `Mathlib/Probability/Independence/Basic.lean`，公理依赖同上。

另有以下三条：

| 声明 | 类型要点 |
|---|---|
| `MeasureTheory.Measure.pi.instIsProbabilityMeasure` | 各分量为概率测度 ⇒ `Measure.pi μ` 为概率测度（实例） |
| `PMF.toMeasure.isProbabilityMeasure` | `p : PMF α` ⇒ `p.toMeasure` 为概率测度（实例） |
| `ProbabilityTheory.HasSubgaussianMGF.neg` | `HasSubgaussianMGF X c μ → HasSubgaussianMGF (-X) c μ` |
| `ProbabilityTheory.iIndepFun.comp` | `iIndepFun f μ`，各 `g i` 可测 ⇒ `iIndepFun (fun i => g i ∘ f i) μ` |

### 5.4 本证明的有限概率空间如何满足这些假设

`Month11_RoundStatement.md` 第 2、5、6 步对应如下：

| 假设 | 本证明中的对象 | 如何满足 |
|---|---|---|
| 概率空间 | \(\Omega=\prod_{j<n}\mathcal K\)，\(\mathcal K\subset\mathbb Z\) 有限；\(\mu=\) `Measure.pi`（各分量为第 2 步的分布 \(\Pr[a_j=k]\)，作为 `PMF` 的 `toMeasure`） | 第 2 步：分布是概率分布（周期化和 \(\le1\)，剩余质量给 \(k=0\)）。`PMF.toMeasure.isProbabilityMeasure` 与 `Measure.pi.instIsProbabilityMeasure` 给出 `IsProbabilityMeasure μ` |
| 可测性 `AEMeasurable` | \(Z_j(\omega)=\sum_kw(p_{j,k})\mathbf 1[\omega_j=k]\) 只依赖第 \(j\) 个坐标 | \(\mathcal K\) 有限，取离散 σ-代数，任何函数可测。具体用哪条 Mathlib 声明在第二周核对 |
| 独立性 `iIndepFun` | \((Z_j)_{j<n}\) | `iIndepFun_pi`（\(Z_j=f_j\circ\mathrm{eval}_j\)）；中心化与取负用 `iIndepFun.comp`（\(x\mapsto-(x-\mathbb EZ_j)\) 可测） |
| 取值范围 `X ω ∈ Icc a b` | \(Z_j\in[0,M]\)（第 5 步：只有一个 \(k\) 被选中，权重 \(\le M\)） | 逐点成立，故 \(\mu\)-几乎处处成立 |
| 参数 | \(c_j=\big(\frac{M-0}2\big)^2=\frac{M^2}4\)，\(\sum_jc_j=\frac{nM^2}4\) | 5.1 给出 |
| 结论 | \(\Pr\big[\sum_j-(Z_j-\mathbb EZ_j)\ge\frac b{2m}\big]\le\exp\big(-\frac{(b/2m)^2}{2\cdot nM^2/4}\big)=\exp\big(-\frac{2(b/2m)^2}{nM^2}\big)\) | 与第 6 步的界 \(e^{-b^{92}/2}\) 一致（\(nM^2=b^{-90}m^{-2}\)） |
| 严格与非严格 | 第 6 步是 \(<\)，Mathlib 是 \(\le\) | \(\{\mathrm{Score}<\mathbb E-\varepsilon\}\subseteq\{\varepsilon\le\sum-(Z_j-\mathbb EZ_j)\}\)，取单调性 |

**找到声明不等于可以直接形式化.** 以下几处本周没有核对，留到第二、三周的中间引理清单（§4）与依赖表（§3）：
- 并集界与「存在一组取值」：网 \(\mathcal N\) 上 \(\sum_{\tau'}\mu(\text{坏})<1\) ⇒ 好的 \(\omega\) 存在；
- \(\mathbb E\,\mathrm{Score}\) 的下界（第 5 步）：期望对有限和的线性性，以及 \(\Pr[a_j=k]\ge W(\theta_j+kB)\) 的使用；
- 实数不等式 (P) 十几条的机械验证。

**替代路线**（`Month12.md` §五 第 3 条）。概率空间有限，可以不用测度论，直接对加权有限和做 Chernoff 型计数：对 \(\lambda>0\)，\(\sum_\omega\Pr(\omega)e^{\lambda\sum_jY_j(\omega)}=\prod_j\mathbb E\,e^{\lambda Y_j}\)。乘积分解在有限乘积分布下是 `Finset.prod_sum` 型的代数恒等式；Hoeffding 引理的单变量部分 \(\mathbb E\,e^{\lambda Y}\le e^{\lambda^2M^2/8}\) 仍需证明或引用。两条路线的取舍放在 §6。

## 3、4、6、7（第二、三周）

待写。

RH 未由本项目证明。
