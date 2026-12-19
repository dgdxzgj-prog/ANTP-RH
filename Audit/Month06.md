# Month 06 · 月末审计

状态：**第六个月月末审计已完成，独立评审建议等级 A−，通过。第七个月尚未启动，等待用户批准。** 第 4 周评审与月末评审归档于 `Audit/Month06_Week04.md`；本文件按月末评审的必须修正项修订（§10）。  
计划周期：2027-04-20 – 2027-05-19（实际提前执行：2026-12-18 – 12-19）。  
依据：[`第六个月开发计划.md`](../第六个月开发计划.md)（版本 1.0）§3 交付物、§5 验收标准；第 1–4 周独立评审（`Audit/Month06_Week02.md`、`Audit/Month06_Week03.md`、`Audit/Month06_Week04.md`；第 1 周评审结果记于第 1 周周报状态行）；第 4 周任务单 `Research/MonthlyPlans/Month06_Week04.md`。  
工具链锁定：Lean `v4.37.0` / Mathlib `v4.37.0`（未升级）。

> **数学边界（不变）**：本月没有证明 RH、Weil 正性、显式公式或「谱 = 零点」。关于 \(\zeta\)：只在实轴 \(\beta>1\) 上证明 \(Z(\beta)=\zeta(\beta)\)（`BostConnesZeta`，唯一导入 `riemannZeta` 的第六月模块，事后对接）。\(H\varepsilon_n=\log n\,\varepsilon_n\)、\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\)、\((H-i)^{-1}\) 紧——这些都**不**意味着 \(\operatorname{Spec}(H)\) 含有 \(\zeta\) 非平凡零点的信息；配分函数不是零点谱。

## 1. 四周交付总览

| 周次 | 周报自评 | 独立评审 | 最终状态 |
|---|---|---|---|
| Week 01 | A− | A− | 通过 |
| Week 02 | A− | A− | 通过 |
| Week 03 | A− | A− | 通过 |
| Week 04 | A− | A− | 通过 |

| 周次 | 模块 | 审核评级 | 核心成果 |
|---|---|---|---|
| Week 01 | `BostConnesAlgebra.lean` | **A−**（有条件通过） | \(\mathbb C[\mathbb Q/\mathbb Z]\) 星结构；正则表示 \(\ell^2(\mathbb N^\times)\) 中全部 Bost–Connes 关系；表示接口 `BCRep` |
| Week 02 | `BostConnesDynamics.lean` | **A−** | \(\sigma_t=\operatorname{Ad}U_t\)：星自同构、群律、生成元相位；`BCRep.twist`；`bcAlg` 及其闭包不变、闭包上范数连续；\(\beta>1\) 的 Gibbs 型态与生成元 / 单项式上的 KMS 关系 |
| Week 03 | `ArithmeticSelfAdjoint.lean`、`BostConnesKMS.lean`、`BostConnesZeta.lean` | **A−** | \(H=M_{\log n}\) 自伴；第五月酉群生成元 \(=-H\)，`StoneGeneratorStatement` 第一个实例；解析元形式 KMS 条件与 C*-动力系统 \((\mathcal A,\sigma)\)；\(Z(\beta)=\zeta(\beta)\) 桥接隔离 |
| Week 04 | `ScatteringRouteAudit.lean`、`Tensor/DensityMatrix.lean`、`BostConnesTruncation.lean`、`ArithmeticResolvent.lean` | **A−**（独立评审通过） | 冻结清单；P25；散射路线暂停；有限维密度矩阵、部分迹、熵；有限截断 \(\omega_N\to\omega_\beta\) 及误差界，\(\omega_N\) 非 KMS；紧预解式（R13） |

## 2. 交付物对照（计划 §3）

