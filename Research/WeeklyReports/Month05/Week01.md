# 第五个月第 1 周周报：Bost–Connes 算术骨架

日期：2026-12-18（**提前启动**；计划周期 2027-03-21 – 03-27）。用户同意计划 1.1 后启动。  
任务单：`Research/MonthlyPlans/Month05_Week01.md`（版本 1.1）。  
状态：**独立审核评 A−（数学 A−，工程 A），通过。** 审核意见 P1（`heckeProj` 只是代数幂等元；有限支撑保范 ≠ \(\ell^2\) 酉性）、P2（连续性）在第 2 周处理，见 `Week02.md` §2。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `0d9c4b7196e3124d5ba375172f77990ce9c7ae99` |
| CI | run 50269240964，success，headSha `0d9c4b7…` 一致；Month 03 / 04 / 05 三个验证步骤均 success |
| 干净工作树日志 | `Research/WeeklyReports/Month05/Week01-verify.log`，首行 `commit: 0d9c4b7…` |
| 公理 | `scripts/Month05Axioms.lean`：51 个定理，均只依赖 `propext`、`Classical.choice`、`Quot.sound`；`scripts/Month05AxiomsAll.lean`：`ATNP.Physics.BostConnes` 全部 102 个常量，非标准公理 0 |
| `sorry` / `axiom` | 无（`verify_month05.sh` 检查） |
| \(\zeta\) | `BostConnes.lean` 不引用 `riemannZeta` / `LSeries`（脚本检查） |

## 2. 任务完成情况

| 编号 | 内容 | 结果（`文件路径 :: 声明名`，文件均为 `ATNP/Physics/BostConnes.lean`） |
|---|---|---|
| W1-T0 | 复核调研 | 完成：`scripts/Month05MathlibSurvey.lean` 新增 21 个 `#check`（本周实际用到的 Mathlib 名称），纳入 `verify_month05.sh` |
| W1-T1 | \(\mathbb N^\times\) 作用 | 完成：`ratCircleAction`（`ℕ+ →* AddMonoid.End RatCircle`）、`ratCircleAction_apply`、Check `ratCircleAction_one` |
| W1-T2 | \(\#\{s:ns=0\}=n\) | 完成：`natCard_torsion`、`ncard_torsion`；途经 `torsion_eq_zmultiples`、`addOrderOf_torsionGen`。**按 TauCeti `TauCeti/Algebra/AddCircle.lean :: AddCircle.natCard_torsionBy` 的路线，不计为非平凡原创定理** |
| W1-T3 | **非平凡定理 1**：\(\#\{s:ns=r\}=n\) | 完成：`exists_nsmul_eq`（满射）、`ncard_fiber`（纤维 = 挠子群的平移） |
| W1-T4 | \(\pi_n^2=\pi_n\) | 完成：`heckeSum`、`heckeProj`、`heckeSum_mul_self`、`heckeProj_mul_self`、`single_mul_heckeProj`；Check `heckeProj_one`（\(\pi_1=1\)） |
| W1-T5 | **非平凡定理 2**：\(\pi_m\pi_n=\pi_{\mathrm{lcm}(m,n)}\) | 完成：`heckeProj_mul`。证明：`exists_add_of_mem_torsion_lcm`（Bézout：\(1/\mathrm{lcm}=a/n+b/m\)）给出加法映射 \(K_m\times K_n\to K_{\mathrm{lcm}}\) 满射；`card_filter_add_eq`（每条纤维是 \(K_{\gcd}\) 的平移，恰有 \(\gcd(m,n)\) 个点，`mem_torsion_gcd_iff`）；于是 `heckeSum_mul_heckeSum`：\(S_mS_n=\gcd(m,n)\,S_{\mathrm{lcm}}\)，再用 \(\gcd\cdot\mathrm{lcm}=mn\) |
| W1-T6 | 能量 | 完成：`arithEnergy`、`arithEnergy_mul`、`arithEnergy_one`、`arithEnergy_eq_zero_iff`、`arithEnergy_strictMono`、`arithEnergy_nonneg` |
| W1-T7 | 系数层时间演化 | 完成：`bcEvolution`、`bcEvolution_zero`、`bcEvolution_add`、`bcEvolution_single_one_one`、`norm_bcEvolution_apply`；`phase_bcEnergy_eq_cpow`（相位 = \((n/m)^{it}\)，主值 `cpow`）；符号 Check `bcEvolution_single_mu`（\(\sigma_t(\mu_n)=n^{it}\mu_n\) 读在标签 \((n,0,1)\) 上） |
| W1-T8 | 对角演化 | 完成：`diagEvolution`、`diagEvolution_norm`（有限支撑上 \(\sum|f_n|^2\) 不变） |
| W1-T9 | A 轨文献对照 | 完成：`Research/BostConnes.md` §1。书目页码 / 定理编号未逐页核对，相关条目标「待核对」 |
| W1-T10 | 工程 | 完成：`ATNP.lean` 导入；`scripts/verify_month05.sh`、`Month05Axioms.lean`、`Month05AxiomsAll.lean`（模块已加载检查 + 逐模块计数）；CI 新增 Month 05 步骤 |

## 3. 与任务单的差异

1. **名称**（任务单注明「以实现为准」）：W1-T2 用 `natCard_torsion` / `ncard_torsion`（任务单写 `natCard_torsionBy_rat`）；挠子群定义为 `torsion n := (ratCircleAction n).ker`，没有使用 TauCeti 的 `torsionBy` 记号（该记号来自 TauCeti 自己的文件，本项目不依赖它）。
2. **公共抽象**：`bcEvolution` 与 `diagEvolution` 都是一般构造 `phaseEvolution E t`（系数 \(i\) 乘以 \(e^{itE(i)}\)）的特例，单参数群律、模不变、支撑不变只证一次。`bcEnergy (n, r, m) = E(n) - E(m)`。
3. **相位的定义**：用 \(\exp(itE)\) 定义，再证明与 \((n/m)^{it}\) 相等（`phase_bcEnergy_eq_cpow`），避免直接对复幂的分支做群律。
4. W1-T5 原为延伸目标（计划 1.1 中升为 P1），已完成。

## 4. 没有做、也不声称的内容

- 没有构造 Bost–Connes C*-代数、半群交叉积或 \(\mu_n\)；\(\pi_n=\mu_n\mu_n^*\) 只是文献等式。
- `bcEvolution t` 只是标签空间 `BCIndex →₀ ℂ` 上的线性映射：没有乘法，没有商掉 Bost–Connes 关系，不是 C*-自同构。
- `arithEnergy` 是函数，不是算子；没有 \(H\) 的定义域或自伴性。
- 没有 KMS 态、配分函数、\(\zeta\)、零点、谱或 RH 的任何陈述。

## 5. 台账

- `Research/Definitions/Month05_BostConnes.md`（新）；`Research/ProofDependencies/Month05.md`（新）。
- `Research/OpenProblems.md`：新增 P22（Bost–Connes C*-代数 / 半群交叉积）、P23（KMS 分类）。
- `RESEARCH_LOG.md`、`process.md`、`PROJECT_STATUS.md`。

## 6. 下一步

停止，等待独立审核。第 2 周（配分函数与 Euler 乘积）在审核通过后再启动。
