# Local exterior-algebra derivation

Status: complete local derivation, awaiting any separately commissioned review. This note supplies the local step for the proposition in [Physics Atlas #100](../input/100-cosmological-tubing-differential-identity.md). It does not rely on identities between periods or on a projection to one kinematic differential.

## Setup

Fix a tubing \(\sigma\), a vertex \(v\), and \(Q=q_\sigma(v)\). For each tube \(T\), define its exclusive vertex set

\[
A_T=V_T\setminus\bigcup_{U\in\operatorname{ch}_\sigma(T)}V_U.
\]

These sets partition the vertex set. They are nonempty for the graph tubings in the problem: if the children covered a connected tube, one child could not be proper, while two or more children would disconnect it because distinct children have no edge between them. The algebra below also works when some child exclusive set is empty, since then the relevant alternating difference vanishes.

Write

\[
h_T=\widetilde H_T,
\qquad b_T=\mathfrak D\log h_T,
\qquad a_i=\mathfrak D\log x_i,
\qquad
F_A(b)=\bigwedge_{i\in A}^{\text{increasing }i}(b-a_i).
\]

Choose any fixed order of the tubes. Let \(\varepsilon_\sigma\) be the sign of the permutation that groups the original vertex order into the ordered blocks \(A_T\), with the order within each block increasing. Thus

\[
\widehat\mu_\sigma
=\varepsilon_\sigma\bigwedge_{T\in\sigma}F_{A_T}(b_T).
\]

The block order and this sign are kept fixed throughout the following alternating sum. In particular, the expression for a child-deleted tubing is grouped using the original blocks of \(\sigma\), not freshly ordered merged blocks.

## Alternating difference

Let \(C=\operatorname{ch}_\sigma(Q)\), and define

\[
\kappa_\sigma
=\sum_{J\subseteq C}(-1)^{|J|}\widehat\mu_{\sigma\setminus J}.
\]

Deleting a child \(S\in C\) changes the smallest tube only for vertices in \(A_S\): their smallest tube changes from \(S\) to \(Q\). Vertices in every proper descendant of \(S\) keep their smallest tube, since that descendant is retained. Since different children have disjoint vertex sets, these changes occur independently in distinct blocks.

Consequently,

\[
\kappa_\sigma
=\varepsilon_\sigma\bigwedge_{T\in\sigma}K_T,
\qquad
K_T=
\begin{cases}
F_{A_T}(b_T)-F_{A_T}(b_Q),&T\in C,\\
F_{A_T}(b_T),&T\notin C.
\end{cases}
\]

This is an exact equality of full exterior forms, including all kinematic differentials. Multilinearity of the wedge product gives the alternating sum without an additional sign because no block is moved.

## Annihilator

For any finite ordered set \(A\), the exterior polynomial \(F_A(b)\) is affine-linear in the one-form \(b\). Every term containing \(b\) twice vanishes. Thus \(F_A(b)-F_A(c)\) has a factor \(b-c\), and

\[
(b-c)\wedge\bigl(F_A(b)-F_A(c)\bigr)=0.
\]

Applying this observation to each child block gives

\[
(b_S-b_Q)\wedge\kappa_\sigma=0
\qquad(S\in C).
\]

The unchanged \(Q\) block contains \(b_Q-a_i\) for every \(i\in A_Q\). Therefore

\[
(a_i-b_Q)\wedge\kappa_\sigma=0
\qquad(i\in A_Q).
\]

The children partition \(V_Q\setminus A_Q\), so the region in the question satisfies

\[
R_{\sigma,v}
=H_Q-\sum_{S\in C}H_S
=h_Q-\sum_{S\in C}h_S-\sum_{i\in A_Q}x_i.
\]

Taking the full differential and subtracting \(R_{\sigma,v}b_Q\) gives

\[
\mathfrak D R_{\sigma,v}-R_{\sigma,v}b_Q
=-\sum_{S\in C}h_S(b_S-b_Q)
-\sum_{i\in A_Q}x_i(a_i-b_Q).
\]

Each summand annihilates \(\kappa_\sigma\). Since the rational function \(R_{\sigma,v}\) is nonzero,

\[
\mathfrak D\log R_{\sigma,v}\wedge\kappa_\sigma
=b_Q\wedge\kappa_\sigma.
\]

Finally, \(v\in A_Q\), so the preceding annihilator relation with \(i=v\) proves

\[
\boxed{
\mathfrak D\log R_{\sigma,v}\wedge\kappa_\sigma
=\mathfrak D\log x_v\wedge\kappa_\sigma.
}
\]

## Scope

The local calculation uses only laminarity, the child-only deletion convention, and \(h_T=H_T+\sum_{i\in V_T}x_i\). No identity between different graph energies \(H_T\), no restriction on loop order, and no integration argument is required. Graph information enters through the assigned nonzero functions \(H_T\). The remaining global step is the finite removal-poset cancellation \(\sum_{\sigma\in\mathcal R_{\tau,v}}\kappa_\sigma=\widehat\mu_\tau\).
