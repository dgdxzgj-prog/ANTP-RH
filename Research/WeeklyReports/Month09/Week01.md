# 第九个月第 1 周周报：有限域 Frobenius 与数域中的共轭类

**日期。** 实际执行 2026-12-20；名义周期 2027-07-19 至 07-25（提前执行）。Git 提交时间为实际执行时间。

用户批准计划 [`Month09.md`](../../MonthlyPlans/Month09.md) 并启动第 1 周；同日按用户意见把主线 B、C 的逐周任务写入计划 V1.1（§7.1–§7.3）。任务单：[`Month09_Week01.md`](../../MonthlyPlans/Month09_Week01.md)。状态：**待审核**。

29 + 4 个冻结模块（`scripts/Month07Final.sha256`、`scripts/Month08Final.sha256`）未动。外部材料只读使用 `openai/math @ d8a83e9`，不复制、不导入；外部数学结论一律为「外部声称，本项目未复核」，机械核对的事实另行标注。

## 1. 交付

| 任务 | 交付 | 内容 |
|---|---|---|
| W09-01 前置 | 任务单 §1 | 外部版本比较（C1）；Mathlib 声明编译核对（C3、C4）；从已证障碍 `frobenius_comp_eq` 出发的对象清单（C7） |
| W09-02 – W09-05 | `ATNP/NumberTheory/FrobeniusStructure.lean`（348 行，33 个命名声明） | 有限域、\(\mathbb Z/p^r\)、数环、辅助素数，见 §2 |
| 数学文档 | [`Research/Definitions/Month09/Frobenius.md`](../../Definitions/Month09/Frobenius.md) | 定义与约定、三类有限环的对照、四类信息表、对关键问题的回答、P52–P54 |
| P50 | [`GainComparison.md`](../../External/OpenAIMath/GainComparison.md) §4.2 | 定义与量词部分关闭（§4） |
| P42 | [`PrimeExcess.md`](../../External/OpenAIMath/PrimeExcess.md) §3.9 | 部分改写，未关闭（§4） |
| 主线 B | [`TrackB-Week01.md`](TrackB-Week01.md) | 现有 Weil 模块盘点；两个结构性观察；P55 |
| 主线 C | [`TrackC-Week01.md`](TrackC-Week01.md) | 现有算子盘点；验收问题 1、2 |
| 工程 | `scripts/verify_month09.sh`、`Month09Axioms.lean`、`Month09AxiomsAll.lean`、`Month09DependencyAudit.lean`；CI 新增 Month 09 步骤；`ATNP.lean` 导入与文档段 | §5 |
| 台账 | `Research/OpenProblems.md`（P50 更新，P52–P55 新增）；`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` | — |

## 2. 本项目证明的内容

以下都在 `ATNP/NumberTheory/FrobeniusStructure.lean` 中；Mathlib 已有的结论（有限域 Frobenius 的阶、Galois 群循环、`isConj_arithFrobAt` 等）只引用，不算本项目成果。

