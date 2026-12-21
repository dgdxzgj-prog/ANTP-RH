# 第十二个月第四周 本地工程审计原始记录

机器生成的原始输出摘录，供 `Research/MonthlyPlans/Month12/EngineeringAudit.md` 引用。工作树 HEAD = 82662ea（另有未提交的文档改动，未改动任何 `.lean` 文件）。

## 1. 干净重建 `lake build`（项目 `.lake/build` 移走后重建；Mathlib 等依赖使用本地已有构建）

```
2026-12-21T14:55:06Z
82662ea6b7435379611f54c0d2f4e15c6008819d
✔ [5962/6118] Built ATNP.Basic.LeanBasics (2.8s)
✔ [7873/7932] Built ATNP.Basic.Definitions (5.1s)
✔ [7876/7932] Built ATNP.Physics.AdelicMeasure (5.0s)
✔ [7877/7948] Built ATNP.Physics.HilbertSpace (6.4s)
✔ [7880/7948] Built ATNP.Tensor.DensityMatrix (7.5s)
✔ [7882/7954] Built ATNP.Physics.Padic (8.2s)
✔ [7887/7970] Built ATNP.Physics.BostConnes (9.5s)
✔ [7895/7970] Built ATNP.Basic.RHStatement (5.8s)
✔ [7897/7970] Built ATNP.Analysis.CompletedZeta (8.0s)
✔ [7903/7970] Built ATNP.Physics.UnitaryFlow (8.4s)
✔ [7905/7970] Built ATNP.Physics.UnitaryDilation (12s)
✔ [7910/7970] Built ATNP.Tensor.ArithmeticGain (4.7s)
✔ [7911/7978] Built ATNP.Physics.LocalScattering (11s)
✔ [7914/7982] Built ATNP.Physics.Adeles (14s)
✔ [7919/7982] Built ATNP.Tensor.GainContradiction (4.3s)
⚠ [7920/7986] Built ATNP.Physics.ArithmeticHamiltonian (15s)
warning: ATNP/Physics/ArithmeticHamiltonian.lean:198:100: This line exceeds the 100 character limit, please shorten it!

Note: This linter can be disabled with `set_option linter.style.longLine false`
warning: ATNP/Physics/ArithmeticHamiltonian.lean:236:100: This line exceeds the 100 character limit, please shorten it!

Note: This linter can be disabled with `set_option linter.style.longLine false`
warning: ATNP/Physics/ArithmeticHamiltonian.lean:404:46: Numeric projections are disallowed.

  [apply] Instead, use `.memℓp'`.

To allow numeric projections for all terms of type `lp`, add `@[allow_numeric_proj]` at the declaration site of `lp`.

Note: This linter can be disabled with `set_option linter.style.numericProjections false`
warning: ATNP/Physics/ArithmeticHamiltonian.lean:467:49: Numeric projections are disallowed.

  [apply] Instead, use `.memℓp'`.

To allow numeric projections for all terms of type `lp`, add `@[allow_numeric_proj]` at the declaration site of `lp`.

Note: This linter can be disabled with `set_option linter.style.numericProjections false`
warning: ATNP/Physics/ArithmeticHamiltonian.lean:462:100: This line exceeds the 100 character limit, please shorten it!

Note: This linter can be disabled with `set_option linter.style.longLine false`
warning: ATNP/Physics/ArithmeticHamiltonian.lean:468:100: This line exceeds the 100 character limit, please shorten it!

Note: This linter can be disabled with `set_option linter.style.longLine false`
warning: ATNP/Physics/ArithmeticHamiltonian.lean:472:100: This line exceeds the 100 character limit, please shorten it!

