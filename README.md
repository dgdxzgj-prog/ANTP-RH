# ATNP-RH

阿代尔量子张量网络黎曼猜想研究项目。本仓库是 Lean 4 + Mathlib 研究工程。

本月不证明黎曼猜想。`RHStatement` 只是临界带上的命题定义。

## 环境

- Lean 工具链：`leanprover/lean4:v4.37.0`（见 `lean-toolchain`）
- Mathlib：`v4.37.0`（见 `lakefile.toml` 与 `lake-manifest.json`）
- 开发工具：Cursor Agent

安装 elan 后，在仓库根目录执行：

```bash
lake exe cache get
lake build
```

`lake exe cache get` 下载 Mathlib 预编译文件。没有缓存时，不要从源码编译整个 Mathlib。

## 本周代码

| 文件 | 内容 |
|---|---|
| `ATNP/Basic/LeanBasics.lean` | 第 1 周 Lean 练习 |
| `ATNP/Basic/Definitions.lean` | `CriticalLine`、`NontrivialZero`、`RHStatement` |
| `ATNP/Basic/RHStatement.lean` | Mathlib 的 `RiemannHypothesis` 推出临界带表述 |

研究记录在 `Research/`、`Audit/`、`PROJECT_STATUS.md`、`MATHEMATICAL_LEDGER.md` 和 `RESEARCH_LOG.md`。
