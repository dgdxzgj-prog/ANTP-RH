# 第十个月第 1 周周报：B-0，饱和斜率的数学基础

日期：2026-12-20（**提前执行**；名义 2027-08-18 至 08-24）。依据：[`Month10.md`](../../MonthlyPlans/Month10.md) V1.0（用户 2026-12-20 批准并要求启动第 1 周）；任务单 [`Month10_Week01.md`](../../MonthlyPlans/Month10_Week01.md)。状态：~~待审核~~ **审核 A−，通过**（[`Audit/Month10_Week01.md`](../../../Audit/Month10_Week01.md)）；B-1 有条件启动（先固定 \(\mathcal H\) 并做非循环性审查）。四项修订见第 2 周任务单 [`Month10_Week02.md`](../../MonthlyPlans/Month10_Week02.md) §1。

**一句话.** B-0 的九项都有手写证明（[`Month10_SaturatedSlope.md`](../../Definitions/Month10_SaturatedSlope.md)），未发现使方向 B 停止的数学问题。饱和斜率 \(\iota\) 在张量积下可加、直和下加权平均、保秩整数限制下不减（不是谱点），且与 `configGain` 精确相等。把 Hadamard 高度预算放进 `charge` 后得到超额量 \(g_2=\iota-h-\tfrac12\log n\)，它对一切整数矩阵 \(\le0\)，且被 Hadamard 矩阵取到 0；量词因此对任意可容许族一致，算术假设只能进入下界一侧。主线 B 得到一个**初等的受限正性定理**：支撑比 \(b/a\le e^{0.08}\) 时 \(W(g*\tilde g)\ge0.068\|g\|^2\)（手写，不含素数信息）。本周没有 Lean 模块。RH 未由本项目证明。

## 1. 交付

| 文件 | 内容 |
|---|---|
| `Research/MonthlyPlans/Month10_Week01.md` | 任务单 |
| `Research/Definitions/Month10_SaturatedSlope.md` | 定义、九项手写证明、量词设计、基线与局限 |
| `scripts/month10_b0_checks.py` | B-0 数值核对 8 项（标准库，精确有理运算） |
| `Research/WeeklyReports/Month10/TrackB-Week01.md` | 主线 B：显式 Hermitian 形式、定理 3.2 |
| `scripts/month10_trackB_p62.py` | 主线 B 数值（与 Lean 公式对照、阶梯函数 Rayleigh 商） |

## 2. B-0 结果（逐项）

