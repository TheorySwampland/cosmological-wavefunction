"""Exact point checks of the three paper examples. Requires only Python 3.9+.

Sparse forms use sorted tuples of coordinate positions, starting with the x's,
then the X's and finally the labelled Y's. Missing components are zero.
These finite checks illustrate the formulas. The general proof is in the paper
and in lean/output/ResearchAtlas/.
"""

from fractions import Fraction
from itertools import combinations
from math import comb


def check(condition, label):
    if not condition:
        raise ValueError(label)


def add(target, form, sign=1):
    for index, c in form.items():
        target[index] = target.get(index, 0) + sign * c
        if not target[index]:
            del target[index]


def prepend(row, form):
    """Left wedge by a one-form, moving its coordinate to the sorted position."""
    result = {}
    for (i,), a in row.items():
        for index, b in form.items():
            if i in index:
                continue
            pos = sum(j < i for j in index)
            key = index[:pos] + (i,) + index[pos:]
            add(result, {key: a * b}, (-1) ** pos)
    return result


def subsets(labels):
    for size in range(len(labels) + 1):
        for part in combinations(sorted(labels), size):
            yield frozenset(part)


def example(name, n, edges, retained, tubes, v):
    """Vertices are 1-based. The edge label is its 0-based position in edges."""
    axes = [*range(2, n + 2), *range(81, 81 + n), *range(4, 4 + len(edges))]
    tau = frozenset(tubes)

    def x(i):
        return {(i - 1,): 1}

    def H(t):
        inside = tubes[t]
        result = {(n + i - 1,): 1 for i in inside}
        for j, endpoints in enumerate(edges):
            count = sum(i in inside for i in endpoints)
            if count and not (j in retained and count == 2):
                result[(2 * n + j,)] = count
        return result

    def h(t):
        total = H(t)
        for i in tubes[t]:
            add(total, x(i))
        return total

    def value(poly):
        return sum(axes[i] * a for (i,), a in poly.items())

    def dlog(poly):
        denominator = value(poly)
        check(denominator != 0, "denominator at the chosen point")
        return {k: Fraction(a, denominator) for k, a in poly.items()}

    def q(state, i):
        return min((t for t in state if i in tubes[t]), key=lambda t: len(tubes[t]))

    def children(state):
        parent = tubes[q(state, v)]
        return {s for s in state if tubes[s] < parent
                and not any(tubes[s] < tubes[t] < parent for t in state)}

    def region(state):
        total = H(q(state, v))
        for s in children(state):
            add(total, H(s), -1)
        return total

    def mu(state):
        form = {(): 1}
        for i in range(n, 0, -1):
            row = dlog(h(q(state, i)))
            add(row, dlog(x(i)), -1)
            form = prepend(row, form)
        return form

    # Enumerate paths only to detect multiplicities. The outer sum uses the keys.
    paths = {}

    def visit(state):
        paths[state] = paths.get(state, 0) + 1
        for s in children(state):
            visit(state - {s})

    visit(tau)
    lhs = prepend(dlog(x(v)), mu(tau))
    rhs, weight, letters = {}, {}, {}
    for state in paths:
        lead = dlog(region(state))
        for a in subsets(children(state)):
            final, sign = state - a, (-1) ** len(a)
            check(final in paths, "the final tubing must be reachable")
            weight[final] = weight.get(final, 0) + sign
            add(letters.setdefault(final, {}), lead, sign)
            add(rhs, prepend(lead, mu(final)), sign)
    check(lhs == rhs, "some exterior coefficients differ")
    check(all(weight[s] == int(s == tau) for s in paths), "state cancellation")

    if name == "point":
        check(lhs[0, 1] == Fraction(1, axes[0] * value(h("Q"))), "one-vertex sign")
    if name == "parallel":
        check(H("Q")[(5,)] == 2 and (4,) not in H("Q"), "label multiplicity")
        target = Fraction(-1, axes[0] * value(h("Q")) * value(h("S")))
        check(lhs[0, 3, 5] == target, "ordered (x1, X2, Yf) minor")
    if name == "branch":
        deleted = {frozenset(s) for s in ("", "S", "T", "ST", "SU", "STU")}
        check({tau - s for s in paths} == deleted, "six distinct deleted sets")
        check(paths[frozenset("Q")] == 3, "three complete histories")
        check([q(tau, i) for i in range(1, 6)] == list("SQSTU"), "initial rows")
        check([q(tau - {"S"}, i) for i in range(1, 6)] == list("QQQTU"), "changed rows")
        # The four factors of the collected logarithm in Section 7.
        combined = {}
        for kept, sign in (("Q", 1), ("QTU", 1), ("QT", -1), ("QU", -1)):
            add(combined, dlog(region(frozenset(kept))), sign)
        check(letters[frozenset("Q")] == combined, "last-layer logarithm")
    print(f"{name}: states={len(paths)}, coefficients={comb(len(axes), n + 1)}, "
          f"nonzero={len(lhs)}, all equal")


if __name__ == "__main__":
    example("point", 1, [], set(), {"Q": {1}}, 1)
    example("parallel", 2, [(1, 2), (1, 2)], {0}, {"Q": {1, 2}, "S": {2}}, 1)
    example("branch", 5, [(1, 5), (5, 3), (3, 2), (2, 4)], set(range(4)),
            {"Q": {1, 2, 3, 4, 5}, "S": {1, 3, 5}, "T": {4}, "U": {5}}, 2)
