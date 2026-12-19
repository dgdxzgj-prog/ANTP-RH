# 第七个月第 3 周周报：信息增益 ΔI、非负性与维数障碍

日期：2026-12-19（**提前启动**；名义周期 2027-06-03 – 06-09）。第 2 周独立审核 A−、通过、不要求返工、允许进入第 3 周（归档 `Audit/Month07_Week02.md`）。  
任务单：`Research/MonthlyPlans/Month07_Week03.md`（版本 1.0）。  
状态：**第 3 周完成，停止，等待独立审核。** 第 4 周未启动。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `a1eae9b38478e2f1134558e96b99163e461bff69`（两个新模块、第 2 周措辞修订、根导入、脚本、任务单、审核归档、实验）；`17bce0b06355e4f27214e9b3831951e3962e3dde`（障碍定理加强为「对充分大的 \(m\)」，代码 tip） |
| CI | `a1eae9b`：[run 50470686252](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50470686252) success；`17bce0b`：[run 50471099344](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50471099344) success。两次 `headSha` 一致；Month 03 / 04 / 05 / 06 / 07 五个验证步骤均 success |
| 验证日志 | `Research/WeeklyReports/Month07/Week03-verify.log`：在 `17bce0b` 的独立 git worktree（Mathlib 包与主仓库共享）上运行 `scripts/verify_month07.sh`，首行为 `commit: 17bce0b…`，退出码 0 |
| 第 2 周文档提交的 CI（补记） | `00c6cbb`，[run 50466784363](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50466784363) success |
| 冻结 | 23 个冻结模块 `sha256sum -c` 通过；第 1 周模块未改（`scripts/Month07Week01.sha256`）；第 2 周两模块在本周措辞修订后登记哈希 `scripts/Month07Week02.sha256`，verify 检查 |
| 公理 | `scripts/Month07Axioms.lean` 153 个声明（第 1 周 57 + 第 2 周 55 + 本周 41）：148 个只依赖标准三项的子集，5 个不依赖任何公理；`Month07AxiomsAll.lean` 扫描五个模块全部 227 个常量（77 + 51 + 28 + 55 + 16），非标准公理 0 |
| 依赖审计 | **本周加强**：闭包现在也遍历定理证明（见 §9.1）。闭包 41996 个常量，禁用项 0；闭包中的 ATNP 模块只有 `DensityMatrix` 与五个第七月模块；正对照在闭包中。新增第 3 周分离检查：两个新模块的闭包中**商映射层常量 0 个**（`quotMap`、`quotMatrix`、`conjReduce`、`onesContract`、`vecContract`），正对照 `ATNP.ptrace`、`ATNP.entropy`、`ATNP.multiInfo`、`Real.concaveOn_negMulLog` 在闭包中 |
| 导入 | `InformationGain` 只导入 `ArithmeticTensorModel`；`InformationLowerBound` 只导入 `InformationGain` 与 `Mathlib.FieldTheory.Finite.Basic`（verify 检查）；两模块源码中 `quotMap|quotMatrix|conjReduce|onesContract|vecContract|relEntropy|klDiv|Matrix.log|CFC.log` 的 grep 为空 |
| Lint | 两个新模块在 `lake build`（Mathlib 风格 linter）下零警告；未用 `native_decide` |

## 2. 第 2 周审核意见的处理

| 意见 | 结果 | 位置 |
|---|---|---|
| 四.1 `conjReduce_eq_ptrace_of_diag` 文档写「States diagonal」 | 模块文档与定理文档改为「matrices diagonal in the second factor」，并写明「any matrix, not necessarily a density matrix」；陈述与证明未改。第 2 周周报 §4 与 `InformationGain.md` §4 同步改写。verify 检查新措辞存在、旧措辞不存在 | `ATNP/Tensor/ArithmeticDivisibility.lean :: conjReduce_eq_ptrace_of_diag` |
| 四.2 Loewner 不等式 \(0\le\frac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) | 继续标为**未形式化**（P30 不变）；本周不引用 | `Research/OpenProblems.md` P30 |
| 七.错误 1：把向量层商映射当作量子通道 | \(\Delta I\) 只用单点部分迹 `siteMarg`（第六月 `ptrace` + `Equiv.piSplitAt`）。源码 grep 与依赖闭包双重检查：新模块不使用商映射层任何常量 | §1 依赖审计 |
| 七.错误 2：未证密度矩阵合法性与定义域就写 \(D(\rho_O\Vert\bigotimes\rho_o)\) | **不定义相对熵**。\(\Delta I\) 只用熵表达式；每个 \(\rho_o\) 的密度矩阵性是定理 `IsDensityMatrix.siteMarg`，是 `multiInfo` 的输入，不是假设 | §3 |
| 七.错误 3：忽略局部维数上界 | P0：\(\Delta I\le\sum_o\log d_o\)、\(e\le\max_o\log d_o\)、有界维数下 \(c\sqrt{\log m}\) 型下界不可能 | §5 |
| 七.最低交付 | 三项全部交付（§5） | `InformationLowerBound.lean` |

