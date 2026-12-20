# 第八个月第 4 周周报：抽象算术增益与矛盾定理

**日期。**

- 实际执行日期：2026-12-19。
- 原计划周期：2027-07-10 至 2027-07-18（第八个月 2027-06-19 至 2027-07-18）。
- 本周属提前启动。Git 提交时间为实际执行时间，不代表计划周期。

依据：第 3 周独立审核 B+、有条件通过（[`Audit/Month08_Week03.md`](../../../Audit/Month08_Week03.md)）；用户指示「请根据审核意见并结合第八个月的计划开展第四周的研究」。  
任务单：[`Research/MonthlyPlans/Month08_Week04.md`](../../MonthlyPlans/Month08_Week04.md)。数学材料：[`Research/External/OpenAIMath/GainComparison.md`](../../External/OpenAIMath/GainComparison.md)；第 3 周材料的修订见 [`PrimeExcess.md`](../../External/OpenAIMath/PrimeExcess.md) §2.4–§3.7。月末审计：[`Audit/Month08.md`](../../../Audit/Month08.md)。  
状态：**最终验收 A−，修改后通过，已归档**（复审 2026-12-20，[`Audit/Month08_Week04.md`](../../../Audit/Month08_Week04.md) §八）。首轮审核 B+ 有条件通过（不接受当时的自评 A−）；必修修改于 2026-12-20 完成（§14），复审确认块引理 3.3、命题 E′、命题 S 的手写证明通过（E′、S 条件化）。第八个月月末归档见 §15。

**结论一句话。** 本周建立了抽象增益接口和带量词结构的矛盾定理，并用具体实例检查了每个量词条件的必要性；本项目**没有**任何具体的增益上界或下界，素数超额到增益上界的桥梁没有建立。Gate D 的具体部分「未到达」。

## 1. 交付

