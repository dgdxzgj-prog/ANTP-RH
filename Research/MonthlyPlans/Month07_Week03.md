# ATNP-RH 第七个月第 3 周任务单：信息增益、非负性与维数障碍

版本 1.0 · 2026年12月19日（第 2 周独立复核 A−、通过、允许启动第 3 周；复核归档 `Audit/Month07_Week02.md`；**提前启动** 2026-12-19）  
周期：2027-06-03 – 06-09（名义）  
依据：[`第七个月开发计划.md`](../../第七个月开发计划.md)（版本 1.1）§4 第 3 周；`Audit/Month07_Week02.md` 第四、七节。  
状态：执行中；完成后写周报 `Research/WeeklyReports/Month07/Week03.md`，**停止，等待独立审核**。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。不修改 23 个冻结模块；第 1 周模块不改；第 2 周模块只改 docstring（复核四.1），改后哈希写入 manifest。

## 0. 复核意见的处理

| 复核条目 | 处理 |
|---|---|
| 四.1 `conjReduce_eq_ptrace_of_diag` 文档「States diagonal」不准确 | 改为「matrices diagonal in the second factor」（模块文档与定理文档）；不改陈述与证明。第 2 周周报同步措辞 |
| 四.2 Loewner 不等式继续标未形式化 | 保持开放（`Research/OpenProblems.md` P30），本周不做 |
| 七.1 不把商映射当量子通道 | 本周所有约化一律用部分迹（`ptrace`，经 `Equiv.piSplitAt` 重排）；`quotMap` / `conjReduce` 不出现在信息增益模块中（verify grep） |
| 七.2 不在未证合法性 / 定义域时写相对熵 | **本周不定义相对熵**。\(\Delta I\) 只用熵表达式定义（§1）；非负性用不经矩阵对数的直接证明（§2 W3-T3）。「\(\Delta I=D(\rho\|\bigotimes\rho_o)\)」只作为文献等式记录，不作为定理 |
| 七.3 不忽略局部维数上界 | 维数障碍为 P0（W3-T5、W3-T6），先于任何下界尝试 |
| 七 建议交付 \(\Delta I\ge0\)、\(\Delta I\le\sum\log d_o\)、\(e\le\max\log d_o\) | 均列为 P0 |

## 1. 定义（**本节在写代码前固定，本周及以后不改**）

- **网络态 \(T\)**：有限位点集 \(O\)（输出位点，类型 `ι`，`Fintype`、`DecidableEq`），局部指标类型 \(\pi_o\)（有限），以及 \(\bigotimes_o\ell^2(\pi_o)\) 上的密度矩阵 \(\rho_O\)（`IsDensityMatrix`：半正定、迹 1）。第 1–2 周模型中的 \(T\)：取一个态 \(\rho\) 与输出集 \(O\subseteq\iota\)，\(\rho_O=\)`reducedStateDep O ρ`（第 1 周已证为密度矩阵），位点类型为 \(\uparrow O\)。
- **单点约化态** \(\rho_o=\operatorname{Tr}_{O\setminus o}\rho_O\)：用 Mathlib `Equiv.piSplitAt o π`（\(\prod_j\pi_j\simeq\pi_o\times\prod_{j\ne o}\pi_j\)）重排后取第六月 `ptrace`。记 `siteMarg o ρ`。
- **熵** \(S\)：第六月 `entropy`（\(\sum_i\eta(\lambda_i)\)，自然对数）。
- **信息增益**
  \[\Delta I(T)=\sum_{o\in O}S(\rho_o)-S(\rho_O)\]
  （多体互信息 / total correlation）。**只用熵表达式定义，不引入相对熵。**
- **增益率** \(e(T)=\Delta I(T)/N_{\rm out}\)，\(N_{\rm out}=|O|\)；\(N_{\rm out}=0\) 时按 Lean 的实数除法为 0（定理中凡用到 \(e\) 的上界都显式假设 \(N_{\rm out}>0\) 或单独说明）。
- **局部维数** \(d_o=|\pi_o|\)（指标基数；向量空间维数相同，见第 2 周 `finrank_siteIdx`）。

不使用：商映射 \(r_{a\leftarrow b}\)、共轭约化 `conjReduce`（第 2 周已证不保迹）。

## 2. 任务

