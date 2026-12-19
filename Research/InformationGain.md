# 量子信息增益：数学对象与 Lean 定义对应表（第七个月）

版本：Week 04（月末归档版；2026-12-19 提前启动；名义 2027-06-10 – 06-18；Week 01、02、03 版本分别见提交 `5774aa7`、`00c6cbb`、`67f733a`）。证明依赖图见 `Audit/Month07.md` §5（`scripts/Month07DependencyGraph.lean`）。依据：[`第七个月开发计划.md`](../第七个月开发计划.md) v1.1 §4、§12；计划评审 `Audit/Month07_Plan.md` 三.2。

**用途。** 每周维护一次。每行写明数学对象、对应的 Lean 声明（`文件路径 :: 声明名`）与验证状态。「验证状态」只记录已在提交中编译通过并经 verify 脚本检查的事实；`#print axioms` 只说明没有 `sorry` 和非标准公理，**不代替**正确性审查（定义是否与数学对象一致、假设是否过强、结论是否被定义或结构体字段直接假定、是否只是重述标准定理、是否有隐含类型转换错误）。正确性审查逐条写在对应周报中。

**边界。** 全部为有限维。不陈述极限、无限张量积，不出现 \(\zeta\)、Euler 因子或 \(n^{-s}\) 权重；不声称 RH、Weil 正性、显式公式或「谱 = 零点」。警告保留：\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。外部工作 `openai/math` 中的 gain 是几何张量泛函，不是这里的 von Neumann 熵量，二者之间的映射不预先假定（见 `Research/External/OpenAIMath/Overview.md`）。

## 1. 记号