| 任务 | 结论（`Month10_SaturatedSlope.md`） | 数值 |
|---|---|---|
| T1 定义 | §1：\(G=\Delta_\rho\)，\(\iota=\log G/\rho\)，\(\iota_p\)，\(h\)，\(g_2\)；\(\rho=0\) 约定 \(\iota=0\)（与 `normalizedGain_zero_outputs` 一致）；零行 / 重复行不变，零列不改 \(G\) 但改 \(n\) | — |
| T2 | 定理 2.1：\(G=[L^{\mathrm{sat}}:L]\)（Smith 形 + 行列式因子幺模不变） | 检查 1：398 例，0 失败（饱和格独立计算） |
| T3 | 定理 3.1：\(G(M\otimes N)=G(M)^{\rho'}G(N)^{\rho}\)；\(\iota,\iota_p,h,g_2\) 均可加；零秩因子除外；「\(\mid\)」一半由第九月 Lean `MinorDvd.dvd_of_kronecker` 加 gcd 的幂性质得到，另一半需 Smith 形 | 检查 2：291 例，0 失败 |
| T4 | 定理 4.1：\(G(M\oplus N)=G(M)G(N)\)，\(\iota\) 秩加权平均 | 检查 3：297 例，0 失败 |
| T5 | 定理 5.1：保秩整数限制下 \(G(M)\mid G(AMB)\)（核心一步即第九月 Lean `MinorDvd.mul_mul`）；秩下降反例 \(\mathrm{diag}(1,p)\to(1\ 0)\)；推论：不是谱点、不在 \(GL(\mathbb Q)\) 下不变 | 检查 4：369 例，0 失败；检查 8 |
| T6 | 定理 6.1：\(0\le\iota\le\log|\Delta|/\rho\le h+\tfrac12\log\rho\le h+\tfrac12\log n\)；§6.2 Sylvester–Hadamard 矩阵 \(g_2=0\)，上界紧；命题 6.3 局部下界 | 检查 5：399 例，0 失败；\(H_2,H_4,H_8\) 的 \(g_2=0\) |
| T7 | 定理 7.1 \(\mathrm{covol}(L)=G\,\mathrm{covol}(L^{\mathrm{sat}})\)；定理 7.2：价格 \(H=J=\log\mathrm{covol}\)、`n` \(=\rho\)，`charge` \(=0\) 时 `configGain` \(=\iota\)，`charge` \(=\rho(h+\tfrac12\log n)\) 时 \(=g_2\) | 检查 1（Gram 恒等式） |
| T8 量词 | §8：\(P=\)`Unit`，\(E\equiv\mathrm{True}\)，用通用 `gain_contradiction`（不用 `gain_contradiction_configGain`，其 \(\forall x\) 覆盖全部价格对）；上界 \(B=0\) 对一切 `adm`、尺度成立；`LowerBound` 无条件为假（`not_unconditionalUpper_and_lower`），算术假设 \(\mathcal H\) 只进入下界一侧；张量积封闭时，一个 \(g_2>0\) 的实例经 \(g_2(y^{\otimes s})=s\,g_2(y)\) 给出 `LowerBound` 的 \(\forall R\) | — |
| T9 | §9：中国剩余定理基线 \(g_2\to-\tfrac12\log2\)；\(g_2\) 标量不变；张量幂不改变符号；直和 \(g_2\le\max\)；`frobPair` 的 \(\iota_p/h\to0\) | 检查 6：200 例；检查 7 |

### 2.1 本周新认识（影响 B-1）

1. **判据只能是符号.** 比值 \(\sum_S\iota_p/h\) 可被中国剩余定理以约 1/2 买到；真正的判据是 \(g_2^S\) 的符号。而 \(g_2\le0\) 对一切矩阵成立且被取到，所以 B-1 只能证明「\(\mathcal H\Rightarrow\) 某固定规则族有 \(g_2^S>0\)」，从而 \(\neg\mathcal H\)。
2. **量词问题已解决.** 提议文档 §B.4 担心上界常数依赖尺度；把高度放进 `charge` 后上界是常数 0，对任意 `adm` 成立，上下界自动作用于同一族、同一尺度。
3. **张量可加性的实际用途.** 它把第八个月 `LowerBound` 的 \(\forall R\) 化归为一个严格正实例，因此 B-1 不需要构造无界族。
4. **阿基米德变体的必要输入.** 若用解析小性代替 Hadamard，必须先证明某个指定的 \(\rho\) 阶子式非零（零点估计），这是插值行列式方法的经典难点，须在 B-1 每个候选中单列。

## 3. B-0 数学证明审计记录（五问）

| 结论 | 定义域 | 量词 | 假设 | 边界情况 | 依赖 |
|---|---|---|---|---|---|
| 定理 2.1 | 整数矩阵，\(\rho>0\) | 对一切 \(M\) | 无 | 行相关 / 零行：由 \(L\) 只依赖行格处理 | Smith 形（标准定理，Mathlib 无矩阵形式）；引理 2.0（Cauchy–Binet） |
| 定理 3.1 | \(\rho,\rho'>0\) | 对一切 \(M,N\) | 无 | 零秩因子：可加性失败，已排除并给例 | Smith 形；`det_kronecker`；引理 2.1′ |
| 定理 4.1 | \(\rho,\rho'>0\) | 对一切 | 无 | 一方为 0：\(\iota(M\oplus0)=\iota(M)\) | Smith 形 |
| 定理 5.1 | 整数 \(A,B\) | 对一切 | \(\mathrm{rk}AMB=\mathrm{rk}M\) | 秩下降：反例 | Lean `MinorDvd.mul_mul` |
| 定理 6.1 | \(\rho>0\) | 对一切 \(M\)、一切非零 \(\rho\) 阶子式 | 无 | \(h=0\)：Hadamard 矩阵取等号 | Hadamard 不等式（Mathlib 无；`det_le` 较弱） |
| 定理 7.1、7.2 | \(\rho>0\) | 对一切 | 无 | \(\rho=0\)：两侧均为 0 | 子格指数 = 过渡矩阵行列式；冻结接口定义 |
| §8 量词 | 冻结接口 | — | \(F=\)`atTop` 非平凡 | `adm` 为空：`LowerBound` 失败，上界平凡 | `UpperBound.of_forall`、`not_unconditionalUpper_and_lower`、`gain_contradiction`、`gain_contradiction_pointwise`（均 Lean，已冻结） |

审计结论：没有使用未证的独立性、没有把数值当证明、没有把 \(\iota\) 称为谱点或增益；所有依赖标准定理的地方（Smith 形、Hadamard 不等式、子格指数）已列出，并注明 Mathlib v4.37.0 的缺口（形式化时的工作量，不影响数学判定）。

## 4. 主线 B（P62）

见 [`TrackB-Week01.md`](TrackB-Week01.md)：按 Lean 规范把小支撑族上的 \(W\) 写成显式形式（命题 2.1，数值与 Lean 公式一致到 \(10^{-6}\)），证明 \(b/a\le e^{0.08}\) 时 \(W(g*\tilde g)\ge0.068\|g\|^2\)（定理 3.2，手写），Gram 矩阵正半定（推论 3.3，经第九月 Lean `weilGram_sum_sum`）。阶梯函数数值到 \(\ell=0.5\) 稳定为正，\(\ell\to\log2\) 时不确定。不含素数信息，不是 RH 的证据。

## 5. 本周验收（计划 §3.4）

| 条件 | 结果 |
|---|---|
| 九项都有完整手写证明 | 达到（§2） |
| 定义的适用条件明确 | 达到（\(\rho>0\)；零秩因子、秩下降单列） |
| 量词一致 | 达到（§2 T8） |
| 停止条件（张量公式、归一化、接口有无法解决的问题） | 未触发 |
| 不写方向 B 的 Lean | 遵守 |

**自评：B-0 通过（待审核），可以按计划进入 B-1。** 但 B-0 通过不等于 B-1 通过，Gate C 本周不判定；Gate D 不是本月必须目标。

## 6. 工程

本周只有文档与 Python 脚本，没有 Lean 改动，冻结清单（第七月 29、第八月 4、第九月 8 个模块）未动。两个脚本只用标准库（本机无 numpy / sympy），可直接运行：`month10_b0_checks.py` 约 30 秒，`month10_trackB_p62.py` 约 1 分钟。CI 继续运行第三至第九月验证脚本。

## 7. 第 2 周（B-1）准备

按计划 §4.2，开工时须先写定：(1) 假设 \(\mathcal H\) 的精确陈述及其不平凡的理由；(2) 「固定规则」的含义；(3) 判据所用上界（\(\tfrac12\log n\)，或阿基米德变体及其零点估计）。三个候选（Frobenius 扭曲 Vandermonde / 插值矩阵、Artin–Hasse Hankel 矩阵、二项式系数的 Kummer 进位）先数值、后手写，逐个与中国剩余定理基线（\(g_2\approx-0.347\)）和 Hadamard 上界（\(g_2=0\)）比较。

## 8. 边界

- \(\iota\)、\(g_2\) 不是 Strassen 谱点、渐近量或熵；外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假设映射。
- 外部 `openai/math`：本周未使用；外部声称，本项目未复核。文献（Bost、Laurent、Yoshida、Connes–Consani）仅作背景，未复核，不作前提。
- 不声称 Weil 正性或「谱 = 零点」。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。**RH 未由本项目证明。**
- 审计边界：审核者未重跑 Lean（本周无 Lean）。

## 9. 下一步

**停止，等待第 1 周审核。** 审核通过后启动第 2 周（B-1）。