| 编号 | 内容 | Lean 声明（名称以实现为准） | 优先级 |
|---|---|---|---|
| W3-T1 | 经典 Gibbs 不等式：\(d,r\ge0\)，\(\sum d=1\)，\(\sum r\le1\)，\(d_x>0\Rightarrow r_x>0\) 时 \(\sum\eta(d_x)\le-\sum d_x\log r_x\) | `sum_negMulLog_le_of_gibbs` | P0 |
| W3-T2 | 熵上界 \(S(\rho)\le\log d\)（由 W3-T1 取 \(r=1/d\)） | `entropy_le_log_card` | P0 |
| W3-T3 | \(\Delta I\ge0\)：(a) 任意正交基下 \(S(\rho)\le H(\mathrm{diag})\)（双随机矩阵 + `negMulLog` 凹性，Jensen）；(b) 乘积基 \(\bigotimes_oV_o\)（\(V_o\) 为 \(\rho_o\) 的本征基）下对角分布的单点边缘 = \(\rho_o\) 的本征值；(c) W3-T1 取 \(r_x=\prod_o\lambda_o(x_o)\)。支持条件以经典形式出现：\(d_x>0\Rightarrow r_x>0\)，并加以证明 | `entropy_le_sum_negMulLog_diag`、`prodUnitary`、`siteMarg`、`multiInfo_nonneg` | P0 |
| W3-T4 | 乘积纯态 \(\Delta I=0\)；GHZ（所有位点模 \(>1\)、至少两个位点）\(\Delta I=|O|\log2>0\)，\(e=\log2\)；主模型 \(n\ge3\) | `multiInfo_pureState_prodVec`、`multiInfo_ghz`、`gainRate_ghz_primeMod` | P0 |
| W3-T5 | 维数上界：\(\Delta I\le\sum_o\log d_o\)；\(d_o\le D\Rightarrow e(T)\le\log D\) | `multiInfo_le_sum_log_card`、`gainRate_le_log` | P0 |
| W3-T6 | 维数障碍：若一族 \(T_m\) 局部维数统一 \(\le D\)，则不存在 \(c>0\) 使对所有 \(m\) 有 \(e(T_m)\ge c\sqrt{\log m}\) | `not_sqrt_log_lower_bound` | P0 |
| W3-T7 | Frobenius 放大通道（评审一.4）：给出构造或记录「没有合格的放大通道」。检查：\(\mathbb Z/p\) 上 \(x\mapsto x^{p^r}\) 是恒等，诱导的基映射是恒等，不改变任何 \(\Delta I\) | `frobenius_vec_eq` | P1 |
| W3-T8 | 第 2 周 docstring 修正；工程（根导入、verify、axioms、依赖审计、导入白名单、禁止 `quotMap`/`conjReduce` 进入新模块、第 1–2 周模块哈希）；CI；干净工作树日志 | — | P0 |
| W3-T9 | 文档：周报（逐条正确性审查、反例方向表、Frobenius 记录）；`Research/InformationGain.md` 第 6、7 行；数值核对 `Research/Experiments/Month07/Week03/`；台账 | — | P1 |

## 3. 验收

- \(\Delta I\) 与相对熵：本周**不引入**相对熵，按计划允许的「只用熵表达式并说明」处理。
- \(\Delta I\ge0\) 有完整 Lean 证明，不凭名称认定。
- 乘积态 \(\Delta I=0\)；至少一个纠缠态 \(\Delta I>0\) 的严格实例。
- 维数上界与障碍定理成立；障碍的陈述明确依赖「局部维数统一有界」，不外推到维数增长的模型。
- 反例方向（乘积态、低纠缠、特殊维数、网络退化、\(m\) 增大 \(e\) 不增长）逐项有定理或说明。
- 周报逐条正确性审查（`#print axioms` 不代替）。

## 4. 风险

- 依赖类型下的 `piSplitAt` 重排与乘积展开：通过「\(e(e^{-1}p)=p\)」取分量，避免依赖类型的 `cast`。
- 若 W3-T3 在本周无法完成，\(\Delta I\ge0\) 降为开放，不以假设代替；维数上界不依赖它（只用 \(S\ge0\) 与 \(S\le\log d\)）。
- \(\rho_o\) 与第 1 周 `reducedStateDep {o}` 的指标类型不同（\(\pi_o\) 对 \(\{o\}\to\cdots\)），二者经 `Equiv.funUnique` 对应；本周不形式化这一对应，周报说明。
