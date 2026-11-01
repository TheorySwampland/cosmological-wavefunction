# Canonical tubing differential identity

The specified proposition in [Physics Atlas problem 100](input/100-cosmological-tubing-differential-identity.md) has an affirmative derivation covering every allowed finite connected loopless multigraph, every cut tubing, and every vertex. The result awaits separate review, as required by [the exploration entry](ENTRY.md).

## Result

[The complete proof](output/proof.md) establishes the full rational differential-form identity. Its two steps are a local factorization of the alternating immediate-child deletion sum and a cancellation over order ideals in the descendant-tube poset. No integration, projection to one bidegree, or quotient by exact forms is used.

The derivation needs only the laminar tube structure and the shift \(\widetilde H_T=H_T+\sum_{i\in V_T}x_i\). It therefore works for arbitrary assigned tube energies with nonzero denominators and applies uniformly to the graph class in the problem.

## Record

* [Input manifest](input/README.md): authoritative statement and versioned reference source.
* [Local algebraic derivation](work/algebraic-route.md): block factorization and annihilator relation.
* [Exact experiment](work/exact_experiment.py) and [transcript](work/experiment-result.txt): 40 vertex choices across 11 finite laminar examples, with all full-form coefficients evaluated exactly at nonsingular rational points. These calculations support the derivation but are not a universal proof.

No unresolved mathematical step remains in the derivation as written. A future separately assigned review can assess it. The source's wavefunction expansion, eigenvector formulas, and integration boundary conditions are outside this task's conclusion.
