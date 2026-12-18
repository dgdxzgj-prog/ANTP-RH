# Month 05 · 月末审计

状态：**交付方自查，等待独立审核。** 本文件中的「自评」只是交付方对照计划的判断，评级由独立审核决定。  
计划周期：2027-03-21 – 2027-04-19（实际提前执行：2026-12-18）。  
依据：[`第五个月开发计划.md`](../第五个月开发计划.md)（版本 1.1）§3 交付物、§8 评级标准；[`Research/MonthlyPlans/Month05.md`](../Research/MonthlyPlans/Month05.md)；第 3 周审核意见（月末审计须纳入 P25、P26 与原始乘积不收敛）。  
工具链锁定：Lean `v4.37.0` / Mathlib `v4.37.0`（未升级）。

> **数学边界（不变）**：本月没有证明 RH、Weil 正性、显式公式、「谱 = 零点」或任何生成元的自伴性；没有导出 \(\zeta\) 或 \(\xi\)。Bost–Connes C*-代数、KMS 态分类、无界 Hamiltonian、迹类 / Fredholm 行列式、无限张量积均**未构造**。散射部分是**局部散射模型 / 有限维散射矩阵**：没有散射对、波算子或渐近完备性。配分函数 \(Z_N(\beta)\to\zeta(\beta)\) 只在实轴 \(\beta>1\) 上陈述，与零点无关。

## 1. 四周交付总览

| 周次 | 模块 | 审核评级 | 核心成果 |
|---|---|---|---|
| Week 01 | `ATNP/Physics/BostConnes.lean` | **A−**（数学 A−，工程 A） | \(\mathbb N^\times\) 作用于 \(\mathbb Q/\mathbb Z\)；挠点与纤维计数恰为 \(n\)；\(\pi_m\pi_n=\pi_{\mathrm{lcm}}\)；\(E(mn)=E(m)+E(n)\)；系数层演化（不是 C*-自同构） |
| Week 02 | `ATNP/Physics/ArithmeticHamiltonian.lean` | **A−**（数学 A−，Lean A，工程 A，研究边界 A−） | \(Z_N(\beta)\to\zeta(\beta)\)（实 \(\beta>1\)）；有限 Euler 恒等式与截断比较；有限维 Gibbs 态与 KMS 恒等式；\(\ell^2(\mathbb N^\times)\) 上对角酉群强连续 |
| Week 03 | `LocalScattering.lean`、`PrimeScattering.lean`（及 `ArithmeticHamiltonian` 遗留项） | **A−** | 标量通道（输入 Euler 因子）与 \(2\times2\) Cayley 通道（无 Euler 因子）临界线上酉；方案 A、方案 B 分别幺正；行列式按模型分别陈述；不同素数不交换；有限维 KMS 唯一性 |
| Week 04 | `GlobalScattering.lean`、`ArchimedeanChannel.lean` | 待审核 | 有序乘积收敛定理（不交换、极限酉、\(\det\) 收敛）；Cayley 模型原始乘积**不收敛**、对角归一化不绝对收敛；Gaussian 局部积分算得 \(\Gamma_{\mathbb R}\) |

## 2. 交付物对照（计划 §3）

