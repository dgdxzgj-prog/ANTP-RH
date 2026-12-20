# 主线 C 第 4 周：谱、迹与素数信息——能证明什么联系

第九个月主线 C（阿代尔算子与谱理论，15%）；计划 [`Month09.md`](../../MonthlyPlans/Month09.md) §7.2 第 4 周（「谱、迹公式与素数信息之间是否有可证明的联系；继续或暂停建议」）。日期 2026-12-20。只做文档审计，不新建 Lean 模块，不修改冻结模块（`ATNP/Physics/*` 在 `scripts/Month07Final.sha256` 中）。按第 3 周审核：**不增加新算子**，只研究已有算子 \(H=\)`bcHam` 的谱性质。素数散射（R19）继续暂停。

对象：\(\ell^2(\mathbb N_{>0})\) 上 \(He_n=(\log n)e_n\)，最大定义域（`ATNP/Physics/ArithmeticSelfAdjoint.lean :: isSelfAdjoint_bcHam`、`dense_multDomain`）。

---

## 1. 谱的结构

| 结论 | 依据 |
|---|---|
| 特征值恰为 \(\{\log n:n\ge1\}\) | Lean：`ArithmeticSelfAdjoint.lean :: hasEigenvalue_bcHam_iff` |
| 每个特征值重数 1（\(n\mapsto\log n\) 严格单调，故两两不同） | Lean：`ATNP/Physics/BostConnes.lean :: arithEnergy_strictMono`；重数 = 对角元出现次数（手写，对角算子） |
| 核 = \(\mathrm{span}\{e_1\}\)，\(0\) 是最小特征值（基态唯一） | Lean：`BostConnes.lean :: arithEnergy_eq_zero_iff`（\(\log n=0\iff n=1\)）；\(H\ge0\)（手写，对角元 \(\ge0\)） |
| 谱 = 点谱 = \(\{\log n\}\)，无连续谱，只在 \(+\infty\) 聚集 | 手写：预解式紧（Lean `ArithmeticResolvent.lean :: isCompactOperator_bcResolvent`）⇒ 谱离散 |
| **谱是加法半群**：\(\log(mn)=\log m+\log n\) | Lean：`BostConnes.lean :: arithEnergy_mul` |
| 谱的「不可分解元」恰为 \(\{\log p\}\)；每个特征值唯一地写成 \(\sum_pv_p(n)\log p\) | 手写（算术基本定理 + \(\log p\) 在 \(\mathbb Q\) 上线性无关） |

**素数信息在这里是什么.** 谱作为加法半群由 \(\{\log p\}\) 自由生成：这是 \(\mathbb N_{>0}\) 的乘法结构，在**构造时**通过 \(He_n=(\log n)e_n\) 输入（第 1 周 §3 已指出）。等价地（手写，标准的「primon 气体」图像）：\(\ell^2(\mathbb N_{>0})\cong\bigotimes_p\ell^2(\mathbb N)\)（\(e_n\leftrightarrow\otimes_pe_{v_p(n)}\)，限制张量积），\(H=\sum_p(\log p)N_p\)，\(N_p\) 为第 \(p\) 个因子的数算子。这是谱结构的**重写**，不是从谱**推出**素数。

## 2. 计数函数与 Weyl 律（手写）

