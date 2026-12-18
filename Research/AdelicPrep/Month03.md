# Month 03 · 阿代尔缩放动力学预备报告（探索线 20%）

状态：研究调研与前置梳理（无 Lean 新定理要求；不涉及完整无界自伴算子理论）。  
依据：[`第三个月开发计划.md`](../../第三个月开发计划.md) 探索线（20%）、[`Research/MonthlyPlans/Month03.md`](../MonthlyPlans/Month03.md) M3-10。

## 1. 明确边界（禁止项）

- **禁止**由有限维酉群生成元（Month 01 `ATNP/Physics/UnitaryFlow.lean` 的 \(U(t)=\exp(-itH)\)）直接外推到无穷维强连续酉群的 Stone 定理。
- **禁止**声称缩放生成元或 Berry–Keating 算子的谱等于黎曼零点虚部。
- 本文档只整理阿代尔类空间、\(L^2(\mathbb{R}_{>0}, dx/x)\) 缩放模型与 Stone 定理的前置缺口，不声称已形式化任何阿代尔算子或谱定理。

## 2. 阿代尔、类空间与测度（定义调研）

| 数学对象 | 定义概要 | Mathlib `v4.37.0` 现状 |
|---|---|---|
| 有限阿代尔 \(\mathbb{A}_{\mathbb{Q},f}\) | \(\prod'_p (\mathbb{Q}_p, \mathbb{Z}_p)\)（受限直积） | Mathlib 已有 `FiniteAdeleRing` / `AdeleRing` 基础设施（局部紧环结构） |
| 完整阿代尔 \(\mathbb{A}_{\mathbb{Q}}\) | \(\mathbb{R} \times \mathbb{A}_{\mathbb{Q},f}\) | 同上 |
| 伊代尔群 \(\mathbb{A}_{\mathbb{Q}}^\times\) | 可逆元受限直积，带模函数 \(\lvert\cdot\rvert_{\mathbb{A}}\) | 乘法群与局部域测度需额外拼装 |
| 阿代尔类空间 \(C_{\mathbb{Q}} = \mathbb{A}_{\mathbb{Q}}^\times / \mathbb{Q}^\times\) | 商群；有规范满射 \(C_{\mathbb{Q}} \to \mathbb{R}_{>0}\)（伊代尔范数） | 未在 Mathlib 中作为带 Haar 测度的 \(L^2\) 空间建立 |
| Connes 截断空间 | 按伊代尔范数截断的 \(L^2(\mathbb{A}_{\mathbb{Q}}/\mathbb{Q}^\times)\) 商/子空间 | 远超当前 Mathlib 与本月范围 |

## 3. 模型空间 \(L^2(\mathbb{R}_{>0}, dx/x)\) 上的缩放酉群

在阿基米德单一位置上，缩放作用 \((U_t f)(x) = f(e^t x)\) 在 \(L^2(\mathbb{R}_{>0}, dx/x)\) 上保范：

\[
\int_0^\infty |f(e^t x)|^2 \frac{dx}{x} = \int_0^\infty |f(y)|^2 \frac{dy}{y}.
\]

经对数坐标变换 \(u = \log x\)，\(L^2(\mathbb{R}_{>0}, dx/x) \cong L^2(\mathbb{R}, du)\)，缩放群 \(U_t\) 变成平移群 \((T_t \phi)(u) = \phi(u+t)\)。

- 本仓库 Month 02 的 `mellinLogPullback`（`ATNP/Weil/MellinTransform.lean`）已经使用 \(u = \log x\) 把 `WeilTestFunction` 拉回成 \(\mathbb{R}\) 上的紧支光滑函数。
- 形式上，平移群的生成元是 \(-i\frac{d}{du}\)，在乘法坐标下即 \(-i x \frac{d}{dx}\)。
- **关键缺口**：即使在单一阿基米德位置上，\(T_t\) 的强连续性、生成元定义域（Sobolev 空间 \(H^1(\mathbb{R})\)）、本质自伴性及谱测度，在 Mathlib `v4.37.0` 中均无现成 Stone 定理可直接调用。

## 4. Stone 定理前置清单

在 Lean / Mathlib `v4.37.0` 中若要建立无穷维强连续酉群与无界自伴算子的对应，至少需要：

1. **无界闭算子与稠密定义域**：稠密子空间上的线性算子、图闭包、伴随算子 \(A^*\) 与对称/自伴定义。
2. **强连续单参数酉群**：\(t \mapsto U(t)\) 在强算子拓扑下连续，且 \(U(t+s)=U(t)U(s)\)、\(U(0)=I\)。
3. **无穷小生成元**：\(D(A)=\{v \mid \lim_{t\to 0} \frac{U(t)v-v}{it} \text{ 存在}\}\)，证明 \(D(A)\) 稠密且 \(A\) 自伴（Cayley 变换或预解式积分 \(\int_0^\infty e^{-\lambda t} U(t)v\,dt\)）。
4. **反方向**：从自伴算子的谱测度（无界谱定理）构造 \(U(t)=\int e^{-it\lambda} dE(\lambda)\)。

当前项目状态：上述 1–4 项均未形式化（见 `Research/OpenProblems.md` P8、P9、P13）。Month 04 及以后若继续探索线，建议先做 \(L^2(\mathbb{R}, du)\) 上平移群的强连续性（不需要无界谱定理），再评估是否引入无界算子框架。
