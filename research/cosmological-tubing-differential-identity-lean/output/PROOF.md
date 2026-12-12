# Atlas 100 · 证明对照 / Proof guide

[原稿 / Manuscript](../input/proof.md) · [题面 / Challenge](../input/Challenge.lean) · [定理 / Theorem](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L32) · [核验 / Verification](README.md)

编号 (1)–(13) 沿用本仓原稿。文献式 (52) 指 [Capuano–Ferro–Łukowski–Palazio, arXiv:2505.14609v2](https://arxiv.org/html/2505.14609v2#S3.E52) 的 `eq:actionDlog`。Lean 使用 Atlas 限定的无自环多重图和同一套带标签边。顶点 $1,\ldots,n$ 依次对应 `Fin n` 的 $0,\ldots,n-1$，行列式另在第零行放首形式。

## Notation / 记号

Fix a family $\sigma$, a vertex $v$, and an arbitrary ordered coordinate tuple $D$. Write $Q=q_\sigma(v)$ and $C=\mathrm{ch}_\sigma(Q)$. All coefficients lie in $K=\mathbb C(x,X,Y)$. Let

$$
h_T=H_T+\sum_{i\in T}x_i,\qquad
a_i=d\log x_i,\qquad b_T=d\log h_T,\qquad
E_T=T\setminus\bigcup_{S\in\mathrm{ch}_\sigma(T)}S.
$$

| 原稿 / Manuscript | Lean | 解释 / Meaning |
| --- | --- | --- |
| $H_T,h_T,R_{\sigma,v}$ | [`energy`, `dressedEnergy`, `region`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean#L100-L115) | 固定原图与保留边集。The edge labels stay fixed during every removal. |
| $q_\sigma(i),C,E_T$ | [`smallestTube`, `children`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean#L62-L68), [`exposed`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Family.lean#L96) | 当前管族的最小管、直接子管与暴露顶点。All three depend on the current family. |
| $d\log f$ | [`dlog`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean#L120) | 每个坐标都取偏导。All three coordinate families are independent. |
| $(z\wedge\widehat\mu_\rho)(D)$ | [`wedgeMap G r ρ D z`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Wedge.lean#L28-L52) | 顶点 $i$ 的行号为 `i.succ`。For $z=d\log f$, `wedgeMap_dlog` is definitional equality with `wedgeCoefficient`. |
| $L(z)=(z\wedge\kappa_{\sigma,v})(D)$ | [`kappa G r σ D v z`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Wedge.lean#L57-L71) | Lean 的 `kappa` 是对首形式的线性泛函。The manuscript's $\kappa$ is an $n$-form. The Lean object includes wedging and evaluation. |

## Lemma map / 引理对应

| 式 | Lean 入口 | 形式化内容 |
| --- | --- | --- |
| 预备 | [`IsCutTubing.cover`, `Cover.smallest`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Family.lean#L26-L61), [`Cover.of_exposed`, `Cover.sum_partition`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Family.lean#L99-L115) | 分量根给出覆盖，嵌套性给出含顶点的管链。互斥子管和暴露点分割母管。 |
| (1) | [`kappa_apply`, `kappa_dlog`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Wedge.lean#L61-L71) | 以当前子管的幂集取和。删除 $A$ 保留后代，符号为 $(-1)^{\#A}$。 |
| (4)–(6) | [`Cover.smallest_delete`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Family.lean#L131-L148), [`sum_toggle`, `Cover.pair`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Wedge.lean#L74-L105) | 用原行序下的配对直接导出 (7)。没有单独形式化块置换及其符号。 |
| (7) | [`Cover.kappa_child`, `Cover.kappa_vertex`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Wedge.lean#L108-L126) | 分别给出 $L(b_S)=L(b_Q)$ 和 $L(b_Q)=L(a_i)$。后者直接用 $q_\sigma(i)=Q$。 |
| (8) | [`Cover.region_eq_dressed`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Energy.lean#L59-L65) | 从 $h_Q$ 减去子管的 $h_S$ 和暴露点的 $x_i$，得到 $R_{\sigma,v}$。 |
| (9) | [`dSubMul_eq`, `eval_dSubMul`, `Cover.region_differential`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Differential.lean#L24-L60) | 对 (8) 使用可加映射 $f\mapsto df-f b_Q$。得到全坐标上的一形式等式。 |
| (2) | [`pderiv_region`, `region_ne_zero`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Energy.lean#L33-L53), [`Cover.kappa_region`, `Cover.local_identity`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Differential.lean#L65-L85) | 由 $\partial_{X_v}R=1$ 消去 $R$。最后取 $i=v$，得到 $L(a_v)=L(d\log R)$。 |
| (10) | [`IdealState`, `IdealState.parent`, `IdealState.cover`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Removal.lean#L25-L65), [`IdealState.of_path`, `IdealState.path`, `in_removal`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Removal.lean#L119-L149) | 可达性与已删管形成祖先优先的序理想等价。沿途母管不变，每个可达族仍是覆盖。 |
| (11)–(12) | [`IdealState.delete`, `to_lastLayer`, `restore`, `restore_children`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Removal.lean#L67-L117), [`regroup`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Cancellation.lean#L25-L51) | 末步同删集恰是已删理想的极大元集的任意子集。以前后两次互逆变换重排有限和。 |
| (13), (3) | [`lastLayer_nonempty`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Removal.lean#L37), [`cancel_removal`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Cancellation.lean#L54-L65), [`sum_kappa`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L19-L24) | 对任意交换环权值先做容斥。取固定任意首形式的行列式作权值，恢复初态。 |
| (52) | [`canonical_tubing_identity`](ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L32-L44) | 以 $a_v$ 作公共首形式，用 (3) 展开左端，再对每个可达态应用 (2)。 |

## Argument / 论证

**Local cancellation.** For $S\in C$ pair $A\subseteq C\setminus\{S\}$ with $A\cup\{S\}$. Use $b_S-b_Q$ as the leading row in both determinants. Exactly the rows with original smallest tube $S$ change. In the first determinant such a row is

$$
b_S-a_i=(b_Q-a_i)+(b_S-b_Q).
$$

Adding the leading row to all these rows preserves the determinant. The two signs are opposite. For $q_\sigma(i)=Q$ the row $b_Q-a_i$ survives every simultaneous deletion, so choosing it as the leading row gives a repeated row. This proves both parts of (7) with no row permutation and no assumption that $\kappa$ is nonzero.

**局部消去。** 删去 $S$ 时，只有原先以 $S$ 为最小管的顶点换到 $Q$，后代中的顶点不受影响。上式说明两个行列式只差若干次加首行的操作，因而在交替和中成对抵消。在 $Q$ 暴露的顶点行则始终存在，取它为首行，每一项就有重复行。

**Differential step.** Put $\delta_b(f)=df-fb$ for $b=b_Q$. The exposed partition and additivity give

$$
\delta_b(R_{\sigma,v})
=-\sum_{S\in C}\delta_b(h_S)-\sum_{i\in E_Q}\delta_b(x_i).
$$

After applying $L$, each term on the right vanishes by (7) and $\delta_b(f)=f(d\log f-b)$. No child contains $v$, hence $\partial_{X_v}R_{\sigma,v}=1$. Cancel $R_{\sigma,v}$ in the fraction field. The surviving equality is $L(d\log R_{\sigma,v})=L(b_Q)=L(a_v)$.

**微分步骤。** 可加映射 $\delta_b$ 同时处理全部方向。式 (7) 使上式右端在 $L$ 下为零。$X_v$ 在母管中出现一次，在子管中没有出现，所以区域变量可以消去。证明不需把任一边除以行列式。

**Global cancellation.** For a final state $\rho$, set $J=\tau\setminus\rho$. In the order with ancestors first, $\max J$ consists of inclusion-minimal deleted tubes. The bijection $(\sigma,A)\mapsto(\sigma\setminus A,A)$ has inverse $(\rho,A)\mapsto(\rho\cup A,A)$ for precisely $A\subseteq\max J$. The coefficient of $\rho$ is $\sum_{A\subseteq\max J}(-1)^{\#A}$. This equals one for $\rho=\tau$ and vanishes otherwise. The proof uses no linear independence of the forms.

**全局消去。** 每个末态只由其已删集合确定。恢复末次删除的子集给出反向构造，故不会重复计算不同路径。非空有限理想有极大元，对极大元的幂集求交替和只留下初态。以 $a_v$ 作公共首行并逐态应用局部恒等式，就得到指定的式 (52)。

## Scope / 范围

[`Audit.edge_coefficient`](verification/Scope.lean#L17) counts the endpoints of each absent edge in the tube, including both ends of a deleted internal edge. [`Audit.denominator`](verification/Scope.lean#L33) checks nonvanishing in the fraction field, allowing distinct current and final families. [`Audit.nonzero_minor`](verification/Scope.lean#L48) gives an admissible one-vertex example with a nonzero $(x_0,X_0)$ minor.

这些独立检查说明了边重数、分母和非平凡方向。主定理的所有量词都由 Lean 内核核验。结论限于积分前的有理微分形式，不涉及积分收敛、分部积分边界、文献式 (26) 的波函数展开或式 (55)–(56) 的特征向量。
