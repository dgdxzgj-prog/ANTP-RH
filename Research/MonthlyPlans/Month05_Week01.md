# ATNP-RH 第五个月第 1 周任务单：Bost–Connes 算术骨架

版本 1.1 · 2026年12月18日（1.1：加入 TauCeti 只读对照，W1-T2 改为注明出处的自证，W1-T5 升为 P1；只是任务单；**第 1 周尚未启动**，等待审核同意后执行）  
周期：2027-03-21 – 03-27  
依据：[`第五个月开发计划.md`](../../第五个月开发计划.md) §5 第 1 周；建议 <https://chatgpt.com/s/t_6b24f8b1e5c08191b6a63e9d216440c7> §二、§十.三。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。**完成后停止，等待独立审核。**

## 1. 数学对象与约定

- \(\mathbb Q/\mathbb Z\)：Mathlib `AddCircle (1 : ℚ)`。不另定义商类型。
- \(\mathbb N^\times\)：Mathlib `ℕ+`。
- 作用：\(n\cdot r=nr\)（`n • r`，`ℕ`-数乘）。\((mn)\cdot r=m\cdot(n\cdot r)\)，\(1\cdot r=r\)。
- 生成元 \(e(r)\)（\(r\in\mathbb Q/\mathbb Z\)）、\(\mu_n\)（\(n\in\mathbb N^\times\)）。经典关系（Bost–Connes 1995；Laca–Raeburn 1996 的半群交叉积表述）：
  \[
  \mu_n^*\mu_n=1,\quad \mu_n\mu_m=\mu_{nm},\quad \mu_n\mu_m^*=\mu_m^*\mu_n\ (\gcd(n,m)=1),\quad
  \mu_n e(r)\mu_n^*=\tfrac1n\sum_{ns=r}e(s).
  \]
  特别地 \(\mu_n\mu_n^*=\pi_n:=\frac1n\sum_{ns=0}e(s)\)。
- 时间演化：\(\sigma_t(e(r))=e(r)\)，\(\sigma_t(\mu_n)=n^{it}\mu_n\)，故 \(\sigma_t(\mu_ne(r)\mu_m^*)=(n/m)^{it}\mu_ne(r)\mu_m^*\)。
- 能量：\(E(n)=\log n\)。

本周**不**构造 Bost–Connes 代数本身（Mathlib 无交叉积；TauCeti 只有离散**群**的交叉积，Bost–Connes 需要半群交叉积），只形式化下面列出的代数层。

## 2. 任务