| 优先级 | 计划目标 | 实际交付（`文件 :: 声明`） | 状态 |
|---|---|---|---|
| P0 | \(\mathbb C[\mathbb Q/\mathbb Z]\) 星结构；\(\pi_n\) 自伴 | `ATNP/Physics/BostConnesAlgebra.lean :: bcInstStarRing`、`star_single`、`star_heckeProj`（TauCeti 路线，不计原创） | 完成 |
| P0 | 正则表示中 \(e(r)\)、\(\mu_n\) 的关系 | 同上 `:: adjoint_bcIso_mul_bcIso`、`bcIso_mul`、`bcIso_mul_adjoint_eq_heckeProj`、`bcIso_mul_bcPhase_mul_adjoint` | 完成 |
| P1 | 表示接口；群代数到 \(B(\ell^2)\) 的星同态 | `BCRep`、`BCRep.regular`、`bcRegular`、`bcRegular_star` | 完成 |
| P0 | \(\sigma_t\)：\(*\)-自同构、群律、生成元相位、保持生成代数及闭包 | `ATNP/Physics/BostConnesDynamics.lean :: bcEvol`、`bcEvol_add`、`bcEvol_bcPhase`、`bcEvol_bcIso`、`bcEvol_mem_bcAlg`、`bcEvol_mem_bcAlg_closure` | 完成 |
| P1 | 闭包上范数连续 | `continuous_bcEvol_of_mem_closure` | 完成 |
| P1 | \(\beta>1\) KMS 态 | 第 2 周 `kmsState`、`kms_monomial`（按值）；第 3 周 `ATNP/Physics/BostConnesKMS.lean :: kms_entireExt`、`isBCKMSState_kmsStateA`（解析元形式，Bratteli–Robinson Def. 5.3.1） | 完成（带域形式未做） |
| P0 | \(H\)：定义域、良定义、稠密、对称 | `ATNP/Physics/ArithmeticSelfAdjoint.lean :: multDomain`、`multOp`、`dense_multDomain`、`multOp_isFormalAdjoint` | 完成 |
| P1 | \(H\) 自伴 | `multOp_adjoint`、`isSelfAdjoint_bcHam`（TauCeti 结论相同，不计原创） | 完成 |
| P1 | 生成元 \(=-H\)；`StoneGeneratorStatement` | `generator_bcUnitaryGroup`、`stoneGeneratorStatement_bcUnitaryGroup` | 完成 |
| P1 | 有限维密度矩阵、部分迹、乘积态、熵最小接口 | `ATNP/Tensor/DensityMatrix.lean :: IsDensityMatrix`、`ptrace`、`posSemidef_ptrace`、`ptrace_kronecker`、`reducedState`、`entropy_nonneg`、`entropy_pureState`、`entropy_maxMixed` | 完成 |
| P2 | P25；P26–P28 复核 | `ATNP/Physics/ScatteringRouteAudit.lean :: det_piTensor`、`det_localSchemeB`；`Research/PrimeScattering.md` §7 | 完成（结论：散射路线暂停） |
| 必需 | 月末审计；第七月衔接 | 本文件 | 完成 |
| 计划外 | 截断对应（第 4 周审核建议 W4-T3）；紧预解式（R13） | `ATNP/Physics/BostConnesTruncation.lean :: norm_truncState_sub_kmsState_le`、`tendsto_truncState_apply`、`not_kms_truncState`；`ATNP/Physics/ArithmeticResolvent.lean :: isCompactOperator_bcResolvent` | 完成 |

## 3. 构建、公理与 CI 证据

### 3.1 统一入口

`scripts/verify_month06.sh`（`set -euo pipefail`，首行打印提交）：根导入 9 个第六月模块；**冻结清单** `sha256sum -c scripts/Month06Frozen.sha256`（第四月 8、第五月 6、第六月第 1–3 周 5 个模块）；关键声明 grep（第 4 周新增 37 条）；各模块禁用引用（\(\zeta\)、L 级数、零点、谱 API、第五月 Gibbs 数据；截断模块只放行 Gibbs 数据）；`BostConnesZeta` 不被 `ATNP/` 导入；`DensityMatrix` 只导入 Mathlib；docstring 边界语句；`sorry` / `axiom`；`lake build`、根模块与 9 个模块逐个 `lake env lean`；Mathlib 调研脚本；公理清单；全常量扫描；依赖审计。

### 3.2 公理清单

| 范围 | 方法 | 结果 |
|---|---|---|
| 脚本列出的 323 个声明（W1 76 + W2 74 + W3 84 + W4 89） | `scripts/Month06Axioms.lean`，脚本核对条数 | 全部只依赖 `[propext, Classical.choice, Quot.sound]` |
| 九个模块的**全部**常量 | `scripts/Month06AxiomsAll.lean` | BostConnesAlgebra 134、BostConnesDynamics 116、ArithmeticSelfAdjoint 50、BostConnesKMS 89、BostConnesZeta 1、ScatteringRouteAudit 7、DensityMatrix 31、BostConnesTruncation 55、ArithmeticResolvent 40，共 523，非标准公理 0 |
| 源码 | `grep -rnE '\bsorry\b|^axiom '` | 无匹配 |

