# Proof of the canonical tubing differential identity

The proposition specified in [Physics Atlas problem 100](../input/100-cosmological-tubing-differential-identity.md) is true. The argument below proves the full rational differential-form identity for every allowed graph, tubing, and vertex. It uses a local factorization of the alternating child-deletion sum and a cancellation on the finite poset of removable tubes.

**Status:** complete derivation from this exploration; result awaits separate review. The finite calculations recorded below are supporting evidence, not the proof.

## Statement and notation

Retain the graph, edge data, tube energies, removal sets, and vertex order of the problem. Write (d=\mathfrak D) for the total exterior derivative throughout, and put

\[
h_T=\widetilde H_T=H_T+\sum_{i\in V_T}x_i,
\qquad a_i=d\log x_i,
\qquad b_T=d\log h_T.
\]

For any current tubing \(\sigma\), define its exposed vertex set at \(T\in\sigma\) by

\[
E_T^\sigma=V_T\setminus\bigcup_{S\in\operatorname{ch}_\sigma(T)}V_S.
\]

These sets partition \(V\), and \(i\in E_T^\sigma\) is equivalent to \(q_\sigma(i)=T\). In a graph tubing every exposed set is nonempty: one proper child cannot cover its parent, and two or more pairwise nonadjacent children cannot cover a connected parent. The local algebra below would also allow an empty exposed set, with the empty wedge interpreted as one.

Fix \(v\), let \(Q=q_\sigma(v)\), and let \(C_\sigma=\operatorname{ch}_\sigma(Q)\). Define

\[
\kappa_{\sigma,v}
=\sum_{A\subseteq C_\sigma}(-1)^{|A|}\widehat\mu_{\sigma\setminus A}.
\tag{1}
\]

This is exactly the inner bracket in the conjecture: distinct subsets delete distinct tubes, and \(|A|=n_\sigma-n_{\sigma\setminus A}\). All tube energies continue to use incidence in the original graph.

We will prove

\[
a_v\wedge\kappa_{\sigma,v}
=d\log R_{\sigma,v}\wedge\kappa_{\sigma,v},
\tag{2}
\]

and

\[
\sum_{\sigma\in\mathcal R_{\tau,v}}\kappa_{\sigma,v}
=\widehat\mu_\tau.
\tag{3}
\]

Their combination gives the required identity immediately.

## Local factorization

Fix \(\sigma\) for this section and abbreviate \(E_T^\sigma\) to \(E_T\). For a one-form \(z\), set

\[
F_T(z)=\bigwedge_{i\in E_T}^{\text{increasing }i}(z-a_i).
\]

Choose any fixed ordering of the tubes of \(\sigma\). Concatenating the increasing lists \(E_T\) gives a permutation of the vertex list. Let \(\varepsilon_\sigma\in\{1,-1\}\) be its sign. Then

\[
\widehat\mu_\sigma
=\varepsilon_\sigma\bigwedge_{T\in\sigma}F_T(b_T).
\tag{4}
\]

Deleting an immediate child \(S\) of \(Q\), while retaining its descendants, changes the smallest containing tube only for vertices in \(E_S\). Their smallest tube changes from \(S\) to \(Q\). All other vertex assignments remain unchanged. Distinct immediate children have disjoint exposed sets.

Use the same original blocks \(E_T\) and the same block order for every term in (1), even when a tube is deleted. Thus deletion of \(S\) replaces its block \(F_S(b_S)\) by \(F_S(b_Q)\), without moving any factor. Multilinearity gives the exact factorization

\[
\kappa_{\sigma,v}
=\varepsilon_\sigma\bigwedge_{T\in\sigma}B_T,
\qquad
B_T=
\begin{cases}
F_T(b_T)-F_T(b_Q),&T\in C_\sigma,\\
F_T(b_T),&T\notin C_\sigma.
\end{cases}
\tag{5}
\]

The single permutation sign in (5) is common to every summand; no additional sign is attached to a deletion.