| 编号 | 内容 | 预期 Lean 声明（`ATNP/Physics/BostConnes.lean`，名称以实现为准） | 优先级 |
|---|---|---|---|
| W1-T0 | 复核调研：`AddCircle` 挠点、整除性、`AddMonoidAlgebra` 乘法、`ℕ+` 的 API；记下准确名称与假设；对照 TauCeti（只读，见计划 §2.1）的 `AddCircle` 与 Bost–Connes 约定 | `scripts/Month05MathlibSurvey.lean` 增补 | P0 |
| W1-T1 | 作用：`ℕ+ →* AddMonoid.End (AddCircle (1 : ℚ))`；Check：\(n=1\) 为恒等 | `ratCircleAction`、`ratCircleAction_one` | P0 |
| W1-T2 | \(n\ge1\) 时 \(\#\{s:ns=0\}=n\)（Mathlib 只有 \(\le n\)）。TauCeti 已有 `TauCeti/Algebra/AddCircle.lean :: AddCircle.natCard_torsionBy`，按其路线（`torsionBy_eq_zmultiples` + `Nat.card_zmultiples` + 阶 \(=n\)）自证，docstring 注明出处，**不计为非平凡定理**；挠子群用 `(AddCircle (1 : ℚ))[(n : ℤ)]` 记号；Check：\(n=2\) 时为 \(\{0,\tfrac12\}\) | `natCard_torsionBy_rat` | P0 |
| W1-T3 | **非平凡定理 1**：对每个 \(r\)，\(\#\{s:ns=r\}=n\)（满射性 + 纤维是挠子群的陪集） | `ncard_fiber` | P0 |
| W1-T4 | 群代数 \(\mathbb C[\mathbb Q/\mathbb Z]\) 中 \(\pi_n=\frac1n\sum_{ns=0}e(s)\)；**定理**：\(\pi_n^2=\pi_n\)；Check：\(\pi_1=e(0)=1\) | `heckeProj`、`heckeProj_mul_self`、`heckeProj_one` | P1 |
| W1-T5 | **非平凡定理 2**（延伸）：\(\pi_m\pi_n=\pi_{\operatorname{lcm}(m,n)}\)（需 \(K_m+K_n=K_{\operatorname{lcm}}\)、\(|K_m\cap K_n|=\gcd\)） | `heckeProj_mul` | P1 |
| W1-T6 | 能量 \(E:\mathbb N^\times\to\mathbb R\)：\(E(mn)=E(m)+E(n)\)、\(E(1)=0\)、\(E(n)=0\iff n=1\)、\(E\) 严格单调 | `arithEnergy`、`arithEnergy_mul`、`arithEnergy_eq_zero_iff` | P0 |
| W1-T7 | 系数层时间演化：在 `(ℕ+ × AddCircle (1 : ℚ) × ℕ+) →₀ ℂ` 上 \(\sigma_t\) 把 \((n,r,m)\) 处系数乘以 \((n/m)^{it}\)；证明 \(\sigma_0=\mathrm{id}\)、\(\sigma_{t+s}=\sigma_t\circ\sigma_s\)、\((1,r,1)\) 处的元素不动、每个系数模不变 | `bcEvolution`、`bcEvolution_zero`、`bcEvolution_add`、`bcEvolution_single_one_one`、`norm_bcEvolution_apply` | P0 |
| W1-T8 | 有限支撑算术态：\(\mathbb C^{(\mathbb N^\times)}\) 上对角演化 \(e_n\mapsto n^{it}e_n\) 保持 \(\ell^2\) 型范数（有限和） | `diagEvolution`、`diagEvolution_norm` | P1 |
| W1-T9 | A 轨文献对照：Bost–Connes 1995、Laca–Raeburn 1996、Laca 1998、Connes–Marcolli 2008 第 3 章；列出 C*-代数、时间演化、KMS、配分函数的原始陈述及 Mathlib 缺口 | `Research/BostConnes.md` §1 | P1 |
| W1-T10 | 工程：`ATNP.lean` 导入、`scripts/verify_month05.sh`、`scripts/Month05Axioms.lean`、全常量公理扫描（`Month04AxiomsAll.lean` 模式：模块已加载 + 逐模块计数）、CI、干净工作树日志、周报、台账 | — | P0 |

## 3. 验收

- 一份 Bost–Connes 数学结构说明（`Research/BostConnes.md` §1），其中写明系数层接口与真正的 C*-代数之间的差距。
- W1-T3 作为「非平凡 Lean 代数定理」完成；W1-T4 争取完成，W1-T5 争取完成。W1-T2 完成但按 TauCeti 路线注明出处，不计入非平凡定理。
- 时间演化接口的文档与 docstring 都写明：没有乘法结构，没有商掉 Bost–Connes 关系，不是 C*-自同构。
- 新模块独立编译；根模块编译；`lake build`；`#print axioms` 只含三项标准公理；全常量扫描为 0 个非标准公理。
- 不涉及 RH、零点或谱；不声称建立了完整交叉积。

## 4. 风险

| 风险 | 处理 |
|---|---|
| `AddCircle (1 : ℚ)` 上集合基数的 API 不顺手 | 改用挠子群与 `ZMod n` 的同构，或显式列出 \(k/n\) |
| `AddMonoidAlgebra` 上 \(\frac1n\) 的标量与求和展开繁琐 | 先证 \(\big(\sum_{K_n}e(s)\big)^2=n\sum_{K_n}e(s)\)，再除以 \(n^2\) |
| `ℕ+` 到 `ℝ` 的强制转换与 `Real.log` | 统一经 `((n : ℕ) : ℝ)`，正性用 `n.pos` |
