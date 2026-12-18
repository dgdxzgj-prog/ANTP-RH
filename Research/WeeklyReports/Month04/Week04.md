# Month 04 · Week 04：Mellin–Fourier 桥接、阿代尔作用分层、月末审计

状态：**已提交，等待独立审核**。最终评级以审核为准；Week01、Week02、Week03 审核评级 A− 不变。  
实际执行日期：2026-12-18（计划窗口 2027-03-12 – 03-20，**提前启动**）。  
任务单：[`Research/MonthlyPlans/Month04_Week04.md`](../../MonthlyPlans/Month04_Week04.md)（依据月计划第 4 周与 Week03 审核 <https://chatgpt.com/s/t_6b24de0a3170819180c83d5e68994b1a> 的第 4 周建议）。  
月末审计：[`Audit/Month04.md`](../../../Audit/Month04.md)。  
本周的结论都是**变换恒等式**。没有关于 \(\zeta\) 零点、生成元谱或 RH 的结论；阿代尔类空间仍未定义。

## 证据绑定

| 项 | 值 |
|---|---|
| 代码提交 | `6a84b986becaf1f09955b99d53125265868b16af` |
| CI | [run 50249095197](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50249095197)：success，`headSha` = `6a84b986becaf1f09955b99d53125265868b16af`；`Root module, sources, and axiom audit (Month 03)` 与 `(Month 04)` 两步均 success |
| 构建日志 | [`Week04-verify.log`](Week04-verify.log)：在 `6a84b98` 的干净工作树上运行 `./scripts/verify_month04.sh` 的完整输出（首行打印该 SHA） |

`verify_month04.sh` 通过：`scripts/Month04Axioms.lean` **列出的** 100 个声明（W1 23 + W2 29 + W3 25 + W4 23）全部只依赖 `[propext, Classical.choice, Quot.sound]`。这是对脚本所列声明的检查。月末另做了一次覆盖八个模块**全部**常量的审计，见 [`Audit/Month04.md`](../../../Audit/Month04.md) §3。`verify_month03.sh` 回归通过。

## 约定（与月计划一致）

\((U_tf)(x)=f(e^{-t}x)\)，\((T_t\varphi)(u)=\varphi(u-t)\)，\(V f=f\circ\exp\)（`logCoord`）。Mathlib：\(\mathcal F\varphi(\xi)=\int e^{-2\pi iu\xi}\varphi(u)\,du\)，\(\mathcal Mf(s)=\int_0^\infty x^{s-1}f(x)\,dx\)。两者在积分不存在时都返回 \(0\)；下面的恒等式来自换元，对任意 \(f:\mathbb R\to\mathbb C\) 成立，不需要可积性假设（`lintegral_sqrt_twist` 只要求可测）。

## 1. 缩放 ↔ 相位乘法（T1）

| 声明 | 内容 |
|---|---|
| `ATNP/Physics/MellinDynamics.lean :: ofReal_exp_neg_cpow_neg` | \((e^{-t})^{-s}=e^{ts}\) |
| `ATNP/Physics/MellinDynamics.lean :: mellin_dilation` | \(\mathcal M(U_tf)(s)=e^{ts}\,\mathcal Mf(s)\)，任意 \(s\in\mathbb C\) |
| `ATNP/Physics/MellinDynamics.lean :: mellin_dilation_imagAxis` | \(s=i\tau\)：\(\mathcal M(U_tf)(i\tau)=e^{it\tau}\,\mathcal Mf(i\tau)\) |
| `ATNP/Physics/MellinDynamics.lean :: norm_mellin_dilation_imagAxis` | Check：\(|\mathcal M(U_tf)(i\tau)|=|\mathcal Mf(i\tau)|\) |

来源：Mathlib `mellin_comp_mul_left`（\(a>0\)：\(\mathcal M(f(a\,\cdot))(s)=a^{-s}\mathcal Mf(s)\)），取 \(a=e^{-t}\)。只有在 \(\operatorname{Re}s=0\) 上因子模为 1；在 \(\operatorname{Re}s=\sigma\) 上 \(|e^{ts}|=e^{t\sigma}\)，不是相位。

## 2. \(\operatorname{Re}s=0\) 上 Mellin = 对数坐标 Fourier（T2）

| 声明 | 内容 |
|---|---|
| `ATNP/Physics/MellinDynamics.lean :: mellin_imagAxis_eq_fourier` | \(\mathcal Mf(i\tau)=\mathcal F\big(u\mapsto f(e^{-u})\big)\big(\tfrac{\tau}{2\pi}\big)\) |
| `ATNP/Physics/MellinDynamics.lean :: fourier_comp_neg` | \(\mathcal F(\varphi\circ(-))(\xi)=\mathcal F\varphi(-\xi)\) |
| `ATNP/Physics/MellinDynamics.lean :: mellin_imagAxis_eq_fourier_logCoord` | \(\mathcal Mf(i\tau)=\mathcal F(Vf)\big(-\tfrac{\tau}{2\pi}\big)\) |
| `ATNP/Physics/MellinDynamics.lean :: fourier_translate` | \(\mathcal F(T_t\varphi)(\xi)=e^{-2\pi it\xi}\,\mathcal F\varphi(\xi)\) |
| `ATNP/Physics/MellinDynamics.lean :: norm_fourier_translate` | Check：\(|\mathcal F(T_t\varphi)(\xi)|=|\mathcal F\varphi(\xi)|\) |

