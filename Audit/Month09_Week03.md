# 第九个月第 3 周成果审核（归档）

归档日期：2026-12-20。审核对象：代码提交 `e588f24`（CI [run 50587174246](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50587174246) success）、补记提交 `71109f3`（CI [run 50587695892](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50587695892) success）、`Research/WeeklyReports/Month09/Week03.md`、`TrackB-Week03.md`、`TrackC-Week03.md`、`Research/Definitions/Month09/TensorMultiplicity.md`、`PrimeExcess.md` §3.12、`ATNP/Tensor/TensorMultiplicity.lean`、`ATNP/Weil/RestrictedGram.lean`、`Week03-verify.log`。以下为审核意见整理稿（保留结论与要求，略去引用链接）。

## 结论

**B+，有条件通过，允许进入第 4 周；无需返工 Lean 代码；建议先修订两处数学表述。** 不给 A−：本周计划最重要的验收项——张量积下的多重性——未完成；已证的是单个张量的模 \(p\) 展平秩下降判据，不是张量积、直和或 Strassen 谱测量下的多重性关系。

核心评价：本周找到了一个有数学内容的张量测量候选，但还没有证明它能承担路线所需的多重性增长任务。

## 一、主线 A

| 项 | 判定 | 说明 |
|---|---|---|
| 子式权重定义 | 通过 | 退化情形较完整。表述边界：Lean 形式化的是整除谓词 `MinorDvd`，**没有**构造取值于 \(\mathbb N\cup\{\infty\}\) 的数值函数 \(w_p^{(r)}\)；报告应称「子式权重的整除谓词表达」 |
| 未求和 Cauchy–Binet | 通过 | 足以支撑整除推导；按子集求和形式仍未证，保留 P58，不必返工 |
| 整数限制下子式权重单调 | 通过 | 三个展平均覆盖 |
| 局部整除 ⇔ 模 \(p\) 秩下降 | 通过 | 精确当且仅当；不是张量秩或 Strassen 谱测量的结论 |
| 张量积下的多重性 | 未完成 | P37 |
| 直和下的子式权重 | 未完成 | P58 |
| 数字位编码 | 通过 | 只是标签；不同辅助素数标签在实际张量输入中的独立性留给第 4 周 |
| 标签输入独立性 | 部分通过 | 尚未接入实际张量构造 |

**必须修订的逻辑限定。** 已证的是固定 \(r\) 的传递：\(S\le_{\mathbb Z}T\) 且 `MinorDvd p r (♭ᵢT)` ⇒ `MinorDvd p r (♭ᵢS)`。若限制使 \(\mathbb Q\) 上的秩下降，\(S\) 的 \(\mathbb Q\) 秩不再是 \(r\)，不能推出 \(S\) 相对自身 \(\mathbb Q\) 秩发生模 \(p\) 下降。例：\(T=I_2\)，\(S=\mathrm{diag}(1,0)\)：MinorDvd p 2 S 成立（二阶子式全为 0），但 \(\mathrm{rank}_{\mathbb Q}S=\mathrm{rank}_{\mathbb F_p}S=1\)。文档中「整数限制保持秩下降性质」应改为：整数限制保持固定阶数 \(r\) 的子式整除条件；若限制同时改变 \(\mathbb Q\) 上的秩，则不能仅凭该条件断言限制后的张量相对自身 \(\mathbb Q\) 秩仍发生模 \(p\) 秩下降。

## 二、主线 B

结构任务通过：各项拆分、极点项、常数项 \(\le0\)、共轭对称与实性。阿基米德积分项下界的变量替换与常数积分经检查成立，但仍是**手写数学论证**，不是形式化定理。Gram 矩阵只完成 Hermitian 性；展开等式 \(W(\sum c_ig_i)=\sum c_i\bar c_jW(g_i,g_j)\) 未证（卷积、对合与右侧对线性组合的相容性，素数项级数的可和性），P59 保持开放。未陈述正半定是正确的。本周没有正性结果。

## 三、主线 C

文档审计通过：预解式紧（Lean），非 Hilbert–Schmidt、非迹类（手写）；\(e^{-\beta H}\) 迹类 ⇔ \(\beta>1\)（手写）；\(\beta>1\) 时迹为 \(\zeta(\beta)\)（数值等式 Lean，迹解释手写）。\(\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着 \(H\) 的谱含非平凡零点信息。继续暂停 Prime Scattering。

## 四、P46

保持开放；H1(\(\mathbb Q\)) 与 `RoundStatement` 分开记录、三级状态区分正确。P46、P42 都不关闭。

## 五、工程

通过：`e588f24`、`lake build` 8089 jobs、两个新模块零警告、五个第九月模块 291 个常量无非标准公理、冻结哈希通过、无禁用构造、Month03–08 验证成功、第九月脚本 exit 0、独立 worktree 成功、CI success。隔离措施（张量层不导入数论层；`RestrictedGram` 不引入 `ExplicitFormulaStatement`、`PosSemidef`）予以肯定。审计边界：审核者未重跑 Lean。

## 六、第 4 周必须完成的工作

1. **子式权重推进到张量积**：研究 \(w_p^{(r)}(T\otimes S)\) 与因子权重的关系；直和、Kronecker 积、展平秩与子式权重的兼容性、退化与零秩情形。找能描述张量积后测量变化的定理；不能精确则给可靠上下界与适用条件。
2. **真正连接 Frobenius / Dwork 与子式权重**：能否从第 2 周的 Dwork 整除信息构造张量，使关键子式获得额外 \(p\)-进赋值？做不到则如实保留为两个独立结果，不拼接成 Gate C 的证明。
3. **主线 B 完成 Gram 展开等式**，先于任何正定性讨论；不引入未证的显式公式等价假设。主线 C 继续研究已有算子的谱性质，不增加新算子。

不要再扩大抽象定义。若最终只能证明前两周各自的局部结论，明确判定 Gate C 未通过，不降低验收标准。

## 七、项目方的处理记录

- 两处表述修订：`TensorMultiplicity.md` §2 增加「Lean 中只有整除谓词表达，没有数值函数」的说明并统一称呼；§4 关于整数限制的段落按审核意见改写并加入 \(I_2\to\mathrm{diag}(1,0)\) 的例子；`Week03.md` 同步加注。Lean 未改动。
- 阿基米德积分项下界在 `TrackB-Week03.md` 中已标为手写，再在标题处明确「手写数学论证，非形式化定理」。
- 第 4 周按第六节三项任务与计划 §五执行。
