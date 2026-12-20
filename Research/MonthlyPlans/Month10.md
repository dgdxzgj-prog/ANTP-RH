# ANTP-RH 第十个月研发计划

**饱和斜率与算术超额（方向 B）**

| 项 | 内容 |
|---|---|
| 计划版本 | V1.0 |
| 制定日期 | 2026-12-20 |
| 方向依据 | 用户第十个月方向决策（2026-12-20，「方向决策与正式确认」）；决策材料 [`Month10_Proposal.md`](Month10_Proposal.md)（保留原文，不覆盖）；第九个月审核归档 [`Audit/Month09_Week04.md`](../../Audit/Month09_Week04.md)、月末审计 [`Audit/Month09.md`](../../Audit/Month09.md) §11；开放问题 P60–P62 |
| 计划周期 | 2027-08-18 至 2027-09-16（名义周期，接第九个月 2027-07-19 – 08-17；实际启动以用户批准为准，提前执行在周报中注明） |
| Git 分支 | `master` |
| 工具链 | Lean `v4.37.0` / Mathlib `v4.37.0`，未经用户确认不升级 |
| 状态 | **方向已由用户确认（方向 B）；本计划 V1.0 待用户批准后启动第 1 周。** 每周经审核通过后才启动下一周 |

本月最重要的研究目标：

\[
\text{局部算术约束}\;\Longrightarrow\;\text{整体超额}\;\Longrightarrow\;\text{上下界矛盾}.
\]

核心问题：**能否构造一个由固定算术机制决定的整数矩阵族，使其局部算术信息的累计量严格超过由矩阵高度和维数给出的无条件上界？** 本月的首要目标不是增加代码，而是回答这个问题。RH 未由本项目证明。

---

## 〇、制定时的机械核对与补充

本计划以用户意见为主体。下列各项是制定时对照仓库与本机 Mathlib 后的补充，不改变用户意见的方向。凡「制定时检索到」的 Mathlib 声明，只是文本检索定位，开工时须逐个编译核对。

| 编号 | 事项 | 处理 |
|---|---|---|
| C1 | **超额不可能无条件成立** | 对任意非零 \(\rho\) 阶子式 \(\Delta\)，\(G(M)\mid\Delta\)，故 \(\sum_{p\in S}\iota_p\le\iota\le\log|\Delta|/\rho\le h+\tfrac12\log\rho\le h+\tfrac12\log n\)（Hadamard）。因此 B-1 的目标不等式 \(\sum_S\iota_p>h+\tfrac12\log n\) **对任何具体矩阵都不成立**。B-1 的「通过」只能是：在明确的假设 \(E\) 下，机制**强制**该超额，从而与无条件上界矛盾，结论为 \(\neg E\)（一条无条件定理）。由此：(a) 假设 \(E\) 须在第 2 周开工时写定，不事后调整；(b) \(E\) 不得是平凡为假的命题，须说明它为何不是显然错误；(c) 任何「无条件超额」的论证必定有错，按错误处理，不按成果处理 |
| C2 | 上界常数 | 用户意见用 \(h+\tfrac12\log n\)（\(n\) 为列数）。由 C1 的推导可改进为 \(\tfrac12\log\rho\)；本月判定统一用用户给出的较弱形式，并在定义文档中同时记录两者。B-1 判据不因选用哪一个而放宽 |
| C3 | 高度定义 | 采用用户定义 \(h(M)=\log\max(1,\max_{i,j}|M_{ij}|)\)（`Month10_Proposal.md` 中缺 \(\max(1,\cdot)\)，以本计划为准）。张量积下 \(h(M\otimes N)=h(M)+h(N)\) 仍精确成立 |
| C4 | 冻结模块与量词 | `ATNP/Tensor/ArithmeticGain.lean`、`GainContradiction.lean` 在 `scripts/Month08Final.sha256` 中冻结，只导入不修改。`GainContradiction.lean :: not_unconditionalUpper_and_lower` 已证明：无条件上界与 `LowerBound` 不相容。所以本月的接口设计**只能**让 \(E\) 进入其中一侧（`UpperBound` 中的 `E s` 前提，或只在 \(E\) 下成立的下界）。若需要新的量词形式，在本月新模块中定义（仅 B-1 通过后） |
| C5 | Mathlib 工具（制定时检索到） | Smith 标准形只有子模形式 `Submodule.smithNormalForm`、`smithNormalFormCoeffs`（`LinearAlgebra/FreeModule/PID.lean`），无矩阵形式（与 P60 记录一致）；满秩子格的指数等于行列式绝对值（`LinearAlgebra/FreeModule/Finite/CardQuotient.lean`）；`Matrix.det_kronecker`、`det_fromBlocks_zero₂₁`；`Matrix.det_le`（`LinearAlgebra/Matrix/AbsoluteValue.lean`，\(|\det|\le\rho!\,x^\rho\)）；`ZLattice.covolume`。**未检索到 Hadamard 不等式**：Lean 中的上界若只用 `det_le`，得到 \(\iota\le h+\log\rho\)（弱于 C2），B-1 的形式化判据须与所证上界一致 |
| C6 | 名称区分 | **方向 B**（饱和斜率，主线 A 的本月方向）与 **主线 B**（Weil Gram，P62）是两回事；**方向 C**（插值行列式储备）与 **主线 C**（算术谱模型）、**Gate C** 也各不相同。文档中一律写全称 |
| C7 | 文件位置 | 定义文档按用户意见放在 `Research/Definitions/Month10_SaturatedSlope.md`（第九个月用子目录 `Definitions/Month09/`，本月按用户给定路径） |
| C8 | 基线脚本 | 中国剩余定理基线与已有数值见 `scripts/month09_postreview_checks.py`（检查 2、3a–3d，有限样本）。第十个月新脚本另建，不改该脚本的既有检查 |
| C9 | 外部材料 | 本月不使用外部 `openai/math`；若引用，标「外部声称，本项目未复核」（机械核对的文件事实除外），不复制、不导入。外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假设映射 |

