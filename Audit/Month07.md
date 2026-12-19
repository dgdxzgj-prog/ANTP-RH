# Month 07 · 月末审计

日期：2026-12-19（第 4 周**提前启动**；名义周期 2027-05-20 – 06-18）。依据：[`第七个月开发计划.md`](../第七个月开发计划.md)（v1.1）§3、§4、§5、§11；第 3 周独立复核 `Audit/Month07_Week03.md`（A−，通过；第十节第 4 周建议）。  
状态：第 4 周独立审核 **A−，通过**，允许进入月末最终验收（归档 `Audit/Month07_Week04.md`）；审核注意事项已按 §13 处理。**等待月末最终验收。** 第八个月未启动。

**结论先行。** 本月在有限维中完成了三件事：(1) 算术张量模型（CRT：\(\ell^2(\mathbb Z/M)\cong\bigotimes_p\ell^2(\mathbb Z/p)\)）、乘积态与 GHZ 纠缠态、依赖类型约化态；(2) 整除结构到向量层商映射的函子，以及「商映射共轭 ≠ 部分迹」的严格刻画；(3) 信息增益 \(\Delta I=\sum_oS(\rho_o)-S(\rho)\ge0\)（标准多体次可加性，**本项目首次形式化**），以及目标下界 \(e\ge c\sqrt{\log m}\) 的**障碍**：局部维数有界时不可能（第 3 周），主模型 \(d_p=p\le n\)、\(m=n\#\) 中同样不可能（第 4 周）。没有得到任何信息增益下界。本月没有证明 RH，也没有任何可称为 RH 证明步骤的定理。

## 1. 四周交付总览

| 周 | 模块 | 核心结论 | 代码提交 / CI | 审核 |
|---|---|---|---|---|
| 1 | `ATNP/Tensor/ArithmeticTensorModel.lean` | CRT 张量同构（基到基、保内积）；主模型 / 对照模型；乘积态（互素指示）；GHZ 非乘积、二分边缘熵 \(\log2\)；`reducedStateDep` | `827f80e` / [50457806820](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50457806820) | A−，通过（`Audit/Month07_Week01.md`） |
| 2 | `ArithmeticDivisibility.lean`、`SharedIndexNetwork.lean` | 命题 A：商映射函子、经 CRT 为 \(\mathrm{id}\otimes\langle\mathbf 1\rvert\)；命题 B：\(R\rho R^\dagger=\operatorname{Tr}_c\rho\) 当且仅当非对角和为零，\(c=2\) 反例；整除 ⟺ 覆盖图可达；gcd 泛性质 | `ebfcdd8` / [50466385200](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50466385200) | A−，通过（`Audit/Month07_Week02.md`） |
| 3 | `InformationGain.lean`、`InformationLowerBound.lean` | \(\Delta I\ge0\)；\(\Delta I\le\sum_o\log d_o\)；\(e\le\max_o\log d_o\)；有界维数障碍；乘积态 \(\Delta I=0\)，GHZ \(\Delta I=\lvert O\rvert\log2\)；Frobenius 在素数位点为恒等 | `a1eae9b` / [50470686252](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50470686252)；`17bce0b` / [50471099344](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50471099344) | A−，通过（`Audit/Month07_Week03.md`） |
| 4 | `MainModelObstruction.lean` | 主模型障碍 `not_sqrt_log_lower_bound_primeMod`（Mathlib Chebyshev \(\vartheta\) 下界，不经 L 级数）；整合、冻结、依赖图、独立反例搜索 | `019ea1b` / [50475246940](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50475246940) | A−，通过（`Audit/Month07_Week04.md`） |

文档提交：`5774aa7`（[50463144629](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50463144629)）、`00c6cbb`（[50466784363](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50466784363)）、`67f733a`（[50471703878](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50471703878)，本次补记）。所有 run 的 `headSha` 与提交一致，第三至第七月五个验证步骤均 success。

## 2. 证据（月末 tip `019ea1b`）

| 项目 | 值 |
|---|---|
| 干净工作树日志 | `Research/WeeklyReports/Month07/Week04-verify.log`：`git worktree add` 于 `019ea1b`（Mathlib 包以符号链接共享），`bash scripts/verify_month07.sh`，首行 `commit: 019ea1b186d6b4b35f936a1a1289c1da58c58bfc`，退出码 0 |
| CI | [run 50475246940](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50475246940) success，`headSha` = `019ea1b…`；Month 03 / 04 / 05 / 06 / 07 五个验证步骤均 success |
| 冻结 | 23 个历史模块 `sha256sum -c scripts/Month07Frozen.sha256` 全部 OK；第 1 周（`Month07Week01.sha256`）、第 2 周（`Month07Week02.sha256`）、第 3 周（`Month07Week03.sha256`，第 4 周文档措辞修订后登记）模块未改；**月末总清单** `scripts/Month07Final.sha256`（29 行 = 23 个历史模块 + 第七月 6 个模块）由 verify 检查：前 23 行与 `Month07Frozen.sha256` 逐字相同，且全部 `sha256sum -c` 通过 |
| 循环依赖 / 根导入 | `lake build` 成功（循环导入会使构建失败）；`ATNP.lean` 导入第七月全部 6 个模块（verify grep） |
| `#print axioms` | `scripts/Month07Axioms.lean` 157 个声明（第 1 周 57 + 第 2 周 55 + 第 3 周 41 + 第 4 周 4）：152 个只依赖标准三项的子集，5 个不依赖任何公理 |
| 全常量扫描 | `scripts/Month07AxiomsAll.lean`：六个模块 231 个常量（77 + 51 + 28 + 55 + 16 + 4），非标准公理 0 |
| 依赖闭包（含定理证明） | `scripts/Month07DependencyAudit.lean`：闭包 42836 个常量；禁用项 0（名称含 `zeta` / `riemannZeta` / `LSeries` / `ATNP.Weil` / `BostConnes` 等，以及 Mathlib `NumberTheory.LSeries` 模块）；闭包中的 ATNP 模块只有 `DensityMatrix` 与第七月 6 个模块；正对照（`ZMod.prodEquivPi`、`ZMod.chineseRemainder`、`ATNP.ptrace`、`ATNP.entropy`；第 3 周 `ATNP.multiInfo`、`Real.concaveOn_negMulLog`；第 4 周 `Chebyshev.theta_ge`、`Chebyshev.theta_eq_log_primorial`、`ATNP.gainRate_le_log`）均在闭包中；第 3 周闭包中商映射层常量 0 |
| 导入白名单 | `MainModelObstruction` 只导入 `InformationLowerBound`、`Mathlib.NumberTheory.Chebyshev`、`Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics`；且不新增定义（verify grep） |
| 警告 | 第七月模块零警告；日志中 7 条警告全部来自冻结的第五月 `ArithmeticHamiltonian.lean`（长行 / 数值投影 linter），冻结不改 |
| `sorry` / `axiom` / `native_decide` | 无 |

### 2.1 证据类型（分列，不合并为「独立验证通过」；第 4 周审核五.3）

| 证据类型 | 证明什么 | 不证明什么 | 本月状态 |
|---|---|---|---|
| Lean kernel 检查（`lake build`、`#print axioms`、全常量扫描、依赖闭包） | 已陈述的定理在给定定义下成立，只依赖标准公理，闭包无禁用项 | 定义是否与数学对象一致、陈述是否表达计划命题（由周报五问审查与 §4 对照承担） | 完成 |
| 独立工作树构建（干净 worktree 运行 verify；CI） | 工程可复现：该提交本身即可通过全部检查 | 数学正确性之外的任何内容；与 kernel 检查是同一套工具 | 完成（`019ea1b`） |
| Python 有限样本搜索（`Research/Experiments/Month07/Week0k/`） | 在所测样本上未发现反例；提供研究方向（如不等维不紧） | 对所有维数、所有态成立；同一开发者编写，不是独立复核 | 完成，反例 0 |
| 第三方审计 | — | — | **尚未完成**。每周独立审核是对报告与代码的人工审阅，审核人未在独立环境重跑闭包扫描（第 4 周审核三）；不等同于第三方重建验证 |

## 3. 交付清单（计划 §11）

| 条目 | 状态 | 证据 |
|---|---|---|
| 有限维算术张量模型及局部 Hilbert 空间（\(d_p=p\) 与 \(d_p=2\) 对照） | 完成 | `ArithmeticTensorModel.lean :: SiteIdx`、`primeMod`、`qubitMod`、`card_siteIdx_primeMod`、`ArithmeticDivisibility.lean :: finrank_siteIdx` |
| 乘积态与非平凡纠缠态 | 完成（纠缠态只有 GHZ，即区间态 \(L=2\)） | `isProductVec_unitIndicator`、`not_isProductVec_ghzVec_primeMod`、`entropy_reducedStateDep_ghzVec_primeMod` |
| 整除关系与共享指标的映射 | 完成 | `quotMap_comp`、`quotMap_eq_sum_crt`、`dvd_iff_reflTransGen`、`quotMap_factor_gcd`、`factor_gcd_unique` |
| 至少一条非平凡的有限维结构定理 | 完成 | `conjReduce_eq_ptrace_iff`、`exists_conjReduce_trace_zero`（商映射不诱导部分迹）；`multiInfo_nonneg` |
| 信息增益函数 \(e(T)\) 的定义与计算 | 完成 | `InformationGain.lean :: multiInfo`、`gainRate`、`gainRate_ghzVec_primeMod`、`multiInfo_pureState_prodVec` |
| 目标下界的研究与反例搜索 | 完成（结论为障碍） | `not_sqrt_log_lower_bound_gainRate`、`MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod`；实验 `Research/Experiments/Month07/Week0{1,2,3,4}/` |
| 四份周报与实验记录 | 完成 | `Research/WeeklyReports/Month07/Week0{1,2,3,4}.md` |
| Lean 全量构建、公理与依赖审计 | 完成 | §2 |
| `Audit/Month07.md` 月末审计报告 | 本文件 | — |
| （支线）`Research/External/OpenAIMath.md` 与决策点 D1 的材料 | 材料完成；**D1 待用户决定** | `Research/External/OpenAIMath.md` X1–X4 |

## 4. 计划 §4 陈述与 Lean 定理的逐条对照（W4-T7）

「表达」指 Lean 陈述在数学上等价于或强于计划中的命题；差异单列。

### 4.1 第 1 周

| 计划陈述 | Lean | 是否表达 | 差异 |
|---|---|---|---|
| 0. 23 个冻结文件核对 | `scripts/Month07Frozen.sha256` + verify `sha256sum -c` | 是 | — |
| 1. \(P_N\) = 前 \(N\) 个素数，\(d_p=p\)；对照 \(d_p=2\) | `PrimeSites n`（素数 \(p\le n\)）、`primeMod`、`qubitMod` | 是 | 参数化为「\(p\le n\)」（\(n\) 是素数的数值上界，\(N\) 是素数个数；只在 \(n=p_N\) 时位点集相同）。按 \(N\) 参数化的障碍（子序列版本）不是现有定理的直接推论，未形式化（`InformationGain.md` §1 参数约定，第 4 周审核五.1） |
| 2. \(\dim\mathcal H_N=M_N\)；CRT 酉同构（基到基） | `card_siteIdx_primeMod`、`finrank_siteIdx`；`crtVec_single`、`dotProduct_crtVec` | 是 | 酉性以「双射换元保内积」陈述，未打包为 `unitaryGroup` 元素 |
| 3(a). 乘积态 | `prodVec`、`dotProduct_prodVec_self` | 是 | 归一化假设逐位点归一，强于整体归一（P29） |
| 3(b). 纠缠态；观察「乘性 ⇒ 乘积，加性 / 序 ⇒ 一般纠缠」 | 乘性：`isProductVec_unitIndicator`、`crtVec_coprimeIndicator_primeMod`（Check 级）；加性：只有 \(L=2\)（`not_isProductVec_ghzVec_primeMod`） | 部分 | 一般区间态 \(L\ge3\) 未形式化（P29）；「一般」一词只有 \(L=2\) 的实例 |
| 4. \(\rho_A\)；依赖类型版本与同维版本一致 | `reducedStateDep`、`IsDensityMatrix.reducedStateDep`、`reducedStateDep_const`（`rfl`） | 是 | — |
| 5. 乘积态单点约化为纯态（熵 0）；纠缠实例约化态不是纯态（严格） | `entropy_reducedStateDep_prodVec`；`entropy_reducedStateDep_ghzVec_primeMod`（熵 \(\log2>0\)） | 是 | — |
| 6. 支线 X1–X4 | `Research/External/OpenAIMath.md` | 是（文档） | D1 待用户 |
| 7. R20 `Core.lean` 方案 | 第 1 周周报附录 A（只出方案） | 是（方案） | 未实施，待用户同意 |

### 4.2 第 2 周

| 计划陈述 | Lean | 是否表达 | 差异 |
|---|---|---|---|
| 2. 覆盖图 \(G_N\) 与完整整除关系比较 | `dvd_iff_reflTransGen`；\(N=12\)：`coverEdges_twelve`、`card_coverEdges_twelve` | 是 | — |
| 3. 命题 A：函子性、\(r_{a\leftarrow a}=\mathrm{id}\)、CRT 下 \(r=\mathrm{id}\otimes\langle\mathbf 1\rvert\) | `quotMap_comp`、`quotMap_self`、`quotMatrix_eq_onesContract`、`quotMap_eq_sum_crt` | 是 | — |
| 3. 命题 B：何时相等、何时不同；经典态相等；\(\lvert x\rangle\otimes\lvert\psi\rangle\) 的两种约化 | `conjReduce_eq_ptrace_iff`、`conjReduce_eq_ptrace_of_diag`、`conjReduce_pureState_tensorVec`、`ptrace_pureState_tensorVec`、`exists_conjReduce_trace_zero` | 是（强于计划：给出等价条件） | 「归一化后为后选择」只是文字说明；Loewner 序 \(\tfrac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) 未形式化（P30） |
| 3. 共享指标 \(\mathbb Z/\gcd\)：公共因子与唯一性 | `quotMap_gcd_comm`、`quotMap_factor_gcd`、`factor_gcd_unique` | 是 | — |
| 4. 沿 \(G_N\) 的收缩与 gcd / lcm；\(N=12\) 实例 | `quotMap_twelve_chains`、`quotMap_twelve_four_two_eq_six_two`、`quotMap_twelve_four_one` | 部分 | lcm 只有手算观察（P30） |
| 5. 不能建立映射的部分 | `not_nonempty_ringEquiv_zmod_sq` | 是 | — |

### 4.3 第 3 周

| 计划陈述 | Lean | 是否表达 | 差异 |
|---|---|---|---|
| 2. \(\Delta I=\sum_oS(\rho_o)-S(\rho_O)\)，\(e=\Delta I/N_{\rm out}\)（开始前固定） | `multiInfo`、`gainRate`、`siteMarg` | 是 | 定义本月未改 |
| 验收 (1) 与相对熵一致，或只用熵并说明 | 只用熵（第 3 周周报 §3） | 是（按「或」分支） | \(\Delta I=D(\rho\Vert\bigotimes\rho_o)\) 未形式化（P31） |
| 验收 (2) \(\Delta I\ge0\) | `multiInfo_nonneg` | 是 | — |
| 验收 (3) 乘积态 \(\Delta I=0\) | `multiInfo_pureState_prodVec` | 是 | 逐位点归一假设（同 3(a)） |
| 验收 (4) 纠缠态 \(\Delta I>0\) 严格实例 | `multiInfo_ghzVec`（\(=\lvert O\rvert\log2\)） | 是 | — |
| Frobenius 放大通道：给出构造或记录「没有合格的放大通道」 | `frobenius_comp_eq`（素数位点上恒等） | 是（否定记录） | \(q\ne p\) 位点上的非双射性只是文字说明 |
| 4. \(\Delta I\le\sum_o\log d_o\)，\(e\le\max_o\log d_o\)；有界维数时 \(c\sqrt{\log m}\) 下界不可能 | `multiInfo_le_sum_log_card`、`gainRate_le_log_max`、`not_sqrt_log_lower_bound_gainRate`（终极形式） | 是（强于计划：否定的是终极下界） | 「朴素张量幂 \(T^{\otimes m}\) 下 \(e\) 不变」未形式化为等式，只被上界覆盖 |
| 4. 主模型（局部维数无界）中的同一结论 | `not_sqrt_log_lower_bound_primeMod`（**第 4 周**） | 是 | — |
| 5. 另一条非平凡信息性质 | `entropy_le_sum_negMulLog_diag`（Schur 凹性）、`ptrace_conj_kronecker` | 是 | 候选 \(S(\rho_A)\le\log\operatorname{rank}\le\sum_{e\in\partial A}\log d_e\) 未做 |
| 6. 若下界成立给出常数依赖；否则保留反例 | 不适用：下界被障碍否定 | — | — |

### 4.4 第 4 周

| 计划陈述 | 落实 |
|---|---|
| 1. 整合、循环依赖、`#print axioms`、全常量扫描、依赖闭包（无 `riemannZeta`、L 级数、`ATNP.Weil.*`、`BostConnesZeta`） | §2 |
| 2. 逐条对照 §4；有限维反例的独立搜索 | 本节；§6 |
| 3. 数学依赖图；月末审计；全部未完成任务 | §5；本文件；§8 |
| 4. 支线 X 复核（D1） | §9 |
| 5. 不为文件数量强行补定理 | 第 4 周只新增 4 条定理（主模型障碍及其两个辅助引理、一个推论），不新增定义 |

## 5. 数学依赖图（W4-T5；「数学定义—Lean 定义—证明依赖」对应表的归档）

数学定义与 Lean 定义的对应见 `Research/InformationGain.md` §2（Week 04 版本）。证明依赖由 `scripts/Month07DependencyGraph.lean` 生成：对 18 个主定理，列出其依赖闭包（**含定理证明**）中的第七月声明（省略编译器生成的辅助名）。以下为 `019ea1b` 干净树日志中的原样输出。

```
not_isProductVec_ghzVec_primeMod [ArithmeticTensorModel] (13): IsProductVec, IsProductVec.mul_swap, PrimeSites, SiteIdx, ghzVec, invSqrtTwo, not_isProductVec_ghzVec, primeMod, primeMod_one_lt, prodVec, prodVec_mul_swap, three_mem_primesLE, two_mem_primesLE
entropy_reducedStateDep_ghzVec_primeMod [ArithmeticTensorModel] (16): PrimeSites, SiteIdx, entropy_reducedStateDep_ghzVec, ghzVec, ghzVec_join, halfHalf, instNeZeroNatPrimeMod, invSqrtTwo, pi_zero_ne_one, primeMod, primeMod_one_lt, reducedStateDep, reducedStateDep_apply, reducedStateDep_pureState_ghzVec, star_invSqrtTwo_mul_self, zmod_zero_ne_one
crtVec_coprimeIndicator_primeMod [ArithmeticTensorModel] (10): PrimeSites, SiteIdx, crtEquiv, crtVec, crtVec_unitIndicator, instNeZeroNatPrimeMod, neZero_prod, pairwise_coprime_primeMod, primeMod, prodVec
quotMap_comp [ArithmeticDivisibility] (4): castHom_comp, quotMap, quotMap_apply, quotMatrix
quotMap_eq_sum_crt [ArithmeticDivisibility] (4): fst_chineseRemainder, quotMap, quotMap_apply, quotMatrix
conjReduce_eq_ptrace_iff [ArithmeticDivisibility] (9): conjReduce, conjReduce_apply, conjReduce_apply_eq_ptrace_add, mul_vecContract_conjTranspose_apply, onesContract, onesContract_eq_vecContract, vecContract, vecContract_conj_apply, vecContract_mul_apply
exists_conjReduce_trace_zero [ArithmeticDivisibility] (18): conjReduce, conjReduce_apply, conjReduce_pureState_minusVec, conjReduce_pureState_tensorVec, dotProduct_minusVec, dotProduct_tensorVec, invSqrtTwo, minusVec, mul_vecContract_conjTranspose_apply, onesContract, onesContract_eq_vecContract, star_invSqrtTwo_mul_self, sum_minusVec, tensorVec, univ_zmod_two, vecContract, vecContract_conj_apply, vecContract_mul_apply
not_nonempty_ringEquiv_zmod_sq [ArithmeticDivisibility] (0):
dvd_iff_reflTransGen [SharedIndexNetwork] (3): coverEdge, dvd_of_reflTransGen, reflTransGen_mul
factor_gcd_unique [SharedIndexNetwork] (5): neZero_gcd, quotMap, quotMap_apply, quotMap_surjective, quotMatrix
multiInfo_nonneg [InformationGain] (23): IsDensityMatrix.siteMarg, IsDensityMatrix.sum_eigenvalues, conj_apply', diag_conj_hermitian, entropy_le_sum_negMulLog_diag, multiInfo, prodUnitary, prodUnitary_mem, ptrace_conj_kronecker, re_diag_conj, reindex_prodUnitary, siteMarg, siteMarg_apply, siteMarg_conj_prodUnitary, siteSplit, siteSplit_symm_ne, siteSplit_symm_self, star_eigenvectorUnitary_conj, sum_negMulLog_le_doublyStochastic, sum_negMulLog_le_of_gibbs, sum_normSq_col, sum_normSq_row, sum_re_diag_conj
multiInfo_pureState_prodVec [InformationGain] (12): IsDensityMatrix.siteMarg, dotProduct_prodVec, dotProduct_prodVec_self, entropy_congr, multiInfo, prodVec, siteMarg, siteMarg_apply, siteMarg_pureState_prodVec, siteSplit, siteSplit_symm_ne, siteSplit_symm_self
gainRate_ghzVec_primeMod [InformationGain] (24): IsDensityMatrix.siteMarg, PrimeSites, SiteIdx, dotProduct_ghzVec, entropy_siteMarg_ghzVec, gainRate, gainRate_ghzVec, ghzVec, ghzVec_split, instNeZeroNatPrimeMod, invSqrtTwo, multiInfo, multiInfo_ghzVec, pi_zero_ne_one, primeMod, primeMod_one_lt, siteMarg, siteMarg_apply, siteMarg_pureState_ghzVec, siteSplit, star_invSqrtTwo_mul_self, three_mem_primesLE, two_mem_primesLE, zmod_zero_ne_one
multiInfo_le_sum_log_card [InformationLowerBound] (7): IsDensityMatrix.siteMarg, IsDensityMatrix.sum_eigenvalues, entropy_le_log_card, multiInfo, siteMarg, siteSplit, sum_negMulLog_le_of_gibbs
gainRate_le_log_max [InformationLowerBound] (10): IsDensityMatrix.siteMarg, IsDensityMatrix.sum_eigenvalues, entropy_le_log_card, gainRate, gainRate_le_log, multiInfo, multiInfo_le_sum_log_card, siteMarg, siteSplit, sum_negMulLog_le_of_gibbs
not_sqrt_log_lower_bound_gainRate [InformationLowerBound] (11): IsDensityMatrix.siteMarg, IsDensityMatrix.sum_eigenvalues, entropy_le_log_card, gainRate, gainRate_le_log, multiInfo, multiInfo_le_sum_log_card, not_sqrt_log_lower_bound, siteMarg, siteSplit, sum_negMulLog_le_of_gibbs
frobenius_comp_eq [InformationLowerBound] (0):
not_sqrt_log_lower_bound_primeMod [MainModelObstruction] (17): IsDensityMatrix.siteMarg, IsDensityMatrix.sum_eigenvalues, PrimeSites, SiteIdx, entropy_le_log_card, eventually_log_le_mul_sqrt, eventually_theta_ge, gainRate, gainRate_le_log, gainRate_le_log_primeMod, instNeZeroNatPrimeMod, multiInfo, multiInfo_le_sum_log_card, primeMod, siteMarg, siteSplit, sum_negMulLog_le_of_gibbs
graph roots: 18
```

**读图要点。**

1. 两条障碍定理都**不**依赖 `multiInfo_nonneg`：上界只用 \(S(\rho_o)\le\log d_o\)（Gibbs）与 \(S(\rho)\ge0\)，与计划 §4 第 3 周第 4 项「不需要次可加性」一致。
2. 信息增益层（第 3–4 周）不依赖商映射层（第 2 周）：没有 `quotMap`、`conjReduce` 出现在其闭包中（另由依赖审计的分离检查确认）。
3. 主模型障碍从第 1 周模型只用到 `PrimeSites`、`primeMod`、`SiteIdx`，不用 CRT；算术输入只有 Chebyshev 下界（Mathlib，不在本图中，由依赖审计正对照确认在闭包中）。
4. `frobenius_comp_eq`、`not_nonempty_ringEquiv_zmod_sq` 不依赖任何第七月声明（直接由 Mathlib 得到），按 Check 级计。

## 6. 有限维反例的独立搜索（W4-T6）

`Research/Experiments/Month07/Week04/independent_search.py`（标准库，按数学陈述重写，不复用前三周脚本与 Lean 代码；与前三周为同一开发者，**不是第三方复核**；数值结果不是证据，不写成 Lean 定理）。输出 `output.txt`，运行约 4 秒，**找到的反例数：0**。

| 对象 | 搜索 | 结果 |
|---|---|---|
| CRT 保内积（第 1 周） | 模 \((2,3,5),(3,4,5),(4,9,5,7)\)，各 20 对随机向量 | 最大偏差 \(2.4\times10^{-13}\) |
| 乘积态 \(\Delta I=0\)；GHZ 单点熵 \(\log2\) | 10 个随机乘积态；素数 \(\le3,5,7\) | \(2.2\times10^{-15}\)；\(1.1\times10^{-16}\) |
| 商映射函子性、CRT 收缩、gcd 方块（第 2 周） | 各 20 个随机向量 | \(\le2\times10^{-15}\) |
| `conjReduce_eq_ptrace_iff` | 120 个随机矩阵（一半在第二因子上对角） | 120/120 与等价条件一致，60 个严格不等的实例 |
| 整除 ⟺ 覆盖图可达 | \(N=30,60\) 全部数对 | 不一致 0 |
| \(0\le\Delta I\le\sum\log d_o\)，\(e\le\log\max d_o\)（第 3 周） | 5 种维数组合 × 30 个随机态（秩 1、2、满秩） | 违反 0 |
| Frobenius | \(p\le13\)，\(r\le3\) | 违反 0 |
| \(\sup e\)（局部维数 \(\le D\)）：极值搜索 | 纯态爬山，\((2,2),(2,2,2),(3,3),(2,3),(2,2,3)\) | 等维时逼近 \(\log D\)（间隙 \(\le3\times10^{-5}\)），从未超过；**不等维时** \((2,3)\) 只到 \(\log2\)、\((2,2,3)\) 只到约 \(0.828<\log3\) |
| 主模型（第 4 周） | \(\vartheta(n)\ge n\log2/2\)，\(2\le n\le2\times10^5\) | 全部成立 |
| 首个 \(n\) 使 \(c\sqrt{\log n\#}>\log n\) | \(c=1,0.3,0.1,0.03\) | \(n=2,439,8263,159911\) |

**观察（数值，未形式化）。** \(e\le\max_o\log d_o\) 在等维时可达（GHZ\(_D\)），在不等维时数值上不可达：纯态下 \(S(\rho_o)\) 受其余位点总维数限制，\(2\times3\) 体系中 \(S(\rho_{(3)})=S(\rho_{(2)})\le\log2\)。这说明 `gainRate_le_log_max` 对不等维模型（含主模型）不紧；不影响障碍定理（障碍只需上界）。记入 P31 的可达性条目。

## 7. 障碍台账（三分；第 3 周复核十.2）

| 类别 | 内容 | 依据 |
|---|---|---|
| (a) 已形式化的障碍 | 局部维数一致 \(\le D\) 的网络族：不存在 \(c>0,M_0\) 使 \(m\ge M_0\) 时 \(e\ge c\sqrt{\log m}\) | `ATNP/Tensor/InformationLowerBound.lean :: not_sqrt_log_lower_bound_gainRate` |
| (a) 已形式化的障碍（**第 4 周由 (b) 移入**） | 主模型（素数位点 \(p\le n\)，\(d_p=p\)，\(m=n\#\)）：对任意密度矩阵族 \(\rho_n\)，不存在 \(c>0,N_0\) 使 \(n\ge N_0\) 时 \(e(\rho_n)\ge c\sqrt{\log n\#}\)。对外表述：**基于 Mathlib 的 Chebyshev 初等估计得到的主模型障碍形式化**；Chebyshev 线性下界本身不是本项目成果 | `ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod` |
| (a) 已形式化的障碍 | 商映射共轭不是部分迹（一般不保迹） | `ATNP/Tensor/ArithmeticDivisibility.lean :: exists_conjReduce_trace_zero` |
| (a) 已形式化的障碍 | \(\mathbb Z/p^2\not\cong\mathbb Z/p\times\mathbb Z/p\)（CRT 张量分解只对无平方因子） | `ATNP/Tensor/ArithmeticDivisibility.lean :: not_nonempty_ringEquiv_zmod_sq` |
| (b) 有数学依据、未形式化 | 上界 \(\Delta I=\sum_o\log d_o\) 在等维时可达（最大纠缠对、GHZ\(_D\)），不等维时不可达（§6） | 数值 + 手算（P31） |
| (b) 有数学依据、未形式化 | 朴素张量幂 \(T^{\otimes m}\) 下 \(e\) 不变 | 手算；只被上界覆盖 |
| (b) 有数学依据、未形式化 | Loewner 序 \(0\le\tfrac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) | 手算（P30） |
| (c) 未解决的构造问题 | Frobenius 放大通道：素数位点上 Frobenius 是恒等（`frobenius_comp_eq`），其他位点上一般不是双射；**没有合格的放大通道**，\(m=q^r\) 不进入任何定理 | 第 3 周周报 §7 |
| (c) 未解决的构造问题 | 局部维数随 \(m\) 增长、且 \(e\) 可证增长的自然算术网络族：本月没有候选 | §10 |

**障碍的含义（不扩大解释）。** 两条障碍只针对本项目的 \(e=\Delta I/N_{\rm out}\)（单点部分迹、von Neumann 熵）。它们不否定 `openai/math` 的任何结论：那里的 gain 是几何张量泛函，不是 von Neumann 熵，本项目不假设二者之间存在映射。

## 8. 全部未完成任务

| 来源 | 任务 | 状态 |
|---|---|---|
| 第 1 周审核 / P29 | 区间态 \(L\ge3\) 经 CRT 的非乘积性与边缘熵 | 开放；只有数值（\(M=30,L=3\)） |
| 第 1 周审核 / P29 | \(M=6\) 的 `Fin 2` 位点与 `PrimeSites` 的同构 | 开放 |
| 第 1 周审核 / P29 | 乘积态归一化只在逐位点归一假设下陈述 | 开放 |
| 第 2 周审核 / P30 | Loewner 序 \(\tfrac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) | 开放 |
| 计划第 2 周第 4 项 / P30 | 网络收缩与 lcm 的关系 | 开放；手算观察 |
| P31 | 相对熵形式 \(\Delta I=D(\rho\Vert\bigotimes\rho_o)\)（多因子张量积的密度矩阵性、支撑、矩阵对数） | 开放 |
| P31 | `siteMarg o ρ` 与 `reducedStateDep {o} ρ` 经 `Equiv.funUnique` 的对应 | 开放 |
| P31 | 上界的可达性（等维可达、不等维不可达） | 开放；数值 |
| P31 | 主模型障碍 | **关闭**（第 4 周，`not_sqrt_log_lower_bound_primeMod`） |
| 计划第 3 周第 5 项 | \(S(\rho_A)\le\log\operatorname{rank}\le\sum_{e\in\partial A}\log d_e\) | 未做 |
| 计划第 3 周第 4 项 | \(T^{\otimes m}\) 下 \(e\) 不变的等式 | 未做 |
| 第 3 周周报 §13 | 强次可加性；部分迹下 \(\Delta I\) 的单调性；数据处理不等式 | 不在本月计划内，未做 |
| R20 | `ATNP/Core.lean` 根入口拆分 | 只有方案（第 1 周周报附录 A），**待用户同意后独立提交** |
| D1 | 长期方向 | **待用户决定**（§9） |
| 第六月遗留 | R12（带域 KMS）、R14（KMS 分类）、R16（完整谱）暂缓；R17 视主线需要；R18 见下；R19 散射继续暂停 | 不变 |

R18（熵次可加性）：两方次可加性 \(S(\rho)\le S(\rho_1)+S(\rho_2)\) 是 `multiInfo_nonneg` 在两个位点上的特例，但 Lean 形式是依赖积指标 `∀ i : ι, σ i`，与第六月 `ptrace` 的 Kronecker 指标 `n × m` 形式之间的对应**未写**；因此 R18 记为「数学上覆盖、接口未对接」，不关闭。

## 9. 支线 X 复核与决策点 D1

- 支线 X 的产出不变：`Research/External/OpenAIMath.md` X1–X4（第 1 周）。本项目对 `openai/math` 的立场：**外部声称，本项目未复核**；不复制、不导入（工具链 `v4.34.1`）；X3 只机械复现第三方报告的构建与公理两项，不是论证复核。
- 本月新增的对照事实：本项目 \(e\) 在有界维数与主模型中都没有 \(c\sqrt{\log m}\) 终极下界。外部 gain 是几何张量泛函，不是 von Neumann 熵；本月结果**不能**被理解为对外部结论的支持或反驳，二者之间的映射没有被假定，也没有被构造。
- **D1 仍待用户决定**（`OpenAIMath.md` X4 第 5 条三个选项）。用户本月没有给出新方向，因此本审计不记录 D1 对第八个月的影响。

## 10. 对第八个月的建议（只给建议，不启动）

依据第 3 周复核十.3：

1. **先找族，再谈下界。** 允许局部维数随 \(m\) 增长的模型，但不得假定信息增益下界。第一步是找到一个**自然的**算术张量网络族（局部维数由算术给出，例如 \(\mathbb Z/p^k\) 或 \(\mathbb Z/n\) 的商结构，而不是为下界挑选），并证明其 \(e\) 确实增长；在此之前不讨论与 `openai/math` 几何 gain 的联系。
2. **必须面对的约束。** 由本月两条障碍，任何候选族都必须有 \(\max_o\log d_o\gtrsim\sqrt{\log m}\)；由 §6 的数值观察，还需等维或近等维结构才可能接近上界。主模型 \(d_p=p\) 不满足前者（\(\log n\ll\sqrt{n}\)）。
3. **可选的有限维补完**（低风险）：P31 的 `siteMarg` / `reducedStateDep` 对应、上界可达性、R18 接口对接；P29 区间态 \(L\ge3\)。
4. D1 与 R20 需用户先决定。
5. 不做：无限张量积、极限中的信息增益、Weil 正性、RH、「谱 = 零点」。

## 11. 评级自查（计划 §5）

| 等级 | 条件 | 本月 |
|---|---|---|
| B | 具体有限维算术张量模型（局部维数有独立动机），维数、归一化、约化态、熵与基础定理通过 Lean | 满足（第 1 周） |
| B+ | 整除关系与张量共享指标之间可验证的映射（函子性等）与非平凡实例 | 满足（第 2 周：函子性、CRT 收缩、gcd 泛性质、\(N=12\)） |
| A− | 一条非平凡信息增益定理，**或**严格证明目标下界的反例 / 障碍；通过独立审计 | 两者都有：`multiInfo_nonneg`（标准多体次可加性的本项目首次形式化）；障碍在有界维数族与主模型中均已形式化。独立审计：第 1–4 周均 A−、通过（人工审阅，不是第三方重建，§2.1） |
| A | 一般且自然的模型条件下有实质意义的信息增益**下界** | 不满足：本月没有任何下界；障碍表明在本定义与这两类模型中该下界不成立 |

**原创性边界（第 4 周审核五.2）。** 主模型障碍中，本项目完成的是：对 Mathlib `Chebyshev.theta_ge` 的调用、误差项吸收（`eventually_theta_ge`）、与 `primorial` 及第 3 周上界的组合、最终定理的 Lean 形式化。Chebyshev 线性下界 \(\vartheta(n)\gg n\) 是经典结果，其形式化属于 Mathlib。

**自评：A−（第 4 周独立审核 A−、通过；月末最终验收待定）。** 不评 A：没有下界（且已证明在本月模型中不可能）；相对熵形式、`reducedStateDep` 对应、可达性未形式化；纠缠态只有 GHZ。按计划 §5 说明，新增文件或定理数量不提高等级；标准结论（熵非负、\(S\le\log d\)、次可加性、部分迹、CRT、Chebyshev 下界）不计为原创。

## 12. 边界核对（计划 §7）

| 条目 | 核对 |
|---|---|
| 1 不把 \(\zeta\) / Euler 因子写入模型 | 依赖闭包禁用项 0；verify 的禁用 grep 覆盖 6 个模块 |
| 2 不推广到无限维 | 全部陈述为有限维；主模型障碍中的 \(n\to\infty\) 只是实数序列的终极陈述，不涉及态的极限 |
| 3 数值不写成 Lean 定理 | 实验只在 `Research/Experiments/` |
| 4 标准结果不包装成新定理 | §11 已逐条注明标准 / 首次形式化 |
| 5 不用公理或结构体字段假定目标 | 无 `axiom`；第七月模块无 `structure` / `class`（verify grep） |
| 6 不把几何复杂度解释为零点分布 | 无此类陈述 |
| 7 冻结 | §2 |
| 8 `openai/math` | 外部声称，本项目未复核；不复制、不导入 |
| 9 不写「RH 已证明」「谱含零点信息」 | 无；保留警告：\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息 |
| 10 五级证明状态 | `Research/InformationGain.md` 与各周报分列「已形式化 / 文献 / 手算 / 数值」 |

本月成果属于有限维量子信息与算术张量模型研究，没有建立与 Weil 正性、\(\zeta\) 零点或 RH 的数学联系。**本月没有证明 RH**，不声称 Weil 正性、显式公式、「谱 = 零点」，也不声称 Spec(H) 含 \(\zeta\) 零点信息。

## 13. 第 4 周审核后的修订与月末验收项确认（2026-12-19）

审核归档：`Audit/Month07_Week04.md`（A−，通过；建议月末维持 A−，不再增加新的数学任务）。本次修订只改文档；Lean 代码与 29 个冻结模块未动（`scripts/Month07Final.sha256` 不变）。

| 审核注意事项 | 处理 |
|---|---|
| 五.1 \(n\)（素数数值上界）与 \(N\)（素数个数）的参数化 | `Research/InformationGain.md` §1 增加参数约定；§4.1 对照表注明；按 \(N\) 参数化的子序列版本不是现有定理的直接推论，记为未形式化（P31） |
| 五.2 Chebyshev 来源 | §7、§11 与周报 §3 统一表述为「基于 Mathlib 的 Chebyshev 初等估计得到的主模型障碍形式化」；线性下界本身不计原创 |
| 五.3 证据类型 | §2.1 分列 kernel 检查 / 独立工作树构建 / Python 有限样本 / 第三方审计（尚未完成） |
| 六 开放问题不因月末关闭 | `Research/OpenProblems.md`：P29（区间态 \(L\ge3\)）、P30（lcm、Loewner 序）、P31（相对熵、不等维可达性、\(N\) 参数化子序列版本）保持开放；新增 P32（自然算术网络中增长型信息增益的构造）、P33（Frobenius 放大通道） |

| 月末验收项（审核八） | 状态 |
|---|---|
| 四周审核意见归档 | `Audit/Month07_Week01.md`、`Month07_Week02.md`、`Month07_Week03.md`、`Month07_Week04.md`；计划评审 `Audit/Month07_Plan.md` |
| 29 个模块冻结 | 保持；`scripts/Month07Final.sha256` 由 verify 检查 |
| 月末依赖图 | §5，作为正式工程证据保存（`scripts/Month07DependencyGraph.lean` 输出，`019ea1b` 干净树日志） |
| 三类障碍台账 | §7，分类不变 |
| 第八个月计划 | 未启动；等待月末验收与用户的方向决定（D1、R20） |
| OpenAI 外部成果 | 继续只读对照，外部声称，本项目未复核，不计入本项目成果 |
| RH 证明状态 | **未证明**。本月没有证明 RH、没有证明 Weil 正性，也没有建立算术张量信息增益与 \(\zeta\) 零点之间的联系 |