For any fixed finite ordered set \(E\), the exterior product \(F_E(z)=\bigwedge_{i\in E}(z-a_i)\) is affine-linear in the one-form \(z\), because every term containing two copies of \(z\) vanishes. Explicitly,

\[
F_E(z)=\bigwedge_{i\in E}(-a_i)
+z\wedge\sum_{j=1}^{|E|}(-1)^{j-1}
\bigwedge_{\substack{i\in E\\i\ne i_j}}(-a_i),
\]

where \(i_1<\cdots<i_{|E|}\), and every displayed wedge over a subset keeps that order. Consequently

\[
(z-w)\wedge\bigl(F_E(z)-F_E(w)\bigr)=0.
\tag{6}
\]

Applying (6) to each child block in (5), and observing the unchanged \(Q\) block, yields

\[
(b_S-b_Q)\wedge\kappa_{\sigma,v}=0
\quad(S\in C_\sigma),
\qquad
(a_i-b_Q)\wedge\kappa_{\sigma,v}=0
\quad(i\in E_Q).
\tag{7}
\]

For the second identity, \(b_Q-a_i\) is one of the factors of \(F_Q(b_Q)\). Moving the indicated one-form across other blocks changes only a sign, and the resulting wedge is zero. This reasoning does not require \(\kappa_{\sigma,v}\) to be nonzero.

## Local differential identity

The children are disjoint, and their vertex sets together with \(E_Q\) partition \(V_Q\). The definition of the shifted tube energies therefore gives

\[
R_{\sigma,v}=H_Q-\sum_{S\in C_\sigma}H_S
=h_Q-\sum_{S\in C_\sigma}h_S-\sum_{i\in E_Q}x_i.
\tag{8}
\]

Taking the total differential and using \(dh_T=h_Tb_T\) and \(dx_i=x_i a_i\), we obtain

\[
dR_{\sigma,v}-R_{\sigma,v}b_Q
=-\sum_{S\in C_\sigma}h_S(b_S-b_Q)
-\sum_{i\in E_Q}x_i(a_i-b_Q).
\tag{9}
\]

Every one-form on the right annihilates \(\kappa_{\sigma,v}\) by (7). Since \(R_{\sigma,v}\) is nonzero as a rational function, division by it gives

\[
d\log R_{\sigma,v}\wedge\kappa_{\sigma,v}
=b_Q\wedge\kappa_{\sigma,v}.
\]

Finally \(v\in E_Q\), so (7) replaces \(b_Q\) with \(a_v\), proving (2). This includes the case of no children, where the alternating sum has one term.

## Cancellation over the removal set

Fix the initial tubing \(\tau\) and \(Q=q_\tau(v)\). No descendant of \(Q\) contains \(v\), so the prescribed removals never change \(q_\sigma(v)=Q\). Only strict descendants of \(Q\) can be removed; roots, ancestors of \(Q\), and all other tubes remain fixed.

Let \(P\) be the finite poset of strict descendant tubes of \(Q\) in \(\tau\), ordered with ancestors first:

\[
S\preceq T\quad\Longleftrightarrow\quad V_S\supseteq V_T.
\]

An order ideal \(I\subseteq P\) is a set of deleted tubes containing every strict ancestor in \(P\) of any tube it contains. The recursively reachable tubings are precisely

\[
\sigma_I=\tau\setminus I,
\qquad I\text{ an order ideal of }P.
\tag{10}
\]

Indeed, a tube can be removed only after its ancestors below \(Q\) have been removed. Conversely, any ideal can be removed in ancestor-first order. At the state \(\sigma_I\), the immediate children of \(Q\) are exactly \(\min(P\setminus I)\). These observations also show directly why different removal histories give a single state.

In this notation,

\[
\kappa_{\sigma_I,v}
=\sum_{A\subseteq\min(P\setminus I)}(-1)^{|A|}
\widehat\mu_{\tau\setminus(I\cup A)}.
\tag{11}
\]

For an ideal \(J\), collect the formal coefficient of \(\widehat\mu_{\tau\setminus J}\) in the sum of (11) over all ideals \(I\). Its contributing pairs are exactly

