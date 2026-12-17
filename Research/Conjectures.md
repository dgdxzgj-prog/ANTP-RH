# 猜想

猜想不进入 Lean 的 `theorem`。`RHStatement` 与 `RiemannHypothesis` 仍是未证明的命题。二者的等价已经证明，等价不是证明。

| 编号 | 陈述 | 状态 | 备注 |
|---|---|---|---|
| C0 | `RHStatement`：Mathlib 的 `riemannZeta` 在开临界带中的每个零点都满足 \(\operatorname{Re}(s)=1/2\) | 未证明 | 形式化在 `ATNP/Basic/Definitions.lean`。这是命题，不是定理 |
| C1 | Mathlib 的 `RiemannHypothesis` | 未证明 | 与 C0 已由 `ATNP.RHStatement_iff_RiemannHypothesis` 证明等价。等价不是证明。外部形式化证明尚未在本仓库编译 |
| C2 | 在 `WeilTestFunction` 上存在完整的 Weil 二次型 \(Q_W\) 和线性映射 \(\mathcal V\)，使 \(Q_W(g)=\|\mathcal V g\|^2\)，并且 \(\mathcal V\) 连续、可延拓到完备化 | 未证明，等级 D | 素数项、Archimedean 项和零点求和的收敛仍缺，见 `WeilExplicitFormula.md`。因此 C2 还不是一条封闭命题。不作为公理。Lean 只证明了：若一个实值泛函对全部测试函数都写成同一个映射的范数平方，则该泛函非负 |
| C3 | 在 \(\mathbb C^2\otimes\mathbb C^2\otimes\mathbb C^2\) 的任意两个纯态上，互信息边集真包含时，两两互信息之和严格增大 | 已否定，等级 E | 量词是这个 8 维空间上的全部纯态。精确反例见实验 3。这不否定其他信息不等式，也不触及 Weil 正性 |
| C4 | 在该空间的任意纯态上，子系统越大，von Neumann 熵越大 | 已否定，等级 E | 量词是该空间的全部纯态和全部子系统包含关系。Bell 态给出单点熵 1 比特、两体熵 0。见实验 2 |

C3 和 C4 是张量网络实验里出现并被反例否定的信息不等式。它们与 Weil 二次型之间没有定理，也没有写入 Lean。
