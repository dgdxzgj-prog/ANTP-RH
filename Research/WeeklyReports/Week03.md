# Week 03

状态：第 3 周计划中的有限维形式化和缺口登记已完成。  
任务：ATNP-RH-003，Hilbert 空间、幺正演化和自伴算子。  
日期：2026-12-17。  
第一周验收仍是 **B**。第二周在审核后补上了 `classicalXi`，见 `Week02.md` 的补充节。黎曼猜想没有被证明。自伴矩阵的实谱不是黎曼零点的虚部。

## Mathlib 检索

工具链仍是 Lean `v4.37.0`，Mathlib `v4.37.0`。名称以源码为准。

| 计划中的名称 | 结果 | 位置 |
|---|---|---|
| `InnerProductSpace` | 找到 | `Analysis/InnerProductSpace/Defs.lean` |
| `NormedSpace` | 找到。`InnerProductSpace` 扩展它 | 同上 |
| `CompleteSpace` | 找到。`FiniteHilbert n` 由实例给出 | `finiteHilbert_complete` |
| `ContinuousLinearMap` | 找到 | `Analysis/InnerProductSpace/Adjoint.lean` 使用 `E →L[𝕜] F` |
| `adjoint` | 找到，是 `ContinuousLinearMap.adjoint` | 同上，`adjoint_inner_left` |
| `IsSelfAdjoint` | 找到。对星结构表示 `star a = a` | `Algebra/Star/SelfAdjoint.lean` |
| `Matrix.IsHermitian` | 找到。`Aᴴ = A`，与矩阵的 `IsSelfAdjoint` 等价 | `LinearAlgebra/Matrix/Hermitian.lean` |
| `LinearMap.IsSymmetric` | 找到。全空间上 \(\langle Tx,y\rangle=\langle x,Ty\rangle\) | `InnerProductSpace/Symmetric.lean` |
| `Isometry` | 找到，是度量空间上的等距，本周没有单独引用 | `Topology/MetricSpace/Isometry.lean` |
| `LinearIsometryEquiv` | 找到。伴随的类型用到星线性等距等价 | `Adjoint.lean` |
| Stone 定理（强连续酉群的生成元） | 未找到。检索只看到 Stone–Čech 紧化 | `Topology/Compactification/StoneCech.lean` |
| 亏指标、本质自伴 | 未找到 | `LinearPMap` 只提供定义在子模上的线性映射 |

## 有限维定理

空间是 `FiniteHilbert n = EuclideanSpace ℂ (Fin n)`。维数由 `Fin n` 标出。

| 定理 | 结论 | 等级 |
|---|---|---|
| `finiteHilbert_inner_conj_symm` | 内积共轭对称 | A |
| `finiteHilbert_norm_sq` | \(\lVert x\rVert^2=\operatorname{Re}\langle x,x\rangle\) | A |
| `finiteHilbert_complete` | 该空间完备 | A |
| `finiteHilbert_finiteDimensional` | 对 \(\mathbb C\) 有限维 | A |
| `real_diagonal_isHermitian` | 实对角矩阵是 Hermitian | A |
| `hermitian_eigenvalue_conj_eq` | Hermitian 矩阵的特征值满足 \(\overline\mu=\mu\) | A |
| `hermitian_eigenvalues_mem_real_spectrum` | Mathlib 给出的特征值落在实谱中 | A |
| `hermitian_spectral_theorem` | Hermitian 矩阵等于其特征值实对角矩阵的酉共轭 | A |
| `symmetric_on_complete_space_continuous` | Hellinger–Toeplitz：全空间对称算子在完备空间上连续 | A |
| `unitaryFlow_mem_unitary` | \(H\) Hermitian 时 \(U(t)=\exp(-itH)\) 是酉元 | A |
| `unitaryFlow_zero`、`unitaryFlow_add` | \(U(0)=1\)，\(U(t+s)=U(t)U(s)\) | A |
| `continuous_unitaryFlow` | \(t\mapsto U(t)\) 在 L2 算子范数下连续 | A |
| `unitaryFlow_real_diagonal` | 实对角矩阵的演化仍是对角的指数 | A |

