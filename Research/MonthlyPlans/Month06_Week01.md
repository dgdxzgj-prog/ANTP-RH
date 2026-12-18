# ATNP-RH 第六个月第 1 周任务单：Bost–Connes 代数结构

版本 1.0 · 2026年12月18日（任务单。用户同意后已于 2026-12-18 执行，结果见 [`Research/WeeklyReports/Month06/Week01.md`](../WeeklyReports/Month06/Week01.md)；等待独立审核）  
周期：2027-04-20 – 04-26  
依据：[`第六个月开发计划.md`](../../第六个月开发计划.md) §4 第 1 周、§6 修正 1、2、7；第六个月建议 W1-T1 – T4。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。不修改第五月已冻结模块。**完成后停止，等待独立审核。**

## 1. 数学对象与约定

- \(\mathbb Q/\mathbb Z\)：`AddCircle (1 : ℚ)`；\(\mathbb N^\times\)：`ℕ+`；群代数 \(\mathbb C[\mathbb Q/\mathbb Z]\)：`AddMonoidAlgebra ℂ (AddCircle (1 : ℚ))`，\(e(r)\)=`single r 1`（与第五月 `BostConnes.lean` 一致）。
- 星结构：\(\big(\sum_ra_re(r)\big)^*=\sum_r\overline{a_r}\,e(-r)\)。
- 正则表示：\(\mathcal H=\ell^2(\mathbb N^\times)\)（第五月 `L2PNat`），标准基 \(\varepsilon_k\)。
  \[
  e(r)\varepsilon_k=e^{2\pi ikr}\varepsilon_k,\qquad \mu_n\varepsilon_k=\varepsilon_{nk},\qquad
  \mu_n^*\varepsilon_k=[n\mid k]\,\varepsilon_{k/n}.
  \]
  \(e^{2\pi ikr}\) 经 `AddCircle.toCircle`（\(\mathbb Q/\mathbb Z\to\mathbb R/\mathbb Z\to S^1\)）定义，良定义性由商映射保证。
- 目标关系（Bost–Connes 1995、Laca–Raeburn 1996 的约定，出处待核对；下列每一条在正则表示中已手算核对）：
  \[
  \mu_n^*\mu_n=1,\quad \mu_m\mu_n=\mu_{mn},\quad \mu_m\mu_n^*=\mu_n^*\mu_m\ (\gcd(m,n)=1),
  \]
  \[
  \mu_n^*e(r)\mu_n=e(nr),\qquad \mu_ne(r)\mu_n^*=\tfrac1n\sum_{ns=r}e(s),\qquad \mu_n\mu_n^*=\pi(\pi_n).
  \]
  核对 \(\mu_ne(r)\mu_n^*\)：在 \(\varepsilon_{nk}\) 上两边都是 \(e^{2\pi ikr}\varepsilon_{nk}\)（因 \(ns=r\Rightarrow nks\equiv kr\)）；在 \(\varepsilon_j\)（\(n\nmid j\)）上左边为 0，右边为 \(e^{2\pi ijs_0}\cdot\frac1n\sum_{l<n}e^{2\pi ijl/n}=0\)。

**边界**：本周只有 (i) 群代数上的星结构（纯代数）与 (ii) 某一个具体表示中的算子关系。生成的星子代数及其闭包是该表示的像，**不是**泛 Bost–Connes C*-代数；正则表示是否忠实不陈述。没有时间演化（第 2 周）。

## 2. 任务

模块：`ATNP/Physics/BostConnesAlgebra.lean`（导入 `BostConnes`、`ArithmeticHamiltonian`）。名称以实现为准。