---

## 一、本月研究定位

### 1.1 第九个月的起点

| 已有成果 | 已确认的限制 |
|---|---|
| 子式整除与模 \(p\) 展平秩下降的等价 | 秩下降不能反映 Frobenius 精度持续增长 |
| Frobenius 迭代得到 \(w_p^{(2)}=j+r\)（`frobPair`） | 高度增长约 \(p^r\)，归一化后精度收益趋于零 |
| Weil Gram 展开等式（P59） | Gram 正半定性未证 |
| 算术谱模型的完整刻画 | 谱计数与零点计数不匹配 |
| `ArithmeticGain` 抽象接口 | 抽象接口不能代替具体算术对象 |

本月不再把 Frobenius 放大本身当作主要突破路线，也不把现有 C6 展平秩直接当作最终测量。

### 1.2 方向选择

| 方向 | 本月处理 |
|---|---|
| **B：饱和斜率** | **选择.** 统一第九个月的局部子式整除结果；把局部 \(p\)-进信息与整体高度联系起来；实例化第八个月 `ArithmeticGain` 接口。这只是新的候选测量，不是已成立的算术增益 |
| A：保留 C6 | 不选择。有限域上 Frobenius 是恒等；Hadamard 幂的模 \(p\) 秩变化不是 Frobenius 特有 |
| C：插值行列式与乘积公式 | 储备，不单独启动。作为 B-1 的研究方向之一；若发现与 \(\zeta\) 或素数分布有关、局部小性可证的具体行列式，再考虑转向 |

### 1.3 本月决策记录（用户确认）

| 决策事项 | 确认意见 |
|---|---|
| 第十个月主方向 | 方向 B：饱和斜率 |
| 是否扩大 C6 测量定义 | 是，增加候选测量 \(\iota\) |
| 是否认定为算术增益 | 否，必须通过 B-1 |
| B-0 | 必须完成 |
| B-1 | 必须完成严格超额检验 |
| B-1 失败 | 停止方向 B，不进入 Lean |
| P60 | 只研究 \(t=\rho\) 特例，条件性启动 |
| 主线 B | 只保留 P62 |
| 主线 C | 暂停 |
| Gate A | 暂停并转出资源 |
| Gate C | 重新设计，不预先判定通过 |
| Gate D | 不作为本月必须通过的目标 |

