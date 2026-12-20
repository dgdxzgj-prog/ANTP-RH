# 第九个月第 4 周任务单：局部到全局与月末验收（W09-15 至 W09-18，Gate C）

| 项 | 内容 |
|---|---|
| 所属计划 | [`Month09.md`](Month09.md) V1.1 §五（W09-15 至 W09-18）、§7.1、§7.2 第 4 周、§7.3、§八、§十至§十二 |
| 启动 | 2026-12-20（第 3 周审核 B+，有条件通过，无需返工 Lean，先修订两处数学表述；审核意见归档于 [`Audit/Month09_Week03.md`](../../Audit/Month09_Week03.md)）。名义周期 2027-08-09 至 08-17，提前执行 |
| 状态 | 执行中 → 完成后停止，等待审核（月末） |

## 1. 审核意见与落实

| # | 审核要求 | 落实 |
|---|---|---|
| 0 | 先修订两处数学表述：「子式权重的整除谓词表达」；整数限制只保持固定阶数 \(r\) 的子式整除条件（例 \(I_2\to\mathrm{diag}(1,0)\)） | 已改：`TensorMultiplicity.md` §2、§4，`Week03.md` §2 加注；Lean 未改（`Audit/Month09_Week03.md` §七） |
| 1 | 子式权重推进到张量积：直和、Kronecker 积、展平秩与子式权重的兼容性、退化与零秩情形；精确定理，或可靠上下界及条件 | 新模块 `ATNP/Tensor/KroneckerRank.lean`：秩的 Kronecker 乘性、分块对角可加性（P37 展平部分）；张量积 / 直和的三个展平；模 \(p\) 下降的精确条件与亏量公式；子式整除在 Kronecker 积下的上界（乘积型子式精确）、1 阶精确、模 \(p\) 1 级下界；朴素公式的反例；零秩遮蔽。精确的 \(p\)-进公式（Smith 指数的最小和）只手写 + 数值核对，见 §3 |
| 2 | 真正连接 Frobenius / Dwork 与子式权重；做不到则保留为两个独立结果，不拼接成 Gate C 证明 | 新模块 `ATNP/Tensor/LocalGlobalGain.lean`：第 2 周的同余增长 / 升幂引理 ⇒ 展平子式获得额外 \(p\)-进赋值（精确为 \(j+r\)）。**但**：域上的秩对 Frobenius 迭代是盲的（Lean 定理）；Dwork 引理与 Artin–Hasse 系数不进入（依赖审计负对照）。Gate C 判定见 §5 |
| 3 | 主线 B 先完成 Gram 展开等式（P59），再谈正性；不引入未证的显式公式等价 | 新模块 `ATNP/Weil/GramExpansion.lean`：`explicitFormulaRHS` 线性、`mulConv` 双线性、`invol` 共轭线性 ⇒ 半双线性形式 `weilGramₛₗ`、展开 `weilGram_sum_sum`；Gram 矩阵 Hermitian，二次型等于 \(W\)，PSD ⇔ 跨度上 \(W\ge0\)。**不陈述正性** |
| 3′ | 主线 C 继续研究已有算子的谱性质，不增加新算子 | `TrackC-Week04.md`：只用冻结模块的已有定理，文档审计 |
| — | 不要再扩大抽象定义；只有局部结论则判 Gate C 未通过 | 本周新定义只有：`iTensorProd`、`iTensorSum`、`sumEmb`（张量运算，P37 所需）、`frobTensor`、`frobPair`（具体张量族）、`weilGramₛₗ`、`weilGramMatrix`（P59 所需）。没有新的抽象测量或增益定义 |

## 2. 参数（W09-15）