Note: This linter can be disabled with `set_option linter.style.longLine false`
✔ [7927/7986] Built ATNP.Tensor.ArithmeticTensorSpectrum (15s)
✔ [7928/7986] Built ATNP.Physics.StrongContinuity (7.0s)
✔ [7932/7986] Built ATNP.Analysis.ZetaBasics (8.1s)
✔ [7938/7986] Built ATNP.Physics.AdelicScaling (7.5s)
✔ [7939/7986] Built ATNP.Physics.PrimeScattering (8.7s)
✔ [7945/7986] Built ATNP.NumberTheory.PrimeExcess (9.6s)
✔ [7946/7986] Built ATNP.Physics.StoneGenerator (11s)
✔ [7950/7986] Built ATNP.Physics.ArchimedeanChannel (5.9s)
✔ [7952/8050] Built ATNP.Physics.ScatteringRouteAudit (6.9s)
✔ [8017/8095] Built ATNP.Tensor.ArithmeticTensorModel (29s)
✔ [8021/8095] Built ATNP.Physics.MellinDynamics (8.5s)
✔ [8025/8095] Built ATNP.Physics.GlobalScattering (12s)
✔ [8027/8095] Built ATNP.NumberTheory.FrobeniusStructure (10s)
✔ [8035/8095] Built ATNP.Tensor.TensorMultiplicity (10s)
✔ [8037/8095] Built ATNP.Weil.TestFunctions (6.8s)
✔ [8039/8095] Built ATNP.Tensor.ArithmeticDivisibility (11s)
✔ [8041/8095] Built ATNP.Physics.BostConnesAlgebra (35s)
✔ [8043/8095] Built ATNP.Tensor.KroneckerRank (20s)
✔ [8045/8095] Built ATNP.Weil.MellinTransform (17s)
✔ [8047/8095] Built ATNP.Tensor.SharedIndexNetwork (12s)
✔ [8049/8095] Built ATNP.NumberTheory.DworkDivisibility (25s)
✔ [8051/8095] Built ATNP.Weil.QuadraticForm (4.9s)
✔ [8053/8095] Built ATNP.Tensor.InformationGain (29s)
✔ [8055/8095] Built ATNP.Tensor.LocalGlobalGain (5.0s)
✔ [8057/8095] Built ATNP.Weil.Positivity (4.7s)
✔ [8059/8095] Built ATNP.Weil.ZeroSum (6.8s)
✔ [8061/8095] Built ATNP.Tensor.InformationLowerBound (6.5s)
✔ [8063/8095] Built ATNP.Weil.HilbertRepresentation (4.6s)
✔ [8065/8095] Built ATNP.Physics.BostConnesDynamics (26s)
✔ [8067/8095] Built ATNP.Weil.ZeroSumConvergence (6.7s)
✔ [8069/8095] Built ATNP.Tensor.MainModelObstruction (6.7s)
✔ [8071/8095] Built ATNP.Physics.BostConnesZeta (3.3s)
✔ [8073/8095] Built ATNP.Weil.ZeroSymmetry (7.0s)
✔ [8075/8095] Built ATNP.Physics.ArithmeticSelfAdjoint (12s)
✔ [8077/8095] Built ATNP.Physics.BostConnesTruncation (12s)
✔ [8079/8095] Built ATNP.Physics.ArithmeticResolvent (5.1s)
✔ [8081/8095] Built ATNP.Weil.ExplicitFormula (10s)
✔ [8083/8095] Built ATNP.Weil.WeilQuadraticForm (4.3s)
✔ [8085/8095] Built ATNP.Physics.BostConnesKMS (25s)
✔ [8087/8095] Built ATNP.Weil.MulConvolution (5.7s)
✔ [8089/8095] Built ATNP.Weil.RestrictedGram (4.3s)
✔ [8091/8095] Built ATNP.Weil.GramExpansion (3.0s)
✔ [8093/8095] Built ATNP (2.5s)
Build completed successfully (8095 jobs).