### 1.4 本月不做

- 不扩充旧 C6 测量、Gate A 相关构造或当前算子的谱理论。
- 不在 B-1 通过前写任何方向 B 的 Lean 模块。
- 不扩展为完整 Smith 指数理论（P60 一般阶情形）。
- 不修改冻结模块（第七月 29、第八月 4、第九月 8 个）。

---

## 二、核心数学对象：饱和斜率

设整数矩阵 \(M\in\mathbb Z^{m\times n}\)，\(\rho=\mathrm{rk}_{\mathbb Q}M>0\)；\(L\subset\mathbb Z^n\) 为行格，饱和格 \(L^{\mathrm{sat}}=(L\otimes_{\mathbb Z}\mathbb Q)\cap\mathbb Z^n\)。

\[
G(M)=\gcd\{|\det M_{I,J}|:|I|=|J|=\rho\}=[L^{\mathrm{sat}}:L],\qquad
\iota(M)=\frac{\log G(M)}{\rho},\qquad
\iota_p(M)=\frac{v_p(G(M))\log p}{\rho},\qquad
\iota=\sum_p\iota_p .
\]

| 性质 | 陈述 | 现状 |
|---|---|---|
| 与第九个月的联系 | \(p^k\mid G(M)\iff\) `MinorDvd (p^k) ρ M`，故 \(\iota_p\ge k\log p/\rho\) | 定义层面直接成立；待写入定义文档 |
| 张量积 | \(G(M\otimes N)=G(M)^{\mathrm{rk}N}G(N)^{\mathrm{rk}M}\)，\(\iota(M\otimes N)=\iota(M)+\iota(N)\) | 手写草稿 + 数值 298 例；P60 的 \(t=\rho\) 特例 |
| 直和 | \(\iota(M\oplus N)=(\rho_M\iota(M)+\rho_N\iota(N))/(\rho_M+\rho_N)\) | 手写草稿 |
| 限制 | \(S=AMB\)、\(\mathrm{rk}S=\mathrm{rk}M\) ⇒ \(G(M)\mid G(S)\)，\(\iota(S)\ge\iota(M)\)；故 \(\iota\) 不是谱点 | 手写草稿 + 数值 364 例 |
| 高度上界 | \(0\le\iota\le h+\tfrac12\log n\) | 手写草稿 + 数值 400 例 |
| 局部累计 | \(\sum_{p\in S}k_p\log p\le\rho\,\iota\le\rho h+\tfrac{\rho}{2}\log n\) | 本月核心矛盾结构 |
| 接口 | `base` \(=L^{\mathrm{sat}}\)，`aug` \(=L\)，\(H=J=\log\mathrm{covol}\)，`charge` \(=0\)，`n` \(=\rho\)；由 \(\mathrm{covol}(L)=G(M)\,\mathrm{covol}(L^{\mathrm{sat}})\) 得 `configGain` \(=\iota\) | 手写草稿 |
| 中国剩余定理基线 | \(P=\prod_Sp\)，\(N=P+1\)，\(M=\begin{psmallmatrix}1&N\\N&1\end{psmallmatrix}\)，\(G=N^2-1=P(P+2)\)，\(\sum_S\iota_p/h\ge\tfrac12-o(1)\) | 数值（检查 3d） |

以上全部是手写结论或有限样本，**不是** Lean 定理。

---

## 三、第一周：B-0，饱和斜率的数学基础（W10-01）

名义 2027-08-18 至 08-24。

### 3.1 目标

回答 \(\iota\) 是否是一个定义严谨、具有良好代数行为的测量，而不是子式整除的改名。

### 3.2 任务

