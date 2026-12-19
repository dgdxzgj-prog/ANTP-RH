# 第六个月第 1 周周报：Bost–Connes 代数结构

日期：2026-12-18（**提前启动**；名义周期 2027-04-20 – 04-26）。用户指令「请启动第一周的研发」后执行。  
任务单：`Research/MonthlyPlans/Month06_Week01.md`（版本 1.0）。  
状态：**独立审核 A−，有条件通过**（用户粘贴，2026-12-18）；通过条件与建议在第 2 周处理，见 `Research/WeeklyReports/Month06/Week02.md` §2。文档提交 `68188c1` 的 CI [run 50304405938](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50304405938) success。

## 1. 证据

| 项目 | 值 |
|---|---|
| 代码提交 | `3ddb0eb9fe4ab84988eb8177a4bbdc9e104ef41a` |
| CI | [run 50303812016](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50303812016)，success，`headSha` 一致；Month 03 / 04 / 05 / 06 四个验证步骤均 success |
| 干净工作树日志 | `Research/WeeklyReports/Month06/Week01-verify.log`，首行 `commit: 3ddb0eb…`（工作树只有未跟踪的 `Audit/week01_review_og.jpg`，不提交） |
| 公理 | `scripts/Month06Axioms.lean`：76 个声明，全部只依赖 `propext`、`Classical.choice`、`Quot.sound`；`scripts/Month06AxiomsAll.lean`：`ATNP.Physics.BostConnesAlgebra` 全部 134 个常量，非标准公理 0 |
| `sorry` / `axiom` | 无（`verify_month06.sh` 检查） |
| 禁用引用 | `BostConnesAlgebra.lean` 不引用 \(\zeta\)、零点、`spectrum`、Gibbs 态、`diagUnitary`、KMS（脚本检查）；第五月模块中没有新增星实例（脚本检查） |
| 回归 | 本地 `verify_month03.sh`、`verify_month04.sh`、`verify_month05.sh`、`verify_month06.sh` 全部通过；CI 依次运行四个步骤 |
| 第六月计划 CI（补记） | 计划提交 `c8ba1b6` 的 [run 50299325688](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50299325688) success，`headSha` 一致 |

## 2. 任务完成情况

文件均为 `ATNP/Physics/BostConnesAlgebra.lean`。