real	2m14.174s
user	8m46.565s
sys	1m12.608s
EXIT=0
```

## 2. 19 个 Python 脚本（返回码、耗时）

```
scripts/month09_postreview_checks.py	0	515 ms
scripts/month09_smith_check.py	0	9915 ms
scripts/month10_b0_checks.py	0	29771 ms
scripts/month10_b1_checks.py	0	497 ms
scripts/month10_trackB_p62.py	0	40978 ms
scripts/month10_w3_c_checks.py	0	1595 ms
scripts/explicit_formula_numeric_check.py	0	20715 ms
Experiments/Month11/r8a_vandermonde_check.py	0	3473 ms
Experiments/Month11/round_params_check.py	0	123 ms
Experiments/Month11/stage_audit_decls.py	0	2367 ms
Experiments/Month11/yoshida_constants.py	1	215 ms
Experiments/Month12/r8_intake_check.py	0	29897 ms
Experiments/Month12/r8_reductions_check.py	0	4769 ms
Research/Experiments/Month07/Week01/crt_tensor_check.py	0	77 ms
Research/Experiments/Month07/Week02/quotient_vs_ptrace.py	0	73 ms
Research/Experiments/Month07/Week03/multi_info_check.py	0	6284 ms
Research/Experiments/Month07/Week04/independent_search.py	0	5456 ms
Research/Experiments/Month08/Week04/block_lemma_check.py	0	144260 ms
Experiments/FiniteNetworks/compute_entropy.py	0	132 ms
Experiments/Month11/yoshida_constants.py (rerun after apt-get install python3-mpmath 1.1.0)	0	6401 ms
```

## 3. 7 个 verify 脚本（返回码、耗时、输出行数）

```
verify_month03	0	62423 ms	123 lines
verify_month04	0	90968 ms	202 lines
verify_month05	0	114429 ms	293 lines
verify_month06	0	182822 ms	611 lines
verify_month07	0	173870 ms	535 lines
verify_month08	0	98268 ms	391 lines
verify_month09	0	143835 ms	855 lines
```

### 3.1 公理与依赖审计汇总行

```
m04.out: axioms OK (100 declarations, standard three only)
m04.out: constants scanned 203; with non-standard axioms
m04.out: all-constants axioms OK
m05.out: axioms OK (175 declarations, standard three only)
m05.out: constants scanned 342; with non-standard axioms
m05.out: all-constants axioms OK
m09.out: axioms OK (261 within the standard three, 5 with none; 266 declarations)
m09.out: constants scanned 411; with non-standard axioms
m09.out: all-constants axioms OK
m09.out: Frobenius layer ATNP modules outside the whitelist 0
m09.out: Dwork layer ATNP modules outside the whitelist 0
m09.out: Weil convolution ATNP modules outside the whitelist 0
m09.out: TensorMultiplicity layer ATNP modules outside the whitelist 0
m09.out: Weil Gram ATNP modules outside the whitelist 0
m09.out: KroneckerRank layer ATNP modules outside the whitelist 0
m09.out: LocalGlobalGain bridge ATNP modules outside the whitelist 0
m09.out: Weil Gram expansion ATNP modules outside the whitelist 0
m09.out: dependency audit OK
m03.out: axioms OK (57 declarations, standard three only)
m03.out: OK (max |diff| = 5.00e-08)
m07.out: axioms OK (152 within the standard three, 5 with none; 157 declarations)
m07.out: constants scanned 231; with non-standard axioms
m07.out: all-constants axioms OK
m07.out: ATNP modules outside the whitelist 0
m07.out: graph roots 18
m07.out: dependency audit OK
m06.out: axioms OK (323 with the standard three, 0 with none; 323 declarations)
m06.out: constants scanned 523; with non-standard axioms
m06.out: all-constants axioms OK
m06.out: ATNP modules outside the whitelist 0
m06.out: ATNP modules outside the truncation whitelist 0
m06.out: dependency audit OK
m08.out: axioms OK (109 within the standard three, 2 with none; 111 declarations)
m08.out: constants scanned 139; with non-standard axioms
m08.out: all-constants axioms OK
m08.out: tensor layer ATNP modules outside the whitelist 0
m08.out: number-theory layer ATNP modules outside the whitelist 0
m08.out: gain layer (ArithmeticGain) ATNP modules outside the whitelist 0
m08.out: gain layer (GainContradiction) ATNP modules outside the whitelist 0
m08.out: conditional use of LandauOscillationStatement OK
m08.out: dependency audit OK
```

## 4. 冻结哈希

```
scripts/Month07Final.sha256: 29 OK, 0 not OK
scripts/Month08Final.sha256: 4 OK, 0 not OK
scripts/Month09Final.sha256: 8 OK, 0 not OK
```

## 5. 文本扫描

```
rg -w sorry ATNP (*.lean): 0 files
rg '^\s*axiom\s' ATNP (*.lean): 0 files
rg native_decide ATNP (*.lean): 0 files
| 路线 | 文件 | 冻结文件 | 顶层声明 | theorem/lemma | 未证 `Prop` 陈述 | 谓词定义 |
|---|---|---|---|---|---|---|
| R0 基础设施（RH 陈述、定义） | 3 | 0 | 23 | 15 | 1 | 2 |
| R1 Weil 显式公式与二次型 | 15 | 3 | 384 | 287 | 3 | 18 |
| R2 阿代尔与缩放动力学 | 10 | 8 | 151 | 118 | 1 | 0 |
| R3 Bost–Connes、算术 Hamiltonian 与散射 | 14 | 14 | 518 | 418 | 0 | 3 |
| R4 熵型张量模型 | 7 | 7 | 184 | 148 | 0 | 4 |
| R5 外部路线的有限模型 | 4 | 4 | 111 | 81 | 1 | 10 |
| R6 Frobenius–Dwork 与子式整除 | 5 | 5 | 184 | 164 | 0 | 5 |
| 合计 | 58 | 41 | 1555 | 1231 | 6 | 42 |

全部文件中 `sorry` 出现 0 次，`axiom` 声明 0 个（文本扫描，注释已剔除）。未归类文件：无。冻结清单中不在 `ATNP/` 的条目：无。
```