| 优先级 | 计划目标 | 实际交付（`文件 :: 声明`） | 状态 |
|---|---|---|---|
| P0 | 正整数乘法半群作用于 \(\mathbb Q/\mathbb Z\)；\(E(mn)=E(m)+E(n)\) | `ATNP/Physics/BostConnes.lean :: ratCircleAction`、`ncard_fiber`、`heckeProj_mul`、`arithEnergy_mul`（`ncard_torsion` 按 TauCeti 路线，不计为原创） | 完成 |
| P0 | 有限配分函数、有限 Euler 恒等式、\(\beta>1\) 上 \(Z_N(\beta)\to\zeta(\beta)\) | `ATNP/Physics/ArithmeticHamiltonian.lean :: partitionFn`、`tendsto_partitionFn_riemannZeta`、`hasSum_factoredNumbers_eulerFactor`、`partitionFn_le_eulerProduct`、`eulerProduct_le_tsum`（无限层读自 Mathlib `riemannZeta_eulerProduct_tprod`） | 完成 |
| P1 | 非平凡局部散射矩阵及临界线幺正性 | `ATNP/Physics/LocalScattering.lean :: localS_mem_unitary`（Cayley 通道，无 Euler 因子）；`norm_eulerRatio_criticalLine`（标量通道，**输入** Euler 因子） | 完成 |
| P1 | 有限全局模型幺正性（两种方案分别） | `ATNP/Physics/PrimeScattering.lean :: schemeA_mem_unitary`、`piTensor_mem_unitary`、`schemeB_mem_unitary` | 完成 |
| P1 | 有限维行列式公式（按模型） | 方案 A：`det_schemeA`；方案 B：只有两因子（Mathlib `Matrix.det_kronecker`、`det_localS_kronecker`），一般有限族**未证**（P25） | 部分 |
| P2 | 无穷乘积收敛（有序，自证） | `ATNP/Physics/GlobalScattering.lean :: cauchySeq_orderedProd`、`tendsto_orderedProd_unitary`；正面例子 `tendsto_orderedProd_cayleyS`。**只有固定 \(t\) 的逐点版本**；计划中的紧集一致收敛未做。具体 Cayley 模型**不满足**条件：`not_tendsto_localSchemeA`、`not_summable_norm_diagonal_mul_localS_sub_one` | 定理完成；具体模型为否定结果 |
| P2 | 极限幺正性（指明拓扑） | `tendsto_orderedProd_unitary`：固定 \(n\times n\)、\(L^2\) 算子范数，极限酉由 `isClosed_unitary`；只在极限存在时成立 | 完成 |
| P2 | 正则化行列式：候选定义、条件定理或障碍报告 | 障碍报告：`Research/PrimeScattering.md` §6.3（四条路线：定义、拓扑、唯一性、不采用的理由）、§6.4（方案 B）。无 Lean 代码 | 障碍报告 |
| P2 | Archimedean 通道与 Gamma 因子来源 | `ATNP/Physics/ArchimedeanChannel.lean :: archZeta_eq_Gammaℝ`、`archZeta_conj`、`norm_archS_criticalLine`、`archS_eq_Gammaℝ_div`；Gaussian 为输入，定义中无 \(\Gamma\)（脚本检查） | 完成（经典 Tate 计算，非新数学） |

计划 §1 的五个问题：Q1、Q2 有算术骨架与实轴上的严格连接；Q3、Q4 有有限维模型；**Q5（全局乘积能否收敛并产生谱行列式）对本月模型的回答是否定的**（§5）。

## 3. 构建、公理与 CI 证据

### 3.1 统一入口

`scripts/verify_month05.sh`（`set -euo pipefail`）：根导入六个模块、关键声明 grep、`BostConnes.lean` 不引用 \(\zeta\)、四个散射模块不引用 `riemannZeta`/`completedRiemannZeta`/L 级数/零点/`spectrum`、Archimedean 定义体不含 `Gamma`、源码无 `sorry`/`axiom`、`lake build`、六个模块逐个 `lake env lean`、调研名称 `#check`（`scripts/Month05MathlibSurvey.lean`）、`scripts/Month05Axioms.lean` 的 175 条 `#print axioms`、全常量扫描 `scripts/Month05AxiomsAll.lean`。CI `lean_action_ci.yml` 依次运行 Month 03、04、05 三个脚本。

### 3.2 公理清单

| 范围 | 方法 | 结果 |
|---|---|---|
| 脚本列出的 175 个定理（W1 51 + W2 41 + W3 55 + W4 28） | `scripts/Month05Axioms.lean`，脚本核对条数 | 全部只依赖 `[propext, Classical.choice, Quot.sound]` |
| 六个模块的**全部**常量 | `scripts/Month05AxiomsAll.lean`（沿用第四月做法：模块须在 `env.header.moduleNames` 中，逐模块计数，计数为 0 或存在非标准公理即报错） | BostConnes 102、ArithmeticHamiltonian 91、LocalScattering 54、PrimeScattering 35、GlobalScattering 48、ArchimedeanChannel 12；`constants scanned: 342; with non-standard axioms: 0` |
| 源码 | `rg '\bsorry\b|^\s*axiom '` | 无匹配 |

范围说明：全常量扫描只覆盖第五月六个模块；第四月八个模块由 `scripts/Month04AxiomsAll.lean`（203 个常量）覆盖，第一至三月由 `verify_month03.sh` 的 57 个声明审计。不代表整个仓库已全常量扫描。

### 3.3 CI（每个提交与其自己的 run 绑定）

| 周 | 提交 | 内容 | CI run | 结论 |
|---|---|---|---|---|
| 计划 | `639f38e` | 月计划、启动调查、第 1 周任务单 | [50265556655](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50265556655) | success |
| 计划 | `3a9a855` | 计划 1.1（TauCeti 只读参考） | [50266636430](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50266636430) | success |
| W1 | `0d9c4b7` | 代码 | [50269240964](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50269240964) | success |
| W1 | `e748339` | 文档 | [50269862274](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50269862274) | success |
| W2 | `3516762` | 代码 | [50273110755](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50273110755) | success |
| W2 | `0cccacf` | 文档 | [50273681844](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50273681844) | success |
| W3 | `3b73d0c` | 代码 | [50285609524](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50285609524) | success |
| W3 | `393a815` | 文档 | [50286210856](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50286210856) | success |
| W4 | `2e5226a` | 代码 | [50291989175](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50291989175) | success；日志含 175 项公理与 342 个常量的扫描结果 |
| W4 | （本文件所在提交） | 文档 + 月末审计 | 见 `PROJECT_STATUS.md` | — |