| 编号 | 内容 | 结果（`文件路径 :: 声明名`） |
|---|---|---|
| W1-T0 | 复核调研 | 完成：`scripts/Month06MathlibSurvey.lean` 新增 19 个本周实际用到的名称。两处更正：调研里的 `tsum_comp_le_tsum_of_injective` 只适用于完备格（如 `ℝ≥0∞`），实数上改用 `Summable.tsum_le_tsum_of_inj`；`AddCircle.toCircle` 只对 `AddCircle (T : ℝ)`，\(\mathbb Q/\mathbb Z\) 的特征改由 `Function.Periodic.lift` 构造 |
| W1-T1 | 群代数星结构 | 完成：`bcInstStar`、`bcInstInvolutiveStar`、`bcInstStarAddMonoid`、`bcInstStarRing`、`bcInstStarModule`；`coeff_star`、`star_single`（\(e(r)^*=e(-r)\)，系数取共轭）、`star_single_mul_self`（\(e(r)^*e(r)=1\)）；Check `star_single_zero`。**按 TauCeti `TauCeti/Algebra/MonoidAlgebra/Star.lean :: MonoidAlgebra.instStarRing` 的路线（乘法版本）改写为加法版本，不计为原创** |
| W1-T2 | \(\pi_n^*=\pi_n\) | 完成：`star_heckeSum`（\(K_n\) 在取负下封闭，经 `Finset.sum_equiv (Equiv.neg _)` 重排）、`star_heckeProj` |
| W1-T3 | 正则表示的算子 | 完成：特征 `ratChar : RatCircle → Circle`（\(r\mapsto e^{2\pi ir}\)）、`ratChar_add`、`ratChar_neg`、`ratChar_eq_one_iff`（\(\chi(r)=1\iff r=0\)）；`bcChar r k`\(=e^{2\pi ikr}\)；`bcPhase r`、`bcIso n`、`bcIsoAdj n`（均为 `L2PNat →L[ℂ] L2PNat`）；**定理** `adjoint_bcIso`：`(bcIso n).adjoint = bcIsoAdj n`；Check `bcIso_one`（\(\mu_1=1\)）、`bcIso_two_mul_adjoint_ne_one`（\(\mu_2\mu_2^*\ne1\)，在 \(\varepsilon_1\) 上取值） |
| W1-T4 | 等距与相位关系 | 完成：`bcIsoAdj_mul_bcIso` / `adjoint_bcIso_mul_bcIso`（\(\mu_n^*\mu_n=1\)）、`bcIso_mul`（\(\mu_m\mu_n=\mu_{mn}\)）、`bcIso_mul_adjoint_comm`（`Nat.Coprime m n` 时 \(\mu_m\mu_n^*=\mu_n^*\mu_m\)）、`bcPhase_zero`、`bcPhase_add`（\(e(r+s)=e(r)e(s)\)）、`adjoint_bcPhase`（\(e(r)^*=e(-r)\)） |
| W1-T5 | 交叉关系 | 完成：`adjoint_bcIso_mul_bcPhase_mul_bcIso`（\(\mu_n^*e(r)\mu_n=e(nr)\)）；**本周非平凡定理** `bcIso_mul_bcPhase_mul_adjoint`：\(\mu_ne(r)\mu_n^*=\frac1n\sum_{s\in\texttt{fiberFinset}\,n\,r}e(s)\)。证明逐点分两种情形：在 \(\varepsilon_{nk}\) 上用 \(ns=r\Rightarrow (nk)s=kr\)（`bcChar_nsmul`）与纤维计数 \(n\)（第五月 `ncard_fiber` → `card_fiberFinset`）；在 \(n\nmid j\) 的 \(\varepsilon_j\) 上用纤维上的特征正交性 `sum_fiberFinset_bcChar_of_not_dvd` |
| W1-T6 | 星同态与 \(\pi_n\) | 完成：`bcPhaseHom`、`bcRegularAlg`（`AddMonoidAlgebra.lift`）、`bcRegularAlg_star`、`bcRegular : BCGroupAlg →⋆ₐ[ℂ] (L2PNat →L[ℂ] L2PNat)`、`bcRegular_single`、`bcRegular_star`（\(\pi(x^*)=\pi(x)^*\)）；`bcIso_mul_adjoint`（\(\mu_n\mu_n^*=\frac1n\sum_{t\in K_n}e(t)\)）与 `bcIso_mul_adjoint_eq_heckeProj`（\(\mu_n\mu_n^*=\pi(\pi_n)\)，连接第五月 `heckeProj`，未重新定义） |
| W1-T7 | 表示接口 | 完成：`structure BCRep H`（字段 `e`、`μ` 与 W1-T4、T5 的八条关系）；`BCRep.regular : BCRep L2PNat`（接口非空）。docstring 写明它是定义，不是公理，没有定理以它为全局假设 |
| W1-T8 | 文档 | 完成：`Research/BostConnes.md` §4；`Research/Definitions/Month06_BostConnesAlgebra.md`；`Research/ProofDependencies/Month06.md` |
| W1-T9 | 工程 | 完成：`ATNP.lean` 导入及 docstring；`scripts/verify_month06.sh`、`scripts/Month06Axioms.lean`、`scripts/Month06AxiomsAll.lean`（模块已加载检查 + 计数 + 非标准公理即失败）；CI 新增 Month 06 步骤；干净工作树日志；台账。计划提交的 CI run 50299325688 已补记 |

## 3. 关键证明要点

1. **\(\mu_n\) 的构造**：对任意单射 \(\sigma:\mathbb N^+\to\mathbb N^+\)，`pushL2` 是零延拓 `Function.extend σ f 0`（等距：`tsum_extend_zero`），`pullL2` 是复合 \(f\circ\sigma\)（压缩：`Summable.tsum_le_tsum_of_inj`）。伴随关系 `inner_pushL2` 直接由 `tsum_extend_zero` 得到：被加函数本身就是零延拓。因此**没有用**任务单风险表预案的「基向量 + 稠密 + `ContinuousLinearMap.ext_on`」。\(\mu_n=\) `pushL2 (n * ·)`。
2. **特征正交性**：设 \(S=\sum_{ns=r}\chi(js)\)。平移 \(s\mapsto s+\tfrac1n\) 保持纤维，于是 \(S=S\cdot\chi(j/n)\)。当 \(n\nmid j\) 时 \(\chi(j/n)\ne1\)（`ratChar_eq_one_iff` 与 \(\operatorname{ord}(1/n)=n\)，第五月 `addOrderOf_torsionGen`），所以 \(S=0\)。这样**没有用**任务单预案的 `IsPrimitiveRoot.geom_sum_eq_zero`，也不需要显式写出纤维。
3. **星同态**：先作代数同态 `AddMonoidAlgebra.lift`，再在 `induction_linear` 下逐项验证 \(\pi(e(r)^*)=\pi(e(r))^*\)（`adjoint_bcPhase`），与 TauCeti `MonoidAlgebra.starLift` 的思路相同（未调用它）。

