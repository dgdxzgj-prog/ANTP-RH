# `RoundStatement` 形式化准备

| 项 | 内容 |
|---|---|
| 依据 | [`Month12.md`](../../MonthlyPlans/Month12.md) V1.0 §五；第十一个月月末审核（`RoundStatement` 为下一阶段优先形式化候选） |
| 被形式化的证明 | [`Month11_RoundStatement.md`](Month11_RoundStatement.md)（手写，已审核、未形式化） |
| 本月范围 | **只做准备，不写 `.lean`**（D3）。本文件是文档，不是形式化成果 |
| 进度 | 第一周：§1 陈述冻结、§2 定义清单、§5 Mathlib 声明核对（审核通过）。第二周：§3 Mathlib 依赖表、§4 中间引理清单（审核：路线决定为有限计数主线，`Audit/Month12_Week02.md` §二）。第三周：§6 有限路线等价性论证、引理—假设—结论—Lean 目标—依赖表、模块拆分与风险，§7 不做事项（待审核） |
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

**冻结后的修改记录.** 无。第三周的有限计数路线（§6.2）不改变本陈述。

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

## 3. Mathlib 依赖表（第二周）

逐步对应 `Month11_RoundStatement.md` 的证明。声明名均在仓库外临时文件中 `#check` 过（mathlib `b19a33db`）；「缺口」指 Mathlib 中没有现成对应、须本项目自写的部分。§4 的引理编号写在第一列。