## 3. 固定的定义（开始前固定，本周未改）

网络态：有限输出位点集 \(\iota\)（\(=O\)），局部类型 \(\sigma_o\)（有限，\(d_o=|\sigma_o|\)），\(\rho\) 是 \(\bigotimes_o\mathbb C^{\sigma_o}\) 上的矩阵且 `IsDensityMatrix ρ`。

- 单点边缘：\(\rho_o=\operatorname{Tr}_{\ne o}\rho\)，`siteMarg o ρ := ptrace (reindex (siteSplit o) (siteSplit o) ρ)`，`siteSplit o = Equiv.piSplitAt o σ`（\(\prod_j\sigma_j\simeq\sigma_o\times\prod_{j\ne o}\sigma_j\)）。矩阵元 `siteMarg_apply`：\((\rho_o)_{st}=\sum_w\rho_{(s,w),(t,w)}\)。
- \(\Delta I(\rho)=\sum_oS(\rho_o)-S(\rho)\)（`multiInfo h`），\(S\) 为第六月 von Neumann 熵 `entropy`（\(\sum\eta(\lambda_i)\)，\(\eta(x)=-x\log x\)）。
- \(e=\Delta I/|O|\)（`gainRate h`）。Lean 中 \(x/0=0\)，故 \(|O|=0\) 时 \(e=0\)；所有上界对 \(|O|=0\) 也成立，不需要 \(N_{\rm out}>0\) 假设。

**与相对熵的关系（验收 (1)：只用熵表达式并说明）。** 本周不定义 \(D(\cdot\Vert\cdot)\)、不使用矩阵对数。标准事实 \(\Delta I=D(\rho\Vert\bigotimes_o\rho_o)\) 需要：\(\bigotimes_o\rho_o\) 是密度矩阵（由 `IsDensityMatrix.siteMarg` 与第六月 `IsDensityMatrix.kronecker` 可得，但多因子版本未写）、支撑包含 \(\operatorname{supp}\rho\subseteq\operatorname{supp}\bigotimes\rho_o\)、矩阵对数的约定。三者均未形式化，因此**本项目不写这个等式**，列入 P31。\(\Delta I\ge0\) 是直接对熵表达式证明的（§4），不经相对熵。

**与第 1 周 `reducedStateDep` 的关系。** \(\rho_o\) 是 `siteMarg o ρ`（类型 `σ o`），不是 `reducedStateDep {o} ρ`（类型 `∀ i : ↑{o}, σ i`）。二者经 `Equiv.funUnique` 应相同，但**未形式化**（P31）；本周的 GHZ 单点熵因此直接对 `siteMarg` 重新证明（`entropy_siteMarg_ghzVec`），没有借用第 1 周的 `reducedStateDep` 定理。

## 4. \(\Delta I\ge0\)（`InformationGain.lean :: multiInfo_nonneg`）

证明不用矩阵对数、不用相对熵、不用 Klein 不等式，只用三个有限维引理：