干净工作树日志（首行为 SHA）：`Research/WeeklyReports/Month05/Week01-verify.log`（`0d9c4b7`）、`Week02-verify.log`（`3516762`）、`Week03-verify.log`（`3b73d0c`）、`Week04-verify.log`（`2e5226a`）。

## 4. 依赖图

完整依赖见 [`Research/ProofDependencies/Month05.md`](../Research/ProofDependencies/Month05.md)（W1–W4 各一节）。主干：

```
BostConnes (W1: Q/Z, N^×, π_n, E)
 ├─ ArithmeticHamiltonian (W2: Z_N, Euler, Gibbs/KMS; W3 遗留: 共轭、KMS 唯一性)
 └─ LocalScattering (W3: 标量通道[输入 Euler 因子], Cayley 通道)
      └─ PrimeScattering (W3: 方案 A, 方案 B)
           ├─ GlobalScattering (W4: 有序乘积收敛; Cayley 模型不收敛)
           └─ ArchimedeanChannel (W4: Gaussian → Γ_ℝ; archS)
```

`ArithmeticHamiltonian` 中的 `tendsto_partitionFn_riemannZeta` 使用 Mathlib 的 `riemannZeta`（实轴 \(\beta>1\) 上的值）；四个散射模块不引用 \(\zeta\)（脚本检查）。没有任何节点依赖 RH、Weil 正性、显式公式或未证 `Prop`。

## 5. 开放问题（本月相关）

| 编号 | 问题 | 月末状态 |
|---|---|---|
| P22 | Bost–Connes C*-代数（半群交叉积） | 未构造；只有群代数层与系数层演化 |
| P23 | Bost–Connes KMS 分类与相变 | 只作文献记录；有限维 KMS 唯一性对一切 \(\beta\) 成立、无相变（`eq_gibbsState_of_kms`），不能据此谈 Bost–Connes 相变 |
| P24 | \(\ell^2(\mathbb N^\times)\) 上的无界 \(H\) | 未构造 |
| P25 | 方案 B 一般有限族行列式公式 | **未证**（只有两因子情形）。本周未处理，状态不变 |
| P26 | 不输入 Euler 因子而行列式携带算术信息的通道 | **开放**。W4 加强了障碍：Cayley 模型 \(\det\equiv1\) 且原始乘积不收敛（Lean）；对数行列式无可正则化内容；Archimedean 通道的 \(\Gamma_{\mathbb R}\) 来自输入的 Gaussian，不解决本问题 |
| P27 | 条件收敛 / 有原则的正则化 | 开放（W4 登记）。对角归一化不绝对收敛（Lean）；与 \(t\) 无关的酉归一化不在两个 \(t\) 上都绝对收敛（手算）；条件收敛未判定 |
| P28 | 方案 B 无限张量积 | 开放（W4 登记）。von Neumann 构造的充分条件对 \(\pm S_p\) 与任意参考向量都失败（手算）；工具缺失 |

详见 [`Research/OpenProblems.md`](../Research/OpenProblems.md)。

## 6. 审计发现

| 编号 | 发现 | 处理 |
|---|---|---|
| A5-1 | 计划 §5 第 4 周要求「在 \(K\) 上一致收敛」，交付的是固定 \(t\) 的逐点收敛 | 如实记录（§2、周报 §3）；未补做 |
| A5-2 | 计划列出的模块 `ScatteringDeterminant.lean` 未创建，改为 `ArchimedeanChannel.lean` | 正则化行列式的结论是障碍报告（无代码），模块按内容命名；任务单 §1 已说明 |
| A5-3 | 计划列出的 `Research/ScatteringConjectures.md`、`Research/ScatteringDependencies.md` 未创建 | 内容分别在 `Research/PrimeScattering.md`（§5、§6 的观察与路线比较）与 `Research/ProofDependencies/Month05.md` 中；不单独建文件 |
| A5-4 | 收敛定理的正面应用只针对「生成元可和」的 Cayley 通道，这是人为构造的例子；本月的具体模型不满足条件 | 如实记录；`not_tendsto_localSchemeA` 等否定结果写入验收材料 |
| A5-5 | §6.3、§6.4 中若干结论为手算或文献引用（与 \(t\) 无关的归一化、标量对数展开的不绝对可和性、素数 zeta 延拓的奇点、von Neumann 条件） | 文档逐条标注 [手算] / [文献]；不计为 Lean 成果 |
| A5-6 | `ncard_torsion` 按 TauCeti 路线自证；`eq_gibbsState_of_kms` 与 TauCeti `Matrix.IsHermitian.isKMSState_iff_eq_gibbsState` 同类 | 不计为原创（W1、W3 周报已注明） |
| A5-7 | Archimedean 计算是经典 Tate 计算 | 不计为新数学；价值在于来源（Gaussian 输入 → 积分 → \(\Gamma_{\mathbb R}\)）可审计 |
| A5-8 | 全常量扫描只覆盖第五月模块 | §3.2 范围说明 |