**符号一致性核对（纸面，由上面独立证明的 Lean 定理拼接）。** 由 W2 的 \(VU_t=T_tV\)（`ATNP/Physics/UnitaryDilation.lean :: logCoord_dilation`，在 \(L^2\) 层面）在函数层面的对应 \((U_tf)\circ\exp=(Vf)(\cdot-t)\)：
\[
\mathcal M(U_tf)(i\tau)=\mathcal F\big(T_tVf\big)\!\left(-\tfrac{\tau}{2\pi}\right)
=e^{-2\pi it(-\tau/2\pi)}\,\mathcal F(Vf)\!\left(-\tfrac{\tau}{2\pi}\right)=e^{it\tau}\,\mathcal Mf(i\tau),
\]
与 `mellin_dilation_imagAxis` 直接得到的相位 \(e^{it\tau}\) 一致。两条路线各自是 Lean 定理；拼接这一步没有写成单独的 Lean 定理。

**形式对应（不是定理）。** Fourier 侧 \(T_t\) 是乘 \(e^{-2\pi it\xi}=e^{-it(2\pi\xi)}\)，与 \(U_t=e^{-itH}\) 对照，形式上 \(H\leftrightarrow 2\pi\xi\)；换到 Mellin 变量 \(\xi=-\tau/2\pi\)，\(H\leftrightarrow-\tau\)。这只是在函数层面读出的乘子，**没有**证明：(i) Fourier 在 \(L^2\) 层面把 \(T_t\) 酉共轭成乘法算子（P21）；(ii) 生成元 \(H\) 等于乘 \(2\pi\xi\) 的自伴算子（P18）；(iii) 任何关于 \(H\) 谱的结论。

## 3. 临界线扭转 \(x^{1/2}\)（T3）

| 声明 | 内容 |
|---|---|
| `ATNP/Physics/MellinDynamics.lean :: mellin_sqrt_twist` | \(\mathcal M(x^{1/2}f)(i\tau)=\mathcal Mf(\tfrac12+i\tau)\) |
| `ATNP/Physics/MellinDynamics.lean :: lintegral_sqrt_twist` | 对可测 \(f\)：\(\int^-|\sqrt x\,f(x)|^2\,\frac{dx}{x}=\int^-_{(0,\infty)}|f(x)|^2\,dx\)（两边可同为 \(\infty\)） |

第一条把临界线 \(\operatorname{Re}s=\tfrac12\) 上的 Mellin 值搬到 \(\operatorname{Re}s=0\)；第二条说明 \(f\mapsto x^{1/2}f\) 把 \(L^2((0,\infty),dx)\) 等距地送到 \(L^2((0,\infty),dx/x)\)（以下积分恒等式的形式；没有在 Lean 中打包成 `Lp` 之间的线性等距映射）。

**严格区分。** 这两条是变换恒等式。它们**不**说 \(\zeta\) 的零点在哪里，**不**说零点与某个算子的谱对应，**不**推出 RH。「临界线」在这里只是 \(\operatorname{Re}s=\tfrac12\) 这条竖线的名字。

## 4. 阿代尔作用分层（T4）

| 层 | 内容 | 状态 | Lean（`ATNP/Physics/AdelicScaling.lean`） |
|---|---|---|---|
| 1 | 在 \(\mathbb A_{\mathbb Q}\) 上：\(a\mapsto(c,1,1,\dots)\cdot a\)，实分量乘 \(c\)，\(p\)-进分量不变；\((\mathbb R,\cdot)\) 的幺半群作用 | **已构造、已证** | `infiniteScale`、`adeleScale`、`adeleScale_fst`、`adeleScale_snd`、`adeleScale_one`、`adeleScale_mul` |
| 2 | 与对角 \(\mathbb Q^\times\) 作用相容：\(\mathrm{scale}_c(q\cdot a)=q\cdot\mathrm{scale}_c(a)\)，把 \(\mathbb Q^\times\)-轨道送到轨道 | **已证；没有构造商** | `adeleScale_smul`、`adeleScale_orbit` |
| 3 | 商 \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 上的拓扑、测度、\(L^2\)，以及在其上的幺正作用 | **未做** | — |

Checks：`infiniteScale_fst`（缩放因子从实分量读出）、`adeleScale_algebraMap_fst`（对角元 \(q\) 的实分量变为 \(cq\)，\(p\)-进分量由 `adeleScale_snd` 保持为 \(q\)）。

第 2 层恰好是作用下降到**集合** \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) 所需的条件，但本仓库没有定义这个商（P14）。三个空间仍然分开：\(\mathbb A_{\mathbb Q}\)（`RatAdele`，有定义）、\(\mathbb A_{\mathbb Q}/\mathbb Q^\times\)（阿代尔类空间，**未定义**）、\(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\)（伊代尔类群，Mathlib 别名 `RatIdeleClassGroup`）。`adeleScale` 与 \(L^2((0,\infty),dx/x)\) 上的 `dilation` 之间只共享实分量上的公式 \(x\mapsto cx\)，没有任何定理把二者联系起来。`adeleScale` 是否保测（或只保测度类）没有研究，因为 \(\mathbb A_{\mathbb Q}\) 上还没有测度（P15）。