1. 严格定义 \(G(M)\)、\(\iota(M)\)、\(\iota_p(M)\)、\(h(M)\)，写明 \(\rho=0\)、零行、重复行等退化情形。
2. 手写证明 \(G(M)=[L^{\mathrm{sat}}:L]\)（行格由行生成，不要求行线性无关）。
3. 证明张量积可加性（经矩阵 Smith 标准形；写明所用 Smith 形式的存在性与幺模矩阵 Kronecker 积仍幺模）。
4. 证明直和的秩加权公式。
5. 证明保持秩的整数限制下 \(G(M)\mid G(AMB)\)，并说明秩下降时为何无结论（第九个月 \(I_2\to\mathrm{diag}(1,0)\) 型例子）。
6. 证明高度上界（C1、C2 两种常数）与局部整除下界。
7. 证明 \(\mathrm{covol}(L)=G(M)\,\mathrm{covol}(L^{\mathrm{sat}})\) 与 `configGain` \(=\iota\) 的精确等式。
8. **量词核对（强制交付）**：写出可容许配置族 `adm`（尺度 \(s\)、高度约束 \(h\le c(s)\)、维数约束），对**同一** `adm` 写出 `UpperBound` 与下界各自的量词；说明 \(E\) 进入哪一侧；说明在同一尺度下下界如何与对应上界比较（C4）。不能先对一个配置族证 \(\forall R\,\exists y\)，再对另一个尺度或配置族证上界。
9. 对照中国剩余定理基线，记录测量的局限；说明张量幂不放大归一化斜率（\(\iota/h\) 在张量积下取中间值）。

### 3.3 交付

- `Research/Definitions/Month10_SaturatedSlope.md`（定义、全部手写证明、量词设计、基线）。
- `Research/WeeklyReports/Month10/Week01.md`。
- B-0 数学证明审计记录（逐条：陈述、假设、证明要点、退化情形、证据级别）。
- 数值核对脚本（新建，有限样本，不是证明）。

### 3.4 验收

- **通过**：上述 9 项都有完整手写证明；定义的适用条件明确；量词一致。
- **停止**：若张量公式、归一化或 `ArithmeticGain` 接口存在无法解决的数学问题，停止方向 B，不进入 B-1。
- 不写方向 B 的 Lean 模块。

---

## 四、第二周：B-1，真正的算术超额（W10-02）

名义 2027-08-25 至 08-31。最高优先级研究关卡。

### 4.1 目标

寻找一个由固定算术规则决定的矩阵族，使局部整除信息产生真正的超额：

\[
\sum_{p\in S}\iota_p(M)>h(M)+\tfrac12\log n ,
\]

或在明确证明阿基米德小性后得到等价的严格矛盾条件。由 C1，这只可能在假设 \(E\) 下成立，结论是 \(\neg E\)。

### 4.2 开工时固定（不事后调整）

1. 假设 \(E\) 的精确陈述及其不是平凡为假的理由。
2. 「固定规则」的含义：矩阵元素是固定函数 / 幂级数在固定点的值或固定组合公式，只有尺寸参数；不能为指定素数集 \(S\) 调节自由参数。
3. 通过判据所用的上界形式（C2）。

### 4.3 候选与流程

候选：

1. Frobenius 扭曲的 Vandermonde / 插值矩阵；
2. Artin–Hasse 系数构造的 Hankel 矩阵；
3. 二项式系数矩阵中的 Kummer 进位结构。

每个候选依次完成：有限样本数值检查 → 完整数学猜想 → 明确假设 \(E\) → 证明局部下界 → 计算高度与维数 → 与中国剩余定理基线比较 → 判断是否存在严格超额。

### 4.4 交付

- `Research/WeeklyReports/Month10/Week02.md`。
- 候选矩阵族及数值检查脚本。
- B-1 手写证明，或明确的失败报告（每个候选在哪一步失败、差多少）。
- 中国剩余定理基线对照表。

### 4.5 验收

- **通过**：至少一个候选有完整的、可独立检查的超额证明（形式为 \(E\Rightarrow\) 超额 \(\Rightarrow\) 矛盾）。
- **停止**：没有候选超过基线，则正式停止方向 B；不以数值趋势代替定理；不进入 Lean。

---

## 五、第三周：条件性形式化或停止审计（W10-03）

名义 2027-09-01 至 09-07。

### 5.1 若 B-1 通过（B-2）

