# 第七个月第 4 周周报：主模型障碍、整合、冻结与月末审计

日期：2026-12-19（**提前启动**；名义周期 2027-06-10 – 06-18）。第 3 周独立复核 A−、通过、允许启动第 4 周；复核意见先归档（`Audit/Month07_Week03.md`）再启动。  
任务单：`Research/MonthlyPlans/Month07_Week04.md`（版本 1.0）。月末审计：`Audit/Month07.md`。  
状态：第 4 周独立审核 **A−，通过**，允许进入月末最终验收（归档 `Audit/Month07_Week04.md`；注意事项五.1–五.3 已在文档中处理，见 `Audit/Month07.md` §13）。**等待月末最终验收。** 第八个月未启动。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `019ea1b186d6b4b35f936a1a1289c1da58c58bfc`（新模块 `MainModelObstruction.lean`、`InformationLowerBound.lean` 文档措辞修订、根导入、第 3 周与月末哈希清单、依赖图脚本、verify / axioms / 依赖审计扩充、第 3 周复核归档、任务单、独立反例搜索） |
| CI | [run 50475246940](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50475246940) success，`headSha` 一致；Month 03 / 04 / 05 / 06 / 07 五个验证步骤均 success |
| 验证日志 | `Research/WeeklyReports/Month07/Week04-verify.log`：在 `019ea1b` 的独立 git worktree（Mathlib 包以符号链接共享）上运行 `scripts/verify_month07.sh`，首行 `commit: 019ea1b…`，退出码 0 |
| 第 3 周文档提交的 CI（补记） | `67f733a`，[run 50471703878](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50471703878) success |
| 冻结 | 23 个历史模块 `sha256sum -c` 通过；第 1、2 周模块未改；第 3 周两模块在本周文档修订后登记 `scripts/Month07Week03.sha256`；月末总清单 `scripts/Month07Final.sha256`（29 个模块）verify 检查（前 23 行与 `Month07Frozen.sha256` 一致） |
| 公理 | `scripts/Month07Axioms.lean` 157 个声明（本周新增 4）：152 个只依赖标准三项的子集，5 个不依赖任何公理；`Month07AxiomsAll.lean` 六个模块 231 个常量，非标准公理 0 |
| 依赖审计 | 闭包（含定理证明）42836 个常量，禁用项 0（Chebyshev 导入后仍无 `zeta` / L 级数常量与 `NumberTheory.LSeries` 模块）；ATNP 模块白名单外 0；本周正对照 `Chebyshev.theta_ge`、`Chebyshev.theta_eq_log_primorial`、`ATNP.gainRate_le_log` 在 `not_sqrt_log_lower_bound_primeMod` 的闭包中 |
| 依赖图 | `scripts/Month07DependencyGraph.lean`：18 个主定理的第七月依赖（含证明），输出归档于 `Audit/Month07.md` §5 |
| Lint | 新模块零警告；未用 `native_decide` |

## 2. 第 3 周复核意见的处理

| 意见 | 结果 | 位置 |
|---|---|---|
| 二 学术性质 | 统一写作「标准定理（多体次可加性）的**本项目首次形式化**」，不称「首次证明」 | 本周报、`Audit/Month07.md`、`Research/InformationGain.md` |
| 三 空集表述 | `InformationLowerBound.lean` 模块文档第 3 项改为：对任意 \(O\)，\(e\le\log(\sup_od_o)\)，自然数 `Finset.sup` 在空集上为 0；\(O\ne\varnothing\) 时即 \(e\le\max_{o\in O}\log d_o\)。只改文档，陈述与证明未改；修订后哈希写入 `scripts/Month07Week03.sha256`；verify 检查新措辞 | `ATNP/Tensor/InformationLowerBound.lean :: gainRate_le_log_max` |
| 四 主模型 Chebyshev 障碍（手算） | **已形式化**（§3），P31 中该条关闭 | `ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod` |
| 十.1 复核与冻结 | 23 个历史模块重新核验；第 3 周模块入清单；月末总清单 29 个；全部新定理的依赖闭包与依赖图 | §1；`Audit/Month07.md` §2、§5 |
| 十.2 障碍台账三分 | 完成；主模型障碍由 (b) 移入 (a) | `Audit/Month07.md` §7 |
| 十.3 第八个月方向 | 只给建议，不启动 | `Audit/Month07.md` §10 |