1. **Gibbs 不等式**（`sum_negMulLog_le_of_gibbs`）：\(d,r\ge0\)，\(\sum d=1\)，\(\sum r\le1\)，\(d_x>0\Rightarrow r_x>0\)，则 \(\sum_x\eta(d_x)\le-\sum_xd_x\log r_x\)。逐项由 \(\log t\le t-1\)。
2. **Schur 凹性**（`entropy_le_sum_negMulLog_diag`）：对任意酉 \(U\)，\(S(\rho)\le\sum_k\eta\big((U^\dagger\rho U)_{kk}\big)\)。由谱分解 \(\rho=VDV^\dagger\)，\((U^\dagger\rho U)_{kk}=\sum_i|W_{ki}|^2\lambda_i\)（\(W=U^\dagger V\)，`diag_conj_hermitian`）；\(|W_{ki}|^2\) 双随机（`sum_normSq_row`、`sum_normSq_col`），再用 \(\eta\) 的凹性（Mathlib `Real.concaveOn_negMulLog` 与 Jensen `ConcaveOn.le_map_sum`，`sum_negMulLog_le_doublyStochastic`）。
3. **乘积基的边缘**（`siteMarg_conj_prodUnitary`）：\(U=\bigotimes_iV_i\)（`prodUnitary`，酉性 `prodUnitary_mem`）时 \(\operatorname{Tr}_{\ne o}(U^\dagger\rho U)=V_o^\dagger\rho_oV_o\)。关键是 `reindex_prodUnitary`（拆出位点 \(o\)：\(\bigotimes_iV_i=V_o\otimes\bigotimes_{j\ne o}V_j\)）与 `ptrace_conj_kronecker`（\(B\) 酉时 \(\operatorname{Tr}_2((A\otimes B)^\dagger Y(A\otimes B))=A^\dagger(\operatorname{Tr}_2Y)A\)）。

**组装。** 取 \(V_o\) 为 \(\rho_o\) 的特征向量酉阵（`star_eigenvectorUnitary_conj`：\(V_o^\dagger\rho_oV_o=\operatorname{diag}\lambda_o\)），\(d_x=\operatorname{Re}(U^\dagger\rho U)_{xx}\)。则 \(d\ge0\)、\(\sum d=1\)（`re_diag_conj`、`sum_re_diag_conj`），且由 3，\(d\) 在位点 \(o\) 的经典边缘恰为 \(\lambda_o\)。令 \(r_x=\prod_o\lambda_o(x_o)\)：\(\sum r=\prod_o\sum\lambda_o=1\)；\(d_x\le\lambda_o(x_o)\)（边缘求和中的一项）给出支撑条件。于是
\[S(\rho)\overset{2}{\le}\sum_x\eta(d_x)\overset{1}{\le}-\sum_xd_x\log\prod_o\lambda_o(x_o)=\sum_o\Big(-\sum_s\lambda_o(s)\log\lambda_o(s)\Big)=\sum_oS(\rho_o).\]
中间等式对 \(d_x=0\) 与 \(d_x>0\) 分情形（后者所有 \(\lambda_o(x_o)>0\)，`Real.log_prod`），再按位点 \(o\) 换元求和。

## 5. 维数上界与障碍（`InformationLowerBound.lean`，P0）

| 结论 | 声明 |
|---|---|
| \(S(\rho)\le\log d\) | `entropy_le_log_card`（Gibbs，\(r=1/d\)） |
| \(\Delta I\le\sum_o\log d_o\) | `multiInfo_le_sum_log_card`（上式 + `entropy_nonneg`） |
| 局部维数 \(\le D\) 时 \(e\le\log D\) | `gainRate_le_log` |
| \(e\le\max_o\log d_o\) | `gainRate_le_log_max`（\(D=\max_od_o\)，`Finset.sup`） |
| 若 \(E(m)\le\log D\) 对所有 \(m\)，则**不存在** \(c>0,M_0\) 使 \(\forall m\ge M_0\)，\(c\sqrt{\log m}\le E(m)\) | `not_sqrt_log_lower_bound` |
| 网络族 \((\rho_m)\)，局部维数一致 \(\le D\)：不存在 \(c>0,M_0\) 使 \(e(\rho_m)\ge c\sqrt{\log m}\)（\(m\ge M_0\)） | `not_sqrt_log_lower_bound_gainRate` |

障碍定理在 `17bce0b` 中由「对所有 \(m\)」加强为「对充分大的 \(m\)」，前者是后者的推论。证明：取 \(m\ge\max(M_0,e^{(K+1)^2})\)，\(K=\log D/c\)，则 \(c\sqrt{\log m}\ge c(K+1)=\log D+c>\log D\ge E(m)\)。