矩阵范数使用 `Matrix.Norms.L2Operator`，即 `EuclideanSpace` 上的算子范数。有限维里算子范数连续就是强连续。这不是 Stone 定理。

这些定理的 `#print axioms` 都是 `propext`、`Classical.choice`、`Quot.sound`。没有 `sorry`。

## 自伴与对称

三件事要分开：

1. `Matrix.IsHermitian`：有限矩阵 \(A^H=A\)。已证明其特征值共轭不变，Mathlib 的 `eigenvalues` 本身取在 \(\mathbb R\) 中。
2. `LinearMap.IsSymmetric`：算子定义在空间的每一个向量上。Hellinger–Toeplitz 说明它在完备空间上自动有界。
3. 无界自伴算子：定义域是稠密子空间，还要求算子闭，并且定义域等于伴随的定义域。Mathlib 没有这个定理。形式上的 \(\langle Tx,y\rangle=\langle x,Ty\rangle\) 不是这条性质。

实谱不推出谱等于黎曼零点的虚部。`Xi_neg` 的偶对称也不推出零点为实数。

## Stone 定理

经典陈述需要：复 Hilbert 空间上的强连续酉群 \(U(t)\)，满足 \(U(0)=I\) 和 \(U(t+s)=U(t)U(s)\)。结论是存在唯一的自伴算子，可能无界，使得 \(U(t)\) 由它的函数演算生成。

Mathlib 中没有找到这条定理，也没有找到亏指标。因此不把它写成假设或公理。有限维情形已由矩阵指数直接证明，不依赖 Stone 定理。缺口记为 P8。

## Berry–Keating

见 `Research/Definitions.md` 的独立一节。候选是 \(xp\) 的对称化。定义域、对称性、本质自伴性、扩张唯一性、谱的类型都未证明。这个形式不是「黎曼零点算子」。

## 有限维到无限维

| 有限维已证明 | 无限维尚未具备 |
|---|---|
| Hermitian 矩阵特征值共轭不变 | 稠密定义域上的对称性 |
| `hermitian_spectral_theorem`：酉矩阵把矩阵变到实对角 | 无界自伴算子的谱定理 |
| \(U(t)=\exp(-itH)\) 的酉性、群性质和范数连续 | 无界生成元的函数演算，以及 Stone 定理的反向 |
| Hellinger–Toeplitz 给出全空间对称算子的有界性 | 这一定理的假设是算子定义在全空间 |
| 实谱 | 实谱与黎曼零点虚部的对应 |

## 构建

加入 `hermitian_spectral_theorem` 之前，`lake build` 为 `Build completed successfully (7503 jobs)`。该定理与第 4 周接口一起编译后的整库结果是 `Build completed successfully (7513 jobs)`。`#print axioms ATNP.hermitian_spectral_theorem` 为 `propext`、`Classical.choice`、`Quot.sound`。

## 等级

有限维表中的定理是 **A**。Berry–Keating 的候选写法是 **B**。Stone 定理、本质自伴和谱的类型是 **D**。整周维持 **B**。没有把错误定义标成 **C**。第一周验收仍是 **B**。

## 审核补充

外部审核阅读的是周报。下面三节是随后对照 Lean 与 Mathlib 源码写的。审核链接：<https://chatgpt.com/s/t_6b236b3973cc8191be9cecdba6a30ab7>。

外部审核的结论：有限维形式化在周报层面为 **A**，附带源码核对的条件；Berry–Keating 为 **B**；Stone 定理、无界自伴和亏指标为 **D**；整周 **B**，阶段性通过。有限维实谱不构成对黎曼猜想的直接贡献。矩阵指数是正向构造。Stone 定理是反向构造，本仓库没有把它写成定理。

### 内积约定

