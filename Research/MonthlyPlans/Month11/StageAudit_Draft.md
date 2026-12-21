# 阶段总审底稿：第三至第十个月（第十一个月第一周）

| 项 | 内容 |
|---|---|
| 性质 | **底稿**。第二周定稿为 `StageAudit.md`，届时补全每条路线的 `文件 :: 声明` 清单并与外部命题清单逐条对照 |
| 依据 | [`Month11.md`](../Month11.md) §二 任务 3；各月月末审计 `Audit/Month03.md`–`Audit/Month10.md`；`Research/OpenProblems.md` |
| 日期 | 2026-12-21 |

**说明.** 按路线（不是按月）分五栏：(1) 完整手写证明；(2) Lean 形式化（`文件 :: 声明`，本底稿只列代表性声明）；(3) 只有数值或计算实验支持；(4) 停止的路线及失败原因；(5) 重启所需的新数学输入。Lean 声明均为本项目已提交、CI 通过的模块；冻结清单见 `scripts/Month07Final.sha256`（29）、`Month08Final.sha256`（4）、`Month09Final.sha256`（8）。

**边界.** 下面没有任何一项是 RH 的证明或证据。\(Z(\beta)=\operatorname{tr}e^{-\beta H}=\zeta(\beta)\) 不意味着谱含零点信息。RH 未由本项目证明。

---

## R1. Weil 显式公式与二次型（第三个月；第九、十个月主线 B）

| 栏 | 内容 |
|---|---|
| (1) 手写 | 加法坐标下的显式 Hermitian 形式（`Research/WeeklyReports/Month10/TrackB-Week01.md` 命题 2.1）；小支撑正性定理 3.2（\(\ell\le0.08\)：\(W(g)\ge0.068\|g\|^2\)；\(\ell\le0.085\) 初等下界为正）及推论 3.3；本项目 \(W\) 与 Yoshida \(\langle\ ,\ \rangle\) 的对应（`Research/External/Yoshida/Verification.md` §1–2） |
| (2) Lean | `ATNP/Weil/ExplicitFormula.lean :: archimedeanIntegrable`（无条件）；`ATNP/Weil/RestrictedGram.lean :: weilGram_self_of_small_support`（\(b<2a\) 时素数项为 0）；`ATNP/Weil/GramExpansion.lean :: weilGram_sum_sum`；零点和的截断与收敛（`ZeroSum.lean`、`ZeroSumConvergence.lean`、`ZeroSymmetry.lean`）。`ExplicitFormula.lean :: ExplicitFormulaStatement` 仍是未证 `Prop`（P6） |
| (3) 数值 | `scripts/month10_trackB_p62.py`：阶梯函数下 \(\ell\le0.5\) 为正（不是证明）；Bombieri (2000) 显式公式数值归一化核对（第三个月） |
| (4) 停止 | P62 以外不扩展：小支撑族不含素数信息；\(\log 2\) 以外的窗口含素数项，属另一问题（`Month11_Proposal.md` §9.5） |
| (5) 重启输入 | 一个把素数项带入、且不等价于 RH 的可证正性陈述；目前没有候选 |

**P62 现状.** 第一周原文核查完成（Y1–Y4），文献已回答待审核确认；本项目独立部分为显式常数版本，方法与 Yoshida Lemma 2 相同（`Verification.md` §3）。

## R2. 阿代尔与缩放动力学（第四个月）

| 栏 | 内容 |
|---|---|
| (1) 手写 | 与 Lean 同步 |
| (2) Lean | `ATNP/Physics/Adeles.lean`（阿代尔范数乘积公式）、`UnitaryDilation.lean`（\(L^2(\mathbb R_{>0},dx/x)\) 上幺正缩放群）、`StrongContinuity.lean`、`MellinDynamics.lean`（临界线上 Mellin = 对数坐标 Fourier）、`AdelicScaling.lean` |
| (3) 数值 | 无 |
| (4) 停止 | 未作为独立路线停止；Stone 定理结论为未证 `Prop`，第六个月 `ArithmeticSelfAdjoint.lean` 给出第一个实例 |
| (5) 重启输入 | 这是基础设施，本身没有零点入口；只能作为其他路线的工具 |

## R3. Bost–Connes、算术 Hamiltonian 与散射（第五、六个月）

| 栏 | 内容 |
|---|---|
| (1) 手写 | 与 Lean 同步 |
| (2) Lean | `ATNP/Physics/ArithmeticHamiltonian.lean`（\(Z_N(\beta)\to\zeta(\beta)\)）；`ArithmeticSelfAdjoint.lean`（\(H=M_{\log n}\) 自伴）；`BostConnesDynamics.lean`、`BostConnesKMS.lean`；`GlobalScattering.lean :: tendsto_orderedProd_unitary`（有序乘积收敛）；`ArithmeticResolvent.lean`（紧预解式） |
| (3) 数值 | 无关键数值 |
| (4) 停止 | 散射路线第六个月暂停（`ScatteringRouteAudit.lean`）：Cayley 模型原始乘积不收敛、对角归一化不绝对收敛；\(H=M_{\log n}\) 的谱是 \(\{\log n\}\)，配分函数等于 \(\zeta(\beta)\) 不意味着谱含零点信息 |
| (5) 重启输入 | 一个谱与零点相关、且不是把零点放进定义的算子构造；目前没有 |

## R4. 熵型张量模型（第七个月）