## 3. 主模型障碍（`ATNP/Tensor/MainModelObstruction.lean`，新）

导入：`InformationLowerBound`、`Mathlib.NumberTheory.Chebyshev`、`Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics`。不新增定义。

| 声明 | 陈述 |
|---|---|
| `eventually_log_le_mul_sqrt` | 对任意 \(\varepsilon>0\)，充分大的 \(n\in\mathbb N\) 满足 \(\log n\le\varepsilon\sqrt n\) |
| `eventually_theta_ge` | 充分大的 \(n\) 满足 \(\vartheta(n)\ge\tfrac{\log2}{2}n\) |
| `gainRate_le_log_primeMod` | 主模型上任意密度矩阵 \(\rho\)：\(e(\rho)\le\log n\) |
| `not_sqrt_log_lower_bound_primeMod` | 对主模型上的任意密度矩阵族 \(\rho_n\)，**不存在** \(c>0,N_0\) 使 \(n\ge N_0\) 时 \(c\sqrt{\log n\#}\le e(\rho_n)\) |

**证明路线。**

1. `eventually_log_le_mul_sqrt`：Mathlib `isLittleO_log_rpow_atTop`（\(\log x=o(x^{1/2})\)）取 `.bound ε`，经 `tendsto_natCast_atTop_atTop` 拉回到 \(\mathbb N\)，去掉范数（\(n\ge1\) 时两边非负），`Real.sqrt_eq_rpow`。
2. `eventually_theta_ge`：Mathlib `Chebyshev.theta_ge`：\(n\log2-\log(n+1)-2\sqrt n\log n\le\vartheta(n)\)。对 \(n\ge2\)，\(\log(n+1)\le2\log n\)；由第 1 条取 \(\varepsilon=\log2/8\)，\(4\sqrt n\log n\le\tfrac{\log2}{2}n\)；合起来 \(\log(n+1)+2\sqrt n\log n\le4\sqrt n\log n\le\tfrac{\log2}{2}n\)（用 \(\sqrt n\ge1\)），`nlinarith` 收尾。
3. `gainRate_le_log_primeMod`：第 3 周 `gainRate_le_log` 取 \(D=n\)，每个位点 \(\lvert\mathbb Z/p\rvert=p\le n\)（`Nat.mem_primesLE`）。
4. `not_sqrt_log_lower_bound_primeMod`：设有 \(c,N_0\)。取 \(\varepsilon=c\sqrt{\log2/2}/2\)，由 1、2 与 \(n\ge\max(N_0,2)\) 三个终极性质的合取得到一个 \(n\)。\(\vartheta(n)=\log n\#\)（`Chebyshev.theta_eq_log_primorial`，`Nat.floor_natCast`），故 \(c\sqrt{\log n\#}\ge c\sqrt{\log2/2}\sqrt n=2\varepsilon\sqrt n\ge2\log n\)；与 \(e\le\log n\)、\(\log n>0\) 矛盾。

**来源与原创性边界（第 4 周审核五.2）。** 对外表述为「基于 Mathlib 的 Chebyshev 初等估计得到的主模型障碍形式化」。本项目完成的是对标准估计的调用、误差项吸收、与 `primorial` 及第 3 周上界的组合、最终定理的形式化；Chebyshev 线性下界本身不是原创。

**不经 L 级数。** `Chebyshev.theta_ge` 是 Mathlib 的初等 Chebyshev 估计（`Mathlib/NumberTheory/Chebyshev.lean`：\(\psi(n)=\log\operatorname{lcm}(1,\dots,n)\ge n\log2-\log(n+1)\)，再减去 \(\psi-\vartheta\le2\sqrt n\log n\)），该文件不直接导入 `LSeries`；依赖审计实测闭包中 `zeta` / L 级数常量为 0。Mathlib 的 `WeakPNT` 等 L 级数路线**未使用**。

## 4. 正确性审查（新定理；`#print axioms` 不代替此项）

五问：定义与数学对象一致吗？假设是否过强？结论是否被定义直接假定？是否只是重述标准定理？是否有隐含类型转换错误？

1. **`eventually_log_le_mul_sqrt`。** 一致（\(\log n=o(\sqrt n)\) 的 \(\varepsilon\) 形式）。唯一假设 \(\varepsilon>0\)，必要。结论来自 Mathlib 的小 o 定理，不被定义假定。标准事实，Check 级。类型：\(n\) 是自然数、经 `Nat.cast` 进入实数；\(\sqrt{}\) 是 `Real.sqrt`，与 `rpow (1/2)` 的转换由 `Real.sqrt_eq_rpow` 显式完成；范数去除用了 \(n\ge1\)（`eventually_ge_atTop 1`），没有隐藏的 \(n=0\) 情形。
2. **`eventually_theta_ge`。** 一致：\(\vartheta(n)=\sum_{p\le n}\log p\) 是 Mathlib `Chebyshev.theta`，实参为 `(n : ℝ)`。常数 \(\log2/2\) 不是最优（实际 \(\vartheta(n)\sim n\)），够用即可。标准定理（Chebyshev 下界）的推论；Mathlib 给出带误差项的显式形式，本条只做吸收误差项的初等计算。Check 级。类型：`Chebyshev.theta` 的参数是实数，\(\vartheta(n)\) 对实参取 \(\lfloor x\rfloor\)，此处实参就是整数 \(n\)。
3. **`gainRate_le_log_primeMod`。** 一致：主模型局部维数 \(p\le n\)。无额外假设；\(n<2\) 时位点集为空，\(e=0\le\log n\)（\(\log0=\log1=0\)）也被同一证明覆盖。第 3 周定理的特例，Check 级。
4. **`not_sqrt_log_lower_bound_primeMod`。** 一致：族 \(\rho_n\) 是**任意**的（只要求每个 \(\rho_n\) 是主模型 \(n\) 上的密度矩阵），否定的是终极下界 \(\exists c>0,\exists N_0,\forall n\ge N_0\)，与第 3 周终极形式一致；\(m=n\#\) 通过 `primorial n` 写入陈述（`card_siteIdx_primeMod`：总维数确为 \(n\#\)）。结论不被定义假定：需要 \(e\le\log n\) 与 \(\vartheta\) 线性下界两个独立输入。数学上是「\(\log n\ll\sqrt{\vartheta(n)}\)」的直接推论，算术内容全在 Mathlib 的 Chebyshev 估计中，**按 Check 级计**；其价值在于把第 3 周复核指出的手算项 (b) 变成已形式化的障碍 (a)。类型：`primorial n` 是自然数，`Real.log` 作用于其实数像；`Chebyshev.theta_eq_log_primorial` 给出 \(\vartheta(x)=\log(\lfloor x\rfloor\#)\)，`Nat.floor_natCast` 消去取整。

结论：没有发现定义与数学对象不一致、假设过强、结论被定义假定或类型转换错误。

## 5. 整合与冻结（W4-T3、W4-T4、W4-T5）

见 `Audit/Month07.md` §2、§5。本周 verify 新增：第 3 周哈希清单、月末总清单（29 行、前 23 行与历史清单一致、`sha256sum -c`）、新模块的声明 grep（4 条）、导入白名单（3 个）、无定义 grep、禁用 / 结构 / 边界 / 商映射层 grep 覆盖新模块、文档措辞（「the supremum」「Obstruction (kept)」「does not use L-series」）、逐模块编译、全常量扫描、第 4 周依赖正对照、依赖图（`graph roots: [1-9]`）。

工程注记：Lean 输出会把长列表折行，第 4 周正对照的 grep 先用 `tr` 拼平再匹配；`MainModelObstruction` 文档中的边界句被重新折行以便 grep 命中，月末清单哈希随之更新。

## 6. 独立反例搜索（W4-T6）

`Research/Experiments/Month07/Week04/independent_search.py` + `output.txt`（标准库；按数学陈述重写，不复用前三周脚本与 Lean 代码；同一开发者编写，不是第三方复核；数值不是证据）。覆盖四周全部主定理，**反例 0**。这是有限样本辅助检查，不能证明对所有维数、所有态成立；与 Lean kernel 检查、独立工作树构建、第三方审计（尚未完成）分列，不合并为「独立验证通过」（`Audit/Month07.md` §2.1）。结果表见 `Audit/Month07.md` §6。

本周数值新发现：\(e\le\max_o\log d_o\) 在不等维体系中不紧（纯态爬山：\(2\times3\) 只到 \(\log2\)，\(2\times2\times3\) 约 \(0.828<\log3\)），等维时逼近 \(\log D\)。记入 P31 的可达性条目；不影响障碍定理。

主模型数值：\(2\le n\le2\times10^5\) 内 \(\vartheta(n)\ge n\log2/2\) 全部成立；\(c\sqrt{\log n\#}\) 首次超过 \(\log n\) 的 \(n\)：\(c=0.3\) 时 439，\(c=0.1\) 时 8263，\(c=0.03\) 时 159911。这只说明定理中「充分大」的量级，不是定理的一部分。

## 7. 计划 §4 逐条对照（W4-T7）

见 `Audit/Month07.md` §4。不完全表达的条目：第 1 周「加性 / 序数据一般给出纠缠态」只有 \(L=2\)（P29）；第 2 周 lcm 关系与 Loewner 序只有手算（P30）；第 3 周相对熵形式（按「只用熵」分支处理，P31）、\(S\le\log\operatorname{rank}\) 候选、张量幂不变性未做。

## 8. 没有做、也不声称的内容

- 没有任何信息增益下界；两条障碍只针对本项目的 \(e=\Delta I/N_{\rm out}\)。
- 不使用 Mathlib 的 L 级数 / `WeakPNT` 路线；不涉及 \(\zeta\)、Euler 因子、零点、无限张量积或态的极限。
- 不新增信息增益定义，不修改 \(\Delta I\)、\(e\)；不形式化相对熵、强次可加性、数据处理不等式；不构造放大通道。
- 不启动第八个月。
- 不声称 RH、Weil 正性、显式公式或「谱 = 零点」，也不声称 Spec(H) 含 \(\zeta\) 零点信息。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- `openai/math`：外部声称，本项目未复核；不复制、不导入。其 gain 是几何张量泛函，不是 von Neumann 熵；二者之间的映射不预先假定。

## 9. 自评

第 4 周：**A−（独立审核 A−，通过）**。复核要求的四项（归档、空集措辞、冻结与依赖闭包、障碍台账）全部完成，主模型障碍由手算变为已形式化（不经 L 级数）；整合检查、依赖图、独立反例搜索、逐条对照完成。新定理数学上都是标准事实的推论（Check 级），不以数量提高等级。

月末：见 `Audit/Month07.md` §11，自评 **A−**。

## 10. 台账

`PROJECT_STATUS.md`（第 3 周审核 A−、文档 CI 50471703878；第 4 周条目）、`RESEARCH_LOG.md`、`process.md` 已更新；`Research/InformationGain.md` 更新为 Week 04 版本（维数障碍行、空集措辞、§6 本周事实）；`Research/OpenProblems.md` P31 更新（主模型障碍关闭、可达性数值观察）。

## 11. 下一步

**停止，等待第 4 周独立审核与第七个月月末验收。** 第八个月在验收通过、用户决定 D1（及是否实施 R20）后再计划。