| 任务 | 交付 |
|---|---|
| 审核归档 | [`Audit/Month08_Week03.md`](../../../Audit/Month08_Week03.md)；第 3 周周报状态行已更新 |
| 审核八.1–八.4（第 3 周遗留） | `PrimeExcess.md` 第 4 周修订：引理 3.3（块引理）、命题 E′、命题 S、§2.5 两路线分离、§3.7 撤回记录 |
| W08-13 / 14 / 16 数学材料 | [`GainComparison.md`](../../External/OpenAIMath/GainComparison.md) |
| W08-15 Lean | `ATNP/Tensor/ArithmeticGain.lean`、`ATNP/Tensor/GainContradiction.lean`（根导入 `ATNP.lean` 已加，并补了文档段落） |
| W08-16 数值检查（可选） | `Research/Experiments/Month08/Week04/block_lemma_check.py`、`block_lemma_check.log` |
| 工程 | `scripts/verify_month08.sh`、`Month08Axioms.lean`、`Month08AxiomsAll.lean`、`Month08DependencyAudit.lean`（增益层审计，ATNP 模块白名单）；哈希清单 `scripts/Month08Week03.sha256`、月末冻结清单 `scripts/Month08Final.sha256`；独立 worktree 日志 `Week04-verify.log` |
| 台账 | `Research/OpenProblems.md` P42–P46 更新，新增 P47–P50；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` |

## 2. 第 3 周审核必查清单的落实

| 审核要求 | 落实 | 状态 |
|---|---|---|
| 八.1 修正正密度证明：固定 \(T\)、变化 \(u\)，做不到则降低命题 E 的强度 | 做到了，但换了论证：不再用单变量正密度引理，而用块引理 3.3（两两不同的 \((\lambda_j,\gamma_j)\)、\(\gamma_j>0\)；对一切振幅比例与相位一致；紧性论证）。命题 E′：固定 \(T\) 时，\([0,\delta T]\) 中每个长度 \(L_1\) 的块都含一个长度 \(\ell\) 的超额区间 | 手写证明，提交时待审核，**后经复审通过**（§15）；条件化于 H1(\(\mathbb Q\)) |
| 八.2 参数量词：\(\delta\)、\(E^*\)、\(\eta\) 与 \(0<\delta<(E^*+1/2)/5\) | 量词次序 \(\delta\to c\to S\to(L_1,\tau,\ell)\to(b_E,A)\to T_0\)。指数改用 \(E_0=E_c(\rho_0)\)，约束 \(E_0>-\tfrac12+5\delta\)（即审核给出的 \(\delta<(E_0+1/2)/5\)）；没有尾部，所以不再需要 \(\eta\) | 同上 |
| 八.3 正则区间族：区间数、长度、`Smoothed` 条件；不得提前声称已复现 `Selects` | 命题 S：区间数在 \(\frac{\log m}{2JL_1}\) 与 \(\frac{\log m}{JL_1}\) 之间，每段对数长度 \(\ell\)，\(c_H=\min(\ell,\frac1{2JL_1},JL_1)\)。只得到 `Selects` 的**结论形状**；到 `BandExcess` 还需外部 `RoundStatement` | 同上；**不声称已复现** |
| 八.4 Landau 与 Gaussian 两条路线分开 | `PrimeExcess.md` §2.5：Landau 路线只给频繁振荡（文献，未核对，P41）；Gaussian 路线条件化于 H1(\(\mathbb Q\))（P42） | 完成 |
| 八.5 命题 E 暂不接入 Lean | 本周 Lean 只有张量层抽象接口。依赖审计确认两个新模块的三层闭包都不含数论层、ζ 或 L 级数 | 完成（§5） |
| 四：以抽象接口与矛盾逻辑为主，不把命题 E 当作具体算术下界 | 命题 E′、S 不作为任何上界或下界的输入（`GainComparison.md` §4 第 14 项） | 完成 |
| 四：桥梁不成立时调整路线 | `GainComparison.md` §6 与月末审计 D8-C 给出判断 | 见 §3.4 |

## 3. 主要结论

### 3.1 增益对象（W08-13）

外部增益 \(G=(J(T^+)-H(T)-B)/n\) 的各分量（本项目机械核对，第 1 周）：

- \(T\) 是数域 \(K\) 上的标签张量视图；\(T^+\) 加入低位剩余拷贝与最终拷贝，取值在 \(\mathbb F_q\) 上；
- \(H\)、\(J\) 是由结构体字段刻画的冷价格；`center` 把零张量的价格 \(\bot\) 记为 0；
- \(B\) 是低信号成本；\(n\) 是输出通道数。

本项目只保留算术形状：`normalizedGain`、`configGain`，见 `GainComparison.md` §1.3。外部增益与第七个月的 \(\Delta I\) 不是同一对象：后者恒非负且受维数障碍约束，前者可为负、无维数障碍。

### 3.2 上下界接口与量词（W08-14）

\[
\textbf{上界：}\ \exists x\,\forall c\,\exists B\,\forall^F s,\ E(s)\Rightarrow\forall y\in\mathrm{adm},\ G\le B;\qquad
\textbf{下界：}\ \forall x\,\exists c\,\forall R\,\forall^F s\,\exists y\in\mathrm{adm},\ R\le G.
\]

抽象证明的每一步都对应外部 `critical_line_of_comparison` 的第 5–8 步（`GainComparison.md` §3.2）。两个界的假设清单见同文 §2.2：

- 上界需要超额、Galois 数域与定性 Chebotarev，还需要局部域信息（乘积公式、约化、Dwork 数据）；
- 下界不使用超额，只要求 \(q\ge10^6\)；
- 两侧是否需要张量独立性，本项目未读。

### 3.3 条件审查（W08-16）

`GainComparison.md` §4 共 14 项。要点：

- \(G\) 可以为负，比较定理不需要符号。
- \(n=0\) 时 Lean 约定 \(G=0\)。外部 `Admissible` 是否蕴含 \(n\ge1\)、是否排除退化配置，**未核对**（P50）。
- 三种量词弱化下，三个假设可以同时成立，矛盾消失（Lean 实例）：交换 \(c\) 与 \(R\)、下界只频繁成立、上下界用不同的可容许集。
- 下界的定义不含超额参数，句法上不能暗用目标结论。
- 不用超额的上界与下界不相容。所以任何具体上界都必须真正用到超额。
- 没有超额时两个界可以同时成立，所以假设不空洞。

块引理的数值检查：去掉 \(\gamma_j>0\) 或「两两不同」都有显式反例；\(\gamma\) 相近时短区间上出现负值，说明 \(L_1\) 必须足够长。抽样不构成证明（`GainComparison.md` §4.1）。

### 3.4 桥梁评估

要把抽象定理变成具体矛盾，需要四个输入：

1. 具体价格对；
2. 由超额推出的上界（桥梁）；
3. 构造下界；
4. 频繁超额。

本项目前三项都没有，第 4 项只有条件化结果。桥梁依赖的局部域工具（乘积公式、Dwork 斜率、约化）属于第九个月 Gate C 的范围，本月没有开始。本周的判断是：在出现新的具体数学输入之前，不再扩大增益层的形式化代码（`GainComparison.md` §6）。

## 4. Lean 结果

两个新模块都属于张量层，零警告；没有 `axiom`、`sorry`、`native_decide`、`structure`、`class`。

- `ATNP/Tensor/ArithmeticGain.lean` 只导入 Mathlib（`Order.Field.Basic`、`Real.Basic`、`Tactic.Linarith`、`Tactic.Ring`），9 个声明；
- `ATNP/Tensor/GainContradiction.lean` 只导入 `ATNP.Tensor.ArithmeticGain` 与 Mathlib（`Group.Nat.Even`、`Archimedean.Real.Basic`、`Filter.AtTopBot.Basic`），16 个声明。

| 任务单 §3 必做 | 声明 | 状态 |
|---|---|---|
| 1. 逐点矛盾 | `gain_contradiction_pointwise` | Lean 已证 |
| 2. 量词版本 | `UpperBound`、`LowerBound`、`eventually_not_excess`、`gain_contradiction`；`UpperBound.of_forall` | Lean 已证 |
| 3. `configGain` 上的版本 | `gain_contradiction_configGain` | Lean 已证 |
| 4. 条件审查实例 | `swappedLower_consistent`、`frequentLower_consistent`、`separateAdmissible_consistent`、`not_unconditionalUpper_and_lower`、`upper_lower_consistent_without_excess` | Lean 已证 |
| 5. 归一化性质 | `normalizedGain_zero_outputs`、`normalizedGain_le_iff`、`le_normalizedGain_iff`、`normalizedGain_neg_iff`、`normalizedGain_anti_charge`、`normalizedGain_shift`、`normalizedGain_smul` | Lean 已证 |

**这些定理只涉及逻辑结构。** 它们是后续证明的接口，不是研究创新点，也不是任何具体增益的界。

## 5. 依赖层次

`scripts/Month08DependencyAudit.lean` 对每个模块分别报告三层（数字来自本地运行）：

| 层 | `ArithmeticGain` | `GainContradiction` |
|---|---|---|
| 文件导入层 | 2642 个模块；白名单外的 `ATNP` 模块 0；L 级数 / ζ 模块 0（禁止）；白名单内导入：无 | 2694 个模块；白名单外的 `ATNP` 模块 0；L 级数 / ζ 模块 0（禁止）；白名单内导入：`ATNP.Tensor.ArithmeticGain` |
| 声明调用层（只沿类型与定义体） | 闭包 989；禁用 0 | 闭包 1181；禁用 0 |
| 证明依赖层（再沿定理证明） | 闭包 7380；禁用 0 | 闭包 8699；禁用 0 |
| 证明依赖层中的 `ATNP` 模块 | 只有本模块 | 本模块与 `ArithmeticGain` |
| 正向对照（证明依赖层） | `div_le_iff₀`、`le_div_iff₀`、`div_lt_iff₀`，均在 | `Filter.Eventually.frequently`、`Filter.frequently_atTop`、`exists_nat_ge`、`ATNP.normalizedGain`，均在 |

禁用项：ζ / L 级数（名称与 Mathlib 模块），以及白名单外的一切 `ATNP` 模块（含数论层 `PrimeExcess`）。三层是三个不同的闭包，文件导入层的闭包不称为证明闭包。第 2、3 周的张量层与数论层审计照常运行，结果不变。

## 6. 状态等级

外部状态三级保持分开：

- **外部声明已读**：外部 `ArithmeticBound`、`GainLowerBound` 的证明、价格公理、`Admissible` 的含义；
- **本项目机械核对**：外部 `gain` 的定义与归一化、比较定理的步骤与量词次序（第 1 周完成，本周引用，无新增）；
- **独立数学验证**：本周只有 Lean 抽象定理，而且它们只涉及逻辑结构。引理 3.3 与命题 E′、S 是手写证明（复审通过，见 §15），不是 Lean 定理；E′、S 条件化于 H1(\(\mathbb Q\))。

## 7. 验收（任务单 §4、计划 §5.3）

| 验收项 | 结果 |
|---|---|
| 明确的增益定义或有边界的抽象接口 | 完成（§3.1；`GainComparison.md` §1） |
| 上下界的独立假设列表 | 完成（`GainComparison.md` §2.2） |
| Lean 抽象矛盾定理 | 完成（§4） |
| 反例与边界条件检查 | 完成（`GainComparison.md` §4，14 项；Lean 实例 5 个；数值检查 1 项） |
| 第八个月阶段评估 | [`Audit/Month08.md`](../../../Audit/Month08.md) |
| 具体算术上界或下界 | **未完成**；Gate D 标「未到达」 |
| `lake build` 通过；新模块零警告 | 完成（本地）。构建警告全部来自冻结模块 `ATNP/Physics/ArithmeticHamiltonian.lean`；verify 脚本对两个新模块逐个编译，有任何输出即失败 |
| 冻结与哈希 | 29 个冻结模块、第 2 周与第 3 周模块哈希一致；月末清单 `scripts/Month08Final.sha256`（4 个模块） |
| 新声明只依赖标准三公理 | `Month08Axioms.lean` 111 个声明（第 2 周 71 + 第 3 周 15 + 第 4 周 25）；`Month08AxiomsAll.lean` 四个模块 139 个常量，非标准公理 0 |
| 增益层闭包无 ζ、L 级数与其他层模块 | 三层均为 0（§5） |
| Lean 中没有具体增益的界 | 是：没有任何价格、张量或超额的具体定义 |
| verify 脚本在独立 worktree 上首行为 `commit: <sha>` | 完成：`Week04-verify.log` 首行 `commit: 53837f9…`，exit 0 |
| CI 成功 | [run 50508440339](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50508440339) success |
| 历史验证脚本（第三至八个月）仍通过 | 本地全部 exit 0 |

## 8. 审计边界

前几周的审核者说明，他们核对的是公开周报、Lean 文件与验证日志，没有独立运行本项目的 Lean 构建、SHA256 检查或依赖闭包脚本。因此本周报中的「构建成功」「公理只含标准三项」「CI success」都是**本项目自己的工程证据**（本地运行、独立 worktree 日志、GitHub Actions 记录），不是审核者亲自重跑的结果。

## 9. 没有做的内容

- 具体价格对、具体上界（桥梁）、构造下界（P47–P49）；外部 `Admissible` 的 \(n\ge1\) 与退化配置约定（P50）。
- 引理 3.2、3.3 与命题 E′、S 的 Lean 化（P44）；H1(\(\mathbb Q\))（P42）；`RoundStatement`（P46）。
- 价格公理的形式化；tag 测试的数学意义（P36）。
- 第 2 周遗留 P37–P40。

## 10. 提交与 CI

- 代码提交 `53837f9`；CI [run 50508440339](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50508440339) success（`headSha` 一致，第三至八个月六个验证步骤均 success）。
- 独立 worktree（检出 `53837f9`，重建 ATNP）运行 `scripts/verify_month08.sh`，exit 0；日志 [`Week04-verify.log`](Week04-verify.log)，首行 `commit: 53837f941d9c16df469b6442cab9cd4d778b51da`。
- 历史验证脚本 `verify_month03.sh`–`verify_month08.sh` 在本地全部 exit 0。
- 本节补记为只改文档的后续提交。

## 11. 不声称

- 不声称本项目证明了任何具体增益上界或下界，也不声称复现了外部 `ArithmeticBound`、`GainLowerBound` 或 `critical_line_of_comparison`。抽象矛盾不能代替具体矛盾。
- 不声称命题 E′、命题 S 或引理 3.3 已经通过审核，也不把它们用作增益的输入；不声称已复现外部 `Selects`。
- 外部结论一律为「外部声称，本项目未复核」。外部 gain 是几何张量价格之差，不是 von Neumann 熵；与第七个月的 \(\Delta I\)、\(e\)、第 2 周的展平秩之间不假定任何映射。
- 不声称 RH、Weil 正性、显式公式或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**

## 12. 自评

**审核结论 B+，有条件通过（审核不接受自评 A−）。** 原自评 A−，保留如下供对照。

做得好的方面：

- 第 3 周审核指出的量词缺口在数学上给出了修正：块引理对固定 \(T\) 一致，并且去掉了 H2 与尾部估计；
- 抽象接口与外部比较定理逐步对应；每个量词条件都有 Lean 实例说明其必要性；
- 「下界不得使用超额」「上界必须使用超额」都从陈述层面机械地体现；
- 对桥梁的判断写明了，没有继续堆积形式化模块。

不足：

- 具体上下界完全没有，Gate D 只能「未到达」；
- 引理 3.3、命题 E′、S 是新的手写证明，提交时未经审核（后经修订与复审通过），常数不有效；
- 外部 `Admissible` 的若干约定未核对（P50）；
- 数值检查只是抽样，不是证明。

## 13. 下一步（原文，审核前）

**停止，等待用户审核本周报、`GainComparison.md`、`PrimeExcess.md` 修订与月末审计。** 第九个月是否启动、方向如何，由用户决定。

仍待用户决定的事项：

- 计划 §〇 C5：开放问题是否单列 `UnresolvedProblems.md`（本周续编 P47–P50）；
- 第七个月月末最终验收；
- R20；
- 第九个月（D8-A/B/C 的建议见月末审计 §6）。

## 14. 审核后修订（2026-12-20）

依据第 4 周审核（[`Audit/Month08_Week04.md`](../../../Audit/Month08_Week04.md)）的修改清单。只改文档，Lean 模块与哈希清单不变。

| 要求 | 落实 |
|---|---|
| 必修：块引理第 4 步 | `PrimeExcess.md` §3.3：\(\ell=\min(\tau/\Lambda,L_1/2)\)，陈述改为 \(\ell\in(0,L_1/2]\)；按最大值点 \(v^*\le L_1/2\) 或 \(>L_1/2\) 分两种情形取闭区间，核对端点；补导数界推导 |
| 必修：重新检查 | 块引理四步自查表；命题 E′ 只用到 \(I\subset[0,L_1]\)、\(|I|=\ell\)，结论不变；命题 S 十项复查，结论不变（个数下界的门槛 \(b\ge e^{L_1}\) 即够） |
| 必修：审核状态 | `OpenProblems.md`、`Audit/Month08.md`、本周报、台账 |
| 建议：形式化或独立审计 | 未做 Lean（不扩张形式化代码）；以逐步自查代替，不等于独立审计（P44） |
| 建议：有效常数 | 单项情形给出显式 \(L_1,\tau,\ell\)；\(n\ge2\) 未做（P51）；写明非有效性的影响 |
| 建议：H1(\(\mathbb Q\))、`RoundStatement` | `PrimeExcess.md` §3.8：外部都有证明项，目录文本扫描干净，本项目**未复核**；`RoundStatement` 的权重前提正是本项目 Lean 已证的权重界 |

**状态等级（修订后）。** 引理 3.3 与命题 E′、S 仍是手写证明：审核为「有条件通过」的初步审核，不是独立形式化或完整的独立验证。H1(\(\mathbb Q\))、`RoundStatement` 仍只到「外部声明已读 + 本项目机械核对（证明项存在、文本扫描）」。

**下一步（复审前原文）。** 停止，等待复审修改后的块引理、命题 E′、命题 S。复审后作第八个月最终归档。按审核意见，第九个月不启动；是否启动、方向如何，由用户决定。

## 15. 复审与月末归档（2026-12-20）

复审结论：**A−，修改后通过**（[`Audit/Month08_Week04.md`](../../../Audit/Month08_Week04.md) §八）。

| 项目 | 复审结果 |
|---|---|
| 增益抽象定义、抽象矛盾定理、Lean 形式化 | 通过 |
| 块引理 3.3 | 通过（四步均复查；第 4 步修订正确） |
| 命题 E′、命题 S | 手写证明通过，**条件化**于 H1(\(\mathbb Q\)) |
| H1(\(\mathbb Q\))、`RoundStatement` | 证据分级合理，**尚未独立验证** |
| 工程审计 | 有证据支持，通过（审核者未重跑） |
| RH 实质性证明 | 尚未实现 |

当前的逻辑关系：H1(\(\mathbb Q\)) ⇒ E′ ⇒ S；在外部 `RoundStatement` 下 S ⇒ `BandExcess`；从 `BandExcess` 到频繁超额尚未完成。

月末归档保留四个未解决问题：P42（H1(\(\mathbb Q\))，尤其是权重实例化）、P46（`RoundStatement`）、P50（外部 `Admissible` 的 \(n\ge1\) 与退化配置）、P51（块引理的有效常数）。其中 P42、P46 是素数超额路线的关键。月末归档见 [`Audit/Month08.md`](../../../Audit/Month08.md) §12。

**停止。** 第九个月是否启动、何时启动，由用户决定。复审建议第九个月以 P42、P46 与具体算术增益桥梁为主要对象，不再扩张没有具体算术内容的抽象形式化层。

黎曼猜想未由本项目证明。

