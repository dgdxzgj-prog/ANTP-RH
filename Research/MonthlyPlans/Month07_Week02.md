# ATNP-RH 第七个月第 2 周任务单：整除结构、商映射与共享指标

版本 1.0 · 2026年12月19日（第 1 周独立审核 A−、通过、允许启动第 2 周；审核归档 `Audit/Month07_Week01.md`；**提前启动** 2026-12-19）  
周期：2027-05-27 – 06-02（名义）  
依据：[`第七个月开发计划.md`](../../第七个月开发计划.md)（版本 1.1）§4 第 2 周；`Audit/Month07_Week01.md` 第一节改进建议、第三节遗留问题、第五节第 2 周启动要求。  
状态：执行中；完成后写周报 `Research/WeeklyReports/Month07/Week02.md`，**停止，等待独立审核**。  
工具链：Lean `v4.37.0` / Mathlib `v4.37.0`。无 `sorry`，无新增公理。不修改 23 个冻结模块；第 1 周模块 `ArithmeticTensorModel.lean` 本周不改（哈希写入 `scripts/Month07Week01.sha256`，verify 检查）。

## 0. 对第 1 周审核意见的处理

| 审核条目 | 处理 |
|---|---|
| 五.1 区分命题 A / 命题 B；向量层模约化映射不得称为部分迹 | 两个命题分节、分名：命题 A 只用 `quotMap`（向量 → 向量）；命题 B 用 `conjReduce`（算子 → 算子）与第六月 `ptrace` 比较。模块 docstring 写明「It is **not** a partial trace」，verify 脚本 grep 这句 |
| 五.2 对 \(b=ac\)、\(\gcd(a,c)=1\) 实际计算商映射与偏迹的差异，检查是否对应固定向量收缩，不预设相等 | 引入一般的固定向量收缩 `vecContract a v`（\(=\mathrm{id}\otimes\langle v|\)）。证明：商映射经 CRT **就是**固定向量收缩 \(\mathrm{id}\otimes\langle\mathbf 1|\)（单个、未归一的全 1 向量）；部分迹是**标准基上所有** \(\mathrm{id}\otimes\langle z|\) 的共轭之和。由此精确差异：\(R\rho R^\dagger=\operatorname{Tr}_c\rho+\)（\(\mathbb Z/c\) 因子非对角元之和）。等式当且仅当这些和为零 |
| 五.3 \(N=12\) 整除图完整手算实例，形式化验证映射复合关系 | \(G_{12}\) 的 14 条覆盖边（`decide`）；一般定理「整除 ⟺ 沿覆盖边可达」；三条极大链 \(12\to1\) 给出同一映射；\(12\to4\to2=12\to6\to2\)；纤维表手算核对 |
| 五.4 保留反例；不能自然对应时作为数学障碍记录 | 反例 \(c=2\)、\(\chi=(|0\rangle-|1\rangle)/\sqrt2\)：共轭约化为 0、部分迹为 \(|\varphi\rangle\langle\varphi|\)，存在密度矩阵使共轭约化的迹为 0。障碍：\(\mathbb Z/p^2\not\cong\mathbb Z/p\times\mathbb Z/p\)（环同构）。均以定理形式保留，不改定义 |
| 一.1 区分「指标基数」与「向量空间维数」 | `finrank_siteIdx`：\(\operatorname{finrank}_{\mathbb C}(\mathrm{SiteIdx}\,a\to\mathbb C)=\prod_ia_i\)；对应表分列 |
| 一.2 熵 API：由密度矩阵性质导出 Hermitian | `entropy_reducedStateDep_ghzVec_of_density`（无 `hρ` 参数）。第 1 周模块不改，新定理放在本周模块 |
| 三.1 区间态 \(L\ge3\) | 仍未证，列入未决问题；本周不做 |
| 三.2 \(M=6\) 的 `Fin 2` 位点与 `PrimeSites` 未统一 | 仍未统一，列入未决问题；本周不做 |
| 三.3 逐位点归一化强于整体归一化 | 周报对应表注明；本周无新定理依赖此点 |

## 1. 数学对象与约定