- 位点集 \(\iota\)（有限），模 \(a:\iota\to\mathbb N\)，两两互素，\(a_i\ne0\)。\(M=\prod_i a_i\)。
- 局部空间 \(\mathcal H_i=\ell^2(\mathbb Z/a_i)=\)`ZMod (a i) → ℂ`；总空间 \(\bigotimes_i\mathcal H_i\)，指标类型 `SiteIdx a = (i : ι) → ZMod (a i)`。
- 主模型：位点 = 素数 \(p\le n\)（`PrimeSites n`），\(a_p=p\)，\(M=n\#\)（素数阶乘）。
- **参数约定（第 4 周审核五.1）。** 本项目的 Lean 陈述一律用 \(n\)：**素数的数值上界**，位点集 \(P_n=\{p\le n\}\)，位点数 \(\pi(n)\)，\(m=n\#\)，\(\log m=\vartheta(n)\)。计划中的 \(N\) 是**素数的个数**，\(P_N=\{p_1,\dots,p_N\}\)。二者只在 \(n=p_N\) 时给出同一位点集；\(N\) 与 \(n\) 不混用，凡用 \(N\) 处须写明 \(n=p_N\)。按 \(N\) 参数化的主模型障碍（只在 \(n=p_N\) 处取态）数学上同样成立（\(\log p_N=o(\sqrt{\vartheta(p_N)})\)），但现有定理 `not_sqrt_log_lower_bound_primeMod` 的假设要求对所有 \(n\ge N_0\)，子序列版本不是它的直接推论，**未形式化**。
- 对照模型：\(a_i=2\)（`qubitMod`），与第六月 `reducedState` 同型。
- 态：向量 \(\psi\)（未必归一，归一化单独陈述），纯态密度矩阵 \(|\psi\rangle\langle\psi|\)=`pureState ψ`。
- 约化态：\(\rho_A=\operatorname{Tr}_{\overline A}\rho\)，部分迹约定 \((\operatorname{Tr}_B Y)_{ij}=\sum_k Y_{(i,k),(j,k)}\)（第六月 `ptrace`，与 TauCeti `partialTraceRight` 同约定）。
- 熵：\(S(\rho)=\sum_i\eta(\lambda_i)\)，\(\eta(x)=-x\log x\)，自然对数（第六月 `entropy`）。

## 2. 对应表

| 数学对象 | Lean 定义 | 验证状态 |
|---|---|---|
| 局部 Hilbert 空间 \(\mathcal H_i=\ell^2(\mathbb Z/a_i)\) 与张量积指标 | `ATNP/Tensor/ArithmeticTensorModel.lean :: SiteIdx`；维数 `card_siteIdx`（\(=\prod a_i\)）；主模型 `PrimeSites`、`primeMod`、`card_siteIdx_primeMod`（\(=n\#\)）；对照模型 `qubitMod`、`card_siteIdx_qubitMod`（\(=2^{\lvert\iota\rvert}\)） | **指标基数** \(\lvert\mathrm{SiteIdx}\,a\rvert=\prod a_i\)：Week 01 已证（`card_siteIdx`）。**向量空间维数** \(\operatorname{finrank}_{\mathbb C}(\mathrm{SiteIdx}\,a\to\mathbb C)=\prod a_i\)：Week 02 已证（`ATNP/Tensor/ArithmeticDivisibility.lean :: finrank_siteIdx`，第 1 周审核一.1）。内积为 `dotProduct` 的标准内积（有限和），未另建 `EuclideanSpace` 结构 |
| CRT 张量同构 \(U:\ell^2(\mathbb Z/M)\to\bigotimes_i\ell^2(\mathbb Z/a_i)\) | `crtEquiv`（= Mathlib `ZMod.prodEquivPi`，环同构）；分量 `crtEquiv_apply_val`（\(k\bmod a_i\)）；向量传输 `crtVec`；基到基 `crtVec_single`；保内积 `dotProduct_crtVec`；主模型 `primeCrtEquiv`；核对 \(M=6\) `crtEquiv_sixMod_table` | Week 01 已证。CRT 本身来自 Mathlib，不计原创；`crtVec` 是复合 \(\psi\circ U^{-1}\)，酉性由双射换元得到 |
| 乘积态 \(\bigotimes_i\varphi_i\) | `prodVec`、`IsProductVec`；归一化 `dotProduct_prodVec_self`；交换恒等式 `IsProductVec.mul_swap`；实例：合取集合指示 `crtVec_indicator_conj`，单位（互素）指示 `crtVec_unitIndicator`、`isProductVec_unitIndicator`、`crtVec_coprimeIndicator_primeMod` | Week 01 已证。`dotProduct_prodVec_self` 假设**逐位点归一**，强于整体归一（第 1 周审核三.3）。`IsProductVec` 是存在性定义（\(\exists\varphi,\ \psi=\otimes\varphi\)），不是结构体字段。合取集合 ⇒ 乘积态在形式化中较直接（指示函数之积 = 合取的指示），周报按「Check 级」说明 |
| 纠缠态 | `ghzVec`（\((\lvert0\rangle+\lvert1\rangle)/\sqrt2\) 的 CRT 像，`crtVec_zeroOne`）；归一化 `dotProduct_ghzVec`；非乘积 `not_isProductVec_ghzVec`、主模型 \(n\ge3\) `not_isProductVec_ghzVec_primeMod` | Week 01 已证。非乘积由交换恒等式的严格反证给出，不靠数值；纠缠程度另由约化态熵 \(\log2>0\) 给出（下一行） |
| 约化密度矩阵 \(\rho_A\) | `reducedStateDep`（依赖类型位点）；矩阵元 `reducedStateDep_apply`；保密度矩阵 `IsDensityMatrix.reducedStateDep`；与第六月一致 `reducedStateDep_const`、`reducedStateDep_qubitMod`（均为 `rfl`）；乘积态边缘为纯乘积态 `reducedStateDep_pureState_prodVec`，熵 0 `entropy_reducedStateDep_prodVec`；GHZ 边缘 \(\tfrac12(\lvert0\rangle\langle0\rvert+\lvert1\rangle\langle1\rvert)\) `reducedStateDep_pureState_ghzVec`，熵 \(\log2\) `entropy_reducedStateDep_ghzVec`、主模型 `entropy_reducedStateDep_ghzVec_primeMod`；无 `hρ` 参数版本 `ArithmeticDivisibility.lean :: entropy_reducedStateDep_ghzVec_of_density`（Week 02） | Week 01 已证。部分迹与保正性来自第六月 `ptrace`（路线同 TauCeti，不计原创） |
| 商映射 \(r_{a\leftarrow b}\)（**向量层**，命题 A） | `ATNP/Tensor/ArithmeticDivisibility.lean :: quotMatrix`、`quotMap`；函子性 `quotMap_comp`、`quotMap_self`、满射 `quotMap_surjective`；CRT 下 \(=\mathrm{id}\otimes\langle\mathbf 1\rvert\) `quotMatrix_eq_onesContract`、`quotMap_eq_sum_crt`；\(G_N\) 与共享指标 `ATNP/Tensor/SharedIndexNetwork.lean :: dvd_iff_reflTransGen`、`coverEdges_twelve`、`quotMap_gcd_comm`、`quotMap_factor_gcd`、`factor_gcd_unique` | Week 02 已证。**不是部分迹**：作用在向量上、不是等距。CRT 描述需要 \(\gcd(a,b/a)=1\)；\(\mathbb Z/p^2\not\cong\mathbb Z/p\times\mathbb Z/p\)（`not_nonempty_ringEquiv_zmod_sq`）记为障碍 |
| 商映射共轭 \(R\rho R^\dagger\) 与部分迹 \(\operatorname{Tr}_c\rho\)（**算子层**，命题 B） | `conjReduce`、`vecContract`；\(R\) 是单个固定向量 \(\mathbf 1\) 的收缩，\(\operatorname{Tr}_c\) 是标准基上全部收缩之和 `vecContract_conj_apply`、`ptrace_eq_sum_vecContract`；差异 `conjReduce_apply_eq_ptrace_add`、`conjReduce_eq_ptrace_iff`、`conjReduce_eq_ptrace_of_diag`；乘积态 `conjReduce_pureState_tensorVec`、`ptrace_pureState_tensorVec`；反例 `exists_conjReduce_trace_zero` | Week 02 已证。二者**一般不等**：相等当且仅当 \(\mathbb Z/c\) 因子的非对角和为零；\(c=2\) 反例中 \(R\rho R^\dagger\) 迹为 0。\(\tfrac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) 只是手算，未形式化。信息增益（Week 03）只用部分迹，不用 \(R\rho R^\dagger\) |
| 信息增益 \(\Delta I(T)=\sum_{o\in O}S(\rho_o)-S(\rho_O)\)，\(e(T)=\Delta I/\lvert O\rvert\) | `ATNP/Tensor/InformationGain.lean :: multiInfo`、`gainRate`；单点边缘 `siteMarg`（\(\operatorname{Tr}_{\ne o}\)，`Equiv.piSplitAt` + 第六月 `ptrace`），密度矩阵性 `IsDensityMatrix.siteMarg`；非负 `multiInfo_nonneg`（经 Schur 凹性 `entropy_le_sum_negMulLog_diag`、乘积基边缘 `siteMarg_conj_prodUnitary`、Gibbs `sum_negMulLog_le_of_gibbs`）；乘积态 `multiInfo_pureState_prodVec`（\(=0\)）；GHZ `multiInfo_ghzVec`（\(=\lvert O\rvert\log2\)）、`gainRate_ghzVec`、主模型 `gainRate_ghzVec_primeMod`（\(e=\log2\)） | Week 03 已证。**只用熵表达式**，不定义相对熵、不用矩阵对数；\(\Delta I=D(\rho\Vert\bigotimes\rho_o)\) 未形式化、不引用（P31）。各 \(\rho_o\) 的密度矩阵性是定理，不是假设。不用商映射层（依赖闭包检查）。\(\rho_o\) 用 `siteMarg`，与第 1 周 `reducedStateDep {o}` 的对应未形式化（P31）。四项验收：(1) 只用熵并说明；(2)(3)(4) 已证 |
| 维数障碍 \(e(T)\le\log(\sup_od_o)\)（\(O\ne\varnothing\) 时即 \(\max_o\log d_o\)） | `ATNP/Tensor/InformationLowerBound.lean :: entropy_le_log_card`、`multiInfo_le_sum_log_card`（\(\Delta I\le\sum_o\log d_o\)）、`gainRate_le_log`、`gainRate_le_log_max`；障碍 `not_sqrt_log_lower_bound`、`not_sqrt_log_lower_bound_gainRate`；Frobenius `frobenius_comp_eq`；主模型 `ATNP/Tensor/MainModelObstruction.lean :: gainRate_le_log_primeMod`（\(e\le\log n\)）、`not_sqrt_log_lower_bound_primeMod`（辅助 `eventually_log_le_mul_sqrt`、`eventually_theta_ge`） | Week 03 已证（P0）。局部维数一致 \(\le D\) 的网络族不存在 \(c>0,M_0\) 使 \(m\ge M_0\) 时 \(e\ge c\sqrt{\log m}\)。**空集表述（Week 04 按复核三修订）**：对任意 \(O\)，\(e\le\log(\sup_od_o)\)，\(\sup\) 为自然数 `Finset.sup`，空集上确界约定为 0；若 \(O\ne\varnothing\)，则 \(e\le\max_{o\in O}\log d_o\)。\(\lvert O\rvert=0\) 时 \(e=0\)（\(x/0=0\)）。**主模型（局部维数无界）Week 04 已证**：对任意密度矩阵族 \(\rho_n\)，不存在 \(c>0,N_0\) 使 \(n\ge N_0\) 时 \(e(\rho_n)\ge c\sqrt{\log n\#}\)；算术输入只有 Mathlib 初等 Chebyshev 下界 `Chebyshev.theta_ge`（不经 L 级数，依赖审计确认）；对外表述为「基于 Mathlib 的 Chebyshev 初等估计得到的主模型障碍形式化」，Chebyshev 下界本身不是本项目成果。上界在不等维时数值上不可达（Week 04 实验，P31）。没有合格的放大通道：素数位点上 Frobenius 是恒等 |

## 3. 本周得到的、与信息增益直接相关的事实（Week 01）

1. **乘性数据给乘积态。** 由逐位点条件之合取定义的集合 \(A=\{k:\forall i,\ k\bmod a_i\in A_i\}\) 的指示向量经 CRT 是 \(\bigotimes_i\mathbf 1_{A_i}\)；特例：\(\gcd(k,M)=1\) 的指示（主模型中 \(\iff\forall p,\ k\not\equiv0\pmod p\)）。其所有边缘为纯态、熵 0，故对任何输出集 \(O\) 都会有 \(\Delta I=0\)（待 Week 03 定义后形式化）。
2. **加性 / 序数据可给纠缠态。** 区间态 \(L=2\)，即 \(\lvert0\rangle+\lvert1\rangle\)，因 CRT 是环同构（\(0\mapsto0,\ 1\mapsto1\)）被送到 GHZ 态；只要有两个模 \(>1\) 的位点，它不是乘积态；任一两侧都非平凡的二分下，边缘熵为 \(\log2\)。这是一个严格实例；**一般区间态 \(L\ge3\) 的非乘积性未形式化**（数值见 `Research/Experiments/Month07/Week01/output.txt`：\(M=30,\ L=3\) 时单点熵为 \(\log\tfrac{3}{2^{2/3}}\approx0.6365\) 与 \(\log3\)），列为待办。
3. **GHZ 的熵与位点数无关。** GHZ 边缘熵恒为 \(\log2\)，不随位点数或 \(M\) 增长；这预示 Week 03 的维数障碍讨论中「共享指标取值数」才是决定量，而不是位点数。此处只记录现象，不作推论。

## 4. 本周得到的、与信息增益直接相关的事实（Week 02）

1. **约化态只能用部分迹。** 算术上自然的商映射 \(r_{a\leftarrow b}\) 在算子层给出 \(R\rho R^\dagger\)，它不保迹（`exists_conjReduce_trace_zero`），不是量子通道；所以 Week 03 的 \(S(\rho_o)\)、\(S(\rho_O)\) 一律用部分迹（`ptrace` / `reducedStateDep`），**不**用商映射共轭。
2. **商映射 = 后选择的一项。** \(R\) 只保留 \(\mathbb Z/c\) 因子上沿 \(\mathbf 1\) 的分量；对在第二因子 \(\mathbb Z/c\) 上对角的矩阵（不要求是密度矩阵；含「经典」态），二者相等（`conjReduce_eq_ptrace_of_diag`）。整除结构因此只对「经典」关联与部分迹一致，对相干叠加不一致。
3. **共享指标由 \(\gcd\) 决定。** 两个位点 \(\mathbb Z/a\)、\(\mathbb Z/b\) 的公共商是 \(\mathbb Z/\gcd(a,b)\)，且是唯一的泛分解（`quotMap_factor_gcd`、`factor_gcd_unique`）。主模型中不同素数位点的 \(\gcd=1\)，共享指标平凡；这与 Week 01 第 3 条（GHZ 熵 \(\log2\) 与位点数无关）一起，只作为 Week 03 维数障碍讨论的背景，不作推论。

## 5. 本周得到的、与信息增益直接相关的事实（Week 03）

1. **\(e\) 由单个局部维数控制。** \(e=\Delta I/\lvert O\rvert\le\max_o\log d_o\)，与位点数和总维数 \(m\) 无关；所以 \(e\ge c\sqrt{\log m}\) 型下界只可能在局部维数无界的族中成立（`not_sqrt_log_lower_bound_gainRate`）。
2. **GHZ 是「\(m\) 增长而 \(e\) 不增长」的实例。** 主模型中 \(e\equiv\log2\)，而 \(m=n\#\to\infty\)。
3. **次可加性无需相对熵。** \(\Delta I\ge0\) 由「乘积特征基下的对角分布」+ Schur 凹性 + 经典 Gibbs 得到，避开矩阵对数与支撑条件。
4. **上界可达**（数值，未形式化）：\(d\times d\) 最大纠缠对 \(\Delta I=2\log d\)（`Research/Experiments/Month07/Week03/output.txt`）。

## 6. 本周得到的、与信息增益直接相关的事实（Week 04）

1. **主模型中同样没有 \(\sqrt{\log m}\) 型下界。** \(e\le\log n\)，而 \(\log m=\vartheta(n)\ge\tfrac{\log2}{2}n\)（充分大 \(n\)），故 \(c\sqrt{\log n\#}\) 终将超过 \(e\)（`not_sqrt_log_lower_bound_primeMod`）。第 3 周复核中标为「手算」的障碍 (b) 现在是已形式化的障碍 (a)。
2. **候选族的必要条件。** 由两条障碍，任何要满足 \(e\ge c\sqrt{\log m}\) 的族都必须有 \(\max_o\log d_o\gtrsim\sqrt{\log m}\)；主模型 \(\log n\ll\sqrt n\) 不满足。这只是必要条件，不是存在性结论。
3. **上界在不等维时不紧**（数值，未形式化）：纯态爬山在 \(2\times3\) 只到 \(\log2\)、\(2\times2\times3\) 约 \(0.828<\log3\)；等维时逼近 \(\log D\)（`Research/Experiments/Month07/Week04/output.txt`）。
4. **学术定位。** \(\Delta I\ge0\)（`multiInfo_nonneg`）是标准定理（多体次可加性）的**本项目首次形式化**，不是首次证明；本月全部障碍都是标准事实（\(S\le\log d\)、Chebyshev 下界）的直接推论，按 Check 级计，其价值在于把目标下界的不成立变成机器检查的陈述。
