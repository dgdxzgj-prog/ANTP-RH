# Bost–Connes 系统：数学结构与形式化差距

第五个月研究文档。§1 为第 1 周 A 轨文献对照（W1-T9）。Lean 代码：`ATNP/Physics/BostConnes.lean`。

**书目核对状态**：下列文献信息来自启动调查 `Research/BostConnes/Month05_Startup.md` §4 和通行表述。**本周没有逐页核对原文的定理编号**，凡标「待核对」的条目不得作为引用依据。

## 1. 原始陈述（文献）与本项目的形式化层

### 1.1 代数

| 对象 | 文献中的陈述 | 来源 |
|---|---|---|
| Hecke 代数 | Bost–Connes 最初把系统定义为 Hecke 对 \((P_{\mathbb Q}^+,P_{\mathbb Z}^+)\)（\(ax+b\) 群的有理与整数部分）的 Hecke 代数 \(\mathcal H_{\mathbb Q}\) 及其 C*-完备化 | Bost–Connes 1995（定理编号待核对） |
| 生成元与关系 | \(e(r)\)（\(r\in\mathbb Q/\mathbb Z\)）、等距 \(\mu_n\)（\(n\in\mathbb N^\times\)）：\(\mu_n^*\mu_n=1\)，\(\mu_n\mu_m=\mu_{nm}\)，\(\mu_n\mu_m^*=\mu_m^*\mu_n\)（\(\gcd(n,m)=1\)），\(\mu_ne(r)\mu_n^*=\frac1n\sum_{ns=r}e(s)\) | Bost–Connes 1995；Connes–Marcolli 2008 第 3 章 |
| 半群交叉积 | 该 C*-代数同构于半群交叉积 \(C^*(\mathbb Q/\mathbb Z)\rtimes_\alpha\mathbb N^\times\)，\(\alpha_n(x)=\mu_nx\mu_n^*\) | Laca–Raeburn 1996 |
| 扩张为群交叉积 | 经扩张，半群交叉积是 \(C_0(\mathbb A_f)\rtimes\mathbb Q_+^\times\) 的满角（full corner） | Laca 的扩张理论（Laca 1998 或 Laca 2000 *From endomorphisms to automorphisms and back*，J. London Math. Soc.；**具体出处待核对**） |

本项目已形式化的部分（`ATNP/Physics/BostConnes.lean`）：

