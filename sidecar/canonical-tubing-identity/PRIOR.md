# Prior work and reuse · 先行工作与复用

**Scope of the check, 12 December 2026 UTC.** A match would have to give the same rational representatives on all the independent $x,X,Y$ coordinates for the specified loopless multigraphs and cut tubings, with the same signs, current children and multiplicities, or imply that equality by an explicit argument. No such prior proof was identified in the sources checked below. A catalogue search cannot establish priority.

**核对结论。** 公式归原作者，问题的精确约定归 Atlas，层状分块与序理想论证见早期数学原稿。本包整理了在固定行序下实现的 Lean 证明。下列检索未找到覆盖全部条件的其他公开证明。近似的术语、相同的字母表或某组积分的微分方程都不足以单独认定两项结果重合。这里不主张首创。

## Which equation · 公式定位

Capuano, Ferro, Łukowski and Palazio, [*Canonical Differential Equations for Cosmology from Positive Geometries*](https://arxiv.org/abs/2505.14609v2), v2, 1 December 2025. The same version uses two numbering schemes.

| Object / 对象 | [HTML](https://arxiv.org/html/2505.14609v2) | [PDF](https://arxiv.org/pdf/2505.14609v2) | Role / 范围 |
| --- | --- | --- | --- |
| Energy, region and vertex order / 能量、区域、顶点序 | (7), (9)–(11) | (2.7), (2.9)–(2.11) | Supplied data, restricted to loopless graphs / 采用无自环版本 |
| Expansion and individual form / 展开与单项形式 | (26), (27)–(28) | (2.26), (2.27)–(2.28) | Only the individual logarithmic factors are used / 只使用单项的对数因子 |
| Integration by parts / 分部积分 | §3.2 | (3.12)–(3.14) | Drops a boundary term and extracts bidegree $(n,1)$ / 舍去边界项并取双次数 |
| Specified identity / 所证恒等式 | [§3.4, (52)](https://arxiv.org/html/2505.14609v2#S3.E52) | [§3.4, (3.24)](https://arxiv.org/pdf/2505.14609v2#page=16) | Full differential on each logarithmic factor, as specified in Atlas 100 / 各因子取全微分 |
| Period system / 周期方程 | (53)–(54) | (3.25)–(3.26) | Conditional application only / 仅说明附条件的推导 |
| Eigensystem / 特征系统 | (55)–(56) | (3.27)–(3.28) | Separate claim / 未证 |

The paper's §3.3 gives local logarithmic manipulations and reports the region pattern in examples. Its conclusion discusses the conjectural extension. The [formal statement and earlier manuscript](lean/README.md#source-record--来源) fix the particular interpretation studied here. Only the former's definition and statement files enter the formal comparison.

## Closest comparison · 最接近的比较

[Glew and Vazão, arXiv:2612.00132v1, §IV, p. 5](https://arxiv.org/pdf/2612.00132v1#page=5) derive kinematic flow geometrically. Their [equations (28), (31), (33)](https://arxiv.org/html/2612.00132v1#S4) merit comparison at three distinct stages.

| Stage | Glew–Vazão | Atlas 100 |
| --- | --- | --- |
| Index | Acyclic partitions of an augmented graph describe faces. A cover can merge two tubes or delete a sink. Equation (28) assigns its letter. | A nested family of induced tubes in one fixed spanning cut. The outer state deletes ancestors first. A single inner step removes any subset of the current children of one parent. |
| Object | Equation (31) attaches a twisted Laplace integral over a dual normal cone, with inequalities imposed by step functions. | The chosen representative is a wedge of $n$ logarithmic ratios in the original coordinates. The leading form adds one row. |
| Operation | Differentiation and integration by parts yield (33). Merger boundaries contribute and deletion boundaries vanish in the convergence region. | The equality holds for every ordered $(n+1)$-tuple before integration. A repeated row or a signed pair of determinants gives the local zero. No boundary is used. |

增广图上合并分划块或删除对应于汇点的块，与本题删去一个直接子管而保留全部后代，是不同的运算。即使两边最终给出相同的某些运动学字母，也仍需把两组代表元逐项对应并控制积分映射的核。第 V 节另提出旗标符号公式。不能把式 (33) 或该符号公式直接引作式 (52) 的证明。

## Literature and code · 文献与配套代码

The search included the title and formula from the source, full-text combinations of *cut tubing*, *region variable*, *kinematic flow*, *cosmological wavefunction* and *logarithmic form*, and the [INSPIRE citation list of record 2922892](https://inspirehep.net/literature/2922892). The API query `refersto:recid:2922892` returned 27 records at inspection. The following are scope comparisons, not endorsements of every claim in those works.

* [Baumann et al., 2504.14890v2](https://arxiv.org/abs/2504.14890v2) and [Baumann, Goodhew and Lee, 2410.17994v1](https://arxiv.org/abs/2410.17994v1) treat time-ordered or marked graph bases and merger rules, including loop integrands. [Ke and He, 2605.17751v2](https://arxiv.org/abs/2605.17751v2) reverse the tree flow through splitting rules. The term *loop integrand* can still refer to an object after the time integrations.
* [Glew and Pokraka, 2508.11568v1, §§3–5 and Appendix B](https://arxiv.org/html/2508.11568v1) construct logarithmic cut representatives and obtain a connection via relative twisted cohomology and intersection theory. The [companion Mathematica notebook and examples](https://github.com/ASphericalCow/KinematicFlowFromCuts/tree/afabd9cdd874ef69940ae3bc7de1f6ce8af3b1d7/Git) use this cut basis. A representative in that basis and its cohomology class should be distinguished from the present cut tubing.
* [Capuano et al., 2512.14859v2, §3](https://arxiv.org/html/2512.14859v2#S3) retain lower-dimensional boundary integrals at zero in their de Sitter $u$-tubing analysis. The discussion applies beyond paths. The [cluster adjacency paper, 2603.09965v2](https://arxiv.org/abs/2603.09965v2) studies symbol restrictions. Setting all twists to zero after discarding boundary terms here would miss the endpoint issue.
* [Birkemeyer et al., 2603.03894v1](https://arxiv.org/abs/2603.03894v1) use maximal and almost maximal tubings to triangulate a dual polytope. [Arkani-Hamed et al., 2611.41424v1](https://arxiv.org/abs/2611.41424v1) obtain time representations by Laplace integration. Neither construction identifies the two deletion sums in the fixed rational exterior algebra.
* [McLeod, Pokraka and Ren, 2603.25703v2](https://arxiv.org/abs/2603.25703v2) derive a graphical coaction in terms of acyclic minors. Their [2612.00489v1](https://arxiv.org/abs/2612.00489v1) gives all-order near-de Sitter symbols, with `FlagSymbol.wl` and a tutorial in the ancillary files. These results address projected analytic information.
* [Hang and Shen, 2410.17192v5](https://arxiv.org/abs/2410.17192v5) study two-site differential systems. Their [2605.30797v2](https://arxiv.org/abs/2605.30797v2) proves an all-loop shifted-tree decomposition at two sites. Its Boolean sums, including tadpoles in the extended setting, have a different index and output. [Chen et al., 2610.28526v2](https://arxiv.org/abs/2610.28526v2) and [MadStree, dSIBP and FlintNDE](https://github.com/J7C/dSIBP-Packages/tree/77318c9c615182bf7af56e30583049a02d743c34) concern integration-by-parts reduction, master systems and evaluation. No code from these projects is used here.

## Public formalization search · 三家与专题库

For the formalization search, the relevant strings included `canonical_tubing_identity`, `CosmologicalTubing`, `tubing`, `kinematic flow`, `cosmological polytope`, `wavefunction` and `2505.14609`. The entries below state what was actually checked. They do not purport to cover private work or every declaration in unrelated repositories.

| Source | Evidence and limits |
| --- | --- |
| OpenAI | [Manuscript catalogue](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/CONTENTS.md), [formalization catalogue](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/formalization.yaml) and [module index](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI.lean) at `231fff3d`. The first lists 736 manuscripts in 376 families. [Retubing](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Combinatorics/PlanarL1/Retubing.lean) moves planar drawings inside convex sets. |
| Google DeepMind | [Formal Papers](https://github.com/google-deepmind/formal-papers/tree/6fbdced1be1cb1154052f19f5ca64052e32dc819), [manifest](https://google-deepmind.github.io/formal-papers/data/manifest.json) built 2026-12-11 23:24:31 UTC, [catalogue](https://google-deepmind.github.io/formal-papers/data/catalog/opensource.json) with 24,807 entries, SHA-256 `9f8288bb507473d32736367b105bdf1bc7916148b3a0947ced42a9aaeee74cec`. No entry for 2505.14609, 2605.17751 or 2612.00132. [BinaryTubing](https://github.com/google-deepmind/formal-papers/blob/6fbdced1be1cb1154052f19f5ca64052e32dc819/PaperLib/Combinatorics/RecursiveTree/BinaryTubing.lean#L65-L74) requires bipartitions on plane rooted trees. Even a lone nonsingleton root is allowed here. [LogDerivation](https://github.com/google-deepmind/formal-papers/blob/6fbdced1be1cb1154052f19f5ca64052e32dc819/PaperLib/Geometry/HyperplaneArrangement/LogDerivation.lean#L534-L545) concerns tangency by divisibility. Also searched the Lean text of [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/tree/9c07ad104a66d835e6318480010d5c17f940adec). |
| Anthropic | The [formal-math project table](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/README.md) lists six projects on zeta zeros, 3SUM/APSP, ETH, VP/VNP, lattices and invariant subspaces. No cut-tubing result appears in that table. |
| Specialist libraries | [Physlib](https://github.com/leanprover-community/physlib/blob/9dca6d9983e26ee5c4f7d78fb76cc866ce4b37f0/Physlib/Cosmology/Basic.lean) describes FLRW dynamics and observables. [YonedaAI](https://github.com/YonedaAI/math-qg-representation-library/blob/82a8e3c499d3fef0b470e928b143f082cd99aa1b/lean/QGRep/Topics/PositiveGeometries.lean) formalizes residue cancellation on intervals. |

三家项目和专题库均未进入解答的导入链。实现直接复用 [Mathlib 的行列式行运算](https://github.com/leanprover-community/mathlib4/blob/31ce06eaadf4a200c0e1407c5f10953cf606b8f8/Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean#L574-L581)、[幂集交替和](https://github.com/leanprover-community/mathlib4/blob/31ce06eaadf4a200c0e1407c5f10953cf606b8f8/Mathlib/Data/Nat/Choose/Sum.lean#L215)、[偏导](https://github.com/leanprover-community/mathlib4/blob/31ce06eaadf4a200c0e1407c5f10953cf606b8f8/Mathlib/Algebra/MvPolynomial/PDeriv.lean#L91-L100)及[分式域](https://github.com/leanprover-community/mathlib4/blob/31ce06eaadf4a200c0e1407c5f10953cf606b8f8/Mathlib/RingTheory/Localization/FractionRing.lean#L139)等工具。[证明对应](lean/README.md) 区分了题面、原稿、实际形式化和附加说明。[审计记录](lean/output/verification/audit.log) 列出定理及所选库声明使用的公理。