- \(p\)：素数；精确性定理另要 \(p\) 奇（\(p=2\) 的升幂反例 `ATNP/NumberTheory/DworkDivisibility.lean :: two_counterexample`）。
- \(r\ge0\)：Frobenius 迭代次数，\(q=p^r\)；\(r=0\) 允许（此时没有 Frobenius，界退化为输入同余）。
- \(j\ge1\)：输入同余的精度，\(p^j\mid u-v\)；精确性另要 \(p^{j+1}\nmid a-b\)、\(p\nmid a\)。
- \(w_p^{(t)}(M)\ge k\) 一律写成 `MinorDvd (p^k) t M`；Lean 没有数值函数 \(w_p^{(t)}\)。
- 不同素数的组合：只经由「两两互素 ⇒ 乘积整除」（`Finset.prod_dvd_of_coprime`），**不需要独立性假设**；非零性条件是固定一个非零 \(t\times t\) 子式 \(\Delta\)。

## 3. 开工核对（Mathlib v4.37.0，编译核对）

| 事项 | 结果 |
|---|---|
| Kronecker 积 | `Matrix.kroneckerMap`、`Matrix.mul_kronecker_mul`、`Matrix.det_kronecker`（方阵）存在；**秩公式没有**，本周自证 `rank_kronecker`（经秩分解 \(A=CR\)） |
| 分块对角 | `Matrix.fromBlocks`、`Matrix.det_fromBlocks_zero₂₁` 存在；秩公式没有，本周自证 `rank_fromBlocks_zero` |
| 秩分解 | 没有现成；由 `Submodule.mem_span_range_iff_exists_fun` 自证 `exists_rank_factorization` |
| Smith 标准形（PID 上） | Mathlib 只有模层面的 `Submodule.smithNormalForm`，没有矩阵形式的不变因子与子式 gcd 的等式；精确 \(p\)-进公式本周**不形式化**（P60） |
| 半双线性 | `LinearMap.mk₂'ₛₗ`；`Matrix.PosSemidef` 需要 `open scoped ComplexOrder` |
| 正半定 | `Matrix.PosSemidef` 的定义为 Hermitian + 对一切 `Finsupp` 的二次型非负 |

## 4. 形式化范围（固定）

**`ATNP/Tensor/KroneckerRank.lean`**（张量层；导入 `TensorMultiplicity` 与 `Mathlib.LinearAlgebra.Matrix.Kronecker`；不导入数论层）：Kronecker 秩、分块对角秩、子式整除的 Kronecker 上界 / 1 阶精确 / 模 \(p\) 下界、幺模不变、反例、张量积与直和的展平、模 \(p\) 下降精确条件、亏量公式、零秩遮蔽。

**`ATNP/Tensor/LocalGlobalGain.lean`**（桥接层）：导入**恰好** `ATNP.NumberTheory.DworkDivisibility` 与 `ATNP.Tensor.KroneckerRank`。精度表述、Frobenius ⇒ 子式整除、LTE 精确、域秩盲、张量积存活、全局累计。

**`ATNP/Weil/GramExpansion.lean`**（Weil 层；导入 `RestrictedGram` 与 `Mathlib.LinearAlgebra.Matrix.PosDef`）：P59。

## 5. Gate C 判定准则（开工时固定，不事后调整）

计划 §5.4 与 §八停止条件，加上第 3 周审核第六节：Gate C 通过需要**一条**严格定理，同时满足：

1. 结论是 C6 意义下的张量测量（展平秩、张量秩、限制预序）或其严格变化；
2. 整除输入**经过** Frobenius 或 Dwork，且这一步不能被初等性质（\(a^p\equiv a\)、\(v_p\) 的乘法性、同余增长一类）替换；
3. 参数与非零性条件明确，不依赖未证的独立性。

候选 1（约化与秩下降）满足 1、3，不满足 2；候选 2（全局累计）满足 3，输入同候选 1；候选 3（Frobenius 迭代与权重）的输入经过第 2 周的升幂引理，但需要检查 1（结论是否是 C6 测量）与 2（是否只是同余增长）。月末判定写入 [`Audit/Month09.md`](../../Audit/Month09.md) §1。