| 文献对象 | Lean | 差距 |
|---|---|---|
| \(\mathbb Q/\mathbb Z\)，\(\mathbb N^\times\) 作用 \(r\mapsto nr\) | `RatCircle`（`AddCircle (1 : ℚ)`）、`ratCircleAction : ℕ+ →* AddMonoid.End RatCircle` | 无 |
| \(\#\{s:ns=0\}=n\)，\(\#\{s:ns=r\}=n\) | `natCard_torsion`、`ncard_torsion`、`ncard_fiber` | 无。`natCard_torsion` 按 TauCeti `TauCeti/Algebra/AddCircle.lean :: AddCircle.natCard_torsionBy` 的路线自证 |
| \(\pi_n=\mu_n\mu_n^*=\frac1n\sum_{ns=0}e(s)\) | `heckeProj`（在群代数 `AddMonoidAlgebra ℂ RatCircle` 中）；`heckeProj_mul_self`、`heckeProj_mul`（\(\pi_m\pi_n=\pi_{\mathrm{lcm}}\)）、`single_mul_heckeProj` | 只在群代数 \(\mathbb C[\mathbb Q/\mathbb Z]\) 中；**没有** \(\mu_n\)，因而 \(\pi_n=\mu_n\mu_n^*\) 只是文献中的等式，不是 Lean 定理 |
| \(\mu_n e(r)\mu_m^*\) 张成稠密子代数 | `BCIndex = ℕ+ × RatCircle × ℕ+` 仅作为**标签** | 标签空间上没有乘法，没有商掉关系；不同标签在真正的代数中可能线性相关（例如 \(\mu_n\mu_n^*=\pi_n\) 把 \((n,0,n)\) 与 \((1,s,1)\) 的组合联系起来） |
| C*-完备化、交叉积 | 无 | Mathlib 无交叉积；TauCeti 只有离散**群**交叉积（`TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Discrete.lean`），不覆盖半群作用 |

### 1.2 时间演化与能量

| 对象 | 文献 | Lean | 差距 |
|---|---|---|---|
| \(\sigma_t(e(r))=e(r)\)，\(\sigma_t(\mu_n)=n^{it}\mu_n\) | Bost–Connes 1995 | `bcEvolution t`：标签 \((n,r,m)\) 处系数乘以 \((n/m)^{it}\)（`phase_bcEnergy_eq_cpow`）；`bcEvolution_zero`、`bcEvolution_add`、`bcEvolution_single_one_one`、`bcEvolution_single_mu`（符号检查） | 只是标签空间上的线性单参数群；**不是** C*-自同构（没有乘法可保持） |
| Hamiltonian \(H\varepsilon_n=(\log n)\varepsilon_n\) 于 \(\ell^2(\mathbb N^\times)\) | Bost–Connes 1995（在 \(\ell^2(\mathbb N^\times)\) 上的表示中实现 \(\sigma_t\)） | `arithEnergy n = log n`；`arithEnergy_mul`；`diagEvolution`、`diagEvolution_norm`（有限支撑上 \(\sum|f_n|^2\) 不变） | \(E\) 是函数，不是算子；\(H\) 作为无界算子、其定义域、\(e^{itH}\) 均未构造（第 2 周只做截断） |

### 1.3 配分函数与 KMS 态（第 2 周的文献审计对象，此处只记录）

| 陈述 | 文献 | 本项目状态 |
|---|---|---|
| \(\operatorname{Tr}(e^{-\beta H})=\sum_{n\ge1}n^{-\beta}=\zeta(\beta)\)，\(\beta>1\) | Bost–Connes 1995 | 第 2 周：截断 \(Z_N(\beta)\) 与 Mathlib `zeta_eq_tsum_one_div_nat_cpow` 对接；只在实轴 \(\beta>1\) |
| \(0<\beta\le1\)：唯一 KMS\(_\beta\) 态 | Bost–Connes 1995；另有 Neshveyev 的遍历性证明（Proc. AMS 2002，**待核对**） | 不形式化 |
| \(\beta>1\)：极端 KMS\(_\beta\) 态由 \(\hat{\mathbb Z}^\times\)（等价地，\(\mathbb Q^{\mathrm{cyc}}\to\mathbb C\) 的嵌入）参数化；对称群 \(\hat{\mathbb Z}^\times\) 自发破缺；\(\beta=1\) 处相变 | Bost–Connes 1995；Connes–Marcolli 2008 第 3 章 | 不形式化 |
| 低温（\(\beta=\infty\)）态在有理子代数上的取值生成 \(\mathbb Q^{\mathrm{ab}}\) | Bost–Connes 1995；Connes–Marcolli 2008（有理子代数由三角 Eisenstein 函数描述） | 不形式化。TauCeti `TauCeti/NumberTheory/BostConnes/TrigonometricEisenstein.lean` 形式化了有理子代数的 Eisenstein 函数部分 |
| KMS 条件的一般定义 | Bratteli–Robinson 第 2 卷 §5.3 | Mathlib 无；TauCeti `TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean :: IsKMSState` 有 |

### 1.4 结论

本周得到的是 Bost–Connes 系统的**算术骨架**：\(\mathbb Q/\mathbb Z\) 上的 \(\mathbb N^\times\) 作用与计数、群代数中的 Hecke 幂等元及其乘法律、能量的可加性、以及在标签上读出的相位演化。真正的 Bost–Connes C*-代数（半群交叉积）、\(\sigma_t\) 作为其自同构、KMS 态，均未构造，登记为 `Research/OpenProblems.md` P22、P23。本周没有任何陈述涉及 \(\zeta\) 的零点、谱或 RH；`BostConnes.lean` 不引用 \(\zeta\)（`verify_month05.sh` 检查）。
