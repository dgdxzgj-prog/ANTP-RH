# ATNP-RH 第四个月第 2 周研发任务：实数乘法群上的 \(L^2\) 与幺正缩放群

版本 1.0 · 2026年12月18日  
周期：2027-02-26 – 03-04（提前启动）  
依据：[`第四个月开发计划.md`](../../第四个月开发计划.md) §5 第 2 周；Week01 审核 <https://chatgpt.com/s/t_6b24d0dd3ea481919e0523e8b5fc03fe>（Week01 评 **A−**，通过；附第 2 周任务单）。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。**完成后停止，等待独立审核，不自动启动第 3 周。**

## 1. 目标

只研究 \(\mathbb R_{>0}\) 上的模型：
\[
H=L^2(\mathbb R_{>0},dx/x),\qquad (U_tf)(x)=f(e^{-t}x).
\]
不声称构造了阿代尔环、阿代尔类空间或伊代尔类群上的测度或动力学。

## 2. 任务

| 编号 | 内容 | 优先级 |
|---|---|---|
| W2-T0 | Mathlib 调研：Haar / `dx/x`、`Lp`、`MeasurePreserving`、`compMeasurePreserving` 系列、`unitary`；每个名称 `#check` | P0 |
| W2-T1 | `dx/x` 的定义，及其在 \(x\mapsto cx\)（\(c>0\)）下不变；与 \(\mathbf 1_{x>0}\,dx/x\) 的等式 | P0 |
| W2-T2 | \(U_t\) 定义在**实际的 \(L^2\) 元素**上；复线性；\(\|U_tf\|=\|f\|\)；\(U_0=I\)；\(U_{t+s}=U_tU_s\)；\(U_t^{-1}=U_{-t}\)；打包为 `unitary` 中的元素和群同态 | P0 |
| W2-T3 | 对数坐标：\(L^2(\mathbb R_{>0},dx/x)\cong L^2(\mathbb R,du)\) 的酉同构；\(U_t\) 对应平移 \(T_t\varphi(u)=\varphi(u-t)\) | P0 |
| W2-T4 | \(\mathbb Q_p\) 的 Haar 测度研究（无 `MeasurableSpace` 实例时显式处理 Borel 结构） | P1 |
| W2-T5 | Week01 审核补充：`Adeles.lean` 注明范数来源（P1）；非 Hausdorff 保持为开放问题（P1）；\(12/35\) 局部—全局回归表（P2） | P1 |
| W2-T6 | 开放问题单列：阿代尔环上的测度、阿代尔类空间商测度、\(p\)-进可测结构、完整阿代尔缩放群 | P0 |
| W2-T7 | 工程：根导入、`#print axioms`、`verify_month04.sh`、CI 绑定 SHA、构建日志、周报 | P0 |

## 3. 验收

- 新模块独立编译；根模块编译；`lake build`。
- 关键声明 `#print axioms` 只含三项标准公理；无 `sorry`、无新增 `axiom`。
- 幺正性必须是实际证明的（线性、保范、群律、可逆），不是只有 `unitary` 字段的结构体。
- 强连续性属于第 3 周，本周不声称。