范围说明：全常量扫描覆盖第六月九个模块；第四、第五月模块由各自的 `AxiomsAll` 脚本覆盖（CI 中 Month 04 / 05 步骤），第一至三月由 `verify_month03.sh` 覆盖。

### 3.3 依赖审计（`scripts/Month06DependencyAudit.lean`）

| 项 | 结果 |
|---|---|
| 无 \(\zeta\) 组（7 个模块，467 个常量）闭包 | 7224 个常量；禁用项 0 |
| ATNP 模块白名单 | 12 个（`StoneGenerator`、`BostConnes`、`ArithmeticHamiltonian`、`LocalScattering`、`PrimeScattering` 与 7 个第六月模块），白名单外 0 |
| 桥接隔离 | `bcPartition` 闭包无 `riemannZeta`；桥接定理闭包有（正对照）；无 \(\zeta\) 组闭包不含桥接模块常量 |
| 截断组（`BostConnesTruncation`，55 个常量） | 闭包 5570 个常量；\(\zeta\) 类禁用项 0；第五月 `partitionFn` / `gibbsState` 出现（正对照）；ATNP 模块 6 个，白名单外 0 |
| `DensityMatrix` | 闭包中其他 ATNP 模块常量 0 |
| 结构字段 | `BCRep` 10 个字段、`StronglyContinuousUnitaryGroup` 5 个字段与已审定名单一致 |

统计口径说明：7224 是无 \(\zeta\) 组（467 个根常量）的传递依赖闭包规模，5570 是截断组（55 个根常量）的传递依赖闭包规模，523 是第六月九个模块自身的常量数（§3.2）。三者对应不同的根集合，闭包之间大量重叠，**不能相加**，也**不是代码规模**（闭包包含 Lean 核心与 Mathlib 常量）。

### 3.4 CI（每个提交与其自己的 run 绑定）

| 周 | 提交 | 内容 | CI run | 结论 |
|---|---|---|---|---|
| 计划 | `c8ba1b6` | 月计划、调研脚本、第 1 周任务单 | [50299325688](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50299325688) | success |
| W1 | `3ddb0eb` | 代码 | [50303812016](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50303812016) | success |
| W1 | `68188c1` | 文档 | [50304405938](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50304405938) | success |
| W2 | `b37ae83` | 代码 | [50436286733](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50436286733) | success |
| W2 | `e1bb632` | 文档 | [50436841991](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50436841991) | success |
| W3 | `599b158` | 代码 | [50441571621](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50441571621) | success |
| W3 | `7a662e3` | 文档 | [50442096600](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50442096600) | success |
| W4 | `0606314` | 代码 | [50446913295](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50446913295) | success |
| W4 | `effa3b4` | 文档与月末审计 | [50447589628](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50447589628) | success |
| 月末 | `ff9652f` | 评审归档与月末修订 | [50451108487](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50451108487) | success |

每个代码提交都有干净工作树日志（`Research/WeeklyReports/Month06/Week0k-verify.log`，首行为该提交）。本 CI 记录提交自身的 CI 见 `PROJECT_STATUS.md` 与提交历史。

## 4. 依赖图（模块）

```
第五月 BostConnes ─► BostConnesAlgebra (W1) ─► BostConnesDynamics (W2) ─┬─► BostConnesKMS (W3)
第五月 ArithmeticHamiltonian ─────────────────────┘ (diagUnitary)        ├─► BostConnesZeta (W3, 唯一 ζ)
第四月 StoneGenerator ─────────────────────────────► ArithmeticSelfAdjoint (W3) ─► ArithmeticResolvent (W4)
Mathlib ─► Tensor/DensityMatrix (W4) ─┐
第五月 ArithmeticHamiltonian + BostConnesDynamics ─┴─► BostConnesTruncation (W4)
第五月 LocalScattering + PrimeScattering ─► ScatteringRouteAudit (W4)
```

`BostConnesZeta` 只被根模块导入。

## 5. 开放问题（本月相关）

