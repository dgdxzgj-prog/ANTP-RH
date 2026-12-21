"""Month 11 week 2: mechanical declaration inventory for the stage audit.

Reads ATNP/**/*.lean (read-only) and the freeze manifests, groups files by route
R0-R6 and writes a Markdown appendix listing every top-level declaration as
`file :: name`, its kind, whether the file is frozen, and whether a `def` is a
`Prop`-valued statement (an unproved statement, not a theorem).

Usage: python3 Experiments/Month11/stage_audit_decls.py > Research/MonthlyPlans/Month11/StageAudit_Declarations.md

Week 3 revision: comments are removed by a nesting-aware scanner (Lean block
comments nest; string literals are skipped so "--" or "/-" inside strings is
kept), `axiom` is counted from the same declaration regex as everything else
(so modifiers such as `private axiom` are seen), and the appendix records the
file list with SHA-256, the script's own SHA-256 and the Git commit it was run
on. This is still a text scan, not a Lean parser.
"""

import hashlib
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

ROUTES = [
    ("R0", "基础设施（RH 陈述、定义）", ["ATNP/Basic/"]),
    ("R1", "Weil 显式公式与二次型", ["ATNP/Weil/", "ATNP/Analysis/"]),
    ("R2", "阿代尔与缩放动力学", [
        "ATNP/Physics/Padic.lean", "ATNP/Physics/Adeles.lean", "ATNP/Physics/AdelicMeasure.lean",
        "ATNP/Physics/HilbertSpace.lean", "ATNP/Physics/UnitaryDilation.lean",
        "ATNP/Physics/UnitaryFlow.lean", "ATNP/Physics/StrongContinuity.lean",
        "ATNP/Physics/StoneGenerator.lean", "ATNP/Physics/MellinDynamics.lean",
        "ATNP/Physics/AdelicScaling.lean"]),
    ("R3", "Bost–Connes、算术 Hamiltonian 与散射", [
        "ATNP/Physics/BostConnes", "ATNP/Physics/ArithmeticHamiltonian.lean",
        "ATNP/Physics/ArithmeticSelfAdjoint.lean", "ATNP/Physics/LocalScattering.lean",
        "ATNP/Physics/PrimeScattering.lean", "ATNP/Physics/GlobalScattering.lean",
        "ATNP/Physics/ArchimedeanChannel.lean", "ATNP/Physics/ScatteringRouteAudit.lean",
        "ATNP/Physics/ArithmeticResolvent.lean"]),
    ("R4", "熵型张量模型", [
        "ATNP/Tensor/DensityMatrix.lean", "ATNP/Tensor/ArithmeticTensorModel.lean",
        "ATNP/Tensor/ArithmeticDivisibility.lean", "ATNP/Tensor/SharedIndexNetwork.lean",
        "ATNP/Tensor/InformationGain.lean", "ATNP/Tensor/InformationLowerBound.lean",
        "ATNP/Tensor/MainModelObstruction.lean"]),
    ("R5", "外部路线的有限模型", [
        "ATNP/Tensor/ArithmeticTensorSpectrum.lean", "ATNP/Tensor/ArithmeticGain.lean",
        "ATNP/Tensor/GainContradiction.lean", "ATNP/NumberTheory/PrimeExcess.lean"]),
    ("R6", "Frobenius–Dwork 与子式整除", [
        "ATNP/NumberTheory/FrobeniusStructure.lean", "ATNP/NumberTheory/DworkDivisibility.lean",
        "ATNP/Tensor/TensorMultiplicity.lean", "ATNP/Tensor/KroneckerRank.lean",
        "ATNP/Tensor/LocalGlobalGain.lean"]),
]

DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|public)\s+)*"
    r"(theorem|lemma|def|abbrev|structure|class|inductive|instance|axiom|opaque)\s+([^\s:({\[]+)")


def route_of(path):
    for rid, _, prefixes in ROUTES:
        if any(path.startswith(p) for p in prefixes):
            return rid
    return None


def frozen_files():
    out = {}
    for m in ["Month07Final.sha256", "Month08Final.sha256", "Month09Final.sha256"]:
        with open(os.path.join(ROOT, "scripts", m)) as f:
            for line in f:
                parts = line.split()
                if len(parts) == 2:
                    out[parts[1].lstrip("./")] = m.replace("Final.sha256", "")
    return out