1. Lean 中以最高阶子式的 `Finset.gcd` 定义 \(G\)。
2. 形式化局部整除与 \(p\)-进赋值的关系（连接第九个月 `MinorDvd`）。
3. 形式化保持秩的整数限制性质（Cauchy–Binet，复用第九个月引理）。
4. 形式化张量积的 \(G\) 公式（P60 的 \(t=\rho\) 特例；评估经 `Submodule.smithNormalForm` 或直接的行列式因子论证）。
5. 实现饱和斜率与 `configGain` 的等式（新模块，冻结模块只导入）。
6. 新模块依赖审计。

只做 \(t=\rho\) 特例，不扩展为完整 Smith 指数理论。

### 5.2 若 B-1 未通过

- 不写上述 Lean 模块。
- 完成失败原因分析。
- 评估方向 C 是否出现符合启动条件的具体行列式。
- 不为填满研发周继续抽象形式化。

### 5.3 交付

`Research/WeeklyReports/Month10/Week03.md`，及相应 Lean 源码或停止报告。

---

## 六、第四周：条件性完成与月末审计（W10-04）

名义 2027-09-08 至 09-16。

| B-1 通过 | B-1 未通过 |
|---|---|
| 完成剩余必要 Lean 定理 | 归档 B-1 的否定结果 |
| 检查数学结论与形式化陈述一致 | 判断是否具备启动方向 C 的条件 |
| 验证 `ArithmeticGain` 的实际实例 | 保留第九个月已有的严格定理 |
| 公理、依赖、构建与冻结审计 | 提交下一阶段研究方向建议 |

交付：`Research/WeeklyReports/Month10/Week04.md`、`Audit/Month10.md`；更新 `Research/OpenProblems.md`（P60、P61、P62）。月末如实评价数学成果，不以 Lean 模块数量代替月度等级。

---

## 七、其他研究主线

### 7.1 主线 B：Weil Gram，只保留 P62（20%）

只研究 \(b<2a\) 的小支撑函数族：素数项消失时 \(W_{\mathrm{pole}}+W_{\mathrm{arch}}\) 是否形成半正定 Hermitian 形式。

1. 核对 Yoshida 与 Connes–Consani 的相关文献；
2. 核对支撑条件、归一化、函数空间与对偶约定；
3. 分别检查极点项与阿基米德项；
4. 寻找可严格陈述的半正定定理。

约束：文献声称不能当作本项目证明（外部声称，本项目未复核）；没有严格定理不增加 Lean 模块；即使证明小支撑正性，也不是含素数信息的完整 Weil 正性，不得作为 RH 的新证据。

### 7.2 主线 C：算术谱模型（暂停）

保留现有成果 \(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\)（\(\beta>1\)）。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。本月不扩充当前算子的谱理论，不宣称与零点直接对应；只有方向 B 或 C 产生新的、有算术意义的谱量时才重新评估。

### 7.3 Gate A：素数超额（暂停）

连续两个月未通过且无新输入，不再占用本月资源。保留历史构造与审计结果，不删除；出现新的数学输入才重新启动。

---

## 八、资源分配

| 工作项目 | 比例 | 约束 |
|---|---|---|
| 方向 B：B-0、B-1 | 55% | 前两周不写 Lean |
| 主线 B：P62 | 20% | 先文献与数学核验 |
| P60 最高阶特例 | 10% | 仅 B-1 通过后使用；B-1 不通过时不自动转成形式化工作量 |
| 工程与月末审计 | 15% | 冻结模块不修改 |
| 旧 C6 / Gate A / 谱模型扩展 | 0% | 暂停 |

---

## 九、红线

1. **不偷换概念.** \(\iota\) 是饱和斜率候选测量，不是 Strassen 谱点、渐近量或 von Neumann 熵。
2. **不用局部整除代替算术增益.** 必须超过中国剩余定理基线。
3. **不用有限数值代替一般证明.** 数值只负责筛选候选。
4. **不提前形式化.** B-1 没通过，不启动 B-2。
5. **不混淆上下界的量词.** 对同一个可容许配置族建立可比较的上下界。
6. **不把阶段性成功描述为 RH 证明.** Gate C、Gate D 与 Weil 正性各自独立验收。

另：P60 只关闭最高阶子式特例的相关部分，不代表完整 Smith 指数理论完成；任何「无条件超额」按 C1 视为错误。