\(N(\Lambda)=\#\{n:\log n\le\Lambda\}=\lfloor e^\Lambda\rfloor\)。与 \(\zeta\) 非平凡零点的计数 \(N_\zeta(T)=\frac T{2\pi}\log\frac T{2\pi e}+O(\log T)\)（文献）比较：前者指数增长，后者 \(T\log T\) 增长。所以 **\(H\) 的谱不可能是零点纵坐标的集合**，也不可能通过保持计数的单调重标度变成它——这是一个可证明的**否定**联系（手写，初等）。

**与热迹的相容性（手写）.** \(\beta>1\) 时 \(\operatorname{tr}e^{-\beta H}=\int_0^\infty e^{-\beta\Lambda}\,dN(\Lambda)=\zeta(\beta)\)，而 \(N(\Lambda)\sim e^\Lambda\) 给出 \(\int e^{-\beta\Lambda}e^\Lambda d\Lambda=1/(\beta-1)\)：热迹在 \(\beta=1\) 的单极点正是 Weyl 律的指数增长。这是 \(\zeta\) 在 \(s=1\) 的极点，不是零点。数值等式的 Lean 部分：`ATNP/Physics/BostConnesZeta.lean :: ofReal_bcPartition_eq_riemannZeta`（\(\beta>1\)）；截断版 `ATNP/Physics/ArithmeticHamiltonian.lean :: tendsto_partitionFn_riemannZeta`。

## 3. 谱 \(\zeta\) 函数与行列式：不存在（手写）

- 谱 \(\zeta\) 函数 \(\sum_{n\ge2}(\log n)^{-s}\)：对一切 \(s\in\mathbb R\) 发散（\((\log n)^{s}=o(n)\)，项最终大于 \(1/n\)）；复 \(s\) 同理（绝对值同上）。所以没有 \(\zeta\)-正规化行列式 \(\det H\)，也没有经此途径的「谱行列式 = \(\xi\)」一类等式。
- 预解式的任何幂都不是迹类（第 3 周 §1），所以也没有 \(\operatorname{tr}(H-z)^{-k}\) 一类的迹公式。
- 唯一的迹是热迹 \(\operatorname{tr}e^{-\beta H}=\zeta(\beta)\)（\(\mathrm{Re}\,\beta>1\)）。它在临界带内不存在（非迹类），所以不能用来读出零点。

## 4. 迹公式与素数：能证明的与不能证明的

| 问题 | 结论 |
|---|---|
| 迹中有素数信息吗 | 有，但是输入的：\(\log\operatorname{tr}e^{-\beta H}=\sum_p-\log(1-p^{-\beta})\)（Euler 积，\(\beta>1\)；primon 气体的配分函数因子化）。这来自 §1 的张量分解，等价于算术基本定理 |
| 谱中有零点信息吗 | 没有可证明的联系；§2 证明了谱**不是**零点纵坐标（计数增长不同） |
| 有 Selberg / Guinand–Weil 型迹公式吗 | 本算子没有：没有「谱侧 = 几何侧（素数轨道）」的非平凡等式；热迹等于 \(\zeta(\beta)\) 是定义的直接重写（\(\sum n^{-\beta}\)） |

**警告（固定表述）.** \(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。

## 5. 主线 C 月末小结（计划 §7.2 验收五问）

| 问题 | 回答 | 依据 |
|---|---|---|
| (1) 算子作用在哪个 Hilbert 空间上 | \(\ell^2(\mathbb N_{>0})\)（`L2PNat`）；另有 \(L^2(\mathbb R)\) 上的平移群、\(L^2((0,\infty),dx/x)\) 上的伸缩群 | 第 1 周 |
| (2) 定义域是什么，是否稠密 | `multDomain`（\(\sum|w_nf_n|^2<\infty\)），稠密 | Lean `dense_multDomain`（第 1 周） |
| (3) 对称、自伴、本质自伴 | \(H\) 自伴（Lean）；\(H|_{c_{00}}\) 对称、不自伴、本质自伴（手写）；平移 / 伸缩生成元只有形式对称（Lean），自伴未证 | 第 2 周 |
| (4) 紧性、迹类、离散谱 | 预解式紧（Lean），非 Hilbert–Schmidt、非迹类（手写）；\(e^{-\beta H}\) 迹类 \(\iff\beta>1\)（手写）；谱离散、单重（Lean + 手写） | 第 3 周、本周 §1 |
| (5) 谱或迹中是否真实包含素数信息 | 包含，但全部是构造时输入的乘法结构（加法半群由 \(\log p\) 生成；Euler 积）；与零点没有可证明的联系，且谱可证明地不是零点纵坐标 | 本周 §1–§4 |

计划 §7.3 主线 C 最低验收（「至少一个已有算子模型的严格谱性质结论」）：**达到**（自伴、紧预解式、点谱的刻画、单重性均有 Lean 定理）。

## 6. 继续或暂停建议

**素数散射（R19）继续暂停.** 计划 §7.2 的三条重启条件逐条检查：

1. 构造不预先输入局部素数因子——**不满足**：\(H\) 的特征值就是 \(\log n\)。
2. 行列式或迹结构确实携带素数信息——部分：热迹的 Euler 积携带，但这是输入的；谱行列式不存在（§3）。
3. 谱结构能与临界线上的目标对象建立严格联系——**不满足**：§2 证明了否定方向。

建议：主线 C 对 \(H\) 的谱理论审计到此完成；第十个月不在 \(H\) 上继续投入。若将来重启，候选算子必须先满足条件 1，本项目目前没有这样的候选，也不为完成任务人为构造。

不声称：新的谱联系；「谱 = 零点」；RH。RH 未由本项目证明。