## 5. Week03 审核修订（T5）

依据 Week03 审核（A−，无 P0）。只改文档，不改定理与评级。

| 优先级 | 审核项 | 处理 |
|---|---|---|
| P1 | 具体定义域刻画 \(D(H)=H^1(\mathbb R)\)、\(H\varphi=-i\varphi'\) | 保持为开放问题 P19，并在 `Research/OpenProblems.md` 写明这是具体模型层的独立任务，与抽象的 Stone 接口分开 |
| P1 | 自伴需要 \(D(H^*)=D(H)\) 与稠密定义域，对称不能代替 | `Research/OpenProblems.md` P18、`Research/Definitions/Month04_AdelicDynamics.md` §3.3 写明三步：稠密 → \(H\subseteq H^*\) → \(D(H^*)\subseteq D(H)\) |
| P1（更正） | 审核正文称「\(H\subseteq H^*\) 已证」 | **不准确**。Lean 中只证明了 `LinearPMap.IsFormalAdjoint H H`（`ATNP/Physics/StoneGenerator.lean :: StronglyContinuousUnitaryGroup.generator_isFormalAdjoint`），即 \(\langle Hv,w\rangle=\langle v,Hw\rangle\)，\(v,w\in D(H)\)。从它推出 \(H\le H^*\) 需要 Mathlib `LinearPMap.IsFormalAdjoint.le_adjoint`，其前提是 \(D(H)\) 稠密，而稠密性未证。所以 \(H\subseteq H^*\) **未证**。已在 P18 与 Definitions §3.3 写明 |
| P2 | \(U_t=e^{-itH}\) 的函数演算单列为 Mathlib 缺口 | 新开放问题 P20。`StoneGeneratorStatement` 只断言「稠定 ∧ 自伴」，不含 \(U_t=e^{-itH}\)；文档中不称其为「Stone 定理已形式化」，只称「Stone 结论的一部分写成的未证接口 `Prop`」 |

## 6. 编译与公理

- `lake build` 成功；`MellinDynamics.lean`、`AdelicScaling.lean` 独立编译成功，无警告。
- 根模块 `ATNP.lean` 新增 `import ATNP.Physics.MellinDynamics`、`import ATNP.Physics.AdelicScaling`，`lake env lean ATNP.lean` 成功。
- `scripts/Month04Axioms.lean` 新增 23 条 `#print axioms`（MellinDynamics 11、AdelicScaling 12），合计 100 条，全部三项标准公理。
- `scripts/Month04MathlibSurvey.lean` 新增 14 个 W4 名称的 `#check`，全部通过。
- 无 `sorry`，无 `axiom`。

## 7. 开放问题

| 编号 | 问题 | 状态 |
|---|---|---|
| P14 | 阿代尔类空间 | 仍不定义；W4 证明了缩放作用与 \(\mathbb Q^\times\) 相容（下降到集合商的条件） |
| P17 | 完整阿代尔缩放群 | 部分：阿基米德分量缩放在 \(\mathbb A_{\mathbb Q}\) 上已构造；伊代尔群的完整作用、保测性未做 |
| P18 | 生成元稠定、自伴 | 未证；更正「\(H\subseteq H^*\)」并未证明 |
| P19 | \(D(H)=H^1\)、\(H\varphi=-i\varphi'\) | 未证 |
| P20（新） | \(U_t=e^{-itH}\) 的无界函数演算 | Mathlib 缺口；不陈述 |
| P21（新） | \(L^2\) 层面 Fourier 把 \(T_t\) 酉共轭成乘 \(e^{-2\pi it\xi}\) | 未证；本周只有函数层面的 `fourier_translate`。候选工具 `Lp.fourierTransformₗᵢ`、`SchwartzMap.toLp_fourier_eq`、`SchwartzMap.denseRange_toLpCLM` |

## 8. 失败尝试与原因

| 尝试 | 结果 | 原因 / 处理 |
|---|---|---|
| `enorm_mul` | 弃用警告 | 改用 `eNorm_mul` |
| `Complex.enorm_real`、`ofReal_norm_eq_enorm` | 名称不存在 | 改为 `← ofReal_norm`、`Complex.norm_real`、`Real.norm_of_nonneg` |
| 在 L² 层面同时证明 \(\mathcal F T_t\mathcal F^{-1}=\) 乘法算子 | 未做 | 需要 Schwartz 稠密 + 两个连续算子在稠密集上相等；本周范围只到函数层面，记为 P21 |

## 9. 第五个月入口（不自动启动）

本周到此为止，第四个月四周全部完成。月末审计见 [`Audit/Month04.md`](../../../Audit/Month04.md)。下一步的候选（P18 路线 (b) 依赖 P21；P19；P20 为 Mathlib 缺口）只记录，不启动。**停止，等待独立审核。**
