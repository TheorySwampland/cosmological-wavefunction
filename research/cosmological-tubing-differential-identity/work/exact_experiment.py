"""Exact full-form experiments with independent laminar tube energies.

Run with ``uv run work/exact_experiment.py`` from the research unit.
Every H_T is an independent coordinate h_T, and T_tilde = h_T + sum(x_i).
The graph identity is the pullback under h_T = H_T(X,Y). No bidegree is
discarded. Arithmetic uses fractions.Fraction, with every exterior coefficient
computed at a nonsingular rational point. Passing examples are evidence only.
"""

from fractions import Fraction as Q
from itertools import combinations
import json


def subsets(items):
    items = tuple(items)
    for count in range(len(items) + 1):
        yield from combinations(items, count)


def add(a, b, scale=1):
    result = dict(a)
    for key, value in b.items():
        result[key] = result.get(key, 0) + scale * value
        if not result[key]:
            del result[key]
    return result


def wedge(a, b):
    result = {}
    for aa, av in a.items():
        for bb, bv in b.items():
            if set(aa).intersection(bb):
                continue
            sign = (-1) ** sum(i > j for i in aa for j in bb)
            key = tuple(sorted(aa + bb))
            result[key] = result.get(key, 0) + sign * av * bv
    return {key: value for key, value in result.items() if value}


def children(tubing, tube):
    return frozenset(s for s in tubing if s < tube
                     and not any(s < u < tube for u in tubing))


def smallest(tubing, vertex):
    return min((s for s in tubing if vertex in s), key=len)


def removal(tubing, vertex):
    found = {tubing}
    pending = [tubing]
    while pending:
        sigma = pending.pop()
        for child in children(sigma, smallest(sigma, vertex)):
            rho = sigma - {child}
            if rho not in found:
                found.add(rho)
                pending.append(rho)
    return found


def check(n, tube_list, vertex, seed=0):
    """Return every nonzero coefficient of LHS minus RHS, exactly."""
    tubes = tuple(frozenset(t) for t in tube_list)
    tau = frozenset(tubes)
    assert len(tau) == len(tubes)
    assert set().union(*tubes) == set(range(n))
    for a, b in combinations(tubes, 2):
        assert a <= b or b <= a or not a & b
    for tube in tubes:
        assert tube - set().union(*children(tau, tube))
    index = {tube: n + j for j, tube in enumerate(tubes)}
    x = tuple(Q(2 + 2 * i + seed) for i in range(n))
    # Distinct, large positive powers prevent any region denominator vanishing.
    h = {tube: Q(101 ** (j + 1) + seed) for j, tube in enumerate(tubes)}
    dx = [{(i,): 1 / x[i]} for i in range(n)]
    dt = {}
    for tube in tubes:
        value = h[tube] + sum(x[i] for i in tube)
        dt[tube] = {(i,): 1 / value for i in tube}
        dt[tube][(index[tube],)] = 1 / value
    cache = {}

    def mu(sigma):
        if sigma not in cache:
            out = {(): Q(1)}
            for i in range(n):
                out = wedge(out, add(dt[smallest(sigma, i)], dx[i], -1))
            cache[sigma] = out
        return cache[sigma]

    lhs = wedge(dx[vertex], mu(tau))
    rhs = {}
    reachable = removal(tau, vertex)
    for sigma in reachable:
        q = smallest(sigma, vertex)
        ch = children(sigma, q)
        region = h[q] - sum(h[s] for s in ch)
        assert region
        dr = {(index[q],): 1 / region}
        for child in ch:
            dr[(index[child],)] = -1 / region
        difference = {}
        for deleted in subsets(ch):
            difference = add(difference, mu(sigma - set(deleted)), (-1) ** len(deleted))
        rhs = add(rhs, wedge(dr, difference))
    return add(lhs, rhs, -1), len(reachable)


def main():
    cases = {
        "single_vertex": (1, [{0}]),
        "root_three_vertices": (3, [{0, 1, 2}]),
        "two_vertex_chain": (2, [{0, 1}, {0}]),
        "three_vertex_chain": (3, [{0, 1, 2}, {0, 1}, {0}]),
        "three_vertex_branch": (3, [{0, 1, 2}, {0}, {2}]),
        "four_vertex_chain": (4, [{0, 1, 2, 3}, {0, 1, 2}, {0, 1}, {0}]),
        "four_vertex_nested_branch": (4, [{0, 1, 2, 3}, {0, 1, 2}, {0}, {2}]),
        "four_vertex_branch": (4, [{0, 1, 2, 3}, {0}, {1}, {2}]),
        "five_vertex_double_branch": (5, [{0, 1, 2, 3, 4}, {0, 1}, {0}, {3, 4}, {4}]),
        "five_vertex_mixed_region": (5, [{0, 1, 2, 3, 4}, {0, 1}, {3}]),
        "six_vertex_forest": (6, [{0, 1, 2}, {0}, {2}, {3, 4, 5}, {3, 4}, {3}]),
    }
    output = []
    for name, (n, tubes) in cases.items():
        row = {"case": name, "n": n, "tubes": [sorted(t) for t in tubes], "vertices": []}
        for vertex in range(n):
            residual, size = check(n, tubes, vertex)
            row["vertices"].append({"v": vertex, "reachable": size,
                                    "nonzero_coefficients": {str(k): str(v) for k, v in residual.items()}})
            if residual:
                print(json.dumps(row, indent=2), flush=True)
                raise SystemExit("NONZERO RESIDUAL")
        output.append(row)
        print(f"PASS {name}: {n} vertices, {len(tubes)} tubes", flush=True)
    print(json.dumps({"arithmetic": "exact rational", "result": output}, indent=2))


if __name__ == "__main__":
    main()
