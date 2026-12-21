# 第十一个月第一周进度：Yoshida 原文核查与项目成果盘点

| 项 | 内容 |
|---|---|
| 周期 | 2026-12-21—12-27（实际 2026-12-21 完成，待审核） |
| 依据 | [`Month11.md`](../Month11.md) §二；用户启动指令（2026-12-21：「原文放到了 `Research/External/Yoshida/` 目录下，请启动第十一个月第一周的研究」） |
| Lean | **无改动**（本周不涉及形式化） |

**边界.** 本周结论均不含素数或零点信息，不是 RH 的证明或证据。RH 未由本项目证明。

## 1. 任务完成情况

| 任务 | 状态 | 交付物 |
|---|---|---|
| 1 Yoshida 原文核查 Y1–Y4 | **完成** | [`Research/External/Yoshida/Verification.md`](../../External/Yoshida/Verification.md) |
| 2 P62 状态修订 | **完成（待审核）** | `Research/OpenProblems.md` P62 |
| 3 阶段总审底稿 | **完成（底稿）** | [`StageAudit_Draft.md`](StageAudit_Draft.md) |

## 2. 主要结论

**Y1–Y4（详见 `Verification.md` §0）.**
- Y1 归一化：本项目 \(W(g)\) 与 Yoshida 的 \(\langle\varphi,\varphi\rangle\)（\(\varphi(t)=e^{t/2}g(e^t)\)）四项逐项一致；阿基米德项经原文式 (1.4) 手算换算，常数合计 \(-(\log4\pi+\gamma)\)。
- Y2 函数空间：原文 \(C(a)\) 用闭区间；P62 族（支撑比 \(\le2\)）平移后落在 \(C((\log 2)/2)\subseteq K((\log 2)/2)\) 中，端点情形因此直接成立。
- Y3 陈述：Theorem 1（p. 310）为 \(k=\mathbf Q\)、\(a=(\log 2)/2\) 时 \(K(a)\) 上严格正定，无附加条件、无一致下界；Theorem 2（p. 321）是「对一切 \(a\)，完备化空间上非退化 ⟺ RH」，二者已分开。
- Y4 证明地位：计算机辅助。最后一步 10×10（奇）与 200×200（偶）矩阵检验原文未给出数值与误差控制，本项目未复现，记为外部声称。原文印出的标量常数数值抽查一致；发现两处笔误（\(t_1=700\) 应为 800；\(K_{10,\rm even}\) 应为 \(K_{199,\rm even}\)），均不影响结论。

**P62 建议状态**（月度审核决定是否关闭）：文献已回答（Yoshida Theorem 1，原文已核对；其证明的最后一步是原文未给出数值与误差控制的计算机辅助矩阵检验，本项目未复现）；本项目独立完成的结果为 \(\ell\le0.085\)，其中 \(\ell\le0.08\) 时 \(W(g)\ge0.068\|g\|^2\)。

**审核后修订（2026-12-21，`Audit/Month11_Week01.md`，A− 有条件通过）.** 上面的建议措辞把文献结论与独立验证区分得不够，按审核收紧为：

> 外部文献已给出回答（Yoshida 1992，Theorem 1 陈述及适用范围已核对；证明最后的有限维矩阵检验缺乏原文数值及误差控制，本项目未复现，因此未完成独立验证）；本项目独立完成的定量结果为 \(\ell\le0.085\)，其中 \(\ell\le0.08\) 时 \(W(g)\ge0.068\|g\|^2\)（与 Yoshida Lemma 2 机制相同，独立部分是显式常数）。

审核原则上同意关闭 P62 支线，保留历史记录；正式关闭在月末审核中确认。

**定位修正.** 本项目定理 3.2 与 Yoshida Lemma 2（p. 289）机制相同（窄支撑上 \(\mathrm{Re}\,\psi\) 增长压过常数）；本项目的独立部分只是显式常数，不是新方法。

**P62 权重.** 核查已完成，按计划从下周起降到 10% 以下，释放的时间并入阶段总审；不扩展 P62 范围，不复现 Yoshida 的矩阵检验（除非用户另行批准）。

## 3. 证据类型（分列）

