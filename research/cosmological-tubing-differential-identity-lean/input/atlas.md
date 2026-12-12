# 100. Canonical tubing differential identity for cosmological wavefunctions

[Main comparison table](https://github.com/yuriever/theoretical-physics-research-atlas/blob/c239c9dc470205da00724fa3d3b5600855714993/research/hep-th-open-problems-significance-2026-09-28.md#problem-100)

Stable problem ID: 100. Admitted 2026-10-23.

[Admission and audits](https://github.com/yuriever/theoretical-physics-research-atlas/blob/c239c9dc470205da00724fa3d3b5600855714993/research/records/broad-expansion-second-admission-audit-2026-10-23.md) · [Initial screening](https://github.com/yuriever/theoretical-physics-research-atlas/blob/c239c9dc470205da00724fa3d3b5600855714993/research/records/hep-th-broad-expansion-screening-2026-10-22.md) · [Evaluation criteria](https://github.com/yuriever/theoretical-physics-research-atlas/blob/c239c9dc470205da00724fa3d3b5600855714993/research/evaluation-criteria-v2-2026-09-28.md)

Formulated, clarified and audited 2026-10-23. **Well-posedness: Pass after clarification. Precision: A. Open status: Supported open.**

Current significance assessed 2026-10-23. Scope: the loopless-multigraph version of the exact rational differential-form identity in equation 52 of [Capuano–Ferro–Łukowski–Palazio, 2505.14609v2](https://arxiv.org/html/2505.14609v2). This is a subproblem of obtaining a complete analytic treatment of cosmological wavefunctions, and a specified version of the source's all-graph conjecture. The algebraic identity, rather than an assertion that integrated canonical differential equations exist, is the unit of evaluation.

## Graphs, coordinates and differential forms

Let \(G=(V,E)\) be any finite connected undirected loopless multigraph, with \(V=\{1,\ldots,n\}\), \(n\ge1\), and individually labelled edges. Parallel edges and arbitrarily many cycles are allowed. A single isolated vertex is allowed. A self-loop, disconnected graph or infinite graph is outside this version.

Give every vertex independent complex coordinates \(x_v,X_v\), and every edge an independent complex coordinate \(Y_e\). Work in the rational differential algebra over

\[
K_G=\mathbb C(x_1,\ldots,x_n,X_1,\ldots,X_n,(Y_e)_{e\in E}).
\]

No spatial momentum-conservation constraint, on-shell relation among the \(Y_e\), positivity restriction, or projective quotient is imposed on this algebra. The exterior derivative is

\[
\mathfrak D=d_x+d_{\rm kin}
=\sum_{v=1}^{n}\left(dx_v\,\partial_{x_v}+dX_v\,\partial_{X_v}\right)
+\sum_{e\in E}dY_e\,\partial_{Y_e}.
\]

For any nonzero rational function \(f\), write \(\mathfrak D\log f=(\mathfrak Df)/f\). Thus there is no logarithm branch choice.

For a connected nonempty subgraph \(T\subseteq G\), retaining its actual labelled edge set, define

\[
H_T(X,Y)=\sum_{v\in V_T}X_v
+\sum_{v\in V_T}\ \sum_{\substack{e\in E\setminus E_T\\e\text{ incident to }v}}Y_e,
\qquad
\widetilde H_T=H_T+\sum_{v\in V_T}x_v.
\]

In particular, a removed edge whose two endpoints belong to \(V_T\) contributes twice to \(H_T\). This definition always uses incidence in the original graph \(G\), including when \(T\) lies in a graph obtained by deleting edges. It is equation 7 of the fixed source, restricted to loopless graphs.

## Cut tubings and their removal sets

Use the \(c\)-tubings of source Section 2.2, with the following explicit conventions.

1. Choose an edge set \(C\subseteq E\) and form the **spanning** edge-deletion graph \((V,E\setminus C)\), retaining isolated vertices. For each connected component \(B\), choose a collection of nonempty connected induced subgraphs of \(B\), containing \(B\) itself. Each pair is nested or has disjoint vertex sets; a disjoint pair is permitted only when there is no edge of \(B\) joining the two vertex sets. Their union over components is a \(c\)-tubing \(\tau\). Tubes retain their subgraph edge data, not only their vertex sets. Write \(\mathcal C_G\) for this finite collection and \(n_\tau=|\tau|\).
2. The root tubes are the components \(B\). They determine the edge-deletion set: \(C=E\setminus\bigcup_B E_B\). Thus distinct histories are not additional copies of the same tubing.
3. For each vertex \(v\), \(q_\tau(v)\) is the unique smallest tube containing \(v\). The children \(\operatorname{ch}_\tau(T)\) are the maximal proper tubes of \(\tau\) inside \(T\). The relevant region contains \(V_T\setminus\bigcup_{S\in\operatorname{ch}_\tau(T)}V_S\), and

\[
R_{\tau,v}=H_{q_\tau(v)}-
\sum_{S\in\operatorname{ch}_\tau(q_\tau(v))}H_S.
\]

The coefficient of \(X_v\) in this region variable is one, so it is not identically zero.

4. \(\mathcal R_{\tau,v}\) is the smallest set containing \(\tau\) and closed under the following operation: from a current tubing \(\sigma\), delete one immediate child of \(q_\sigma(v)\). Delete that tube only; its proper descendant tubes remain and acquire their new immediate parents. Repeat for every resulting tubing. Tubings reached in more than one order are counted once. This definition includes zero removals and terminates because the number of tubes decreases.
5. For \(\sigma\in\mathcal R_{\tau,v}\), put

\[
\mathcal T_{\sigma,v}
=\left\{\sigma\setminus A:
A\subseteq\operatorname{ch}_\sigma(q_\sigma(v))\right\}.
\]

This is a single simultaneous deletion of a subset of the **current** children, including the empty subset. It is not a second recursive closure. Root tubes are never deleted in either operation, and the cut set \(C\) stays fixed.

These conventions spell out the operations immediately following source equation 52. In particular, “region” means the region between a tube and its immediate children for this identity; it does not mean an arbitrary selection of nested descendants.

Fix the vertex order \(1,\ldots,n\), and define the full \(n\)-form

\[
\widehat\mu_\tau
=\bigwedge_{i=1}^{n}\mathfrak D\log
\frac{\widetilde H_{q_\tau(i)}}{x_i}.
\]

The wedge order is exactly the vertex order, even when the ordered list \((q_\tau(1),\ldots,q_\tau(n))\) repeats a tube. This is source equation 27 with \(d_x\) replaced by \(\mathfrak D\), as required in Section 3.3. It is not the replacement of a simplified scalar coefficient times \(dx_1\wedge\cdots\wedge dx_n\).

## Specified conjecture

For every such graph \(G\), every \(\tau\in\mathcal C_G\), and every vertex \(v\in V\), the following identity holds in \(\Omega^{n+1}_{K_G/\mathbb C}\):

\[
\boxed{
\mathfrak D\log x_v\wedge\widehat\mu_\tau
=
\sum_{\sigma\in\mathcal R_{\tau,v}}
\mathfrak D\log R_{\sigma,v}\wedge
\left[
\sum_{\rho\in\mathcal T_{\sigma,v}}
(-1)^{n_\sigma-n_\rho}\widehat\mu_\rho
\right].
}
\]

Equivalently, the forms agree on the common complex Zariski-open domain obtained by deleting all zero loci of the \(x_v\), the \(\widetilde H_T\) appearing in the tubing forms, and the relevant region variables. All these are finitely many nonzero polynomials for a fixed graph, so this domain is nonempty. Agreement means equality of every coefficient in the exterior basis on the independent \((x,X,Y)\) variables. Clearing denominators gives an equivalent finite collection of polynomial identities for each fixed \((G,\tau,v)\).

This is the literal source equation 52 with the total-differential convention made explicit. The statement is universal over graphs, but involves no large-graph or loop-order limit and no claim about computational complexity.

The source's wavefunction expansion in equation 26 and its eigenvector formulas in equations 55–56 are separate assertions. They are not added to the present conjecture or assumed to follow from it alone.

## Well-posedness audit

**Precision A.** The graph class, edge identities, energy coordinates, ambient algebra, tubing data, deletion operations, signs and form degrees are fixed. A single graph, tubing and vertex with a nonzero rational coefficient in the difference supplies a counterexample. Proving the identity for every finite triple supplies an affirmative resolution; numerical checks at a bounded number of vertices do not.

There are three substantial interpretation traps:

- Restricting every form to the integration variables before taking the exterior product makes \(d_x\log x_v\wedge\mu_\tau\) an \((n+1)\)-form on an \(n\)-dimensional space and hence zero. That vacuous statement is excluded.
- An identity modulo twisted-exact forms, or only after selecting bidegree \((n,1)\) in \((x,\mathrm{kinematics})\), is weaker than the boxed identity. A cohomological change of basis must not silently replace it.
- Deleting an entire descendant subtree, counting removal paths with multiplicity, or evaluating \(H_T\) using only the remaining edges changes the coefficients. These are not alternative conventions within the present problem.

The physical boundary conditions are not missing from this algebraic question: no integration is part of its conclusion. To obtain equations for periods, one additionally needs a specified twisted integration cycle and a valid integration-by-parts or relative-cohomology prescription. For the positive-real time-integral representation, endpoint contributions, convergence and any analytic continuation in the twist parameters must be justified separately. This audit does not assume that the unregularized integrals converge for arbitrary exponents.

## Open-status audit and current baseline

**Open-status verdict: Supported open.** The fixed source, Section 3.3 and its conclusion, explicitly leaves the all-graph extension unproved. Its version history currently ends at v2, December 1, 2025. The October 23, 2026 primary-source search found no proof or counterexample to the exact identity above. This is a literature-supported status, not a logical guarantee that no unpublished or differently phrased proof exists.

The following established work narrows what remains to be credited:

- [Baumann et al., *Geometry of kinematic flow*, 2504.14890](https://arxiv.org/abs/2504.14890) supplies the time-integral and dressed-graph approach. The present proposition fixes a different, generally larger family of logarithmic forms.
- [Glew–Pokraka, *Kinematic flow from the flow of cuts*, 2508.11568v1, Sections 3–5 and Appendix B](https://arxiv.org/html/2508.11568v1) derives closed cut-basis equations through relative twisted cohomology and intersection theory. Its relation to the time-integral basis uses integration by parts. This already supplies general geometric differential-equation machinery; it does not, merely by being a general construction, prove the specified rational identity before taking a cohomology quotient.
- [Capuano et al., *Cosmology meets cluster algebra*, 2512.14859v1, Section 3, equations 14–16 and 27](https://arxiv.org/html/2512.14859v1) obtains de Sitter \(u\)-tubing equations for tree and loop graphs, retaining boundary contributions. This is a genuine all-graph baseline in a specialized setting. The zero-twist endpoint is not obtained by naively setting every \(\alpha_v=0\) in the generic-twist integrated equations. It is not a proof of the fixed full-form identity here.
- [Capuano et al., *Generalised Cluster Adjacency for Cosmology*, 2603.09965v2](https://arxiv.org/html/2603.09965v2) establishes symbol constraints and a cluster-like alphabet organization. Those are additional baseline results about singularities and symbols, not the universal full-form decomposition here.
- [Birkemeyer et al., 2603.03894v1, Theorem 1.2](https://arxiv.org/html/2603.03894v1) proves a tubing triangulation of the dual cosmological polytope. Its maximal-tubing canonical forms have a different role and degree. A theorem about that polytope does not directly give the cut-tubing identity, and the already proved triangulation must not be relabelled as this open problem.
- [Hang–Shen, 2410.17192v5, revised October 14, 2026](https://arxiv.org/html/2410.17192v5) treats two-site loop systems, including tadpoles and higher-loop extensions. Neither its restricted vertex class nor its distinct integral families settle the present arbitrary-vertex, literal-form statement.
- [Chen et al., *MadStree*, 2610.28526v1, submitted October 20, 2026, Sections 2.6 and 4.2](https://arxiv.org/html/2610.28526v1) adds an IBP/reduced-master implementation. Despite its tree-level title, it also discusses fixed-internal-momentum loop time integrals and a bubble example. Its construction further reduces the computational novelty to be credited here, but does not identify its representatives with the source's \(c\)-tubing forms or prove equation 52. The primary ratings below already follow from the earlier differential-system baseline and do not depend on this newest implementation being correct.

No assertion that *canonical cosmological differential equations in general* remain unproved is made. The surviving question is whether this particular graph-theoretic formula is universally exact in the specified differential algebra.

## Current significance

**Pure theoretical physics: Tier 3, upper.** A proof would validate a uniform combinatorial formula in a fixed logarithmic representation of conformally coupled scalar wavefunction time integrals in power-law FRW backgrounds. It would make this representation dependable for arbitrary graph topology and clarify the relation between its kinematic letters and graph regions. However, general canonical differential-equation approaches and cut-basis kinematic flow already exist. The remaining direct contribution is a focused structural tool, not the first all-graph method or a new physical principle. The earlier screening's Tier 2 lower assessment is revised after crediting that baseline.

The conclusion does not perform spatial loop-momentum integration, determine integration constants, establish endpoint regularization, include general massive or spinning cosmological fields, or calculate all cosmological correlators. Applying it to the source's complete wavefunction representation also requires its separate all-graph expansion and integration prescriptions. Even for scalar interactions, the distinction between graph-labelled time-integral building blocks and complete renormalized loop observables remains material.

**Mathematics: Tier 2, lower.** The result would establish a universal explicit identity for logarithmic forms associated with nested graph substructures, connecting deletion combinatorics to the differential algebra of a cosmological hyperplane arrangement. It is stronger than a period relation and gives a concrete combinatorial structure rather than a case-by-case reduction. Its mathematical scope is nevertheless this specific arrangement and form family; no new general classification of positive geometries or twisted cohomology follows automatically.

**Ranges and confidence:** physics Tier 3 upper–Tier 2 lower, medium; mathematics Tier 3 upper–Tier 2 lower, medium. The primary assessments concern a complete affirmative resolution. A counterexample would delimit this formula; a low-order sign or convention correction alone would be a narrower contribution, while a new obstruction to region-variable closure could have more significance. Neither a new proof method nor an extension to general cosmological observables is presumed.

The target is distinct from [#6, tree amplituhedron positive geometry](https://github.com/yuriever/theoretical-physics-research-atlas/blob/c239c9dc470205da00724fa3d3b5600855714993/research/problems/06-tree-amplituhedron-positive-geometry.md). Cosmological wavefunctions provide its physical interface, but the proposition is not a foundational existence claim for quantum cosmology.