| 编号 | 内容 | 预期 Lean 声明 | 优先级 |
|---|---|---|---|
| W1-T0 | 复核调研：`AddMonoidAlgebra` 的 `single`、`lift`、`Finsupp.mapDomain`；`lp.single`、`lp.hasSum_single`、`lp.inner_eq_tsum`；`ContinuousLinearMap.adjoint`；`AddCircle.toCircle`。对照 TauCeti `TauCeti/Algebra/MonoidAlgebra/Star.lean`（只读） | `scripts/Month06MathlibSurvey.lean` 增补 | P0 |
| W1-T1 | 群代数星结构：`Star`、`InvolutiveStar`、`StarRing`（\((ab)^*=b^*a^*\)；交换群上即 \(a^*b^*\)）、`StarModule ℂ`；`star_single`：\(e(r)^*=e(-r)\)；\(e(r)^*e(r)=1\)。按 TauCeti 路线自证，注明出处，不计为原创；Check：\(e(0)^*=e(0)\) | `instStarRing`、`star_single`、`star_single_mul_self` | P0 |
| W1-T2 | 第五月 \(\pi_n\) 自伴：\(\pi_n^*=\pi_n\)（\(K_n\) 在取负下封闭） | `star_heckeProj` | P0 |
| W1-T3 | 正则表示的算子：`bcPhase r : L2PNat →L[ℂ] L2PNat`（\(e(r)\)，酉）、`bcIso n`（\(\mu_n\)，等距）、`bcIsoAdj n`；**定理**：`bcIsoAdj n` 是 `bcIso n` 的伴随；Check：\(\mu_1=1\)、\(\mu_2\mu_2^*\ne1\) | `bcPhase`、`bcIso`、`adjoint_bcIso`、`bcIso_one`、`bcIso_two_mul_adjoint_ne_one` | P0 |
| W1-T4 | 半群等距关系：\(\mu_n^*\mu_n=1\)、\(\mu_m\mu_n=\mu_{mn}\)、互素时 \(\mu_m\mu_n^*=\mu_n^*\mu_m\)；\(e(r)e(s)=e(r+s)\)、\(e(r)^*=e(-r)\)（作为算子） | `adjoint_bcIso_mul_bcIso`、`bcIso_mul`、`bcIso_mul_adjoint_comm`、`bcPhase_add`、`adjoint_bcPhase` | P0 |
| W1-T5 | 交叉关系：\(\mu_n^*e(r)\mu_n=e(nr)\)；**本周最重要的新关系** \(\mu_ne(r)\mu_n^*=\frac1n\sum_{ns=r}e(s)\)（复用第五月 `ncard_fiber` 与纤维参数化；单位根求和） | `adjoint_bcIso_mul_bcPhase_mul_bcIso`、`bcIso_mul_bcPhase_mul_adjoint` | P0 |
| W1-T6 | 群代数到 \(B(\mathcal H)\) 的星同态 \(\pi\)（`AddMonoidAlgebra.lift` + 星保持）；\(\mu_n\mu_n^*=\pi(\pi_n)\)（连接第五月 `heckeProj`） | `bcRegular`、`bcRegular_star`、`bcIso_mul_adjoint_eq_heckeProj` | P1 |
| W1-T7 | 表示接口 `BCRep H`：字段 `e : AddCircle (1 : ℚ) → H →L[ℂ] H`、`μ : ℕ+ → H →L[ℂ] H` 与 W1-T4、T5 的关系；正则表示为实例（证明接口非空）。docstring 写明：字段是「Bost–Connes 表示」的定义，不是公理；没有任何定理把它作为全局假设 | `BCRep`、`BCRep.regular` | P1 |
| W1-T8 | 文档：`Research/BostConnes.md` §4（两层结构、约定、与泛 C*-代数的差距、忠实性未陈述）；Definitions / ProofDependencies 第六月节 | — | P1 |
| W1-T9 | 工程：`ATNP.lean` 导入、`scripts/verify_month06.sh`、`scripts/Month06Axioms.lean`、`scripts/Month06AxiomsAll.lean`、CI 接入、干净工作树日志、周报、台账；`Month05` CI run 50297260399（`e1e77fd`）补记入 `PROJECT_STATUS.md` | — | P0 |

## 3. 验收

- W1-T1、T3、T4、T5 完成（计划 §5 的 B 条件中本周部分）；W1-T6、T7 争取完成。
- \(\mu_ne(r)\mu_n^*\) 关系作为本周的非平凡定理；星结构与等距关系按「TauCeti 路线 / 标准」注明。
- docstring 与文档写明：群代数层与表示层分开；表示层是正则表示中的像，不是泛 C*-代数。
- 新模块独立编译；根模块编译；`lake build`；`#print axioms` 只含三项标准公理；全常量扫描非标准公理 0；第三至第五月回归通过。
- 不涉及 RH、零点、谱、KMS 分类。

## 4. 风险

| 风险 | 处理 |
|---|---|
| `lp` 上定义 \(\mu_n\) 需证 `Memℓp`（\(\sum_k|f(k)|^2\) 重标号到 \(nk\)） | 用 \(k\mapsto nk\) 的单射性与 `tsum` 在单射下的比较（`tsum_comp_le_tsum_of_injective`，已实测）；或先在 `lp.single` 上定义再连续扩张 |
| 伴随的证明需交换 `tsum` | 只在基向量上验证 \(\langle\mu_n\varepsilon_j,\varepsilon_k\rangle=\langle\varepsilon_j,\mu_n^*\varepsilon_k\rangle\)，再用稠密 + 连续性（`ContinuousLinearMap.ext_on`，已实测） |
| \(\frac1n\sum_{ns=r}\) 的单位根求和 | 纤维写成 \(s_0+\langle1/n\rangle\)；\(\sum_{l<n}\zeta^{jl}=0\)（\(\zeta^j\ne1\)）用 Mathlib `IsPrimitiveRoot.geom_sum_eq_zero`（已实测） |
| 星结构在 `AddMonoidAlgebra` 上的实例冲突 | 实例放在 `ATNP` 命名空间内并限定到 `AddCircle (1 : ℚ)`，或用局部 `Star` 定义 + 显式引理，不加全局实例 |
