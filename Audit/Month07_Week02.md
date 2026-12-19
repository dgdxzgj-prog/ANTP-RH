# 第七个月第 2 周独立复核（归档）

来源：用户粘贴的独立复核意见，复核日期 2026-12-19。复核对象：GitHub master 上的 `Research/WeeklyReports/Month07/Week02.md`、`ATNP/Tensor/ArithmeticDivisibility.lean`、`ATNP/Tensor/SharedIndexNetwork.lean`（代码提交 `ebfcdd8e3839da84e31c1944662d6f58bf1a2a1f`，CI run 50466385200 success；文档提交 `00c6cbb`，CI run 50466784363 success）。本文件只归档复核意见；项目方的处理见 `Research/MonthlyPlans/Month07_Week03.md` §0 与第 3 周周报。

## 结论

**A−，通过，无需返工；允许启动第 3 周。** 维持上一轮 A−。

## 一、确认的数学成果

1. 商映射定义与函子性（`quotMap_apply`、`quotMap_single`、`quotMap_comp`、`quotMap_self`、`quotMap_surjective`）：有 Lean 证明支持；标准事实的有限维形式化，评级 Check。
2. CRT 固定向量收缩 \(r_{a\leftarrow ac}=\mathrm{id}\otimes\langle\mathbf 1|\)，\(\langle\mathbf 1|=\sqrt c\langle u|\) 的归一化因子保留正确；未称其为酉映射或部分迹。
3. 商映射共轭与部分迹的精确差异公式及充要条件（按输出矩阵元 \(y,y'\) 理解）：本周最有价值的成果；`vecContract`、`conjReduce`、`ptrace` 分别定义，未在定义层预设相等。
4. 迹不保持的密度矩阵反例 `exists_conjReduce_trace_zero`：密度矩阵性质由纯态构造与归一化证明导出；足以否定「商映射共轭一般诱导部分迹」。

## 二、第 1 周遗留事项

`finrank_siteIdx`、`entropy_reducedStateDep_ghzVec_of_density` 已补充（确认出现在 Lean 源码中）。区间态 \(L\ge3\)、\(M=6\) 位点类型与 `PrimeSites` 统一、逐位点与整体归一化：保留开放。

## 三、整除图与 gcd 共享指标

`dvd_iff_reflTransGen` 由对 \(b/a\) 的强归纳构造路径，未把可达性定义成整除。\(N=12\) 的 14 条边、路径无关、纤维表已形式化。限定：`factor_gcd_unique` 的唯一性是在当前函数空间映射中利用 `quotMap` 满射得到的，不是任意张量网络或任意范畴中的普遍泛性质；周报已说明，复核认可。

## 四、表述改进点（非阻断）

1. `conjReduce_eq_ptrace_of_diag` 的文档写「States diagonal」，但假设只是 \(\rho_{(y,z),(y',z')}=0\)（\(z\ne z'\)），不要求密度矩阵；建议改为「matrices diagonal in the second factor」，或另给带 `IsDensityMatrix` 的状态版本。
2. Loewner 序不等式 \(0\le\frac1cR\rho R^\dagger\le\operatorname{Tr}_c\rho\) 继续标为未形式化；以后证明时须明确正半定性、正交基构造与 Loewner 序定义。

## 五、工程

提交 SHA 与周报一致；CI 成功（约 3 分 41 秒）。冻结、公理扫描、依赖闭包、lint 的数字以周报与验证脚本记录为证据，复核未重新独立运行全部脚本。

## 六、不评 A 的原因

多数一般性结论是标准事实的有限维形式化；gcd / lcm 网络整体收缩未完成；Loewner 不等式未形式化；第 1 周三项遗留仍开放。

## 七、第 3 周把关要点

主线是信息增益的定义、非负性与维数障碍，不堆熵计算例子。防止三个错误：

1. 把向量层商映射当作量子通道，直接套用量子信息定理。
2. 未证密度矩阵合法性与相对熵定义域，就写 \(\Delta I=D(\rho_O\|\bigotimes_o\rho_o)\)。
3. 忽略局部维数上界，追求随 \(m\) 增长的无界下界。

建议至少交付：\(\Delta I(T)\ge0\)；\(\Delta I(T)\le\sum_o\log d_o\)；\(N_{\rm out}>0\) 时 \(e(T)=\Delta I(T)/N_{\rm out}\le\max_o\log d_o\)。局部维数统一有界时，这构成对 \(e(T)\ge c\sqrt{\log m}\) 的严格障碍。

本次复核没有发现足以推翻第 2 周核心结论的数学错误；第 2 周未证明 RH、Weil 正性或谱与 \(\zeta\) 零点的对应。