| 证明位置 | 引理（§4） | 用到的 Mathlib 声明 | 缺口 |
|---|---|---|---|
| (P) 参数条件 | RS-P | `Filter.eventually_ge_atTop`、`Filter.Eventually.and`；`Real.log_le_log`、`Real.log_lt_log`、`Real.log_le_log_iff`、`Real.exp_le_exp`、`Real.exp_lt_exp`；`Real.isLittleO_log_id_atTop`、`Real.isLittleO_pow_log_id_atTop`、`Real.tendsto_log_atTop`；`Real.log_two_gt_d9`、`Real.log_two_lt_d9` | **G1**：十二条「\(b\) 充分大」的单项式比较没有现成自动化，须逐条取对数手工证明；(F11′) 含 \(e^{-b^{92}/2}\)，须先取对数 |
| R1.1 \(\lvert\mathcal R\rvert\le U\) | RS-R1 | `Finset.card_le_card` | 无 |
| R1.2 对数间隔 \(\ge1/U\) | RS-R1 | `Real.one_sub_inv_le_log_of_pos`（\(\log(p'/p)\ge1-p/p'\)） | 无 |
| R1.3 权重 \(\le M\) | RS-R1 | `Real.log_le_log` | 无 |
| 构造 M（格宽） | RS-M | 实数线性运算（`linarith`、`nlinarith` 级别） | 无 |
| 格划分 \(\mathbb R\)、每格至多一个相关素数 | RS-Part、RS-One | `Int.floor`、`Int.fract`、`Int.fract_nonneg`、`Int.fract_lt_one`、`Int.floor_le`、`Nat.floor_le` | **G2**：格指标函数（模 \(B\) 的余数与最后一格的处理）须自写，并证明它给出划分 |
| 引理 D（测度比较选 \(\eta\)） | RS-D | `MeasureTheory.measure_biUnion_finset_le`、`Real.volume_Icc`、`MeasureTheory.le_measure_sdiff`、`MeasureTheory.nonempty_of_measure_ne_zero`、`harmonic_le_one_add_log` | 无实质缺口；另有有限网格替代（§4 RS-D 注） |
| 推论 D′（近切点计数） | RS-D′ | `Finset.card_le_card`、`Finset.sum_le_card_nsmul` | 计数论证须自写 |
| 第 1 步 可用提升 \(\mathcal K\) | RS-K | 实数运算 | 无 |
| 第 2 步 提升的分布 | RS-Dist | `PMF.ofFintype`（要求 \(\sum=1\)，取值 `ENNReal`）；`PMF.toMeasure`、`PMF.toMeasure.isProbabilityMeasure`、`PMF.toMeasure_apply_singleton` | **G3**：`ENNReal` 与 `ℝ` 的换算（\(W\ge0\) 与周期和 \(\le1\) 推出各项与剩余质量都在 \([0,1]\)） |
| 第 3、4 步 \(L\)、core、`RegularL` | RS-L、RS-RegL | 有限区间族的初等性质 | **G4**：band 的数据结构（区间列表）、对数长度为各段之和（定义）、两两至多端点接触 须自写；Mathlib 无「有限个闭区间之并」的现成结构 |
| 第 5 步 \(Z_j\) 的独立性与取值 | RS-Score | `MeasureTheory.Measure.pi`、`MeasureTheory.Measure.pi.instIsProbabilityMeasure`、`ProbabilityTheory.iIndepFun_pi`、`ProbabilityTheory.iIndepFun.comp`、`Measurable.of_discrete`、`measurable_from_top`、`MeasureTheory.ae_of_all` | 离散 σ-代数实例（\(\mathcal K\) 有限）须声明 |
| 第 5 步 期望下界 | RS-E | `MeasureTheory.integral_finsetSum`、`PMF.integral_eq_sum`、`MeasureTheory.integral_fintype`、`MeasureTheory.Measure.pi_map_eval`、`MeasureTheory.integral_map` | **G5**：单坐标函数对 `Measure.pi` 的积分化为该坐标 `PMF` 上的有限和，须组合上述声明；`Lipschitz` 一步为初等不等式 |
| 第 6 步 Hoeffding（下尾） | RS-H | `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`、`ProbabilityTheory.HasSubgaussianMGF.neg`、`ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`、`Real.exp_neg` | 严格 / 非严格的集合包含与中心化变量的和（§5.4） |
| 第 6 步 网 | RS-Net | `Nat.floor`、选择函数 | **G6**：\(\log H\) 的 \(\delta'\)-网须自构造（见 RS-Net） |
| 第 6 步 并集界 ⇒ 存在 | RS-Union | `MeasureTheory.measure_biUnion_finset_le`、`MeasureTheory.measure_univ`、`MeasureTheory.prob_compl_eq_one_sub`、`MeasureTheory.nonempty_of_measure_ne_zero` | 无 |
| 第 7 步 网点到一切 \(s\) | RS-Cont | 实数运算；`Finset.sum_le_sum` | `BandExcess` 的和取有限支撑（**G7**：外部用 `tsum`，本项目拟用有限和，须证明支撑有限并与定义一致） |
| 第 8 步 量词 | RS-Main | 无 | 量词次序在陈述中固定（§1） |

**替代路线（有限加权计数，不用测度论）所需声明.** 概率空间是有限乘积，期望与概率都可写成有限加权和：
- 乘积分布的展开：`Finset.prod_univ_sum`（\(\prod_i\sum_{j\in t_i}f_i(j)=\sum_{x\in\text{piFinset}\,t}\prod_if_i(x_i)\)）；
- 指数矩的乘积分解：由上式直接得到，或用测度版 `ProbabilityTheory.iIndepFun.mgf_sum`；
- 抽屉 / 平均论证「加权平均 \(<1\) ⇒ 存在一点」：`Finset.exists_le_of_sum_le`；
- **缺口 G8**：单变量 Hoeffding 引理 \(\mathbb E\,e^{\lambda(Y-\mathbb EY)}\le e^{\lambda^2M^2/8}\) 在有限加权和形式下没有现成声明，须从测度版（`hasSubgaussianMGF_of_mem_Icc` 作用于 `PMF.toMeasure`）转回，或自证（凸性 + 二阶导数界）。

两条路线的取舍放在 §6（第三周；审核已决定有限路线为主线，§6.1）。初步判断：测度路线的缺口集中在 G5（积分化为有限和），有限路线的缺口集中在 G8（Hoeffding 引理）；G8 自证的工作量大于 G5 的组合。

## 4. 中间引理清单（第二周）

每条写前提、结论、上游引理、Mathlib 声明（见 §3）。记号同 `Month11_RoundStatement.md` §1–§2。所有引理都在固定的 \((q,J)\)、\(b\ge b_0(q,J)\) 下陈述，除非另说明。上游一栏的「(P)」指 RS-P 给出的参数条件。

| 编号 | 前提 | 结论 | 上游 | 对应手写位置 |
|---|---|---|---|---|
| RS-P | \(q\ge2\)，\(J\ge10^5\) | 存在 \(b_0(q,J)\)，\(b\ge b_0\) 时 (F5)、(F6)、(F7)、(F8′)、(F9′)、(F11′)、(F12)、(F13)、(F14)、(F15)、(F16) 全部成立 | — | §2 (P)、§6 |
| RS-R1 | (P) | (1) \(\mathcal R\subseteq\{p\le U\}\)，\(\lvert\mathcal R\rvert\le U\)；(2) \(p<p'\le U\) ⇒ \(\log p'-\log p\ge\frac1U\)；(3) \(p\in\mathcal R\) ⇒ \(w(p)\le M\)；(4) \(p,p'\in\mathcal R\) ⇒ \(\lvert x_p-x_{p'}\rvert\le3\log b\) | RS-P（(F5)） | R1 |
| RS-M | \(\eta\in I=[\frac Bn,\frac Bn+\frac B{2n^2}]\) | 切点 \(\theta_0<\dots<\theta_n=B\)，每格宽 \(\in[\frac B{2n},\frac{2B}n]\) | — | 构造 M |
| RS-Part | RS-M | \(\{I_{j,k}\}\) 划分 \(\mathbb R\)；存在函数 \(y\mapsto(j(y),k(y))\) 使 \(y\in I_{j(y),k(y)}\)，且唯一 | RS-M | 构造 M「提升」 |
| RS-One | (P)，RS-R1(2)，RS-M | 对任意 \(\tau\)，每个 \(I_{j,k}\) 至多含一个 \(y_p(\tau)\)（\(p\in\mathcal R\)） | RS-P（(F7)），RS-R1，RS-M | 构造 M「提升」 |
| RS-D | (P)，RS-R1(1)(4) | 存在 \(\eta\in I\)：对一切 \(p\ne p'\in\mathcal R\)、\(1\le\lvert i\rvert\le n-1\)、\(k\in\mathbb Z\)，\(\lvert(x_p-x_{p'})-i\eta-kB\rvert>4\delta'\) | RS-P（(F6)、(F9′)），RS-R1 | 引理 D |
| RS-D′ | RS-D 的 \(\eta\)；(P) | 对任意 \(\tau\)，\(\lvert N(\tau)\rvert\le\frac{2\log b}B\) | RS-D，RS-R1(2)，RS-P（(F6)、(F8′)） | 推论 D′ |
| RS-K | (P) | \(0\in\mathcal K\)；\(\lvert y\rvert\le\frac{\log b}2\) 且 \(y\in I_{j,k}\) ⇒ \(k\in\mathcal K\) | RS-P（(F6)），RS-Part | 第 1 步 |
| RS-Dist | `PeriodicSubprob B W` | 对每格 \(j\)，\(\pi_j(k):=W(\theta_j+kB)\)（\(k\ne0\)）、\(\pi_j(0):=1-\sum_{k\ne0}\) 是 \(\mathcal K\) 上的概率分布，且 \(\pi_j(k)\ge W(\theta_j+kB)\) | RS-K | 第 2 步 |
| RS-L | 任意 \((a_j)\in\mathcal K^n\) | \(L\)、core 是 band，各 \(n\) 段；core 段非退化 | RS-M，RS-P（(F14)） | 第 3 步、第 4 步首条 |
| RS-RegL | 任意 \((a_j)\in\mathcal K^n\) | `RegularL b m q L core` | RS-L，RS-K，RS-P（(F13)、(F15)、(F16)） | 第 4 步 |
| RS-Score | RS-Dist 的乘积分布；RS-One | \(\mathrm{Score}(\tau)=\sum_jZ_j(\tau)\)；\(Z_j\) 只依赖第 \(j\) 个坐标，取值于 \([0,M]\)；\((Z_j)_j\) 独立 | RS-One，RS-R1(3)，RS-K | 第 5 步前半 |
| RS-E | `Smoothed` 在 \(\tau=\log s\)（\(s\in H\)）处；RS-Score | \(\mathbb E\,\mathrm{Score}(\tau)\ge\frac Bd+\frac{2b}m-UM\frac{2B}n\) | RS-Dist，RS-Score，RS-M（格宽 \(\le\frac{2B}n\)），RS-R1(1)(3)，RS-K | 第 5 步后半 |
| RS-H | RS-Score | 对任意 \(\tau\)：\(\Pr\big[\mathrm{Score}(\tau)<\mathbb E\,\mathrm{Score}(\tau)-\frac b{2m}\big]\le e^{-b^{92}/2}\) | RS-Score；Hoeffding（§5） | 第 6 步 |
| RS-Net | \(\log H\subseteq[-\log b,\log b]\) | 存在有限 \(\mathcal N\subseteq\log H\)，\(\lvert\mathcal N\rvert\le\frac{2\log b}{\delta'}+1\)，每个 \(\tau\in\log H\) 距 \(\mathcal N\) 不超过 \(\delta'\) | — | 第 6 步 |
| RS-Union | RS-E、RS-H 对 \(\tau'\in\mathcal N\)；RS-Net；(F11′) | 存在 \((a_j)\)：对一切 \(\tau'\in\mathcal N\)，\(\mathrm{Score}(\tau')\ge\frac Bd+\frac{2b}m-UM\frac{2B}n-\frac b{2m}\) | RS-E，RS-H，RS-Net，RS-P | 第 6 步 |
| RS-Cont | RS-Union 的 \((a_j)\)；RS-D′ | 对一切 \(s\in H\)：`BandExcess` 在 \(s\) 处成立 | RS-Union，RS-D′，RS-Net，RS-P（(F12)） | 第 7 步 |
| RS-Main | 陈述 §1 | `RoundStatement`（本项目独立命名） | RS-P，RS-D（\(\eta\) 在 \(H\) 之前选定），RS-RegL，RS-Cont | 第 8 步 |

**依赖链（拓扑序）.** RS-P → RS-R1 → RS-M → RS-Part → RS-One → RS-D → RS-D′ → RS-K → RS-Dist → RS-L → RS-RegL → RS-Score → RS-E → RS-H → RS-Net → RS-Union → RS-Cont → RS-Main。没有循环；RS-D 不依赖 \(H,d,w\)（第 8 步表中「格宽在 \(H\) 给出之前选定」），RS-RegL 对任意 \((a_j)\) 成立（\(H=\varnothing\) 时直接用），RS-Union 是唯一用到概率的存在性步骤。

**`Month12.md` §五 第 4 条要求的七项对照.**

| 要求 | 引理 |
|---|---|
| 有限个随机提升的独立性与取值范围（第 2、5 步） | RS-Dist、RS-Score |
| Hoeffding 型概率上界（第 6 步） | RS-H |
| 有限网上的联合界与存在一组取值（第 6 步） | RS-Net、RS-Union |
| 引理 D 与推论 D′ | RS-D、RS-D′ |
| 网点到连续参数 \(s\) 的误差控制（第 7 步） | RS-Cont |
| `RegularL` 的逐项验证（第 4 步） | RS-L、RS-RegL |
| 最终 `BandExcess` 结论与 (P) 参数条件 | RS-Main、RS-P |

**逐条说明（形式化时的注意点）.**
- **RS-P.** 手写 §6 对每条给出对数形式。形式化时宜先把 \(m,X,U,M,n,\delta'\) 都写成 \(b\) 的幂（\(\log\) 为 \(\ell=\log b\) 的线性函数），再把每条化为「\(\alpha\ell+\beta\log\ell+\gamma<\alpha'\ell+\dots\)」，用 `Real.isLittleO_log_id_atTop` 统一处理。(F9′) 含 \(\log(1+\log n)\)，(F11′) 含 \(e^{-b^{92}/2}\)，各需一步单独处理。
- **RS-Part.** 余数 \(r=y-B\lfloor y/B\rfloor\in[0,B)\)；格指标 \(j=\min(\lfloor r/\eta\rfloor,n-1)\)。最后一格的 \(\min\) 是唯一非平凡处：\(r\in[(n-1)\eta,B)\) 时 \(j=n-1\)。
- **RS-D.** 测度论证用到坏集合是有限个闭区间之并，测度 \(\le\sum\) 长度。**有限替代**：在 \(I\) 中取间距 \(h\) 的网格点，每个坏区间至多含 \(\frac{\text{长度}}h+1\) 个网格点；取 \(h<(\lvert I\rvert-\text{坏总长})/(\text{坏区间个数})\) 即有好网格点。这样可以完全不用测度，代价是要数坏区间的个数（\(\le U^2\cdot\frac{9\log b}B\cdot2n\)）。
- **RS-Net.** 不必取「极大分离子集」：把 \([-\log b,\log b]\) 分成长度 \(\delta'\) 的小段，对每个与 \(\log H\) 相交的小段选一个属于 \(\log H\) 的点（选择函数）。点数 \(\le\frac{2\log b}{\delta'}+1\)，覆盖半径 \(\le\delta'\)。这比手写的极大分离子集更易形式化，且给出相同的界。
- **RS-H.** 用 §5.4 的对应：\(X_j:=-(Z_j-\mathbb EZ_j)\)，`hasSubgaussianMGF_of_mem_Icc` 给出参数 \((M/2)^2\)，取负保持参数，`measure_sum_ge_le_of_iIndepFun` 给上尾；集合包含 \(\{\mathrm{Score}<\mathbb E-\varepsilon\}\subseteq\{\varepsilon\le\sum_jX_j\}\)。
- **RS-Cont.** 手写第 7 步把计入 \(\mathrm{Score}(\tau')\) 的素数分为「距切点 \(\ge2\delta'\)」与 \(N(\tau')\) 两类。形式化时要把 `BandExcess` 的和（对 core）与 \(\mathrm{Score}\) 的和（对相关素数、选中的格）放在同一个有限集上比较，G7 在这里出现。

**本节不改手写证明**（`Month12.md` §五 第 7 条）。RS-Net 与 RS-D 的「有限替代」是形式化时的等价改写建议，不是对已审核证明的修改；采用与否在 §6 决定，若采用须登记。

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

## 6. 路线、等价性、引理表、模块拆分与风险（第三周）

### 6.1 路线决定

第二周审核（`Audit/Month12_Week02.md` §二 第 3 条）：**有限计数路线为 Lean 主路线**，测度路线（§3、§5）保留为数学解释与交叉检查。条件：严格保留原证明的概率权重、独立性、Hoeffding 参数与尾概率；不得通过离散化改变概率模型或放宽误差；若有额外网格误差，须列入原误差预算。

本节 6.2 逐项说明有限版本与已审核手写证明（`Month11_RoundStatement.md`）的关系。**结论：有限版本不改变概率模型、不改变任何参数、不引入新的误差项，(P) 各条不变。**这是形式化时的等价改写，不修改已审核手写证明（§7）。

### 6.2 有限计数路线的等价性论证

记 \(\mathcal K\) 为第 1 步的可用提升（有限），\(\Omega:=\mathcal K^n\)（Lean：`Fintype.piFinset (fun _ => K)`）。

**F-0 概率模型（与第 2 步相同）.** \(\pi_j(k)\) 照第 2 步定义：\(\pi_j(k)=W(\theta_j+kB)\)（\(k\ne0\)），\(\pi_j(0)=1-\sum_{k\in\mathcal K\setminus\{0\}}W(\theta_j+kB)\)。由 `PeriodicSubprob`，\(\pi_j(k)\ge0\)、\(\sum_k\pi_j(k)=1\)，且对一切 \(k\in\mathcal K\)（含 \(k=0\)：\(\pi_j(0)\ge W(\theta_j)\) 等价于 \(\sum_{k\in\mathcal K}W(\theta_j+kB)\le1\)）有 \(\pi_j(k)\ge W(\theta_j+kB)\)。取
\[
P(a):=\prod_{j<n}\pi_j(a_j),\qquad \mathbb E f:=\sum_{a\in\Omega}P(a)f(a),\qquad \Pr[E]:=\sum_{a\in E}P(a).
\]
\(P\ge0\)，\(\sum_aP(a)=\prod_j\sum_k\pi_j(k)=1\)（`Finset.prod_univ_sum`）。这正是 §5.4 中 `Measure.pi` 在有限集上的取值（\(\mu\{a\}=\prod_j\pi_j(a_j)\)），**权重逐点相同**。权重是实数（\(W\) 的值），不是均匀计数；「有限计数」指有限加权和。

**F-1 独立性（以乘积分解表达）.** 对任意 \(g_j:\mathcal K\to\mathbb R\)：
\[
\sum_{a\in\Omega}P(a)\prod_jg_j(a_j)=\prod_j\sum_{k\in\mathcal K}\pi_j(k)g_j(k)\qquad(\text{`Finset.prod\_univ\_sum`}).
\]
测度证明中独立性只在两处使用：指数矩的乘积分解（Hoeffding 不等式内部）与边缘期望 \(\mathbb EZ_j=\sum_k\pi_j(k)Z_j(k)\)。前者是上式取 \(g_j=e^{\lambda X_j}\)；后者取 \(g_i\equiv1\)（\(i\ne j\)）。没有用到独立性的其他推论。

**F-2 单变量 Hoeffding 引理（缺口 G8）.** 设 \(\pi\) 是有限集 \(\mathcal K\) 上的概率权重，\(Y:\mathcal K\to[0,M]\)，\(\bar Y=\sum_k\pi(k)Y(k)\)。则对一切实数 \(t\)：\(\sum_k\pi(k)e^{t(Y(k)-\bar Y)}\le e^{M^2t^2/8}\)。参数 \(M^2/4=((M-0)/2)^2\) 与 §5.4 的 \(c_j\) 相同。两种证法：
- **HL-a（建议）**：把 \(\pi\) 作为 `PMF.ofFintype`，对 `toMeasure` 应用 Mathlib `ProbabilityTheory.mgf_le_of_mem_Icc_of_integral_eq_zero`（`t>0`；`t<0` 对 \(-Y\)；`t=0` 平凡，同 Mathlib `hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero` 的证明）作用于 \(Y-\bar Y\)，再用 `PMF.integral_eq_sum` 把积分化为有限和。**陈述是有限和，测度只出现在这一条引理的证明内部**；缺口 G3（`ENNReal` 换算）也只在这里出现一次。
- **HL-b（备选，完全不用测度）**：凸性 \(e^{ty}\le(1-\frac yM)+\frac yMe^{tM}\)（`convexOn_exp`），得 \(\sum\pi e^{tY}\le1-\theta+\theta e^{tM}\)，\(\theta=\bar Y/M\)；再证 \(\varphi(h)=-h\theta+\log(1-\theta+\theta e^h)\le h^2/8\)（\(\varphi(0)=\varphi'(0)=0\)，\(\varphi''\le\frac14\)，`taylor_mean_remainder_lagrange`）。工作量明显大于 HL-a。

两种证法给出同一不等式、同一参数，选择不影响 6.2 其余各项。

**F-3 Chernoff 型尾界（替代测度版 RS-H）.** 令 \(X_j:=-(Z_j-\mathbb EZ_j)\)（只依赖 \(a_j\)），\(\varepsilon>0\)，\(\lambda>0\)。逐点 \(\mathbf 1[\sum_jX_j\ge\varepsilon]\le e^{\lambda(\sum_jX_j-\varepsilon)}\)，乘 \(P(a)\) 求和，再用 F-1 与 F-2：
\[
\Pr\Big[\sum_jX_j\ge\varepsilon\Big]\le e^{-\lambda\varepsilon}\prod_j\sum_k\pi_j(k)e^{\lambda X_j(k)}\le\exp\Big(-\lambda\varepsilon+\frac{\lambda^2nM^2}8\Big).
\]
取 \(\lambda=\frac{4\varepsilon}{nM^2}\)，得 \(\exp\big(-\frac{2\varepsilon^2}{nM^2}\big)\)。这与 Mathlib `measure_sum_ge_le_of_iIndepFun` 在参数 \(\sum_jc_j=\frac{nM^2}4\) 下的界 \(\exp\big(-\frac{\varepsilon^2}{2\cdot nM^2/4}\big)\) **完全相同**。取 \(\varepsilon=\frac b{2m}\)，\(nM^2=b^{-90}m^{-2}\)，得 \(e^{-b^{92}/2}\)，与第 6 步相同。集合包含 \(\{\mathrm{Score}(\tau)<\mathbb E\,\mathrm{Score}(\tau)-\varepsilon\}\subseteq\{\sum_jX_j\ge\varepsilon\}\) 同 §5.4（\(\mathbb E\,\mathrm{Score}=\sum_j\mathbb EZ_j\) 是有限和的线性）。

**F-4 并集界与存在性.** 对网 \(\mathcal N\)（F-6），令 \(\mathrm{Bad}_{\tau'}:=\{a:\mathrm{Score}_a(\tau')<\mathbb E\,\mathrm{Score}(\tau')-\varepsilon\}\)。
\[
\sum_aP(a)\,\mathbf 1\Big[a\in\bigcup_{\tau'}\mathrm{Bad}_{\tau'}\Big]\le\sum_{\tau'\in\mathcal N}\Pr[\mathrm{Bad}_{\tau'}]\le\lvert\mathcal N\rvert e^{-b^{92}/2}<1=\sum_aP(a)
\]
（最后一个 \(<\) 是 (F11′) 与 \(\lvert\mathcal N\rvert\le\frac{2\log b}{\delta'}+1\)）。由 `Finset.exists_lt_of_sum_lt` 存在 \(a\) 使 \(P(a)\mathbf 1[\cdots]<P(a)\)，即 \(a\notin\bigcup\mathrm{Bad}_{\tau'}\)。结论与第 6 步相同。

**F-5 引理 D 的有限替代（RS-D）.** 审核的五项前提逐条对照：

| 前提 | 处理 |
|---|---|
| (1) 结论与原引理 D 完全一致 | 结论逐字相同：存在 \(\eta\in I\)，对一切 \(p\ne p'\in\mathcal R\)、\(1\le\lvert i\rvert\le n-1\)、\(k\in\mathbb Z\)，\(\lvert(x_p-x_{p'})-i\eta-kB\rvert>4\delta'\)。找到的 \(\eta\) 是 \(I\) 中的一个精确点，不等式在该点严格成立，不是近似 |
| (2) 网格覆盖半径 | 网格 \(G=\{\frac Bn+rh:\ 0\le r\le R\}\)，\(R=\lfloor\lvert I\rvert/h\rfloor\)，\(G\subseteq I\)，\(\lvert G\rvert=R+1>\lvert I\rvert/h\)；相邻点间距 \(h\)。网格只用于**找一个好点**，不用于近似任何连续量 |
| (3) 连续参数到网格点的映射 | 不需要：引理 D 是存在性陈述，后续（推论 D′、第 4、7 步）只用选定的这一个 \(\eta\)，没有「对一切 \(\eta\)」的结论需要从网格推到连续 |
| (4) Lipschitz 误差 | 无：选定的 \(\eta\) 满足原结论本身，推论 D′ 的计数与 (F8′)、(F6) 的使用不变 |
| (5) 网格大小与预算 | 不进入尾概率预算（引理 D 不涉及概率）。网格间距由 (F9′) 的余量**定义**，不新增参数条件（见下） |

*证明.* 第 1 步（\(k\) 的范围）不变：坏的 \((p,p',i,k)\) 组成有限集 \(T\)，\(\lvert T\rvert\le T_0:=U^2\cdot\frac{9\log b}B\cdot2(n-1)\)。每个 \(t\in T\) 的坏集是闭区间 \(J_t\)，长度 \(\frac{8\delta'}{\lvert i\rvert}\)（第 2 步）。总长 \(\Lambda:=\sum_t\lvert J_t\rvert\le\Lambda^+:=\frac{144U^2\delta'\log b(1+\log n)}B<\lvert I\rvert\)（第 3 步与 (F9′)，同原证明）。令 \(h:=\frac{\lvert I\rvert-\Lambda^+}{T_0+1}>0\)。长度 \(\ell\) 的闭区间至多含 \(\lfloor\ell/h\rfloor+1\) 个 \(G\) 中的点。坏网格点个数 \(\le\sum_t(\lvert J_t\rvert/h+1)\le\Lambda^+/h+T_0\)。又
\[
\frac{\Lambda^+}h+T_0\le\frac{\lvert I\rvert}h\iff T_0h\le\lvert I\rvert-\Lambda^+\iff\frac{T_0}{T_0+1}\le1,
\]
成立；而 \(\lvert G\rvert>\lvert I\rvert/h\)。故坏网格点少于 \(\lvert G\rvert\)，存在好网格点 \(\eta\in G\subseteq I\)。∎
测度路线用到的「有限个区间之并的测度 \(\le\) 长度和」换成了「区间内网格点计数」，后者只用 `Nat.floor` 与有限集基数。

**F-6 网的有限构造（RS-Net）.** \(\log H\subseteq[-\log b,\log b]\)（由 \(H\subseteq[1/b,b]\)）。令 \(K_N:=\lceil2\log b/\delta'\rceil\ge1\)，闭小段 \(S_i:=[-\log b+i\delta',\ -\log b+(i+1)\delta']\)（\(0\le i<K_N\)）。对每个与 \(\log H\) 相交的 \(S_i\) 选一点 \(\tau'_i\in S_i\cap\log H\)，\(\mathcal N:=\{\tau'_i\}\subseteq\log H\)。

| 前提 | 处理 |
|---|---|
| 覆盖半径 | \(\delta'\)，与原证明相同 |
| 连续参数到网点的映射 | \(\tau\in\log H\) ↦ \(i(\tau):=\min\big(\lfloor(\tau+\log b)/\delta'\rfloor,\ K_N-1\big)\)。若取 floor 的一支，\(\tau\in S_{i(\tau)}\) 由 floor 的定义；若取 \(K_N-1\)，则 \(\tau+\log b\ge K_N\delta'\ge2\log b\)，故 \(\tau=\log b\)，而 \((K_N-1)\delta'<2\log b\le K_N\delta'\) 给出 \(\log b\in S_{K_N-1}\)。于是 \(S_{i(\tau)}\cap\log H\ne\varnothing\)，\(\tau':=\tau'_{i(\tau)}\in\mathcal N\)，两点同在长 \(\delta'\) 的闭段中，\(\lvert\tau-\tau'\rvert\le\delta'\) |
| 点数与尾概率预算 | \(\lvert\mathcal N\rvert\le K_N\le\frac{2\log b}{\delta'}+1\)，与原证明的界相同，(F11′) 不变 |
| Lipschitz 误差 | 第 7 步只用 \(\lvert\tau-\tau'\rvert\le\delta'\)（core 的 \(\delta'\) 缓冲与「距切点 \(\ge2\delta'\)」）与推论 D′；半径相同，误差项 \(\frac{2\log b}BM\) 与 (F12) 不变，没有新项 |

\(H=\varnothing\) 时 \(\mathcal N=\varnothing\)，F-4 的和为 0，仍给出存在性（与 §1 第 2 点一致）。原证明用「极大 \(\delta'\)-分离子集」，有限构造用「每段选一点」；两者的覆盖半径与点数界相同，第 7 步只用这两条性质。

**F-7 期望下界（RS-E）.** \(\mathbb EZ_j=\sum_k\pi_j(k)Z_j(k)\ge\sum_kW(\theta_j+kB)\,w(p_{j,k})\)（F-0 的 \(\pi_j\ge W\)，\(w\ge0\)），其余同第 5 步。

**F-8 汇总.**

| 项 | 原证明 | 有限版本 | 参数 / 误差变化 |
|---|---|---|---|
| 概率模型 | `Measure.pi` of `PMF.toMeasure` | \(P(a)=\prod_j\pi_j(a_j)\) | 无（逐点相同） |
| 独立性 | `iIndepFun_pi` | 乘积分解恒等式 F-1 | 无 |
| Hoeffding 参数 | \(c_j=M^2/4\) | F-2，同一参数 | 无 |
| 尾概率 | \(e^{-b^{92}/2}\) | F-3，同一界 | 无 |
| 并集界 | `measure_biUnion_finset_le` | 有限和 F-4 | 无 |
| 引理 D | 测度比较 | 网格计数 F-5 | 无；\(h\) 由 (F9′) 余量定义 |
| 网 | 极大分离子集 | 每段选一点 F-6 | 无；半径与点数界相同 |
| 可测性、可积性 | 须声明 | 不出现（HL-a 内部除外） | — |

缺口变化：G3、G5 在主线中消失（G3 只留在 HL-a 内部一次）；G8 由 F-2 处理；G1、G2、G4、G6（已由 F-6 给出构造）、G7 不变。

### 6.3 引理—假设—结论—Lean 目标—依赖表

「Lean 目标」是拟定陈述的文字 / 伪类型形式，**未编译、未写入任何 `.lean` 文件**，名称为本项目独立命名，形式化时可能调整。公共记号：`P` 为参数包 \((q,J,b)\) 及其导出量 \(B,m,X,U,M,n,\delta'\)；`R` 为相关素数集（`Finset ℕ`）；`K` 为可用提升（`Finset ℤ`）；`Ω := Fintype.piFinset (fun _ : Fin n => K)`。

| 编号 | 假设 | 结论 | Lean 目标（拟定，未编译） | 依赖 |
|---|---|---|---|---|
| RS-P | \(q>1\)，\(J\ge10^5\) | 充分大的 \(b\) 满足 (F5)–(F16) | `∀ q J, 1 < q → 10^5 ≤ J → ∀ᶠ b in atTop, ParamConds q J b`（`ParamConds` 为 11 条实数不等式的合取） | — |
| RS-R1 | `ParamConds` | \(\lvert\mathcal R\rvert\le U\)；对数间隔 \(\ge1/U\)；\(w(p)\le M\)；\(\lvert x_p-x_{p'}\rvert\le3\log b\) | `ParamConds P → (R.card ≤ U) ∧ (∀ p p' ∈ R, p < p' → 1/U ≤ log p' - log p) ∧ (∀ w, (∀ p, 0 ≤ w p ≤ log p / p) → ∀ p ∈ R, w p ≤ M) ∧ …` | RS-P |
| RS-M | \(\eta\in I\) | 切点严格递增，每格宽 \(\in[\frac B{2n},\frac{2B}n]\) | `η ∈ Icc (B/n) (B/n + B/(2n^2)) → ∀ j : Fin n, B/(2n) ≤ θ (j+1) - θ j ∧ θ (j+1) - θ j ≤ 2B/n` | — |
| RS-Part | RS-M | 提升格划分 \(\mathbb R\) | `∀ y : ℝ, ∃! c : Fin n × ℤ, y ∈ cell η c`（`cell` 半开） | RS-M |
| RS-One | `ParamConds`，RS-M | 每格至多一个相关素数 | `∀ τ c, (R.filter (fun p => y p τ ∈ cell η c)).card ≤ 1` | RS-P，RS-R1，RS-M |
| RS-D | `ParamConds` | 引理 D（结论逐字同原文） | `∃ η ∈ I, ∀ p ∈ R, ∀ p' ∈ R, p ≠ p' → ∀ i : ℤ, 1 ≤ |i| → |i| ≤ n - 1 → ∀ k : ℤ, 4δ' < |x p - x p' - i*η - k*B|`；证明走 F-5 | RS-P，RS-R1 |
| RS-D′ | RS-D 的 \(\eta\) | \(\lvert N(\tau)\rvert\le\frac{2\log b}B\) | `∀ τ, ((nearCut η τ).card : ℝ) ≤ 2 * log b / B` | RS-D，RS-R1，RS-P |
| RS-K | `ParamConds` | \(0\in\mathcal K\)；可用提升覆盖 \(\lvert y\rvert\le\frac{\log b}2\) | `0 ∈ K ∧ ∀ y c, |y| ≤ log b / 2 → y ∈ cell η c → c.2 ∈ K` | RS-P，RS-Part |
| RS-FinProb | `PeriodicSubprob B W` | F-0、F-1：\(\pi_j\) 为概率权重且 \(\ge W\)；\(\sum_aP(a)=1\)；乘积分解 | `(∀ j, ∑ k ∈ K, π j k = 1 ∧ ∀ k ∈ K, 0 ≤ π j k ∧ W (θ j + k*B) ≤ π j k) ∧ ∑ a ∈ Ω, Pw a = 1 ∧ ∀ g, ∑ a ∈ Ω, Pw a * ∏ j, g j (a j) = ∏ j, ∑ k ∈ K, π j k * g j k` | RS-K |
| RS-L | \((a_j)\in\Omega\) | \(L\)、core 是 band，各 \(n\) 段，core 段非退化 | `∀ a ∈ Ω, IsBand (Lof a) ∧ IsBand (coreOf a) ∧ (Lof a).card = n` | RS-M，RS-P |
| RS-RegL | \((a_j)\in\Omega\) | `RegularL` | `∀ a ∈ Ω, RegularL b m q (Lof a) (coreOf a)` | RS-L，RS-K，RS-P |
| RS-Score | RS-One | \(\mathrm{Score}=\sum_jZ_j\)，\(Z_j\) 只依赖 \(a_j\)，取值 \([0,M]\) | `∀ a τ, Score a τ = ∑ j, Z j (a j) τ` ∧ `∀ j k τ, 0 ≤ Z j k τ ∧ Z j k τ ≤ M` | RS-One，RS-R1，RS-K |
| RS-E | `Smoothed` 在 \(\tau=\log s\) | \(\mathbb E\,\mathrm{Score}(\tau)\ge\frac Bd+\frac{2b}m-UM\frac{2B}n\) | `SmoothedAt W τ → log q / d + 2b/m - U*M*(2B/n) ≤ ∑ a ∈ Ω, Pw a * Score a τ` | RS-FinProb，RS-Score，RS-M，RS-R1 |
| RS-HL | 有限概率权重 \(\pi\)，\(Y\in[0,M]\) | F-2 | `(∑ k ∈ K, π k = 1) → (∀ k ∈ K, 0 ≤ π k) → (∀ k ∈ K, Y k ∈ Icc 0 M) → ∀ t, ∑ k ∈ K, π k * exp (t * (Y k - Ybar)) ≤ exp (M^2 * t^2 / 8)` | 无（HL-a 用 Mathlib Hoeffding 引理） |
| RS-H | RS-Score，RS-FinProb，RS-HL | F-3：\(\Pr[\mathrm{Score}(\tau)<\mathbb E-\varepsilon]\le e^{-2\varepsilon^2/(nM^2)}\) | `0 < ε → ∑ a ∈ Ω.filter (fun a => Score a τ < E τ - ε), Pw a ≤ exp (-2 * ε^2 / (n * M^2))` | RS-FinProb，RS-Score，RS-HL |
| RS-Net | \(\log H\subseteq[-\log b,\log b]\) | F-6 | `∃ N : Finset ℝ, ↑N ⊆ logH ∧ (N.card : ℝ) ≤ 2 * log b / δ' + 1 ∧ ∀ τ ∈ logH, ∃ τ' ∈ N, |τ - τ'| ≤ δ'` | — |
| RS-Union | RS-E、RS-H 对网点；RS-Net；(F11′) | F-4：存在 \(a\in\Omega\) 使一切网点得分达标 | `∃ a ∈ Ω, ∀ τ' ∈ N, log q / d + 2b/m - U*M*(2B/n) - b/(2m) ≤ Score a τ'` | RS-E，RS-H，RS-Net，RS-P，RS-FinProb |
| RS-Cont | RS-Union 的 \(a\)；RS-D′ | 一切 \(s\in H\) 处 `BandExcess` | `∀ s ∈ H, log q / d + b/m ≤ ∑ p ∈ R.filter (fun p => (s/X)*p ∈ coreOf a), w p` | RS-Union，RS-D′，RS-Net，RS-P（(F12)） |
| RS-Main | §1 陈述 | `RoundStatement` | §1 的陈述（量词次序照录） | RS-P，RS-D，RS-RegL，RS-Cont |

拓扑序：RS-P → RS-R1 → RS-M → RS-Part → RS-One → RS-D → RS-D′ → RS-K → RS-FinProb → RS-L → RS-RegL → RS-Score → RS-E → RS-HL → RS-H → RS-Net → RS-Union → RS-Cont → RS-Main（19 条；与 §4 相比 RS-Dist 改为 RS-FinProb，新增 RS-HL，RS-H 改为有限形式）。无循环。

**未完整陈述的部分（如实登记）.** 表中 `ParamConds`、`cell`、`nearCut`、`Lof`、`coreOf`、`Score`、`Z`、`IsBand` 只给出数学定义（§1、§2、`Month11_RoundStatement.md`），未写成类型精确的定义；RS-R1 的 Lean 目标只列了前三项。因此本表是「每条引理有明确的数学陈述与拟定形式」，**不是**「每条引理已有可直接编译的完整陈述」。

### 6.4 模块拆分与规模估计

拟用目录 `ATNP/Round/`（**未创建**）；只导入 Mathlib，不导入 `ATNP/Weil/*` 以外的本项目模块，不触及冻结模块。

| 模块（拟） | 内容 | 缺口 | 规模估计（行，粗估） |
|---|---|---|---|
| `Params` | `ParamConds`；RS-P | G1 | 400–900 |
| `Band` | `Band`、`logLength`、`IsFundamentalBand`、`RegularL`、`PeriodicSubprob`、`Smoothed`、`BandExcess` | G4、G7 | 250–500 |
| `Grid` | 构造 M、`cell`；RS-M、RS-Part、RS-One、RS-K | G2 | 300–600 |
| `Dispersion` | RS-D（F-5）、RS-D′ | — | 300–600 |
| `FinProb` | RS-FinProb 中与数论无关的部分、RS-HL、通用 Chernoff 与并集界 | G8（HL-a 时含 G3） | 200–450（HL-b 另加 200–400） |
| `Net` | RS-Net | G6 | 100–200 |
| `Construction` | `Lof`、`coreOf`；RS-L、RS-RegL | G4 | 300–600 |
| `Score` | RS-Score、RS-E、RS-H（实例化） | — | 250–500 |
| `Main` | RS-Union、RS-Cont、RS-Main | G7 | 200–400 |

合计约 2300–4750 行。这是按引理条数与每条的证明步数做的粗估，未用历史数据校准；**不是承诺**，参数条件（G1）的不确定性最大。

**缺口处理方案.**

| 缺口 | 方案 |
|---|---|
| G1 参数比较 | 统一写成 \(\ell=\log b\) 的线性 / 对数项比较；先证一条通用引理「\(\alpha\ell+\beta\log\ell+\gamma<\alpha'\ell\) 对充分大的 \(\ell\) 成立（\(\alpha<\alpha'\)）」，再逐条实例化；(F9′)、(F11′) 单独处理 |
| G2 格指标 | RS-Part 用 `Int.floor` 与 `min` 显式定义指标函数，最后一格单独证明 |
| G3 `ENNReal` | 只在 HL-a 内出现；HL-b 时消失 |
| G4 band 结构 | 区间列表 + 非退化 + 两两至多端点接触；对数长度为和（定义）。不复制外部 `Band.lean`（外部声明已读） |
| G5 积分化为有限和 | 有限路线主线中消失 |
| G6 网 | F-6 的显式构造 |
| G7 `tsum` 与有限和 | 本项目定义直接用有限和（对 `R` 求和），另证「非零项只出现在 `R` 中」作为与外部定义的对照引理；不依赖外部定义 |
| G8 Hoeffding 引理 | F-2：HL-a 优先，HL-b 备选 |

### 6.5 风险清单

| 编号 | 风险 | 影响 | 缓解 |
|---|---|---|---|
| K-1 | (P) 十一条参数条件的机械验证量大（G1），`Filter.Eventually` 的合取与指数 / 对数换算易出错 | 规模超估计 | 先做 `Params` 作为可行性试点；通用比较引理 |
| K-2 | 量词展开：\(\eta\) 须在 \(H,d,w\) 之前选定，\((a_j)\) 不依赖 \(s\) | 陈述与已审核证明不符 | RS-Main 的证明结构按 §1 层次表逐层引入对象；审阅时逐层对照 |
| K-3 | 边界情形：最后一格、网的最后一段、\(\tau=\log b\)、\(H=\varnothing\)、\(d=0\) | 隐蔽漏洞 | 6.2 已逐一写出；形式化时作为单独引理 |
| K-4 | 严格 / 非严格不等式 | 证明断裂 | §5.4、F-3 已写出集合包含方向 |
| K-5 | HL-a 的桥接涉及 `PMF`、`ENNReal`、可测结构实例 | 单条引理拖延 | 隔离在 `FinProb`；不行则转 HL-b |
| K-6 | band 定义与外部的差异（buffer 因子 2，§2） | 「独立形式化」与外部陈述不完全一致 | 本项目只形式化本项目的陈述（§1），差异在报告中保留，不声称复核外部 |
| K-7 | 为方便形式化而改动已审核手写证明 | 违反 §7 | 任何偏离先登记、报审核；6.2 的改写已逐项说明等价 |
| K-8 | 规模估计偏低 | 时间超出 | 按模块分批申请；每批独立 CI |
| K-9 | 把 Lean 通过误读为数学进展 | 口径错误 | `RoundStatement` 是纯组合 / 概率引理，形式化不涉及 \(\zeta\)；不是 RH 的证明或证据 |

## 7. 不做事项

- 本月不写 `.lean` 文件；6.3 的「Lean 目标」只是文字形式。形式化须另行批准。
- 不启动 H1(\(\mathbb Q\)) 的形式化（等待第二位独立读者）。
- 不为形式化修改已审核手写证明；6.2 是形式化时的等价改写，若审核认为任何一项改变了证明内容，按修改登记。
- 不复制、不导入外部 `openai/math` 代码；外部定义只用于对照（外部声明已读，本项目未复核）。
- 不以测度路线为主线；测度路线只作数学解释与交叉检查。
- 不修改冻结模块；`ATNP/Weil/*` 只导入（本形式化也不需要导入）。
- 不把形式化成果表述为 RH 的进展。

RH 未由本项目证明。