| 编号 | 本月状态 |
|---|---|
| P8 / P18 / P20 | Stone 定理一般形式未证；`StoneGeneratorStatement` 只对 `bcUnitaryGroup`；无界函数演算缺失 |
| P22 | 泛 Bost–Connes C*-代数未构造；一切结论在正则表示的像及其闭包中 |
| P23 | 解析元形式 KMS（W3）；带域形式（R12）、唯一性与分类（R14）、\(\beta\le1\)、相变未做。文献定位见 `Research/BostConnes.md` §8.1 |
| P24 | 紧预解式已证明，完整谱定理及其形式化仍开放（自伴、生成元 W3；紧预解式 W4；完整谱见 R16） |
| P25 | **关闭**（W4，独立评审确认） |
| P26–P28 | 复核后开放，**散射路线暂停**（`Research/PrimeScattering.md` §7.5；R19：不强行构造候选） |

第 4 周评审新增改进事项（`Audit/Month06_Week04.md` §三）：R16（P1）完整谱 \(\sigma(H)\) 未形式化；R17（P2）泛函空间 `Tendsto` 未组装；R18（P2）熵次可加性等未形式化；R19（P2）方案 B 之后无替代散射路线，保持暂停；R20（P2）核心入口与完整入口拆分，第七个月决定。R13 关闭。

## 6. 审计发现

1. **冻结**：19 个历史模块与 `599b158` 逐字节一致（`sha256sum -c`；`git diff 599b158` 为空）。第 4 周没有修改任何已审定定义。
2. **范数收敛的陈述**：截断态的算子范数误差界与界趋于 0 已证，但「\(\omega_N\to\omega_\beta\) 在泛函空间中」没有写成一个 `Tendsto`（实例合一超时，见第 4 周周报 §5.3）。审核时应按「误差界 + 逐点收敛」理解，不应读作已有泛函空间中的 `Tendsto` 定理。
3. **Mathlib 命名**：`isCompactOperator_of_locallyCompactSpace_dom` / `_rng` 的 docstring 与签名相反（`_dom` 是「到局部紧空间」）；本项目按签名使用，记录以免误读。
4. **根入口**（第 3 周审核 4.2）：`ATNP.lean` 导入桥接模块 `BostConnesZeta` 与 `ATNP.Weil.*`。声明层面的隔离由依赖审计保证，但「导入根模块」本身会把 \(\zeta\) 带入环境。建议见 §9。
5. **历史警告**：第五月 `ArithmeticHamiltonian.lean` 的长行 / 数字投影警告属冻结代码，未改；第六月九个模块零警告。

## 7. 边界核对（第六月禁止清单）

| 禁止项 | 核对 |
|---|---|
| 有限维 ≠ 无限维 | 截断态有限维密度矩阵表示与无限维态分开陈述；\(\omega_N\) 非 KMS 已证 |
| 代数星结构 ≠ C*-代数 | W1 只有星环；C*-性质只在 \(B(\ell^2)\) 的闭子代数上（W3） |
| 有限 KMS ≠ 分类 | 未声称分类 |
| 强连续酉群 ≠ 已证自伴生成元 | 只有 `bcUnitaryGroup` 一个群有证明 |
| 对称 ≠ 自伴 | 第四月生成元只有对称；\(H\) 的自伴单独证明 |
| 有限张量 ≠ 无限张量 | 无无限张量积 |
| 有限熵 ≠ 信息增益界 | `entropy` 只在有限维；无下界陈述 |
| 无循环局部散射因子 | 标量 Euler 通道标为「输入」，判为不合格 |
| 配分函数 ≠ 零点谱 | 见文首边界 |

## 8. 评级自查（计划 §5）

| 等级 | 条目 | 本月 |
|---|---|---|
| B | 星结构；正则表示关系；\(\sigma_t\) 自同构与相位；\(H\) 定义域 / 稠密 / 对称；密度矩阵与部分迹接口；散射否定结论归档；审计 | 全部满足 |
| B+ | `BCRep` 在 twist 下封闭；\(\beta>1\) KMS 态；\(H\) 自伴 | 全部满足 |
| A− | 生成元 \(=-H\) 与 `StoneGeneratorStatement`；闭包上范数连续；KMS 推广到单项式；熵基本性质；P25 | 全部满足 |