## 6. P57：Dwork 引理是否进入第 4 周依赖链

**不进入。** 桥接层只用第 2 周的 `pow_dvd_pow_pow_sub_pow_pow`（同余增长 \(p^j\mid a-b\Rightarrow p^{j+r}\mid a^{p^r}-b^{p^r}\)）与 `not_pow_dvd_pow_pow_sub_pow_pow`（升幂精确，\(p\) 奇）。这两条是 `Int.emultiplicity_pow_sub_pow`（Mathlib 升幂引理）的推论，不涉及 Artin–Hasse 系数。机械证据：`scripts/Month09DependencyAudit.lean`「LocalGlobalGain bridge」负对照——三层证明依赖闭包中名字含 `ahCoeff`、`IsPIntegral`、`isPIntegral`、`DivWeightGE` 的常量个数为 0。所需系数范围：**空集**（连续第二周）。

## 7. 与计划的偏差

1. **新增张量层模块 `KroneckerRank.lean`.** 计划 §十三只列了 `LocalGlobalGain.lean`。张量积 / 直和的展平秩（P37）与子式整除（P58）属于张量层，按 C8 不应放在桥接层；单独成模块后，桥接层只做「数论输入 ⇒ 张量结论」。
2. **桥接层白名单.** 计划 C8 列出 `FrobeniusStructure`、`DworkDivisibility`、`TensorMultiplicity`、`ArithmeticTensorSpectrum`、`ArithmeticGain`。实际导入：`DworkDivisibility`（列出）与 `KroneckerRank`（**新增，张量层，计划未列**；它只传递导入 `TensorMultiplicity`、`ArithmeticTensorSpectrum`）。`FrobeniusStructure` 与 `ArithmeticGain` 未导入：前者本周无用；后者的接口只在文档中比较（W09-17），没有可以喂给它的上下界。
3. **新增 Weil 层模块 `GramExpansion.lean`.** `RestrictedGram.lean` 已审核，按约定新建模块而不修改。
4. **手写结论未形式化.** 精确的 Kronecker 子式权重公式（Smith 指数最小和）只手写并数值核对，列为 P60。（审核后更正：原写「2056 个随机实例」来自一次未保存脚本的早期探索运行，不可复现，不作证据；正式记录为 `scripts/month09_smith_check.py` 的 7920 例、0 个不符，见 `Audit/Month09_Week04.md` §3。）

## 8. 文档交付

| 交付 | 内容 |
|---|---|
| [`TensorMultiplicity.md`](../Definitions/Month09/TensorMultiplicity.md) §9 | 张量积与直和：秩公式、子式整除的上下界、精确公式（手写）、反例、零秩遮蔽 |
| [`Week04.md`](../WeeklyReports/Month09/Week04.md) | 周报 |
| [`TrackB-Week04.md`](../WeeklyReports/Month09/TrackB-Week04.md)、[`TrackC-Week04.md`](../WeeklyReports/Month09/TrackC-Week04.md) | 主线 B、C |
| [`Audit/Month09.md`](../../Audit/Month09.md) | Gate C 判定、W09-17 接口比较、五问审查、M09 验收表、分线验收、Gate 表、本月结束后的决策 |
| `OpenProblems.md`、`PROJECT_STATUS.md`、`RESEARCH_LOG.md`、`process.md` | 台账与状态 |
| `scripts/Month09Final.sha256` | 本月 8 个 Lean 模块冻结 |

## 9. 工程

`verify_month09.sh` 覆盖三个新模块（关键声明、恰好的导入、禁用引用与构造、文档短语、风格警告）、`Month09Final.sha256` 校验；`Month09Axioms.lean`、`Month09AxiomsAll.lean`、`Month09DependencyAudit.lean` 扩展（KroneckerRank 层；桥接层白名单 + 正对照 + Artin–Hasse 负对照；Gram 展开层）。`ATNP.lean` 增加三个导入与文档段。