**解读（障碍，按要求记录）。** 在 \(e=\Delta I/N_{\rm out}\) 这一定义下，\(e\) 被**单个**局部维数的对数控制，与位点数、总维数 \(m\) 无关。研发方案 §4.4 型的下界 \(e\ge c\sqrt{\log m}\) 只可能在局部维数无界的族中成立。上界可达（数值，未形式化）：\(d\times d\) 最大纠缠对 \(\Delta I=2\log d=\sum_o\log d_o\)（`output.txt` §4）。

**主模型的附注（手算，未形式化，P31）。** 主模型 \(d_p=p\le n\)，局部维数无界，上面的族定理不直接适用；但 `gainRate_le_log` 给出 \(e\le\log n\)。而 \(\log m=\log n\#=\vartheta(n)\)，由 Chebyshev 估计，存在常数 \(c_0>0\) 使 \(\vartheta(n)\ge c_0n\)（\(n\ge2\)），故 \(c\sqrt{\log m}\gtrsim c\sqrt{c_0n}\) 终将超过 \(\log n\)。即在主模型中 \(c\sqrt{\log m}\) 型下界**同样不可能**。这需要 \(\vartheta\) 的线性下界，本周未在 Lean 中查找或证明，只作手算记录。

## 6. 实例（验收 (3)(4)）

| 实例 | 结论 | 声明 |
|---|---|---|
| 归一化乘积纯态 \(\bigotimes_o\varphi_o\) | 单点边缘 \(=\lvert\varphi_o\rangle\langle\varphi_o\rvert\)；\(\Delta I=0\) | `siteMarg_pureState_prodVec`、`multiInfo_pureState_prodVec` |
| GHZ（所有 \(a_i>1\)，至少两个位点） | 单点边缘 \(=\frac12(\lvert0\rangle\langle0\rvert+\lvert1\rangle\langle1\rvert)\)，熵 \(\log2\)；\(\Delta I=\lvert O\rvert\log2>0\)；\(e=\log2\) | `siteMarg_pureState_ghzVec`、`entropy_siteMarg_ghzVec`、`multiInfo_ghzVec`、`gainRate_ghzVec` |
| 主模型 GHZ（\(n\ge3\)） | \(e=\log2\)，与 \(m=n\#\) 无关 | `gainRate_ghzVec_primeMod` |

数值（`Research/Experiments/Month07/Week03/output.txt`，标准库 Jacobi 对角化，只作核对）：\(n=3,5,7,11\)（\(m=6,30,210,2310\)）时 \(\Delta I=|O|\log2\)、\(e=0.693147\)；随机混合态在 \(2\times3\times2\)、\(2\times3\times5\) 上 \(0<\Delta I<\sum\log d_o\)；随机酉基下 Schur 不等式成立。

## 7. Frobenius 放大通道（计划 §4 第 3 项）

**记录：没有合格的放大通道。** 在素数位点 \(\mathbb Z/p\) 上，Frobenius \(x\mapsto x^{p^r}\) 是恒等映射（`frobenius_comp_eq`，Mathlib `ZMod.pow_card_pow`），诱导的 \(\mathbb C[\mathbb Z/p]\) 上的重标号也是恒等，不改变任何态与 \(\Delta I\)。在 \(\mathbb Z/q\)（\(q\ne p\) 的其他位点）上，\(x\mapsto x^{p^r}\) 一般不是双射（例如 \(\gcd(p^r,q-1)>1\) 时），不诱导酉，也不是本项目意义下的通道；本周没有构造它。因此 \(m=q^r\) **不进入任何定理**；\(m\) 只作为障碍定理中的抽象参数出现。

## 8. 反例方向（计划 §4）

| 方向 | 结论 | 依据 |
|---|---|---|
| 乘积态 | \(\Delta I=0\)，\(e=0\) | `multiInfo_pureState_prodVec` |
| 低纠缠 | GHZ：\(\Delta I=\lvert O\rvert\log2\)，\(e=\log2\) 与局部维数和 \(m\) 无关 | `gainRate_ghzVec` |
| 特殊维数 | \(d_o=1\) 的位点贡献 \(\log1=0\)；GHZ 定理要求所有 \(a_i>1\)（\(\mathbb Z/1\) 中 \(0=1\)，GHZ 退化） | `multiInfo_le_sum_log_card`；`multiInfo_ghzVec` 的假设 |
| 退化网络 | \(\lvert O\rvert=0\) 时 \(e=0\)（\(x/0=0\)），上界仍成立；单位点 \(\lvert O\rvert=1\)：GHZ 定理不适用（需 \(\ge2\) 个位点），一般地 \(\Delta I\le\log d\) | `gainRate_le_log`（\(h0\) 分支） |
| \(m\) 增长而 \(e\) 不增长 | 主模型 GHZ：\(m=n\#\to\infty\)，\(e\equiv\log2\)；局部维数有界的任意族：\(e\le\log D\) | `gainRate_ghzVec_primeMod`、`not_sqrt_log_lower_bound_gainRate` |

## 9. 工程

1. **依赖审计的缺口与修正。** 本周发现：在 Lean v4.37.0 中 `ConstantInfo.value?` 对定理返回 `none`，所以第 1–2 周的依赖闭包只遍历了类型与定义体，**没有遍历定理证明**（第 1 周 5412、第 2 周 5713 个常量均为此口径）。本周改为对 `.thmInfo` 读取证明体，闭包扩大到 41996 个常量，禁用项仍为 0（第 1–2 周模块的结论因此在更强口径下也成立）。脚本文档已写明这一变更。
2. 第 2 周模块哈希清单 `scripts/Month07Week02.sha256`（在四.1 措辞修订之后登记）。
3. verify 脚本新增：两个新模块的根导入、41 个声明 grep、导入白名单、商映射层 / 相对熵 / 矩阵对数禁用 grep、docstring 边界（「no relative entropy」「not quantum channels」「Obstruction (kept)」「No qualified amplification channel is constructed」）、第 2 周措辞检查、第 3 周闭包分离检查。

## 10. 定义来源清单

| 来源 | 内容 |
|---|---|
| Mathlib | `Real.negMulLog`、`Real.concaveOn_negMulLog`、`ConcaveOn.le_map_sum`、`Real.log_le_sub_one_of_pos`、`Real.log_prod`、`Matrix.IsHermitian.spectral_theorem`、`eigenvectorUnitary`、`eigenvalues`、`trace_eq_sum_eigenvalues`、`Matrix.unitaryGroup`、`Equiv.piSplitAt`、`Fintype.prod_sum`、`Fintype.prod_eq_mul_prod_subtype_ne`、`ZMod.pow_card_pow` |
| 第六月 | `ptrace`、`IsDensityMatrix.ptrace`、`entropy`、`entropy_nonneg`、`entropy_pureState`、`entropy_diagonal`、`pureState` |
| 第 1 周 | `prodVec`、`dotProduct_prodVec_self`、`ghzVec`、`dotProduct_ghzVec`、`invSqrtTwo`、`pi_zero_ne_one`、`zmod_zero_ne_one`、`primeMod` |
| 本周新增 | `siteSplit`、`siteMarg`、`prodUnitary`、`multiInfo`、`gainRate` 及 §4–§7 的全部定理 |

## 11. 正确性审查（逐条；`#print axioms` 不代替此项）

每条回答五问：定义与数学对象一致吗？假设是否过强？结论是否被定义直接假定？是否只是重述标准定理？是否有隐含类型转换错误？

1. **`sum_negMulLog_le_of_gibbs`。** 一致（经典 Gibbs）。假设 \(\sum r\le1\) 比通常的 \(=1\) 弱（更一般）；支撑条件必要（否则右端 \(\log0=0\) 的 Lean 约定会使不等式失效）。结论由逐项 \(\log t\le t-1\) 推出，不被定义假定。标准定理，Check 级。实数，无类型转换。
2. **`sum_negMulLog_le_doublyStochastic`。** 一致（双随机混合不减 \(\sum\eta\)）。行和、列和为 1 都用到（行和用于 Jensen 的权重和，列和用于左端重排）。标准，Check 级。
3. **`diag_conj_hermitian` / `entropy_le_sum_negMulLog_diag`。** 一致：谱定理来自 Mathlib（`spectral_theorem` 的 `conjStarAlgAut` 形式展开为 \(VDV^\dagger\)），不是假设。\(U\) 为任意酉阵。取实部不丢信息：`diag_conj_hermitian` 把对角元写成实数 \(\sum|W_{ki}|^2\lambda_i\) 的复数像。标准定理（Schur 凹性 / 测量增加熵），首次在本项目形式化，Check 级但承重。
4. **`ptrace_conj_kronecker`。** 一致：只要求第二因子 \(B\) 酉，\(A\) 任意。证明逐元素展开，用 \(\sum_wB^*_{uw}B_{vw}=\delta_{uv}\)。标准（部分迹的局部酉协变性），Check 级。
5. **`siteSplit` / `siteMarg` / `siteMarg_apply` / `IsDensityMatrix.siteMarg`。** 一致：\(\rho_o=\operatorname{Tr}_{\ne o}\rho\)，Mathlib `Equiv.piSplitAt` 给出拆分，`siteSplit_symm_self`、`siteSplit_symm_ne` 确认坐标对应（不是假定）。密度矩阵性是定理（与第 1 周 `IsDensityMatrix.reducedStateDep` 同路线）。与 `reducedStateDep {o}` 的对应未形式化（§3，P31）。
6. **`prodUnitary` / `prodUnitary_mem` / `reindex_prodUnitary` / `siteMarg_conj_prodUnitary`。** `prodUnitary V x y = ∏ i, V i (x i) (y i)` 正是 \(\bigotimes_iV_i\) 的矩阵元。酉性由 `Fintype.prod_sum` 与逐因子酉性证明。`siteMarg_conj_prodUnitary` 只假设每个 \(V_i\) 酉。无隐藏假设。
7. **`multiInfo`。** 定义只含熵：\(\sum_oS(\rho_o)-S(\rho)\)。参数 `h : IsDensityMatrix ρ` 是命题，值与证明无关（`entropy_congr`）。**不**定义成非负量，**不**通过相对熵定义；名称不蕴含任何性质。
8. **`multiInfo_nonneg`。** 唯一假设：\(\rho\) 是密度矩阵。证明见 §4，结论不被定义假定（\(\Delta I\) 是差值，非负性需要 Schur + Gibbs + 乘积基边缘计算）。数学上是标准的多体次可加性（\(n\) 方的 \(S(\rho)\le\sum_oS(\rho_o)\)），不在 Mathlib；本项目首次形式化，是本周的主要实质内容。类型：\(d_x\) 取实部，\(\lambda_o\) 是 Mathlib 实特征值，无复数–实数混淆。
9. **`siteMarg_pureState_prodVec` / `multiInfo_pureState_prodVec`。** 假设逐位点归一（与第 1 周相同，强于整体归一，P29 已登记）。结论 \(\Delta I=0\) 由两个纯态熵为 0 得到，不被定义假定。
10. **`ghzVec_split` / `siteMarg_pureState_ghzVec` / `entropy_siteMarg_ghzVec` / `multiInfo_ghzVec` / `gainRate_ghzVec` / `gainRate_ghzVec_primeMod`。** 假设：所有 \(a_i>1\)（保证每个位点上 \(0\ne1\)）、至少两个位点（保证 \(o\) 之外的配置空间中 \(0\ne1\)）。二者都必要：单位点时 GHZ 是单点纯叠加，边缘纯、\(\Delta I=0\)。全局纯态熵 0 由 `dotProduct_ghzVec` 与 `entropy_pureState` 得到。主模型实例的 \(\ge2\) 个位点由素数 2、3 给出。Check 级，但给出了验收 (4) 的严格正实例。
11. **`entropy_le_log_card` / `multiInfo_le_sum_log_card` / `gainRate_le_log` / `gainRate_le_log_max`。** 一致。`entropy_le_log_card` 对空类型的情形用 \(\sum\lambda=1\) 推出矛盾（空类型不可能有密度矩阵），无额外假设。`gainRate_le_log` 对 \(d_o=0\) 的位点（不可能出现在密度矩阵中，但陈述不排除）用 \(\log0=0\) 处理。\(|O|=0\) 用 \(x/0=0\)（§3 说明）。`gainRate_le_log_max` 中 \(\max\) 是自然数 `Finset.sup` 再取 \(\log\)，等于 \(\max_o\log d_o\)（\(\log\) 在 \(\mathbb N\) 上单调，\(\log0=\log1=0\)）。标准，Check 级；但这是审核要求的 P0 交付。
12. **`not_sqrt_log_lower_bound` / `not_sqrt_log_lower_bound_gainRate`。** 抽象版只用实分析。族版本的参数 \(m\) 是族的索引，族中每个网络的位点数、局部类型都可以随 \(m\) 变化，只要求局部维数一致 \(\le D\)。族版本中 \(m\) 只是族的索引；把 \(m\) 取为网络的模或总维数是其特例，所以定理覆盖这些解释。结论是「不存在 \(c>0\) 与 \(M_0\)」，否定的是终极下界。
13. **`frobenius_comp_eq`。** 一致：Mathlib `ZMod.pow_card_pow`。只陈述素数位点上的恒等性；不陈述任何放大，也不陈述 \(q\ne p\) 位点上的行为（§7 文字说明，未形式化）。

结论：没有发现定义与数学对象不一致、结论被定义假定或类型转换错误。实质性新内容：\(\Delta I\ge0\)（多体次可加性，Schur 凹性 + Gibbs 的无矩阵对数证明），以及审核要求的维数上界与 \(\sqrt{\log m}\) 障碍。其余为标准事实或实例的有限维形式化，按 Check 级计。

## 12. 与任务单的差异

1. 计划「与相对熵一致」：选择「只用熵表达式并说明」（§3），未形式化相对熵，记入 P31。
2. 「至少再一个非平凡有限维信息性质」：Schur 凹性 `entropy_le_sum_negMulLog_diag`（任意正交基下对角 Shannon 熵 \(\ge\) von Neumann 熵）与局部酉协变 `ptrace_conj_kronecker`。
3. 障碍定理加强为终极形式（`17bce0b`）。
4. 依赖审计口径加强（§9.1），任务单未预见。
5. 数值核对：`Research/Experiments/Month07/Week03/multi_info_check.py` 与 `output.txt`（标准库，只作核对，不作证据）。

## 13. 没有做、也不声称的内容

- 没有相对熵、矩阵对数、Klein 不等式；不写 \(\Delta I=D(\rho\Vert\bigotimes_o\rho_o)\)。
- 没有强次可加性、没有多体互信息的单调性（在部分迹下）；没有 \(\Delta I\) 在量子通道下的数据处理不等式。
- \(\rho_o\) 与 `reducedStateDep {o}` 的对应、主模型中 \(c\sqrt{\log m}\) 下界不可能（需 Chebyshev 下界）、上界可达性：均未形式化（P31）。
- Loewner 不等式 \(0\le\frac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) 仍未形式化（P30）。
- 没有合格的放大通道；\(m=q^r\) 不进入任何定理。
- 不涉及 \(\zeta\)、Euler 因子、零点、无限张量积或极限；不声称 RH、Weil 正性、显式公式或「谱 = 零点」，也不声称 Spec(H) 含 \(\zeta\) 零点信息。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- `openai/math`：外部声称，本项目未复核；不复制、不导入。其 gain 是几何张量泛函，不是本项目的 von Neumann 熵量 \(\Delta I\)；二者之间的映射不预先假定，本周的障碍定理只针对本项目的 \(e=\Delta I/N_{\rm out}\)。

## 14. 自评

**A−（待独立审核）。** 审核要求的三项最低交付全部完成（\(\Delta I\ge0\)、\(\Delta I\le\sum\log d_o\)、\(e\le\max\log d_o\) 及终极形式的 \(\sqrt{\log m}\) 障碍），乘积态 \(\Delta I=0\) 与 GHZ \(\Delta I=|O|\log2>0\) 两个验收实例完成；零 `sorry`、零非标准公理、零 lint 警告；依赖审计发现并修正了一个口径缺口。不评 A 的原因：相对熵一致性只作说明未形式化；\(\rho_o\) 与第 1 周 `reducedStateDep` 的对应未形式化；主模型中的障碍只是手算；放大通道为否定记录。

## 15. 台账

`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` 已更新（含第 2 周审核结论与第 2 周文档提交 `00c6cbb` 的 CI run 50466784363）。`Research/InformationGain.md` 已更新（\(\Delta I\)、维数障碍两行与 §5 本周事实）。`Research/OpenProblems.md` 新增 P31。

## 16. 下一步

**停止，等待第 3 周独立审核。** 第 4 周（审计、冻结清单）在审核通过并获批准后再启动。
