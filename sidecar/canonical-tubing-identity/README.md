# The canonical tubing differential identity for cosmological wavefunctions

**宇宙学波函数中的典范管族微分恒等式**

Theorem 3.1 proves the identity of Capuano, Ferro, Łukowski and Palazio for all finite connected loopless multigraphs in Theoretical Physics Research Atlas problem 100. It is an equality on **all** ordered coordinate directions before integration. The source labels the formula [HTML (52)](https://arxiv.org/html/2505.14609v2#S3.E52) and [PDF (3.24)](https://arxiv.org/pdf/2505.14609v2#page=16). The period equation on the same page requires additional hypotheses.

定理 3.1 证明了任意有限连通无自环多重图上指定的典范管族恒等式，保留全部 $x,X,Y$ 坐标、平行边标签、顶点定向与两层删除规则。主结论是积分前的有理形式等式。第 8 节单独给出在分析条件成立时推导周期方程的步骤。

## Reading guide · 阅读入口

| Document / 材料 | 中文 | English |
| --- | --- | --- |
| Paper with references / 论文全文，含参考文献 | [PDF · 10 页](output/pdf/paper-zh.pdf) · [TeX](tex/paper-zh.tex) | [PDF · 10 pages](output/pdf/paper-en.pdf) · [TeX](tex/paper-en.tex) |
| Significance / 独立成果说明 | [PDF · 2 页](output/pdf/significance-zh.pdf) · [TeX](tex/significance-zh.tex) | [PDF · 2 pages](output/pdf/significance-en.pdf) · [TeX](tex/significance-en.tex) |

Both articles use the same section, equation and figure numbers. The short notes can be read on their own. For a quick mathematical check, start with the parallel edges on page 3, follow the two cancellations on pages 4–6, and track the six states on page 7. Page 9 maps each proof step to Lean.

两版正文的节号、公式号、图号和页码一致。第 3 页的混合子式检验切去内边计两次的约定。第 4–6 页分别说明固定行序下的配对和按序理想重排的消去。第 7 页解释三条删除路径如何汇入同一个状态。第 9 页列出 Lean 声明与论文步骤的对应。

* [Prior work and reuse / 先行工作与复用](PRIOR.md) compares the original formula with the period system of Glew and Vazão, the cut basis, symbols, accompanying software and public formalization catalogues. It records the search scope without claiming priority.
* [Lean source map / 形式化源码对照](lean/README.md) connects the paper, the earlier block argument, the supplied statement and the seven proof modules. The [declaration](lean/output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L32-L44) has the unchanged quantifiers of the [challenge](lean/input/Challenge.lean#L13-L22).
* [Reproduction / 复现说明](lean/REPRODUCE.md) distinguishes offline archive inspection, an independent project build, and a six-checker Comparator replay. The recorded replay used matching dependency caches without a sandbox. It does not attest to convergence of an integral.

## Independent checks · 独立检查

From this directory, the following lightweight commands inspect the recorded evidence and the worked examples. They require no Lean build. The Python programs use the standard library, and `python3 -B` can replace `uv run --no-project python -B` with Python 3.9 or later.

```sh
uv run --no-project python -B lean/check.py
uv run --no-project python -B example.py
(cd output/pdf && shasum -a 256 -c SHA256SUMS)
```

The [example program](example.py) uses exact fractions and enumerates deletions from the original definition. Equalities of sparse exterior forms test all increasing coordinate tuples, including coefficients that vanish on both sides. It evaluates at one nonsingular rational point per graph. The reported number of nonzero coefficients is specific to the chosen point.

| Example / 算例 | Reachable states / 可达状态 | Coordinates tested / 递增方向组 | Nonzero / 非零 |
| --- | ---: | ---: | ---: |
| One vertex / 单点 | 1 | 1 | 1 |
| Two parallel edges, one cut / 平行边切一条 | 2 | 20 | 10 |
| Branch with a descendant / 含后代的分支 | 6 | 3,003 | 357 |

脚本还检查单点图的符号、平行边的混合系数、分支图的三条完整删除路径，以及按末态收集的对数微分。每个算例只取一个有理点，不能由此推出普遍恒等式。一般证明见论文及 [Lean 项目](lean/)。

## Typesetting · 编译

The four main files use XeLaTeX and share [notation](tex/notation.tex), [layout](tex/style.tex) and the [parallel-edge illustration](tex/parallel.tex). The two articles also share a [bibliography](tex/reference.tex) and a [branching diagram](tex/branch.tex). The paper bibliography is typeset directly. No bibliography processor or network access is needed once TeX packages are installed. The review copies used TeX Live 2025, STIX Two Text and Math, Libertinus Sans, Inconsolata and Fandol. The layout uses `yurie-thm` when available and supplies an `amsthm` fallback.

本机 `latexmk` 配置根据各主文件第一行的引擎标记选择 XeLaTeX，切换到源文件所在目录，并把产物写到 `tex/.aux/`。以下命令只构建四个入口，亦可单独编译其中一份。

```sh
export SOURCE_DATE_EPOCH=1797033600 TZ=UTC
latexmk tex/paper-zh.tex tex/paper-en.tex tex/significance-zh.tex tex/significance-en.tex
```

For a standard installation without a configuration that reads the engine marker, run from this directory with the engine specified explicitly.

```sh
cd tex
latexmk -xelatex -outdir=.aux paper-zh.tex paper-en.tex significance-zh.tex significance-en.tex
```

The [PDF checksum list](output/pdf/SHA256SUMS) identifies the delivered files. Rebuilding with different fonts or package versions may change binary hashes and pagination. Only the four finished PDFs belong in `output/pdf/` alongside that list. SyncTeX and build logs can contain machine paths and are excluded.

## Distribution boundary · 发布目录

This directory is self-contained apart from external toolchains and locked dependencies. Its relative links also work when it is the root of a standalone GitHub repository. The Lean source and reports keep their original relative layout. No symlinks, local package overrides, working directories, build products from Lean or parent Git history are needed. The external [dependency notices](lean/input/license/) are retained. No new licence is asserted for the article or the supplied statement and proof.

本目录可独立移交。匿名材料只需本目录中列出的文件，不需要上级仓库的提交历史、机器路径或共享缓存。所附依赖许可各有适用对象，未替正文、题面或解答指定新的许可。