---

## 十、Lean 工程与审计（仅 B-2 启动时）

1. Lean `v4.37.0`、Mathlib `v4.37.0`；不修改冻结模块；不新增 `axiom`；不用 `sorry`；不用 `native_decide`（`decide` 可用）。
2. 不用结构体字段假定要证明的性质；未证命题只以显式 `Prop` 参数出现；不建空文件或只有占位定义的模块。
3. 新模块放在张量层，只导入 Mathlib、`ATNP.Tensor.*` 与必要的第九个月模块；不导入 \(\zeta\)、L 级数、`PrimeExcess`；三层依赖审计（文件导入 / 声明调用 / 证明依赖）。
4. 关键定理 `#print axioms` 与全常量扫描；五问审查。
5. 每周：`lake build`；独立 git worktree 验证日志（首行 `commit: <sha>`）；记录 CI run。
6. 新增 `scripts/verify_month10.sh`、`Month10Axioms.lean`、`Month10DependencyAudit.lean`（首次出现 Lean 模块时建立）；月末 `scripts/Month10Final.sha256`。B-2 不启动则只有文档与 Python 脚本，CI 继续运行第三至第九月脚本。

---

## 十一、本月最终验收表

| 编号 | 验收项目 | 通过条件 |
|---|---|---|
| M10-01 | 饱和斜率定义 | 定义与退化情形完整（W10-01 第 1、2 项） |
| M10-02 | 代数性质 | 张量积、直和、限制三项手写证明完整 |
| M10-03 | 高度归一化 | 上界与局部下界手写证明；基线记录 |
| M10-04 | 接口与量词 | `configGain` 等式；同一 `adm` 上的量词设计 |
| M10-05 | B-1 超额 | 至少一个候选的完整超额证明，或完整失败报告 |
| M10-06 | 形式化（条件性） | 仅 B-1 通过：\(t=\rho\) 特例与接口等式的 Lean 定理 |
| M10-07 | 主线 B（P62） | 文献核对结论；可严格陈述的半正定定理或明确的否定 |
| M10-08 | 工程 | 构建、CI、冻结清单、依赖审计齐全 |

月末三种可能结果：

| 结果 | 月末评价 | 下一步 |
|---|---|---|
| B-0、B-1 均通过 | 重大数学进展 | 推进 Lean 与 Gate C 重新验收 |
| B-0 通过、B-1 失败 | 有价值的理论整理，没有算术突破（不评为研发失败） | 停止方向 B，评估方向 C |
| B-0 失败 | 新测量的基础不成立 | 停止方向 B，重新设计 Gate |

---

## 十二、本月文件结构

```text
Research/MonthlyPlans/Month10.md                 本计划
Research/MonthlyPlans/Month10_Proposal.md        方向决策依据（保留，不覆盖）
Research/MonthlyPlans/Month10_Week0N.md          周任务单
Research/Definitions/Month10_SaturatedSlope.md   定义与手写证明（W1 起）
Research/WeeklyReports/Month10/Week0N.md         周报
scripts/month10_*.py                             数值核对（有限样本）
ATNP/Tensor/SaturatedSlope.lean                  仅 B-1 通过后（名称届时确定）
Audit/Month10.md                                 月末审计
```

---

## 十三、待用户确认

1. 批准本计划 V1.0，启动第 1 周（B-0）。
2. C1 的解读：B-1 的「通过」只能是 \(E\Rightarrow\) 超额 \(\Rightarrow\) 矛盾的形式，\(E\) 在第 2 周开工时写定。
3. C7：定义文档路径按用户给定的 `Research/Definitions/Month10_SaturatedSlope.md`。

---

## 十四、边界声明

- RH 未由本项目证明；不声称 Weil 正性或「谱 = 零点」。
- \(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。
- 饱和斜率只是新的算术测量工具；只有严格的算术超额定理才可能推动路线取得实质进展。
- 外部 `openai/math`：外部声称，本项目未复核（机械核对的文件事实除外）；不复制、不导入；外部 gain 是几何张量价格之差，不是 von Neumann 熵，不假设映射。
- 审计边界：审核者未重跑 Lean。