## 4. 与任务单的差异

1. **实例范围**：星结构实例只建在 `BCGroupAlg`（`abbrev`，即 `AddMonoidAlgebra ℂ (AddCircle (1 : ℚ))`）上，没有对一般 `AddMonoidAlgebra` 加实例。若以后 Mathlib 增加一般实例，会与之形成实例菱形，需要删去本地实例并改用 Mathlib 的（当前锁定版本中不存在，`#synth` 已实测）。
2. **新增定义** `fiberFinset n r`（纤维 \(\{s:ns=r\}\) 的 `Finset`），基数由第五月 `ncard_fiber` 得到。陈述关键关系时用它，比固定代表元 \(s_0\) 更接近 \(\sum_{ns=r}\) 的写法。
3. **名称**：除任务单列出的名称外，增加 `bcIsoAdj_mul_bcIso`、`bcIsoAdj_mul_bcPhase_mul_bcIso`（用显式 `bcIsoAdj` 的版本）与 `bcIso_mul_adjoint`（\(\mu_n\mu_n^*\) 的算子公式）。`bcIso_two_mul_adjoint_ne_one` 的陈述用 `(bcIso 2).adjoint`。
4. **`BCRep` 字段**：没有把 \(\mu_1=1\) 列为字段，也没有给 \(e\) 规定连续性或其他正则性；字段只是 W1-T4、T5 的八条关系与 \(e(0)=1\)。

## 5. 没有做、也不声称的内容

- 所有算子关系只在**一个**具体表示（\(\ell^2(\mathbb N^\times)\) 上的正则表示）中成立。没有构造泛 Bost–Connes C*-代数或半群交叉积（P22 仍开放），也没有陈述正则表示是否忠实。
- 没有定义 \(e(r)\)、\(\mu_n\) 生成的星子代数或其范数闭包（`StarAlgebra.adjoin` 未使用）；「生成的代数」只出现在文档中，作为下一步的对象。
- `BCRep` 是接口，不是分类：没有证明任何两个 `BCRep` 之间的关系，也没有证明它的字段刻画了 Bost–Connes 代数的表示。
- 没有时间演化 \(\sigma_t\)、KMS 态、无界 Hamiltonian（第 2、3 周）；没有 \(\zeta\)、零点、谱或 RH 的任何陈述。
- 星结构（W1-T1）与等距、相位关系（W1-T4）是标准内容；按任务单，只有 W1-T5 的 \(\mu_ne(r)\mu_n^*\) 关系作为本周的非平凡定理。

## 6. 自评

建议 **A−**（待审核）。依据：任务单 P0（T1、T3、T4、T5）与 P1（T6、T7）全部完成，关键关系 \(\mu_ne(r)\mu_n^*=\frac1n\sum_{ns=r}e(s)\) 与 \(\mu_n\mu_n^*=\pi(\pi_n)\) 都是 Lean 定理，工程证据完整。削弱因素：(i) 星结构沿 TauCeti 路线，等距 / 相位关系是标准计算；(ii) 只在正则表示中，离泛 C*-代数（P22）还有本质距离；(iii) `BCRep` 目前只有一个实例，接口的价值要到第 2 周（在 \(\mu_n\mapsto n^{it}\mu_n\) 下封闭）才能检验。

## 7. 台账

- `Research/BostConnes.md` §4（新）；`Research/Definitions/Month06_BostConnesAlgebra.md`（新）；`Research/ProofDependencies/Month06.md`（新）；`Research/Definitions.md`、`Research/ProofDependencies.md` 索引。
- `Research/OpenProblems.md`：P22 更新（正则表示中的关系已证；泛代数仍未构造）。
- `PROJECT_STATUS.md`（第 1 周条目、计划 CI 补记、验证入口）、`RESEARCH_LOG.md`、`process.md`；任务单状态行。

## 8. 下一步

停止，等待独立审核。第 2 周（\(\sigma_t=\mathrm{Ad}\,U_t\)、相位公式、\(\beta>1\) 的 KMS 态）在审核通过后再启动。
