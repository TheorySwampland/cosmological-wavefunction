# Atlas 100 · Canonical tubing differential identity

[`canonical_tubing_identity`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L32) proves the [pinned statement](../input/Challenge.lean#L13) for every ordered tuple of directions in the full $(x,X,Y)$ coordinate system. The conclusion is an equality of rational differential forms before integration. The [proof guide](PROOF.md) gives the manuscript correspondence in Chinese and English.

**核验通过。** 保留原题的连通无自环多重图、任意保留边集、切管族、指定顶点及全部有序坐标元组。结论涵盖每一项楔积系数。原图连通性 `hG` 保留在类型中，证明只需要切后分量提供的嵌套覆盖。程序只对原样声明局部关闭未用参数提示。

[原定义](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean) 与题面逐字取自 [research-atlas-comparator `72201c4`](https://github.com/ACACIA0047/research-atlas-comparator/tree/72201c4d1bb22ac9b06ba920b9ca0e5daf6e3c9b/lean/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity)。解答只导入 `Cancellation` 和 `Differential`。下面是 [Lean 实际打印的类型](verification/audit.log#L1-L9)，完整命名空间为 `ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity`。

```lean
@canonical_tubing_identity : ∀ {n m : ℕ} (G : Graph n m),
  (adjacency G Finset.univ).Connected →
    ∀ (retained : Finset (Fin m)) (τ : Tubing n),
      IsCutTubing G retained τ →
        ∀ (v : Fin n) (directions : Fin (n + 1) → Coordinate n m),
          wedgeCoefficient G retained τ (x v) directions =
            ∑ σ ∈ removalSet τ v,
              ∑ deleted ∈ Finset.powerset (children σ (smallestTube σ v)),
                (-1) ^ deleted.card * wedgeCoefficient G retained (σ \ deleted) (region G retained σ v) directions
```

## Verification

2026-12-12 UTC · Apple silicon · Lean `4.37.0-rc1` (`0b77e129`) · Mathlib `31ce06ea` · `LEAN_NUM_THREADS=1`.

| 核验 | 证据 |
| --- | --- |
| 主定理、关键引理和复用库定理的传递公理 | [Audit.lean](verification/Audit.lean) 与 [audit.log](verification/audit.log)。主定理的完整集合为 `propext`、`Classical.choice`、`Quot.sound`。 |
| 原始配置的增量核验 | [comparator.json](comparator.json) 与 [incremental.json](verification/incremental.json)。结论为 `accepted`。 |
| 从证明提交 `fe07485` 导出源码，重建本项目后逐一重放 | [replay.log](verification/replay.log) 与 [paranoid.json](verification/paranoid.json)。陈述比对、公理检查、Lean default、Lean paranoid、lean4lean、nanoda、con-leche、con-ron 全部 `success`。总判定为 `accepted`。 |
| 独立构建 | 从 `83bab28` 仅导出 `output/` 和 `input/license/`，起初没有 `.lake` 和 `Challenge.lean`。八个项目模块均构建成功，没有产生 `Challenge.olean`，两项核验日志逐字相符。见 [independent.log](verification/independent.log)。 |
| 题意检查 | [Scope.lean](verification/Scope.lean) 与 [scope.log](verification/scope.log)。证明每个边标签的能量系数、所有实际分母非零，以及单点图的非零混合方向系数。主定理不依赖这些检查。 |

两次 Comparator 运行均从源文件分别构建、导出题面与解答。题面侧的 `sorry` 警告来自保留的占位，解答侧无此警告。六检查器重放开始时，项目 `.lake/` 中只有 `package-overrides.json`，复用同版依赖及其构建缓存。依赖的 Git 修订和许可证另经[核对](../input/README.md)。macOS 缺少 bubblewrap，按本题工作流对已审阅的本地源码使用 `--inadvisably-no-sandbox`，报告为 `sandboxed: false`。Comparator 检查 Lean 陈述的一致性和证明，物理表述的对应另见[原题](../input/atlas.md)与[证明说明](PROOF.md)。

## Reproduction

Keep `input/` and `output/` as siblings. The source tree and lock files are self-contained. External dependencies come from a matching cache or the Git revisions in [lake-manifest.json](lake-manifest.json). Run the following from `output/` with elan, Git and `shasum` installed.

```sh
export LEAN_NUM_THREADS=1
shasum -a 256 -c verification/source.sha256
lean --version
lake --version
```

**Shared cache.** For a clean Mathlib checkout with its packages in `.lake/packages/`, [cache.py](verification/cache.py) checks each revision, working tree and license before creating local path overrides. Adjust the checkout path on another computer. This was the route exercised here.

```sh
uv run --no-project python verification/cache.py "$HOME/.local/share/lean/mathlib/v4.37.0-rc1"
```

**Fresh dependency setup.** On a machine without a matching checkout, skip the shared-cache command. Starting from the shipped manifest, fetch the dependency closure and request the cache only for the imports used by this proof. Keep the lock intact. This network setup was not exercised on the shared host.

```sh
lake resolve-deps
lake exe cache get Mathlib.Algebra.MvPolynomial.PDeriv Mathlib.Basic.Complex.Basic \
  Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected \
  Mathlib.LinearAlgebra.Matrix.Determinant.Basic \
  Mathlib.RingTheory.Localization.FractionRing Mathlib.Data.Nat.Choose.Sum
```

**Build and inspect.** The default target builds the solution independently of the challenge. The audit prints both the type and the proof term. The three extra scope checks are independent of the solution.

```sh
lake build
lake env lean verification/Audit.lean
lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false verification/Scope.lean
```

**Compare.** For the exact macOS replay on trusted local code, use the following command. For a fresh project replay, run it immediately after setting up dependencies, before `lake build`. Linux with bubblewrap supports the sandboxed invocation `lake comparator --paranoid --json` in a self-contained project with accessible dependencies.

```sh
lake comparator --paranoid --inadvisably-no-sandbox --json
```

The expected top-level judgement is `accepted`. Timing and low-level checker statistics can vary. See [upstream review](../work/UPSTREAM.md) for the reuse decision and [work log](../work/STATE.md) for the sequence of builds.