另有计划外：解析元形式 KMS 与 C*-动力系统（W3）、截断误差与收敛（W4）、紧预解式（W4）。

独立评审建议评级 **A−，通过**。削弱因素：多项结果是标准内容或按 TauCeti 路线自证（星结构、乘法算子自伴、部分迹），不计原创；全部在正则表示中，泛代数、KMS 分类、带域形式未做；散射路线结论为否定，没有合格的局部算术通道；KMS 分类、泛 Bost–Connes C*-代数、完整谱以及与 \(\zeta\) 零点的任何联系仍未解决；没有任何关于 \(\zeta\) 零点的进展（本月也不以此为目标）。

## 9. 对第七个月的建议（不启动）

1. **根入口拆分**（第 3 周审核 4.2）：新增 `ATNP/Core.lean`（不导入 `BostConnesZeta`、`ATNP.Weil.*`、`Analysis.ZetaBasics` 等）与保留现有 `ATNP.lean` 作为完整研究入口；历史 verify 脚本继续用 `ATNP.lean`，新增脚本对 `ATNP.Core` 做「环境中无 `riemannZeta`」的检查。需要用户决定后再改 lake 目标与 CI。
2. **有限张量模型**（计划 §10 第五阶段）：以 `DensityMatrix`（`reducedState`、`entropy`）为入口，在第五月 `piTensor` 的 `ι → n` 指标上构造 \(\mathcal H_N=\bigotimes_{p\in P_N}\mathcal H_p\) 的具体态；\(\mathcal H_p\) 的选取需独立动机，不以 \(\zeta\) 或 Euler 因子为输入。熵下界从明确有限模型出发，出现反例则保留反例。
3. **谱**：由紧预解式推出 \(\sigma(H)=\overline{\{\log n\}}\)（离散）是可行的小项目，但只是乘法算子的谱，不涉及 \(\zeta\)。
4. **KMS**：R12（带域形式）需要带域上的有界全纯函数与三线引理类工具；R14（分类）依赖 P22。两者都是长期项，不建议与第七月主线同时进行。
5. **散射**：保持暂停，除非出现满足 `Research/PrimeScattering.md` §7.4 条件 1–3 的候选。

## 10. 月末独立评审修订（2026-12-19）

依据第 4 周独立评审与第六个月月末评审（用户粘贴；第 4 周 A−，通过；月末 A−，通过，批准月末验收；归档 `Audit/Month06_Week04.md`）。不修改任何 Lean 代码，不改动历史提交与 CI 记录。

| 必须修正项 | 修订 |
|---|---|
| 状态行 | 文首改为「第六个月月末审计已完成，独立评审建议等级 A−，通过。第七个月尚未启动，等待用户批准。」 |
| 周次表 | §1 新增「周报自评 / 独立评审 / 最终状态」表，Week01–04 均为 A− / A− / 通过；Week 04 审核评级改为「A−（独立评审通过）」 |
| 月度评级 | §8 改为「独立评审建议评级 A−，通过」，保留原理由，补充散射路线无合格局部算术通道，以及 KMS 分类、泛 C*-代数、完整谱、与 \(\zeta\) 零点的联系仍未解决 |
| 统计口径 | §3.3 表后补充：7224 / 5570 / 523 是不同根集合的闭包规模或模块常量数，不能相加，不是代码规模 |
| 开放问题 | §5：P22、P23、P24、P26–P28 开放（P24 措辞按评审更新），P25 关闭；记录 R16–R20，R13 关闭 |
| CI | §3.4 补入文档提交 `effa3b4` 的 CI run 50447589628（success） |

**第六个月验收通过。第四、第五个月与第六个月第 1–3 周的冻结继续有效；第 4 周模块（`ScatteringRouteAudit`、`Tensor/DensityMatrix`、`BostConnesTruncation`、`ArithmeticResolvent`）按代码提交 `0606314` 的状态保留，未修改。**

**第七个月尚未启动，等待用户批准。** 评审建议：在用户确认后，先重新审视原始 `研发方案.md` 与累计开放问题，再编写第七个月计划。

持续警告（以后每次审计保留）：\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) **不意味着** \(\operatorname{Spec}(H)\) 含有 \(\zeta\) 零点信息。第六个月没有证明 RH、Weil 正性、显式公式或「谱 = 零点」。