| 类型 | 内容 |
|---|---|
| 原文逐字（本项目机械核对） | Theorem 1、Theorem 2、\(C(a)\)、\(K(a)\)、式 (1.4)、(1.6) 的原文；页面图像逐页核对，不使用 OCR 文字层 |
| 手写核对 | 归一化对应（Y1）、P62 族嵌入 \(C(a)\)（Y2） |
| 数值抽查（不是证明） | `Experiments/Month11/yoshida_constants.py`（mpmath 30 位），输出 `Experiments/Month11/yoshida_constants.out` |
| 外部声称 | Theorem 1 的矩阵检验；Liu (2026)、Suzuki、Burnol 的结论（`Month11_Proposal.md` §9.3） |

## 4. 与计划的偏差

1. 原文目录为 `Research/External/Yoshida/`（用户放置），不是计划 〇 S4 的 `Yoshida1992/`；`Verification.md` 相应放在该目录。目录内 `.gitignore` 排除 `*.pdf`，已用 `git check-ignore` 确认 PDF 不会被提交。
2. 第一周在一天内完成，不提前启动第二周（每周经审核通过后才启动下一周）。

## 5. 第二周开工前需要用户决定（审核后：A4 改为 PE-4a–c，见 `Week02_Tasks.md`）

**A4 候选子引理的预先写定**（计划 〇 S6：在读外部证明之前写定，避免事后挑选）。建议：

- **首选 PE-4（加权超额，选择零点）在 \(K=\mathbb Q\) 下的情形**：取 \(\zeta'/\zeta\) 的素数权重，前提为 \(\zeta\) 在 \(\tfrac12<\Re\rho<1\) 有零点，结论为某一 Gaussian 光滑尺度族上加权素数和超过主项一个固定量。理由：它正是「零点偏离 ⇒ 无穷多尺度上的超额」这一步，与 A1（超额量级）和第十个月推论 4.2 直接相关；\(K=\mathbb Q\) 时可用经典工具（显式公式、Gaussian 光滑），第八个月 `PrimeExcess.md` 有可接续的条件化结果。
- 备选 PE-5（舍入：光滑超额 → 基本域超额），若 PE-4 在 \(K=\mathbb Q\) 下的陈述本身需要外部未核验的前提。

请确认 A4 的选择，或指定其他子引理。

## 6. 工程

| 提交 | 内容 | CI |
|---|---|---|
| `c6b9da6` | 提案 §9（Yoshida 文献核查后调整） | [run 50717302794](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50717302794) success |
| `4e17efd` | 第十一个月计划 V1.0 | [run 50719443392](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50719443392) success |
| `662f720` | 第一周交付物 | [run 50721396421](https://github.com/dgdxzgj-prog/ANTP-RH/actions/runs/50721396421) success（job `build` success；`headSha` = `662f720b853635eeea23785a23f2d5771e76595b`） |

冻结清单（`Month07Final.sha256` 29、`Month08Final.sha256` 4、`Month09Final.sha256` 8）未动（`sha256sum -c` 通过）；本周无 `.lean` 改动。

**交付物版本（审核补正 3；`git ls-tree 662f720`）.**

| 文件 | blob |
|---|---|
| `Research/External/Yoshida/Verification.md` | `d5a1cc79d316367722959badf30c4c139bc62841` |
| `Research/MonthlyPlans/Month11/StageAudit_Draft.md` | `cb4c4e60ba25b9dd231832f1d7f00368ca5182df` |
| `Research/MonthlyPlans/Month11/Progress_Week01.md` | `9c9cf15c9e36c528770928231e576059cd2489c1` |
| `Research/External/Yoshida/.gitignore`（内容 `*.pdf`） | `a1363379944a5745ceb49c0e493d80eb9335c79a` |
| `Experiments/Month11/yoshida_constants.py` / `.out` | `aea40452…` / `5a1dc951…` |

**PDF 未提交的证据.** `git check-ignore -v Research/External/Yoshida/Yoshida.pdf` 输出 `Research/External/Yoshida/.gitignore:1:*.pdf`；`git ls-files` 中无任何 `.pdf`；`git ls-tree 662f720 Research/External/Yoshida/` 只有 `.gitignore` 与 `Verification.md`。本机 PDF 的 SHA-256 为 `aa1d3d5c0af8124d0ad38ceaacac0574e338f983d91cb5e6541d21f591c5e82b`（记录所核对的版本，文件本身不提交）。

RH 未由本项目证明。
