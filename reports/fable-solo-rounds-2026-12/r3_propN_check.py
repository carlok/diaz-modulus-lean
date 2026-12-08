"""Sanity check for NOTE-R3.md, Proposition N (e = 1), over F_7. 2026-12-06.

C0 = P^1 with three nodes (p0 = 3), N = H^0(L) of degree 9, dim N = 7, n = 6.
Every hyperplane F = ker(lambda) of N (all points lambda of P^6(F_7)) is examined:
  hit  <=>  some lambda' has lambda*lambda' orthogonal to the quadrics through the curve
       <=>  dim F^2 <= 15.
For each hit the triple (dim F^2, dim F^3, dim F^4) is recorded. The image curve of F has
arithmetic genus 4*9 + 1 - dim F^4 when F has degree 9 and is 4-normal.
Proposition N predicts: no hit embeds C0, so no hit has dim F^4 = 34.
Only F_7-rational lambda are seen, so this is a sanity check and no proof.
Usage: python3 -I r3_propN_check.py
"""
from collections import Counter

P, M = 7, 9
NODES = [(0, 1, 3), (2, 3, 5), (4, 5, 2)]          # f(s) = c f(t)


def reduce_rows(rows, ncol):
    rows = [r[:] for r in rows]
    rk = 0
    for col in range(ncol):
        piv = next((i for i in range(rk, len(rows)) if rows[i][col] % P), None)
        if piv is None:
            continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        iv = pow(rows[rk][col], P - 2, P)
        rows[rk] = [x * iv % P for x in rows[rk]]
        for i in range(len(rows)):
            if i != rk and rows[i][col] % P:
                c = rows[i][col]
                rows[i] = [(x - c * y) % P for x, y in zip(rows[i], rows[rk])]
        rk += 1
        if rk == len(rows):
            break
    return rows[:rk]


def nullspace(rows, ncol):
    red = reduce_rows(rows, ncol)
    pivots = [next(j for j, x in enumerate(r) if x) for r in red]
    basis = []
    for free in [c for c in range(ncol) if c not in pivots]:
        v = [0] * ncol
        v[free] = 1
        for r, pc in zip(red, pivots):
            v[pc] = (-r[free]) % P
        basis.append(v)
    return basis


def mul(f, h):
    out = [0] * (len(f) + len(h) - 1)
    for i, a in enumerate(f):
        if a:
            for j, b in enumerate(h):
                out[i + j] = (out[i + j] + a * b) % P
    return out


def ev(t, coef=1):
    return [coef * pow(t, j, P) % P for j in range(M + 1)]


from itertools import combinations_with_replacement as cwr
from math import comb


def tj(s, j, coef=1):          # functional f -> coef * (Taylor coefficient of order j of f at s)
    return [coef * comb(i, j) * pow(s, i - j, P) % P if i >= j else 0 for i in range(M + 1)]


def add(*vs):
    return [sum(x) % P for x in zip(*vs)]


def linear_syzygy_rank(F):
    """rank of I_2(F) (x) F -> Sym^3 F; equal to 6 * dim I_2 means no linear syzygy, hence no configuration."""
    n = len(F)
    prs = list(cwr(range(n), 2))
    pp = [mul(F[i], F[j]) for i, j in prs]
    I2F = nullspace([[x[d] for x in pp] for d in range(2 * M + 1)], len(prs))
    cub = {t: k for k, t in enumerate(cwr(range(n), 3))}
    rows = []
    for q in I2F:
        for l in range(n):
            v = [0] * len(cub)
            for a, (i, j) in zip(q, prs):
                if a:
                    k = cub[tuple(sorted((i, j, l)))]
                    v[k] = (v[k] + a) % P
            rows.append(v)
    return len(I2F), len(reduce_rows(rows, len(cub))) if rows else 0


