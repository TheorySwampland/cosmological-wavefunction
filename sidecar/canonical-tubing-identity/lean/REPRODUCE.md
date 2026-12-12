# Reproducing the proof · 复现证明

The directory containing this file can be copied on its own. Keep `input/` and `output/` as siblings. The [default library](output/lakefile.toml) needs the supplied [definition](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean) and Mathlib. Only Comparator needs the independent [challenge](input/Challenge.lean).

可单独复制本目录，保持 `input/` 与 `output/` 同级。题面含一个 `sorry` 占位，供比较器读取。解答不导入题面，独立构建也不需要它。下列命令从本文件所在目录开始。

## 1. Inspect the archive · 离线核对

The optional first command needs only Python 3.9 or newer and the standard library. It reads the manifest, compares the two theorem headers, checks the archived axiom list and inspects both JSON reports. This step runs no Lean code. A checksum confirms file identity, with no guarantee about a mathematical statement by itself.

```sh
uv run --no-project python -B check.py
cd output
shasum -a 256 -c verification/source.sha256
export LEAN_NUM_THREADS=1
lean --version
lake --version
```

无 `uv` 时可用 `python3 -B check.py`。没有 `shasum` 时可用 `sha256sum -c verification/source.sha256`。下面的命令均在 `output/` 运行。使用 elan 安装 [`lean-toolchain`](output/lean-toolchain) 指定的版本。离线校验只核对归档内容，重放证明见下文。

* [Lean](https://github.com/leanprover/lean4/tree/0b77e12952ad39077d80d8bd6b66d601f225c321) `v4.37.0-rc1`, Lake `5.0.0-src+0b77e12`. The recorded platform was arm64 macOS.
* [Mathlib](https://github.com/leanprover-community/mathlib4/tree/31ce06eaadf4a200c0e1407c5f10953cf606b8f8) `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`. The [lock](output/lake-manifest.json) fixes all nine dependencies. No dependency update is needed.

## 2. Choose a build · 选择构建方式

### Cached dependencies · 复用已有依赖

With a clean checkout of the pinned Mathlib and its eight dependency checkouts under `.lake/packages/`, use the [cache helper](output/verification/cache.py). Substitute the directory for the argument below. This command checks each revision, working tree and licence file, then creates a local `.lake/package-overrides.json`. The overrides contain machine-specific paths and stay outside the distribution.

```sh
uv run --no-project python verification/cache.py "<mathlib-checkout>"
```

归档核验使用了这一方式。起初没有本项目的构建产物，只复用了版本一致的外部依赖及缓存。若需要复现六检查器重放，可在配置缓存后直接转至第 4 节。

### Network setup · 从锁文件取得依赖

For a standard build without a matching cache, use Git and the pinned toolchain. In a new copy without overrides, resolve the locked packages and request the Mathlib cache for the six direct imports.

```sh
lake resolve-deps
lake exe cache get Mathlib.Algebra.MvPolynomial.PDeriv Mathlib.Basic.Complex.Basic \
  Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected \
  Mathlib.LinearAlgebra.Matrix.Determinant.Basic \
  Mathlib.RingTheory.Localization.FractionRing Mathlib.Data.Nat.Choose.Sum
```

这一路径需要网络。存档使用共享依赖，未在空机器上重下整个依赖闭包。缓存只影响构建成本，源码使用的版本以锁文件为准。

## 3. Build and inspect · 构建与审计

```sh
lake build
lake env lean verification/Audit.lean
lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false verification/Scope.lean
```

[Audit.lean](output/verification/Audit.lean) prints the type, term and transitive axiom dependencies. Compare [audit.log](output/verification/audit.log). The main theorem has exactly `propext`, `Classical.choice` and `Quot.sound`. The [scope log](output/verification/scope.log) covers three independent tests proved in Lean.

[独立构建记录](output/verification/independent.log) 来自另一份仅含 `output/` 和 `input/license/` 的副本。构建前没有 `Challenge.lean` 或 `.lake/`，恢复依赖后构建八个项目模块，未生成 `Challenge.olean`。两个审计输出与归档逐字一致。若要核验这一点，可在新的空目录中按相同范围复制文件，再依次运行缓存命令和本节的三条命令。无需删除当前项目的任何文件。

## 4. Compare · 比对陈述和重放证明

[comparator.json](output/comparator.json) specifies the theorem, permitted axioms and separate modules. Inspect `lake help comparator` for the assumptions of this toolchain. A fresh unprivileged Linux checkout with bubblewrap and accessible dependencies is the environment for the sandboxed command. Start from a new copy with no pre-existing `.lake/` for the clean-build assumptions of Comparator.

```sh
lake comparator --paranoid --json
```

The archived comparison ran on reviewed local code on macOS, without the Linux sandbox. For that specific replay the project had only the package overrides in `.lake/` before Comparator ran. The exact invocation was

```sh
lake comparator --paranoid --inadvisably-no-sandbox --json
```

该命令关闭沙箱，只记录已审阅本地源码的实际重放方式。对来源不明的代码不宜使用。存档不能当作隔离环境中的全依赖重建。项目的 `LEAN_NUM_THREADS=1` 也不限制外部检查器自己的工作线程。

| Evidence / 证据 | Result / 结果 |
| --- | --- |
| [Incremental comparison](output/verification/incremental.json) | `accepted`, Lean default, `sandboxed: false` |
| [Project rebuild and replay](output/verification/paranoid.json) · [timing](output/verification/replay.log) | `accepted`, `sandboxed: false`. Statement comparison, axiom check and all six checks report `success` |
| [Kernel report](output/verification/paranoid.json) | Lean default, Lean paranoid, lean4lean, nanoda, con-leche, con-ron |

Both reports record the placeholder warning in the **challenge build**. No solution proof uses that placeholder. Acceptance compares formal statements relative to the trusted imports and build configuration. It does not certify the physical interpretation, a choice of integration cycle, or convergence.

## 5. Dependency notice · 依赖声明

[Lean licence](input/license/lean.txt) and [bundled notices](input/license/lean-bundled.txt) refer to the toolchain. The [Mathlib licence](input/license/mathlib.txt) and [Cli licence](input/license/cli.txt) are kept separately. The [common Apache text](input/license/apache.txt) matches `plausible`, `LeanSearchClient`, `importGraph`, `proofwidgets`, `aesop`, `Qq` and `batteries` at the revisions in the lock. See the [source and proof map](README.md) for attribution of the problem, proof and audit.