\[
A\subseteq\max J,
\qquad I=J\setminus A.
\tag{12}
\]

To see the forward implication, if \(J=I\cup A\) and \(A\subseteq\min(P\setminus I)\), no element of \(A\) can have a descendant in \(I\), since \(I\) is an ideal; nor can it have a descendant in \(A\), since minimal elements form an antichain. Thus \(A\subseteq\max J\). Conversely, deleting any subset of maximal elements from an ideal leaves an ideal, and every predecessor of an element of \(A\subseteq\max J\) belongs to \(J\setminus A\). Hence each such element is minimal outside \(I\).

The coefficient is consequently

\[
\sum_{A\subseteq\max J}(-1)^{|A|}
=
\begin{cases}
1,&J=\varnothing,\\
0,&J\ne\varnothing.
\end{cases}
\tag{13}
\]

A finite nonempty ideal has a maximal element, which justifies the second case. This cancellation takes place already in the free vector space on the tubing states, so no linear independence of the differential forms is assumed. It proves (3).

## Conclusion and scope

Summing (2) over \(\sigma\in\mathcal R_{\tau,v}\) and using (3) proves

\[
\boxed{
\mathfrak D\log x_v\wedge\widehat\mu_\tau
=\sum_{\sigma\in\mathcal R_{\tau,v}}
\mathfrak D\log R_{\sigma,v}\wedge
\left[
\sum_{\rho\in\mathcal T_{\sigma,v}}
(-1)^{n_\sigma-n_\rho}\widehat\mu_\rho
\right].
}
\]

Every step is an equality in the full exterior algebra over \(K_G\). No differential bidegree was discarded, and no integration or cohomological quotient was used. The vertex order is respected by the common sign in (5). Descendants survive each deletion exactly as the problem requires, and the ideal parametrization counts each reached tubing once.

The graph is used only to supply a finite laminar tube forest, its vertex partition, and its nonzero energies. Each \(h_T\) has coefficient one on every \(X_i\) with \(i\in V_T\); each relevant \(R_{\sigma,v}\) has coefficient one on \(X_v\). Hence the divisions made above are valid in the specified rational field. Parallel edges, arbitrary cycles, cuts producing isolated vertices, and the single-vertex graph introduce no extra case. The original edge incidence remains fixed in all \(H_T\).

In fact, the same proof applies to a finite laminar family covering a finite ordered vertex set with any assigned tube functions \(H_T\), provided the denominators used are nonzero, the shift is \(h_T=H_T+\sum_{i\in V_T}x_i\), and the same deletion operations are used. No relation among the unshifted energies is required. This generalization explains why graph topology does not enter the algebraic argument.

The conclusion concerns the specified equation 52. It does not establish the source's separate wavefunction expansion or eigenvector formulas, nor does it justify boundary terms or convergence for integrated periods.

## Source and computational evidence

The authoritative target and source hierarchy are fixed in [the input manifest](../input/README.md). The reference formula is equation 52, TeX label `eq:actionDlog`, of Capuano, Ferro, Łukowski, and Palazio, [Canonical Differential Equations for Cosmology from Positive Geometries, arXiv 2505.14609v2](https://arxiv.org/abs/2505.14609v2); the corresponding [local author source](../input/arxiv-2505.14609v2/source/Cosmo_diffeqs_v4.tex) also defines the form at `eq:omegageneric`. The proof above is the result of this exploration, not a proof attributed to that paper.

[The exact experiment](../work/exact_experiment.py) computes all exterior coefficients using independent unshifted tube energies and rational arithmetic, at one nonsingular rational point for each example. [Its transcript](../work/experiment-result.txt) records zero residuals for 40 vertex choices across 11 examples: a singleton, multi-vertex root, nested chains, branching, nested branching, multiple exposed vertices, and a forest on six vertices. It retains every differential bidegree. These point evaluations do not prove a rational identity; the proof is (1)–(13).

From the research unit, the experiment can be reproduced with:

```sh
uv run work/exact_experiment.py
```

The complementary local derivation is retained in [the algebraic route record](../work/algebraic-route.md).