Mathlib 的 `InnerProductSpace` 在 `Analysis/InnerProductSpace/Defs.lean` 中规定：`conj_inner_symm` 为 `conj (inner y x) = inner x y`，`smul_left` 为 `inner (r • x) y = conj r * inner x y`。第一变元是共轭线性的。本仓库的 `finiteHilbert_inner_conj_symm` 写成 `conj (inner ℂ x y) = inner ℂ y x`，证明是 `inner_conj_symm y x`。

### 三个不能互相替换的概念

| 名称 | 陈述 | 定义域 |
|---|---|---|
| `IsSelfAdjoint` | `star a = a` | 星代数里的元素 |
| `Matrix.IsHermitian` | \(A^H=A\) | 有限矩阵 |
| `LinearMap.IsSymmetric` | \(\langle Tx,y\rangle=\langle x,Ty\rangle\) | 全空间上的线性映射 |

Hellinger–Toeplitz（`IsSymmetric.continuous`）要求算子定义在整个完备空间上。稠密子空间上的对称算子可以无界。该定理没有被推广到这种算子。

### 谱的三层

1. `hermitian_eigenvalue_conj_eq`：任意 Hermitian 矩阵、任意特征值 \(\mu\) 满足 \(\overline\mu=\mu\)。`Module.End.HasEigenvalue` 的定义是特征子空间非零（`genEigenspace ≠ ⊥`）。证明调用 `LinearMap.IsSymmetric.conj_eigenvalue_eq_self`，后者取出一个非零特征向量。
2. `hermitian_eigenvalues_mem_real_spectrum`：`Matrix.IsHermitian.eigenvalues` 的类型已经是 `n → ℝ`。成员关系 `hA.eigenvalues i ∈ spectrum ℝ A` 来自 Mathlib 的 `eigenvalues_mem_spectrum_real`。这是这些特征值落在实谱中，尚未给出全部谱定理。
3. `hermitian_spectral_theorem`：`A = Unitary.conjStarAlgAut ℂ _ hA.eigenvectorUnitary (Matrix.diagonal (RCLike.ofReal ∘ hA.eigenvalues))`，即 Mathlib `Matrix.IsHermitian.spectral_theorem`。`eigenvectorUnitary` 属于 `Matrix.unitaryGroup`。对角元由 `RCLike.ofReal` 从实特征值嵌入。这是有限维酉对角化。

前两层合在一起仍是第三层之前的事实。第三层仍是有限矩阵的定理。

### W03-03 酉元

`unitaryFlow H t = NormedSpace.exp ((-(t : ℂ) * I) • H)`。`unitaryFlow_mem_unitary` 的结论是 `unitaryFlow H t ∈ unitary (Matrix (Fin n) (Fin n) ℂ)`。`Unitary.mem_iff` 要求 `star U * U = 1` 且 `U * star U = 1`。证明先由 `hH.isSelfAdjoint`（`star H = H`）和纯虚标量得到斜伴随元，再调用 `NormedSpace.exp_mem_unitary_of_mem_skewAdjoint`。矩阵范数是 `open scoped Matrix.Norms.L2Operator` 下的 L2 算子范数。`exp` 需要 `NormedAlgebra ℚ`，文件里用 `NormedAlgebra.restrictScalars ℚ ℂ` 提供。\(U(0)=1\)、\(U(t+s)=U(t)U(s)\) 和范数连续已经证明。这组定理从 Hermitian 矩阵构造酉群。Stone 定理要求从强连续酉群恢复自伴生成元，Mathlib 中没有找到该定理。

### 仍分开的事项

对称性、自伴性、实谱、黎曼零点虚部、正向酉群、Stone 定理，各自保留自己的假设。\(Q_W(g)\ge 0\)、\(\mathcal V\) 的存在和黎曼猜想都没有被当作本周定理的前提。Berry–Keating 的定义域、闭性、伴随定义域、本质自伴和谱类型仍见 `Definitions.md`，等级 **B** 只覆盖候选写法。缺口 P8、P9 保持未证明。
