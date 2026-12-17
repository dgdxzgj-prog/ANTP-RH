# 实验 1：有限素数张量积

日期：2026-12-17。计算脚本：`Experiments/FiniteNetworks/compute_entropy.py`。

## 模型

素数集合 \(S=\{2,3,5\}\)。每个局部空间是 \(\mathbb C^2\)，标准基记为 \(|0\rangle,|1\rangle\)。

\[
\mathcal H_S=\mathcal H_2\otimes\mathcal H_3\otimes\mathcal H_5,\qquad \dim\mathcal H_S=8.
\]

计算基的编号是 \(a+2b+4c\)，其中 \(a,b,c\in\{0,1\}\) 依次属于素数 2、3、5。

这个维数是三个二维空间张量积的维数。它是有限截断。没有证明全素数张量积的极限存在。

## 计算

乘积态 \(|000\rangle\) 的三个单点约化密度矩阵都是 \(|0\rangle\langle 0|\)。von Neumann 熵都是 0。三对互信息都是 0。脚本输出：

```text
product |000> basis=[0]
  S=[0.0, 0.0, 0.0]
  I=[0.0, 0.0, 0.0]
  edges=[] sumI=0.0
```

约化密度矩阵由对计算基系数做部分迹得到。乘积态的结果与「整体纯态且各因子分离时，单点熵为零」一致。该结论只描述这个 8 维模型。它不进入 Lean，也不构成 Weil 正性或黎曼猜想的证据。
