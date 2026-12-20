# 第九个月第 1 周任务单：有限域 Frobenius 与数域中的共轭类

| 项 | 内容 |
|---|---|
| 所属计划 | [`Month09.md`](Month09.md) V1.1 §二（W09-01 至 W09-05）、§六（P50）、§7.1、§7.2 第 1 周 |
| 启动 | 2026-12-20（用户批准；名义周期 2027-07-19 至 07-25，提前执行） |
| 状态 | 执行中 → 完成后停止，等待审核 |

## 1. 开工核对（计划 C1、C3、C4）

| 事项 | 结果 |
|---|---|
| 外部版本 | 上游 HEAD `25d68c0`（2026-12-19，「Merge pull request #10」）。只读副本 `d8a83e9` 与它之间 2 个提交；`git diff --quiet d8a83e9 25d68c0 -- lean/OAI/NumberTheory/ExtendedRiemannHypothesis` 成立，即 ERH 目录**逐字节未变**；`lean-toolchain`、`lake-manifest.json` 未变。新增内容是其他论文与模块（如 Tate 猜想、椭圆曲线的 RH）。本月外部引用继续写 `d8a83e9`，结论同样适用于 `25d68c0` |
| Mathlib 声明（编译核对） | `Nat.exists_prime_gt_modEq_one`、`Function.IsPeriodicPt.gcd`、`IsPeriodicPt.minimalPeriod_dvd`、`Polynomial.card_le_degree_of_subset_roots`、`ZMod.pow_totient`、`Nat.totient_prime_pow`、`ZMod.isUnit_iff_coprime`、`RingHom.ext_zmod`、`Ideal.algebraMap_quotient_injective`、`isConj_arithFrobAt`、`GaloisField.card`、`FiniteField.pow_card`、`pow_iterate`、`Finite.isField_of_domain` 均存在。`FiniteField.X_pow_card_sub_X_natDegree_eq` / `X_pow_card_sub_X_ne_zero` 已弃用，改用 `Polynomial.natDegree_X_pow_sub_X` / `Polynomial.X_pow_sub_X_ne_zero` |
| Mathlib 已有、只引用 | 有限扩张 Frobenius 的阶等于次数（`FiniteField.orderOf_frobeniusAlgEquivOfAlgebraic`）、有限域 Galois 群循环；`AlgHom.IsArithFrobAt`、`arithFrobAt`、`isConj_arithFrobAt`、`eq_of_isUnramifiedAt`。这些不计入本项目成果 |

## 2. 形式化范围（固定）

新模块 `ATNP/NumberTheory/FrobeniusStructure.lean`，只导入四个 Mathlib 模块（`FieldTheory.Finite.GaloisField`、`RingTheory.Frobenius`、`NumberTheory.PrimesCongruentOne`、`Dynamics.PeriodicPts.Defs`）；闭包不含 \(\zeta\)、L 级数、其他 `ATNP` 模块（计划 C8）。

| 任务 | 本项目证明的内容 |
|---|---|
| W09-02 有限域 | `d` 次 Frobenius 幂的不动点 ⇔ `gcd d n` 次的不动点；不动点数 \(\le p^{\gcd(d,n)}\)；轨道长度整除 \(n\)；\(n\ge2\) 时 Frobenius 非恒等；\(\mathbb F_4\) 中有长度 2 的轨道 |
| W09-03 \(\mathbb Z/p^r\) | \(r\ge2\) 时 \(x\mapsto x^p\) 非单射、非环同态；迭代在第 \(r-1\) 步稳定；\(x^{p^{r-1}}\) 是 Frobenius 不动点（Teichmüller）；非单位不动点为 0；单位不动点满足 \(x^{p-1}=1\)；\(\mathbb Z/9\)、\(\mathbb Z/27\) 实例（`decide`） |
| W09-04 数域 | 恒等映射是 \(Q\) 处的算术 Frobenius ⇔ 剩余次数为 1；Frobenius 共轭类只依赖下方素理想（Mathlib 的重述） |
| W09-05 辅助素数 | `AuxPrimeCond N B p`；任意多个互不相同的满足者存在（不经 L 级数）；与 \(N\) 互素；不整除任何非零 \(D\le B\) |

不做：\(p^{\gcd(d,n)}\) 的下界（等号）；\(\mathbb Z/p^r\) 中单位不动点恰为 \(p-1\) 个的一般证明；分圆域中 Frobenius 与 \(p\bmod N\) 的对应；其他同余类的辅助素数（需 Dirichlet，条件化，不进本模块）。这些登记为开放问题。

## 3. 并行支线

- P50：只读副本中按声明名读 `Admissible`、`gain`、`UnboundedGain`、`ArithmeticBound`、`Price.center`、`View.center`，写入 `GainComparison.md` §4.2。
- 主线 B 第 1 周：`TrackB-Week01.md`（现有 Weil 模块盘点）。
- 主线 C 第 1 周：`TrackC-Week01.md`（现有算子盘点）。

## 4. 工程

`scripts/verify_month09.sh`、`Month09Axioms.lean`、`Month09AxiomsAll.lean`、`Month09DependencyAudit.lean`；CI 增加 Month 09 步骤；`ATNP.lean` 增加导入与文档段。`lake build` 的风格 linter 对新模块零警告（`lake env lean` 不运行这些 linter，verify 脚本两者都查）。