- \(a\mid b\)：商映射 \(r_{a\leftarrow b}:\ell^2(\mathbb Z/b)\to\ell^2(\mathbb Z/a)\)，\(|x\rangle\mapsto|x\bmod a\rangle\)，即 \((r\psi)(y)=\sum_{x\equiv y\ (a)}\psi(x)\)。由 `ZMod.castHom` 诱导。
- **命题 A（向量层）**：函子性、恒等、满射；CRT 下 \(r_{a\leftarrow ac}=(\mathrm{id}\otimes\langle\mathbf 1|)\circ U\)，\(\langle\mathbf 1|=\sum_z\langle z|=\sqrt c\,\langle u|\)。
- **命题 B（算子层）**：\(R=\mathrm{id}\otimes\langle\mathbf 1|\)，\(R\rho R^\dagger\) 与 \(\operatorname{Tr}_c\rho\) 的比较。
- \(G_N\)：顶点 \(1..N\)，覆盖边 \(a\to b\)（\(b/a\) 素数）。共享指标：\(a,b\) 的公共商 \(\mathbb Z/\gcd(a,b)\)。

**边界**：全部有限维；不陈述极限、无限张量积；不出现 \(\zeta\)、Euler 因子或 \(n^{-s}\) 权重。

## 2. 任务

| 编号 | 内容 | Lean 声明 | 优先级 |
|---|---|---|---|
| W2-T1 | 命题 A：`quotMatrix`、`quotMap`、基向量、函子性、恒等、满射 | `ArithmeticDivisibility :: quotMap_comp`、`quotMap_self`、`quotMap_surjective` | P0 |
| W2-T2 | CRT 相容：\(r_{a\leftarrow ac}=\mathrm{id}\otimes\langle\mathbf 1|\) | `quotMatrix_eq_onesContract`、`quotMap_eq_sum_crt` | P0 |
| W2-T3 | 命题 B：固定向量收缩；部分迹 = 基上和；精确差异公式与等价条件；\(\mathbb Z/c\) 对角态相等；乘积态公式 | `vecContract_conj_apply`、`ptrace_eq_sum_vecContract`、`conjReduce_apply_eq_ptrace_add`、`conjReduce_eq_ptrace_iff`、`conjReduce_eq_ptrace_of_diag`、`conjReduce_pureState_tensorVec`、`ptrace_pureState_tensorVec` | P0 |
| W2-T4 | 反例 \(c=2\) 与障碍 \(\mathbb Z/p^2\) | `exists_conjReduce_trace_zero`、`not_nonempty_ringEquiv_zmod_sq` | P0 |
| W2-T5 | \(G_N\)：整除 ⟺ 可达；\(N=12\) 实例；路径无关；共享指标 gcd（交换方块、泛性质、唯一性） | `SharedIndexNetwork :: dvd_iff_reflTransGen`、`coverEdges_twelve`、`quotMap_twelve_chains`、`quotMap_gcd_comm`、`quotMap_factor_gcd`、`factor_gcd_unique` | P0 |
| W2-T6 | 审核跟进：finrank；无 `hρ` 熵定理 | `finrank_siteIdx`、`entropy_reducedStateDep_ghzVec_of_density` | P1 |
| W2-T7 | 工程：根导入；verify（新声明 grep、导入白名单、禁用 grep、docstring 边界、第 1 周模块哈希）；axioms / AxiomsAll / 依赖审计扩展；CI；干净工作树日志 | — | P0 |
| W2-T8 | 文档：\(N=12\) 手算（周报）；数值核对 `Research/Experiments/Month07/Week02/`；`Research/InformationGain.md` 更新；周报逐条正确性审查；台账 | — | P1 |

## 3. 验收

- 命题 A、B 分别有定理；任何地方不把 `quotMap` 称为部分迹。
- 商映射与部分迹的关系以**等式 + 等价条件 + 反例**给出，不以定义强行相等。
- \(N=12\) 的边表、链复合、gcd 实例形式化；手算表写入周报。
- 不能建立对应的部分（非互素分解、算子层不保迹）以定理形式记录为障碍。
- 周报对每个核心定理做五项正确性审查（`#print axioms` 不代替）。

## 4. 风险

- `decide` 在 \(N=12\) 的 144 对上可能过慢：退回逐边 `decide`（实际未发生）。
- 共享指标的「唯一性」只在「经由 \(r_{g\leftarrow a}\) 的分解唯一」意义下成立；「\(\gcd\) 是最大公共商」由 `Nat.dvd_gcd` 给出；其他意义（如与 lcm 的对偶、网络收缩的整体刻画）不在本周范围。