def run(label, node_rows):
    print("==", label)
    B = nullspace(node_rows, M + 1)
    pairs = [(i, j) for i in range(7) for j in range(i, 7)]
    prods = [mul(B[i], B[j]) for i, j in pairs]
    N2 = reduce_rows(prods, 2 * M + 1)
    N3 = reduce_rows([mul(b, g) for b in B for g in N2], 3 * M + 1)
    print("dim N, N^2, N^3:", len(B), len(N2), len(N3), "(expected 7, 16, 25)")
    I2 = nullspace([[pr[d] for pr in prods] for d in range(2 * M + 1)], len(pairs))
    print("dim I_2:", len(I2), "(expected 12)")
    QT = []
    for q in I2:
        m = [[0] * 7 for _ in range(7)]
        for a, (i, j) in zip(q, pairs):
            if i == j:
                m[i][i] = 2 * a % P
            else:
                m[i][j] = m[j][i] = a
        QT.append(m)
    lam6 = [sum(b[j] * pow(6, j, P) for j in range(M + 1)) % P for b in B]
    assert len(B) == 7 and len(N2) == 16, 'conditions do not give a curve of genus 3'
    assert all(sum(m[i][j] * lam6[i] * lam6[j] for i in range(7) for j in range(7)) % P == 0 for m in QT)


    def is_hit(lam):
        piv = []
        for m in QT:
            r = [sum(row[i] * lam[i] for i in range(7)) % P for row in m]
            for pc, pr in piv:
                c = r[pc]
                if c:
                    r = [(x - c * y) % P for x, y in zip(r, pr)]
            pc = next((j for j, x in enumerate(r) if x), None)
            if pc is None:
                continue
            iv = pow(r[pc], P - 2, P)
            piv.append((pc, [x * iv % P for x in r]))
            if len(piv) == 7:
                return False
        return True


    def all_points():
        def rec(prefix, left):
            if left == 0:
                yield prefix
            else:
                for a in range(P):
                    yield from rec(prefix + [a], left - 1)
        for lead in range(7):
            yield from rec([0] * lead + [1], 6 - lead)


    tally = Counter()
    examples = {}
    count = 0
    for lam in all_points():
        count += 1
        if not is_hit(lam):
            continue
        F = [[sum(a[i] * B[i][d] for i in range(7)) % P for d in range(M + 1)] for a in nullspace([lam], 7)]
        F2 = reduce_rows([mul(F[i], F[j]) for i in range(6) for j in range(i, 6)], 2 * M + 1)
        F3 = reduce_rows([mul(f, g) for f in F for g in F2], 3 * M + 1)
        F4 = reduce_rows([mul(F2[i], F2[j]) for i in range(len(F2)) for j in range(i, len(F2))], 4 * M + 1)
        key = (len(F2), len(F3), len(F4))
        tally[key] += 1
        examples.setdefault(key, lam)
    print("points of P^6(F_7) examined:", count)
    print("hits by (dim F^2, dim F^3, dim F^4):")
    for key in sorted(tally):
        print("  ", key, tally[key], "e.g. lambda =", examples[key])
    bad = [k for k in tally if k[2] >= 34]
    print("hits with dim F^4 >= 34 (F embeds C0 and dim F^2 <= 15):", bad if bad else "none")
    for k in bad:
        lam = examples[k]
        F = [[sum(a[i] * B[i][d] for i in range(7)) % P for d in range(M + 1)] for a in nullspace([lam], 7)]
        print("   ", k, "count", tally[k], "lambda", lam, "(dim I_2, rank of linear syzygy map):", linear_syzygy_rank(F))


run("A. three nodes", [add(ev(s), ev(t, -c)) for s, t, c in NODES])
run("T. tacnode at {0,1} + node at {2,3}",
    [add(ev(0), ev(1, -3)), add(tj(0, 1), ev(1, -2), tj(1, 1, -5)), add(ev(2), ev(3, -4))])
run("E. planar triple point at {0,1,2}",
    [add(ev(0), ev(1, -3)), add(ev(0), ev(2, -5)), add(tj(0, 1, 2), tj(1, 1, 3), tj(2, 1, 1), ev(0, 4))])
run("K. cusp with semigroup <2,5> at 0 + node at {2,3}",
    [add(tj(0, 1), ev(0, -3)), add(tj(0, 3), tj(0, 2, -3), ev(0, -2)), add(ev(2), ev(3, -4))])