| 栏 | 内容 |
|---|---|
| (1) 手写 | 与 Lean 同步 |
| (2) Lean | `ATNP/Tensor/ArithmeticTensorModel.lean`（CRT 张量同构）；`InformationGain.lean`、`InformationLowerBound.lean :: not_sqrt_log_lower_bound`；`ATNP/Tensor/MainModelObstruction.lean :: not_sqrt_log_lower_bound_primeMod` |
| (3) 数值 | 第七个月独立反例搜索（`Audit/Month07.md` §6） |
| (4) 停止 | **已证障碍**：von Neumann 熵模型中 \(\sqrt{\log m}\) 型下界不可能（主模型障碍）；外部 gain 是几何价格之差，不是熵，二者不矛盾（`ClaimInventory.md` GB-2） |
| (5) 重启输入 | 一个不受有界维数障碍约束的测量；熵本身已被排除 |

## R5. 外部路线的有限模型（第八个月）

| 栏 | 内容 |
|---|---|
| (1) 手写 | \(K=\mathbb Q\) 的条件化素数超额（命题 E′、S；原命题 E 撤回，`Research/External/OpenAIMath/PrimeExcess.md`）；抽象增益与比较框架（`GainComparison.md`） |
| (2) Lean | `ATNP/NumberTheory/PrimeExcess.lean :: not_isBigO_of_psiExcess`；`ATNP/Tensor/GainContradiction.lean :: gain_contradiction`（「频繁 ∧ 最终 ⇒ 矛盾」的抽象形式）；`ArithmeticTensorSpectrum.lean`（展平秩的有限模型；不是 Strassen 谱点） |
| (3) 数值 | 无关键数值 |
| (4) 停止 | `ArithmeticGain`、`GainContradiction` 第九个月起不再扩展（`Audit/Month09.md` §8）：抽象框架本身不提供上界或下界 |
| (5) 重启输入 | 第十一个月 A1–A3：外部超额的量级与使用点、价格公理的实际使用 |

## R6. Frobenius–Dwork 与子式整除（第九个月主线 A）

| 栏 | 内容 |
|---|---|
| (1) 手写 | 精度增长的高度代价（`Audit/Month09.md` §1 障碍 2）；Hadamard 幂反例（有限样本） |
| (2) Lean | `ATNP/Tensor/TensorMultiplicity.lean :: flatRank₁_castT_zmod_lt_iff_minorDvd`；`ATNP/Tensor/LocalGlobalGain.lean :: prod_le_natAbs_of_rank_drop`、`minorDvd_iflat₁_frobPair_iff`；`KroneckerRank.lean` |
| (3) 数值 | `scripts/month09_postreview_checks.py` 检查 1（\(\mathbb F_p\) 秩亏量不是 Frobenius 特有） |
| (4) 停止 | **Gate C 未通过**：没有一条定理同时满足 C6 测量、经过 Frobenius/Dwork 且不可被初等性质替换；Frobenius 在 \(\mathbb F_p\) 上为恒等；Dwork 引理无用途（P57） |
| (5) 重启输入 | P61：能看见 \(p^k\) 精度的张量测量（须重审 C6，且受高度代价约束）；或 Dwork 整性进入子式的构造。均无候选 |

## R7. 饱和斜率与算术超额（第十个月方向 B）

| 栏 | 内容 |
|---|---|
| (1) 手写 | `Research/Definitions/Month10_SaturatedSlope.md` 定理 3.1、4.1、5.1、6.1、7.2（张量积、直和、限制、高度上界、`configGain` 等式）；`Month10_B1_Excess.md` 命题 1.1–1.3、定理 2.2、3.1–3.2 |
| (2) Lean | 无（按红线未启动） |
| (3) 数值 | `scripts/month10_b1_checks.py`（中国剩余定理基线等） |
| (4) 停止 | **方向 B 停止**：\(g_2^S\le g_2\le0\) 对一切整数矩阵成立；「\(\mathcal H\Rightarrow\) 超额」的正确证明会使 \(\neg\mathcal H\) 成为定理；P0 秩入口关闭；\(\iota\) 单调方向与外部价格相反（定理 5.1、推论 5.2），不是谱点 |
| (5) 重启输入 | 找到机制前不扩大候选族（第十个月审核）；需要独立的算术来源 |

## R8. 零点入口框架（第十个月方向 C，未启动）

| 栏 | 内容 |
|---|---|
| (1) 手写 | `Research/Definitions/Month10_DirectionC_Gate.md` 命题 4.1（非零线性边际的上界没有 RH 区分力）、推论 4.2（须 \(\mu=0\) 与无穷多尺度上的 Ω 型偏差） |
| (2) Lean | 无 |
| (3) 数值 | `scripts/month10_w3_c_checks.py`（第十个月第 3 周） |
| (4) 停止 | 未启动：缺少把零点偏离转化为算术约束的机制 |
| (5) 重启输入 | 第十一个月 A1：外部「频繁超额」是否正是推论 4.2 的 \(\mu=0\)、Ω 型情形 |

---

## 第二周待补

1. 每条路线的完整 `文件 :: 声明` 清单（从各月依赖审计与冻结清单生成，机械核对）。
2. 与外部命题清单（CMP、PE、TS、LD、GB、DP）逐条对照：哪条外部命题与本项目哪条路线有关，关系是「同类」「不同类」还是「无关」。
3. 计划 §三 任务 2 的特别检查项：\(\iota\) 与价格的单调方向、\(\sqrt{\log m}\) 障碍、Weil 正性与价格的类型差异、B-1 停止原因、哪些 Lean 模块值得保留。
4. 第三至第六个月的条目只列了代表性模块，需按 `Audit/Month03.md`–`Month06.md` 补全并核对。

RH 未由本项目证明。
