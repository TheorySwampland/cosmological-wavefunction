# 输入版本

* [Atlas 100](atlas.md) 是 research-atlas-comparator 仓库 `72201c4d1bb22ac9b06ba920b9ca0e5daf6e3c9b` 中 `problem/0100-cosmological-tubing-differential-identity/source/entry.md` 的逐字副本。Atlas 原始提交为 `c239c9dc470205da00724fa3d3b5600855714993`。
* [Challenge.lean](Challenge.lean) 与 [Definition.lean](../output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean) 来自上述 comparator 提交的 `lean/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/`，均按原字节保存。前者仅供对照核验，解答只导入后者及证明模块。
* [数学证明](proof.md) 来自本仓 `14945b1455ea76f154098cd57171f324e59b9752` 的 [原探索成果](../../cosmological-tubing-differential-identity/output/proof.md)。本副本保留了作者的原始链接，相关文献及实验记录可从原探索成果进入。
* [Lean](../output/lean-toolchain) 固定到 `v4.37.0-rc1`，mathlib 固定到 `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`。依赖锁沿用题面工程所需的 mathlib 依赖闭包。第 100 题不引用 constructive_qft_comparator。

## 来源复核

按 `git show` 导出 [Atlas 题面](https://github.com/ACACIA0047/research-atlas-comparator/tree/72201c4d1bb22ac9b06ba920b9ca0e5daf6e3c9b/problem/0100-cosmological-tubing-differential-identity)、[Lean 原文件](https://github.com/ACACIA0047/research-atlas-comparator/tree/72201c4d1bb22ac9b06ba920b9ca0e5daf6e3c9b/lean/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity) 与本仓原稿后，逐字节比对通过。`atlas.md` 与 [Atlas 仓原始文本](https://github.com/yuriever/theoretical-physics-research-atlas/blob/c239c9dc470205da00724fa3d3b5600855714993/research/problems/100-cosmological-tubing-differential-identity.md) 只有五个相对链接改为固定提交的链接。`proof.md` 内的相对路径沿用原稿，独立导出时请直接阅读本目录的 [atlas.md](atlas.md) 和 [proof.md](proof.md)。论文式 (52) 的出处是 [arXiv:2505.14609v2](https://arxiv.org/html/2505.14609v2#S3.E52)。[校验清单](../output/verification/source.sha256) 以 `output/` 为相对路径起点。

## 依赖与许可

[Lean 工具链](https://github.com/leanprover/lean4/tree/0b77e12952ad39077d80d8bd6b66d601f225c321) 的构建提交为 `0b77e12952ad39077d80d8bd6b66d601f225c321`，保留其 [LICENSE](license/lean.txt) 和 [LICENSES](license/lean-bundled.txt)。使用同一发行包内的 Lake、Comparator 及随附检查器。

[本地清单](../output/lake-manifest.json) 的九个依赖对象与[锁定仓清单](https://github.com/ACACIA0047/research-atlas-comparator/blob/72201c4d1bb22ac9b06ba920b9ca0e5daf6e3c9b/lean/lake-manifest.json) 去掉未被第 100 题导入的 `constructive_qft_comparator` 后逐项相同。每个本地仓的版本、未提交状态和许可证字节均由[缓存脚本](../output/verification/cache.py) 核对，见[独立构建记录](../output/verification/independent.log)。七个包共享同一份逐字节相同的 Apache 文本，Mathlib 的文本单列。

| 仓 | Git 提交 | 许可证原文 |
| --- | --- | --- |
| [mathlib](https://github.com/leanprover-community/mathlib4/tree/31ce06eaadf4a200c0e1407c5f10953cf606b8f8) | `31ce06eaadf4a200c0e1407c5f10953cf606b8f8` | [Apache-2.0](license/mathlib.txt) |
| [plausible](https://github.com/leanprover-community/plausible/tree/0d8633efc105d6b15b59a8103614ae0291ee8827) | `0d8633efc105d6b15b59a8103614ae0291ee8827` | [Apache-2.0](license/apache.txt) |
| [LeanSearchClient](https://github.com/leanprover-community/LeanSearchClient/tree/146200e1ecbf7397e361475b5c0905adc5fe0670) | `146200e1ecbf7397e361475b5c0905adc5fe0670` | [Apache-2.0](license/apache.txt) |
| [importGraph](https://github.com/leanprover-community/import-graph/tree/cf947504529b8e2ee114e852133d13e4ac923e9b) | `cf947504529b8e2ee114e852133d13e4ac923e9b` | [Apache-2.0](license/apache.txt) |
| [proofwidgets](https://github.com/leanprover-community/ProofWidgets4/tree/197b8bdfd8bbfea6dff6ac04170a710b231c3aaa) | `197b8bdfd8bbfea6dff6ac04170a710b231c3aaa` | [Apache-2.0](license/apache.txt) |
| [aesop](https://github.com/leanprover-community/aesop/tree/637fdbb8689a3387a82568b07355231f892144d7) | `637fdbb8689a3387a82568b07355231f892144d7` | [Apache-2.0](license/apache.txt) |
| [Qq](https://github.com/leanprover-community/quote4/tree/ad0c9f87cfe7b41b93446472004724a1646a22f4) | `ad0c9f87cfe7b41b93446472004724a1646a22f4` | [Apache-2.0](license/apache.txt) |
| [batteries](https://github.com/leanprover-community/batteries/tree/87486d547af639cb39c01f0d2f8025aa47d7dde1) | `87486d547af639cb39c01f0d2f8025aa47d7dde1` | [Apache-2.0](license/apache.txt) |
| [Cli](https://github.com/leanprover/lean4-cli/tree/c830de39b67d5d447d854a4e390fff9bb0a9c897) | `c830de39b67d5d447d854a4e390fff9bb0a9c897` | [MIT](license/cli.txt) |

许可表仅记录外部依赖。Atlas 源仓、Comparator 题面仓和本仓所用提交的根目录未见统一的 `LICENSE` 文件，本单元不代为指定它们的许可。未引入其他上游项目的源码，检索范围和未采用的原因见[查重记录](../work/UPSTREAM.md)。
