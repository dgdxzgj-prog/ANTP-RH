# ATNP-RH 第四个月第 4 周研发任务：Mellin–Fourier 桥接、阿代尔作用分层、月末审计

版本 1.0 · 2026年12月18日  
周期：2027-03-12 – 03-20（提前启动）  
依据：[`第四个月开发计划.md`](../../第四个月开发计划.md) §5 第 4 周；Week03 审核 <https://chatgpt.com/s/t_6b24de0a3170819180c83d5e68994b1a>（另一分享链接 <https://chatgpt.com/s/t_6b24dea98ecc81919383f4d71cdd9099>；正文由用户粘贴）。Week03 评 **A−**，通过并冻结。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。**完成后停止，等待独立审核，不自动启动第五个月。**

## 1. 目标

把第 2、3 周的缩放群接到 Mellin 变换上，并把每个等式的符号与归一化写成 Lean 定理：
\[
\mathcal M(U_tf)(s)=e^{ts}\,\mathcal Mf(s),\qquad
\mathcal Mf(i\tau)=\mathcal F(f\circ\exp)\!\left(-\tfrac{\tau}{2\pi}\right),\qquad
\mathcal F(T_t\varphi)(\xi)=e^{-2\pi it\xi}\,\mathcal F\varphi(\xi),\qquad
\mathcal M(x^{1/2}f)(i\tau)=\mathcal Mf(\tfrac12+i\tau).
\]
这些是**变换恒等式**。审核明确：不提前跳到 RH 结论；变换恒等式与「零点 / 谱的对应」严格区分。

## 2. 任务

| 编号 | 内容 | 优先级 |
|---|---|---|
| W4-T0 | Mathlib 调研：`mellin_comp_mul_left`、`mellin_cpow_smul`、`mellin_eq_fourier`、`Real.fourier_real_eq`、`Lp.fourierTransformₗᵢ` 等；准确名称、文件、假设 | P0 |
| W4-T1 | 缩放 ↔ 相位乘法：\(\mathcal M(U_tf)(s)=e^{ts}\mathcal Mf(s)\)；在 \(\operatorname{Re}s=0\) 上为模 1 相位 \(e^{it\tau}\) | P0 |
| W4-T2 | \(\operatorname{Re}s=0\) 上 Mellin = 对数坐标 Fourier，符号与 \(2\pi\) 归一化显式；平移 ↔ \(e^{-2\pi it\xi}\)；两者一致性核对 | P0 |
| W4-T3 | 临界线扭转 \(x^{1/2}\)：\(\operatorname{Re}s=\tfrac12\) ↔ \(\operatorname{Re}s=0\)；\(L^2((0,\infty),dx)\to L^2((0,\infty),dx/x)\) 等距（\(\int^-\) 恒等式） | P0 |
| W4-T4 | 阿代尔作用分层：(1) \(\mathbb A_{\mathbb Q}\) 上的阿基米德缩放（构造）；(2) 与对角 \(\mathbb Q^\times\) 作用相容（证明，不建商）；(3) 商上的测度 / \(L^2\)（不做，记为开放） | P1 |
| W4-T5 | Week03 审核修订：P1 \(D(H)=H^1\)、\(H\varphi=-i\varphi'\) 作为开放项单列；P1 自伴需要 \(D(H^*)=D(H)\) 与稠密定义域，并更正「\(H\subseteq H^*\) 已证」的说法（只证了 `IsFormalAdjoint` 对称；`le_adjoint` 需要稠密定义域）；P2 \(U_t=e^{-itH}\) 的函数演算单列为 Mathlib 缺口，接口 `Prop` 不称「Stone 已形式化」 | P1 |
| W4-T6 | 月末审计 `Audit/Month04.md`：四周代码、CI、开放问题、依赖图、公理清单；M4-01 – M4-11 验收表 | P0 |
| W4-T7 | 工程：根导入、`#print axioms`、`verify_month04.sh`、CI 绑定 SHA、构建日志、周报、台账 | P0 |

## 3. 验收

- 每个变换恒等式是 Lean 定理，符号与 \(2\pi\) 归一化写在陈述里，不在注释里。
- 明确这些是**函数层面**（`ℝ → ℂ` 与积分）的恒等式，不是 \(L^2\) Fourier 变换 `Lp.fourierTransformₗᵢ` 上的酉等价；后者若未做，记为开放问题。
- 不把扭转恒等式写成关于 \(\zeta\) 零点、生成元谱或 RH 的结论。
- 阿代尔作用不把未构造的商空间上的作用当作已建立。
- 新模块独立编译；根模块编译；关键声明 `#print axioms` 只含三项标准公理。
