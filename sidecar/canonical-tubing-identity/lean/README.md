# The canonical tubing identity in Lean 4 · 典范管族恒等式

[Statement / 题面](input/Challenge.lean#L13-L22) · [Definition / 定义](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean) · [Proof / 证明](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L32-L44) · [Reproduction / 复现](REPRODUCE.md)

The target is the full rational form identity of Atlas problem 100, with the total differential in Capuano, Ferro, Łukowski and Palazio, [HTML (52)](https://arxiv.org/html/2505.14609v2#S3.E52) and [PDF (3.24)](https://arxiv.org/pdf/2505.14609v2#page=16). Both references are to arXiv:2505.14609v2. The period equation on the next line of the paper, HTML (53) and PDF (3.25), needs additional analytic hypotheses.

定理对每一个有序坐标元组证明积分前的有理形式恒等式。题面保留原图连通性、逐条带标签的边、任意保留边集、切管族和指定顶点。下面的证明从分量根和两两相容性提取层状覆盖，故不再调用原图连通性证明 `hG`。仅在原样声明处关闭未用变量提示。

## Exact scope · 陈述范围

The namespace is `ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity`. The [audit](output/verification/audit.log#L1-L9) prints the type of `@canonical_tubing_identity`.

```lean
∀ {n m : ℕ} (G : Graph n m),
  (adjacency G Finset.univ).Connected →
    ∀ (retained : Finset (Fin m)) (τ : Tubing n),
      IsCutTubing G retained τ →
        ∀ (v : Fin n) (directions : Fin (n + 1) → Coordinate n m),
          wedgeCoefficient G retained τ (x v) directions =
            ∑ σ ∈ removalSet τ v,
              ∑ deleted ∈ Finset.powerset (children σ (smallestTube σ v)),
                (-1) ^ deleted.card * wedgeCoefficient G retained (σ \ deleted) (region G retained σ v) directions
```

* Vertex $i$ in the paper corresponds to $i-1$ in `Fin n`. Row zero holds the leading form. Vertex rows follow it in order, even for equal smallest tubes. Columns follow `directions`. A repeated direction gives equal columns. Distinct increasing tuples already read off every exterior coefficient.
* 论文中的 $i$ 号顶点对应 `Fin n` 中的 $i-1$，占行列式的第 $i$ 行。第零行始终是首形式。列按 `directions` 排列，方向允许重复。交换两列改变符号，重复列给出零。所有递增互异的方向元组已能确定外形式。
* `Coordinate` is `Fin n ⊕ (Fin n ⊕ Fin m)` in the order $x,X,Y$. `dlog` evaluates a partial derivative divided by its polynomial in the fraction field. The passage from these determinants to exterior forms uses the ordinary determinant formula for a wedge. There is no additional formal construction of Kähler differentials in the solution.
* `retained` 是切后保留的边标签集。`tubeEdges` 恢复管的诱导边，`energy` 仍按原图逐个端点计数。`region` 使用当前族 $\sigma$，而同一项顶点行使用 $\sigma\setminus A$。把二者换成同一个族会改变定理。

## Proof map · 证明对应

Use $Q=q_\sigma(v)$, $C=\operatorname{ch}_\sigma(Q)$, $a_i=\mathfrak D\log x_i$, $b_T=\mathfrak D\log h_T$. For an ordered tuple $D$ let $W_\rho(z)=(z\wedge\widehat\mu_\rho)(D)$. The Lean object `kappa` is the **linear functional** $L_\sigma(z)=\sum_{A\subseteq C}(-1)^{|A|}W_{\sigma\setminus A}(z)$. The earlier mathematical manuscript uses $\kappa_{\sigma,v}$ for the $n$-form before wedging with $z$ and evaluating at $D$.

“论文”栏是本包中英文论文共用的编号。“原稿”栏按早期数学手稿的式号列出。表中链接可直接跳至相应 Lean 声明。

| Article / 论文 | Paper argument / 论文论证 | Lean declaration / 声明 | Earlier draft / 原稿 |
| --- | --- | --- | --- |
| §§2–3 | Graph and cut, labelled edges, parent and child, recursive closure / 图、切边、最小管、子管、可达闭包 | [`Graph` to `tubeEdges`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean#L28-L83) | Setting |
| (2)–(6), (12) | Field, energies, ordered minor / 分式域、能量、定向子式 | [`Coordinate` to `wedgeCoefficient`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean#L86-L132) | Setting |
| (10)–(11) | Cover, vertex partition, simultaneous deletion / 层状覆盖、顶点分割、同删规则 | [`IsCutTubing.cover`, `Cover.smallest`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Family.lean#L22-L61), [`Cover.sum_partition`, `Cover.smallest_delete`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Family.lean#L96-L148) | (4)–(5), (8) |
| (12)–(13) | Linear evaluation in row zero / 第零行线性泛函 | [`formMatrix`, `wedgeMap`, `kappa_dlog`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Wedge.lean#L28-L71) | (1) |
| (14) | Paired deletions and repeated rows / 删留配对与重复行 | [`sum_toggle`, `Cover.pair`, `Cover.kappa_child`, `Cover.kappa_vertex`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Wedge.lean#L74-L126) | Direct proof of (7), bypassing (4)–(6) |
| (5), (15) | Nonzero denominators and shift / 分母非零与移位抵消 | [`pderiv_region`, `region_ne_zero`, `Cover.region_eq_dressed`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Energy.lean#L23-L65) | (8) |
| (16)–(17) | Additive map $f\mapsto\mathfrak{D}f-fb_Q$ and local identity / 可加映射与局部恒等式 | [`dSubMul_eq`, `Cover.region_differential`, `Cover.kappa_region`, `Cover.local_identity`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Differential.lean#L24-L85) | (9), (2) |
| Lemma 6.1 | Deleted ideal and reachability / 删除理想与可达性 | [`IdealState`, `lastLayer`, `IdealState.parent`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Removal.lean#L25-L65), [`IdealState.of_path`, `IdealState.path`, `in_removal`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Removal.lean#L119-L149) | (10) |
| (20) | Restore a last subset, regroup by endpoint / 恢复末层子集，按末态重排 | [`IdealState.delete` to `IdealState.restore_children`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Removal.lean#L67-L117), [`regroup`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Cancellation.lean#L25-L51) | (11)–(12) |
| (19), (21) | Arbitrary commutative-ring weights, then a common leading row / 先对交换环权值容斥，再取共同首行 | [`cancel_removal`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Cancellation.lean#L54-L65), [`sum_kappa`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L19-L24) | (13), (3) |
| (7), (21) | Substitute $a_v$ first, then use the current region in each summand / 先取 $a_v$，再逐项换成当前区域的对数微分 | [`canonical_tubing_identity`](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L32-L44) | (2) + (3) |

`Cover.pair` compares the row $b_S-a_i$ before deleting $S$ with $b_Q-a_i$ after deletion. Their difference is the common leading row $b_S-b_Q$. The proof never permutes vertex rows. The earlier block factorization gives the same annihilators. The block factorization (18), regrouped logarithmic product (22) and conditional period calculation (23) are mathematical explanations outside the main Lean declaration.

独立的 [`Scope.lean`](output/verification/Scope.lean) 只导入 `Energy`。其中 [`edge_coefficient`](output/verification/Scope.lean#L17) 逐标签核对缺失内边计两次，[`denominator`](output/verification/Scope.lean#L33) 允许当前族和末态不同，[`nonzero_minor`](output/verification/Scope.lean#L48) 证明单点图的混合方向系数非零。这三项不进入主证明。论文中平行边的具体子式与分支例子由正文直接计算。

## Source record · 来源

The following identifiers specify the source revisions. All paths in the links above are relative to the distributed project. Reproduction requires no access to a private repository.

| Material / 材料 | Revision / 版本 | Role / 用途 |
| --- | --- | --- |
| Theoretical Physics Research Atlas, problem 100 | `c239c9dc470205da00724fa3d3b5600855714993` | Graph and differential conventions / 数学题面 |
| Research Atlas Comparator, problem 0100 | `72201c4d1bb22ac9b06ba920b9ca0e5daf6e3c9b` | `Challenge.lean` and `Definition.lean` copied byte for byte / 原样保留 |
| *Proof of the canonical tubing differential identity* | `14945b1455ea76f154098cd57171f324e59b9752` | Earlier mathematical argument / 分块分解和序理想容斥 |
| Family argument | `9d7d1805ae7810f277d470fca211d20d8f7d5b3f` | Cover, exposed partition and row assignment / 覆盖、暴露顶点和删管规则 |
| Removal and cancellation | `2c5384cfcec16d737c3827b02d1ad382b412ffec` | Reachability and signed sums / 可达性与交替和 |
| Determinant argument | `1a2288e52b8523322222973699fd5be661de9aeb` | Paired deletions in vertex order / 按顶点序配对 |
| Formal proof | `fe07485601ead6ff7265949e9c4585eb7c471a9d` | Completes energy, differential and solution, giving eight modules with the supplied definition / 补全能量、微分与主定理，连同原定义共八个模块 |
| Replay and audit | `83bab28353882f3048c75b6ae1d501e86c024104` | Comparator, axiom and scope records, dependency notices / 核验与依赖声明 |
| Final record | `f2a22a19fcb97fed65e6969209ccb4b8c24ecb79` | Independent build log and hashes / 独立构建日志及校验值 |

The release preserves the relative layout under `input/` and `output/` of the project `cosmological-tubing-differential-identity-lean`. The [27-file manifest](output/verification/source.sha256) retains the hashes from the final record, omitting only two narrative inputs, `atlas.md` and `proof.md`. Neither is imported. `check.py` and the two guides are editorial additions. The accompanying dependency notices cover their respective upstream projects. They do not assign a licence to the Atlas statement, proof or article.