## 7. 边界核对（审核约束逐项）

| 约束 | 核对 |
|---|---|
| 不写 \(\xi\)/\(\zeta\) 进模型后称推导 | 标量通道标注「输入 Euler 因子」；四个散射模块无 \(\zeta\) 引用（脚本）；Archimedean 定义无 `Gamma`（脚本） |
| 不把有限结果当无限结果 | 有限维部分积酉性与极限酉性分开；`norm_archS_mul_eulerRatioProduct` 只对有限 \(N\) |
| 不把配分函数当零点谱 | \(Z_N\to\zeta(\beta)\) 只在实 \(\beta>1\) |
| 不把有限维酉性当无限维极限酉性 | `tendsto_orderedProd_unitary` 只在可和条件下给出极限酉性 |
| 不把 \(\det=1\) 的 Cayley 模型包装为导出 \(\zeta\)/\(\xi\) | P26 保持开放 |
| 方案 A、B 不混用极限空间 | `Research/PrimeScattering.md` §6 分开；方案 B 的极限只有障碍报告 |
| 不为得到 \(\xi\) 反向设计正则化 | 需素数 zeta 延拓的正则化不采用（§6.3 路线 2） |
| 区分 \(\mathbb A_{\mathbb Q}\)、\(\mathbb A_{\mathbb Q}/\mathbb Q^\times\)、\(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\) | 本月未涉及阿代尔对象；Archimedean 通道只在 \(\mathbb R_{>0}\) 上积分 |

## 8. 评级自查（计划 §8）

| 等级 | 标准 | 核对 |
|---|---|---|
| B | Bost–Connes 骨架与有限素数散射模型已建立 | 满足（骨架只到群代数 / 系数层，C*-代数未构造） |
| B+ | 具体局部矩阵临界线幺正性、有限全局模型幺正性、按模型分别陈述的行列式公式、配分函数与 \(\zeta\)（\(\beta>1\)）的严格连接 | 满足；方案 B 行列式只有两因子（P25） |
| A− | 一个真正非平凡的收敛定理（有序矩阵乘积），以及可信的 Archimedean 通道候选（来源写明，不硬编码 \(\Gamma\)） | 字面条件满足：`tendsto_orderedProd_unitary`；`archZeta_eq_Gammaℝ`（Gaussian 输入，定义无 \(\Gamma\)） |

**削弱因素**（交付方认为审核应当考虑）：

1. 收敛定理本身是标准论证（Cauchy 判据 + 酉群闭），非平凡之处只在「不用交换性」；只有逐点版本。
2. 本月的具体 Cayley 模型**不满足**收敛条件，正面例子是人为的可和生成元。
3. Archimedean 通道是经典 Tate 计算。
4. 阶段性关键问题对本月模型是否定回答；P25 未证。

自评：**A− 的字面条件满足**；若审核认为上述削弱因素使收敛定理不够「真正非平凡」，则应为 **B+**。最终评级由独立审核决定。

## 9. 对第六个月的建议（不启动）

研发方案对阶段性关键问题的表述是：如果不能在不预先写入 \(\xi\) 的前提下导出谱行列式，「这条路线需要重新设计」。本月的结论是：

- Cayley 模型：生成元 \(\propto\log p\) 导致 \(S_p\to-I\)，无极限，\(\det\equiv1\)。
- 标量模型：行列式就是输入的 Euler 因子；临界线上绝对收敛失败，正则化需引入 \(\zeta\)。

因此建议第六个月**重新设计路线**，而不是在本月模型上叠加正则化。可考虑的方向（只列出，不评估、不启动）：耦合随 \(p\) 衰减且有独立动机的局部模型（修改本身须写入独立性审计）；以 Bost–Connes 动力学（P22–P24）为来源而非手工选择 \(K_p\)；或回到第四月的阿代尔缩放动力学（P13、P18–P21）。具体方向由审核与用户决定。

**本月到此为止。停止，等待独立审核；不自动启动第六个月。**