| 对象 | 声明 | 内容 |
|---|---|---|
| 有限域 \(\#K=p^n\) | `pow_pow_eq_self_iff_gcd` | \(x^{p^d}=x\iff x^{p^{\gcd(d,n)}}=x\) |
| | `minimalPeriod_pow_dvd` | 轨道长度整除 \(n\) |
| | `card_fixed_pow_le`、`card_fixed_pow_pow_le` | 有限整环中 \(x\mapsto x^m\)（\(m>1\)）至多 \(m\) 个不动点；\(F_p^{\,d}\) 至多 \(p^{\gcd(d,n)}\) 个 |
| | `exists_pow_ne_self` | \(n\ge2\) ⇒ Frobenius 非恒等 |
| | `galoisField_two_two_minimalPeriod` | \(\mathbb F_4\) 中存在长度 2 的轨道（非平凡实例） |
| \(\mathbb Z/p^r\)，\(r\ge2\) | `zmod_pow_not_injective`、`zmod_not_ringHom_pow` | \(x\mapsto x^p\) 不是单射，也不是环同态 |
| | `zmod_pow_pow_eq`、`zmod_pow_iterate_succ` | \(x^{p^r}=x^{p^{r-1}}\)：迭代在第 \(r-1\) 步稳定 |
| | `zmod_teichmuller_fixed`、`zmod_teichmuller_of_fixed`、`zmod_eq_zero_of_pow_eq_self`、`zmod_pow_pred_eq_one` | \(x^{p^{r-1}}\) 是不动点；不动的非单位只有 0，不动的单位满足 \(x^{p-1}=1\) |
| | `zmod9_*`、`zmod27_*`（5 条，`decide`） | \(\mathbb Z/9\)：\(\mathrm{Fix}(x^3)=\mathrm{Im}(x^3)=\{0,1,8\}\)；\(\mathbb Z/27\)：\(\#\mathrm{Im}(x^3)=7\)，\(\mathrm{Im}(x^9)=\mathrm{Fix}(x^3)=\{0,1,26\}\) |
| 数环 | `isArithFrobAt_id_iff` | 恒等映射是 \(Q\) 处的算术 Frobenius ⇔ \(\#(S/Q)=\#(R/(Q\cap R))\)，即剩余次数为 1 |
| | `frobClass`、`frobClass_eq` | Frobenius 共轭类只依赖下方素理想（Mathlib `isConj_arithFrobAt` 的重述，不算成果） |
| 辅助素数 | `AuxPrimeCond`、`.coprime`、`.not_dvd`、`exists_auxPrimes` | 条件「素、\(>B\)、\(\equiv1\pmod N\)」是独立 `Prop`；与 \(N\) 互素；不整除任何 \(0<D\le B\)；\(N\ne0\) 时可取任意多个互不相同的满足者（经 `Nat.exists_prime_gt_modEq_one`，不经 L 级数） |

## 3. 对本周关键问题的回答

问题：Frobenius 的局部作用能否产生可累计的算术多重性？

- **前半（本周已证）。** Frobenius 产生四类可验证的局部结构：恒等（\(\mathbb Z/p\)；剩余次数 1 的素理想）、置换（\(\mathbb F_{p^n}\)，周期 \(n\)）、非平凡轨道（\(\mathbb F_4\)；剩余次数 \(\ge2\)）、收缩（\(\mathbb Z/p^r\)，第 \(r-1\) 步后只剩 Teichmüller 代表元）。
- **后半（不预设，本周的判断）。** 四类结构都**不是**可累计的多重性：置换是周期的，轨道长度与个数有界，\(\mathbb Z/p^r\) 上的迭代丢失信息。唯一随迭代单调增长的是同余精度（\(p\)-进赋值），它属于第 2 周的整除权重。
- **本周最重要的限制。** 本层无条件可得的辅助素数是 \(p\equiv1\pmod N\)，而这正是 \(\mathrm{Frob}_p\) 在 \(\mathbb Q(\zeta_N)\) 中为恒等的条件（标准事实，未形式化，P53）。要得到 Frobenius 非平凡的辅助素数，需要 Dirichlet 或 Chebotarev（P54），按计划只能在条件化或桥接层使用。
- 费马小定理是「恒等」一类的特例，不是 Frobenius 放大。本周没有张量、增益或放大。

## 4. 并行支线

**P50（定义与量词部分关闭，本项目机械核对）。** 外部 `Admissible` 不要求 \(n\ge1\) 或配置集非空，也不排除 \(y\equiv0\) 等退化配置；但 `ArithmeticBound` 与 `UnboundedGain` 的量词都带 `[Nonempty E]`、`[NeZero n]`。`center` 只在点集为空时取约定值 0。剩余部分（`cost` 何时为 \(\bot\)、退化配置能否作下界见证）属于外部价格理论与构造，并入 P47、P49。

**P42（部分改写，未关闭）。** 本项目机械核对（读证明文本）：外部 `Primes/Theorem.lean :: primeTarget` 从 \(\neg\)`CriticalLine`（对一切数域）出发，取某个违反临界线的数域 \(k\) 的正规闭包 \(K\subset\mathbb C\)，在 \(K\) 上产生超额；RH 只在 `Main.lean` 最后一步取 \(\mathbb Q\) 实例。所以外部路线**从不需要**「\(K=\mathbb Q\) 时 `primeWeight = dLog`」。若 \([K:\mathbb Q]=1\)，按定义手写展开得到 `mass 1 p = 1`，从而 `primeWeight 1 p = dLog p`；这一步是外部声明已读加手写展开，没有 Lean 核对，也不是独立数学验证。剩余部分是 H1(\(\mathbb Q\)) 本身。附带发现：外部的符号选取用到 \(\zeta\) 在 \((\tfrac12,1)\) 无实零点，对应 P45。

**P46（未开始）。** 计划排在第 1、2 周；本周时间用在主线 A 与 P50、P42，`RoundStatement` 的条件与证明审查延到第 2 周。P51 按计划第 2 周评估。

**主线 B（Weil 正性）。** 盘点 10 个 `ATNP/Weil/*` 模块。两个结构性观察：(1) 零点侧二次型在 RH 下每项为 \(m_\rho|G(\rho)|^2\ge0\)，所以从零点侧出发的正性依赖 RH；不依赖 RH 的受限正性只能在显式公式右侧证明，而两侧相等是未证的 `ExplicitFormulaStatement`（P6）。(2) Weil 二次型需要乘法卷积 \(g*\tilde g\)，本项目没有（P55），是第 2 周的前置。候选受限族：支撑比 \(b/a<2\) 时素数项消失；文献（Yoshida 1992）陈述未核对，且这一族不含素数信息。`RestrictedGram.lean` 未创建。

**主线 C（阿代尔算子与谱理论）。** 盘点算子：唯一的无界自伴算子是 \(\ell^2(\mathbb N_{>0})\) 上的 \(H=\log n\)（定义域稠密、自伴、预解式紧）；平移、伸缩生成元只证了对称。\(H\) 的特征值是素数对数的非负整组合，素数信息是构造时输入的，不满足计划的重启条件第一条。素数散射继续暂停。\(Z(\beta)=\mathrm{tr}\,e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。

## 5. 工程与审计

| 检查 | 结果 |
|---|---|
| `lake build` | 成功；新模块在风格 linter 下零警告（`lake env lean` 亦零警告） |
| 导入 | 恰好 4 个 Mathlib 模块；不导入其他 `ATNP` 模块 |
| 公理 | 33 条 `#print axioms`；模块全部 54 个常量只依赖 `propext`、`Classical.choice`、`Quot.sound` |
| 三层依赖（`scripts/Month09DependencyAudit.lean`） | 文件导入层、声明调用层、证明依赖层的禁用项（ζ / L 级数常量与相应 Mathlib 模块、任何其他 `ATNP` 模块）均为 0；正向对照 6 个 Mathlib 引理均在闭包中 |
| 冻结清单 | `Month07Final.sha256`（29 个）、`Month08Final.sha256`（4 个）校验通过 |
| 旧月份 | `verify_month03.sh` 至 `verify_month08.sh` 在新根导入下全部 exit 0 |
| `verify_month09.sh` | exit 0 |
| CI | 代码提交 `95f59f5`：[run 50576011916](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50576011916) success（含 Month 03–09 七个 verify 步骤） |
| 独立 worktree | 在 `95f59f5` 的独立 git worktree 上 `lake build` 后运行 `verify_month09.sh`，exit 0；日志 [`Week01-verify.log`](Week01-verify.log)（首行 `commit: 95f59f5…`） |

## 6. 第 1 周验收（计划 §2.4）

| 验收项 | 结果 |
|---|---|
| 有限域 Frobenius 至少一组非平凡定理（不止 Mathlib 转述） | 达到：gcd 约化、不动点上界、轨道长度整除 \(n\)。等号 \(p^{\gcd(d,n)}\) 未证（P52） |
| 有限域与 \(\mathbb Z/p^r\) 的差异以 Lean 反例或定理给出 | 达到：非单射、非环同态、第 \(r-1\) 步稳定；\(\mathbb Z/9\)、\(\mathbb Z/27\) 实例 |
| 数域 Frobenius 共轭类有条件完整的陈述 | 部分：一般数环中「恒等 ⇔ 剩余次数 1」与共轭类陈述完整；计划提到的分圆域实例（\(\mathrm{Frob}_p\leftrightarrow p\bmod N\)）未做（P53）；「Frobenius 的阶等于剩余次数」只在 \(f=1\) 一端证明 |
| 辅助素数条件是独立命题 | 达到：`AuxPrimeCond`；只覆盖 \(\equiv1\) 同余类，其他同余类条件化（P54） |
| 至少一个非平凡有限域实例 | 达到：\(\mathbb F_4\) |
| 不把费马小定理写成 Frobenius 放大 | 达到（`Frobenius.md` §7） |

月度验收表的对应：M09-01、M09-02 本周有证据；M09-05 只有辅助素数条件，数字位与退化反例在第 3 周；M09-08 中 P50 部分关闭、P42 部分改写、P46 与 P51 未开始；M09-09 本周完成（构建、公理、三层依赖、冻结清单、CI；月末冻结清单待第 4 周）；M09-10、M09-11 各有第 1 份周报。**Gate C 本周不判定**：本周没有任何「局部整除 ⇒ 张量测量」的结果。

## 7. 没有做、也不声称的内容

- 不声称 Frobenius 产生了可累计的多重性；本周的判断恰好相反。
- 不声称分圆域中 Frobenius 与 \(p\bmod N\) 的对应已形式化；不声称存在 Frobenius 非平凡的无条件辅助素数。
- 外部 `primeWeight` 与 `dLog` 在 \(\mathbb Q\) 上的等式只是手写展开，不是 Lean 核对。外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假定任何映射。
- 不声称 RH、Weil 正性、显式公式或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
- 审计边界：审核者没有重跑 Lean；本周的编译、公理与依赖结论来自本机与 CI。

## 8. 自评

**A−（待用户审核）。**

做得好的方面：形式化范围在任务单中先固定，Mathlib 已有内容只引用；\(\mathbb Z/p^r\) 的差异给出定理而不只是实例；对关键问题给出否定方向的判断并写明理由；P42 找到外部路线不在 \(\mathbb Q\) 上实例化这一机械事实。

不足：有限域不动点只有上界；分圆域实例未做，数域部分偏抽象；P46 未开始；主线 B、C 只是盘点。

## 9. 下一步

**停止，等待用户审核。** 审核通过后写第 2 周任务单（Artin–Hasse 系数与 Dwork 局部整除；P46 的 `RoundStatement` 审查；P51 评估；主线 B 的乘法卷积 P55；主线 C 的对称 / 自伴区分），再启动第 2 周。