def strip_comments(src):
    """Remove Lean comments, keeping newlines. Block comments nest."""
    out = []
    i, n, depth = 0, len(src), 0
    while i < n:
        two = src[i:i + 2]
        if depth > 0:
            if two == "/-":
                depth += 1
                i += 2
            elif two == "-/":
                depth -= 1
                i += 2
            else:
                if src[i] == "\n":
                    out.append("\n")
                i += 1
            continue
        if two == "/-":
            depth = 1
            i += 2
        elif two == "--":
            j = src.find("\n", i)
            i = n if j < 0 else j
        elif src[i] == '"' and (i == 0 or src[i - 1] != "'"):
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            out.append(src[i:j + 1])
            i = j + 1
        else:
            out.append(src[i])
            i += 1
    return "".join(out)


def sha(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def git_head():
    try:
        return subprocess.run(["git", "-C", ROOT, "rev-parse", "HEAD"], capture_output=True,
                              text=True, check=True).stdout.strip()
    except Exception:
        return "unknown"


def git_dirty(paths):
    try:
        out = subprocess.run(["git", "-C", ROOT, "status", "--porcelain", "--"] + paths,
                             capture_output=True, text=True, check=True).stdout
        return [l[3:] for l in out.splitlines() if l.strip()]
    except Exception:
        return ["unknown"]


def scan(path):
    text = strip_comments(open(os.path.join(ROOT, path)).read())
    lines = text.split("\n")
    ns = []
    decls = []
    for i, raw in enumerate(lines):
        line = re.sub(r"--.*", "", raw)
        m = re.match(r"^namespace\s+(\S+)", line)
        if m:
            ns.append(m.group(1))
            continue
        m = re.match(r"^end\s+(\S+)\s*$", line)
        if m and ns and ns[-1] == m.group(1):
            ns.pop()
            continue
        m = DECL.match(line)
        if not m:
            continue
        kind, name = m.groups()
        private = "private" in line.split(kind)[0]
        head = " ".join(l.strip() for l in lines[i:i + 6])
        pm = re.search(r":\s*Prop\s*:=", head)
        is_prop = None
        if kind in ("def", "abbrev") and pm:
            binders = head[head.find(name) + len(name):pm.start()]
            if not re.search(r"[({\[⦃]", binders):
                is_prop = "closed"
            elif name.endswith("Statement"):
                is_prop = "param"
            else:
                is_prop = "pred"
        decls.append((kind, name, private, is_prop, i + 1))
    return decls, len(re.findall(r"\bsorry\b", text)), sum(1 for d in decls if d[0] == "axiom")


def main():
    frozen = frozen_files()
    files = []
    for dp, _, fs in os.walk(os.path.join(ROOT, "ATNP")):
        for f in fs:
            if f.endswith(".lean"):
                files.append(os.path.relpath(os.path.join(dp, f), ROOT))
    files.sort()
    unassigned = [f for f in files if route_of(f) is None]
    w = sys.stdout.write
    w("# 阶段总审附录：`文件 :: 声明` 清单（机械生成）\n\n")
    w("由 `Experiments/Month11/stage_audit_decls.py` 从 `ATNP/**/*.lean` 与冻结清单 "
      "`scripts/Month0{7,8,9}Final.sha256` 生成；路线归类是人工指定的文件前缀表（脚本内 `ROUTES`）。"
      "只列顶层声明；`private` 声明计数但不逐条列出。\n\n")
    w("**图例.** 冻结：所在文件属于哪个冻结清单（空 = 未冻结）。封闭 `Prop` 陈述：不带参数、值为 `Prop` 的 `def`，"
      "即**未证陈述**（如 `RHStatement`、`ExplicitFormulaStatement`），不是定理；谓词定义：带参数、值为 `Prop` 的 `def`（如 `IsPositive`），"
      "只是定义；名字以 `Statement` 结尾的带参数 `Prop` 定义（如 `ExplicitFormulaStatement g`）单列为带参数未证陈述。判据是文本层面的（`:= ` 前是否有绑定括号），不是类型检查。本附录不判断数学意义，只供 `StageAudit.md` 引用。\n\n")
    w("**局限.** 这是文本扫描，不是 Lean 语法解析或内核确认：声明计数依赖行首正则；"
      "`Prop` 陈述分类依赖声明后六行的文本模式；宏或 `variable` 生成的声明不计入。"
      "数字应读作「机械扫描统计」，不是 Lean 环境中的声明总量。\n\n")
    w("RH 未由本项目证明。\n\n")
    total = {"files": 0, "decls": 0, "thm": 0, "prop": 0, "pred": 0, "sorry": 0, "axiom": 0}
    summary = []
    body = []
    for rid, title, _ in ROUTES:
        rfiles = [f for f in files if route_of(f) == rid]
        body.append(f"## {rid}. {title}\n\n")
        rs = {"files": len(rfiles), "decls": 0, "thm": 0, "prop": 0, "pred": 0, "frozen": 0}
        for f in rfiles:
            decls, ns, na = scan(f)
            total["sorry"] += ns
            total["axiom"] += na
            fz = frozen.get(f, "")
            rs["frozen"] += 1 if fz else 0
            pub = [d for d in decls if not d[2]]
            npriv = len(decls) - len(pub)
            body.append(f"### `{f}`" + (f"（冻结：{fz}）" if fz else "") +
                        f"\n\n顶层声明 {len(decls)}（其中 private {npriv}）；`sorry` {ns}；`axiom` {na}。\n\n")
            if pub:
                body.append("| 声明 | 类别 | 行 |\n|---|---|---|\n")
                for kind, name, _, is_prop, ln in pub:
                    k = {"closed": "**封闭 `Prop` 陈述（未证）**", "param": "**带参数 `Prop` 陈述（未证）**", "pred": "谓词定义（`Prop` 值）"}.get(is_prop, kind)
                    body.append(f"| `{f} :: {name}` | {k} | {ln} |\n")
                body.append("\n")
            rs["decls"] += len(decls)
            rs["thm"] += sum(1 for d in decls if d[0] in ("theorem", "lemma"))
            rs["prop"] += sum(1 for d in decls if d[3] in ("closed", "param"))
            rs["pred"] += sum(1 for d in decls if d[3] == "pred")
        summary.append((rid, title, rs))
        for k in ("files", "decls", "thm", "prop", "pred"):
            total[k] += rs[k]
    w("## 汇总\n\n| 路线 | 文件 | 冻结文件 | 顶层声明 | theorem/lemma | 未证 `Prop` 陈述 | 谓词定义 |\n|---|---|---|---|---|---|---|\n")
    for rid, title, rs in summary:
        w(f"| {rid} {title} | {rs['files']} | {rs['frozen']} | {rs['decls']} | {rs['thm']} | {rs['prop']} | {rs['pred']} |\n")
    w(f"| 合计 | {total['files']} | {sum(r[2]['frozen'] for r in summary)} | {total['decls']} | "
      f"{total['thm']} | {total['prop']} | {total['pred']} |\n\n")
    w(f"全部文件中 `sorry` 出现 {total['sorry']} 次，`axiom` 声明 {total['axiom']} 个（文本扫描，注释已剔除）。"
      f"未归类文件：{', '.join(unassigned) if unassigned else '无'}。"
      f"冻结清单中不在 `ATNP/` 的条目：{', '.join(sorted(k for k in frozen if k not in files)) or '无'}。\n\n")
    w("R7（饱和斜率）、R8（零点入口框架）没有 Lean 模块。\n\n")
    w("".join(body))
    script = os.path.relpath(os.path.abspath(__file__), ROOT)
    dirty = git_dirty(["ATNP", script])
    w("## 生成元数据\n\n")
    w(f"- 生成时的 Git commit：`{git_head()}`"
      + (f"（工作区中以下路径有未提交改动：{', '.join(dirty)}）" if dirty else "（`ATNP/` 与脚本无未提交改动）") + "\n")
    w(f"- 脚本 `{script}` SHA-256：`{sha(os.path.abspath(__file__))}`\n")
    w(f"- `ATNP/` 下 `.lean` 文件总数：{len(files)}\n\n")
    w("| 文件 | SHA-256 |\n|---|---|\n")
    for f in files:
        w(f"| `{f}` | `{sha(os.path.join(ROOT, f))}` |\n")


if __name__ == "__main__":
    main()
