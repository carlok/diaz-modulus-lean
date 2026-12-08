"""Sanity checks for NOTE-40.md (2026-12-06). Exact linear algebra over F_P, random data.

Nodal space: F = {f of degree <= m : f(p_i) = c_i f(q_i), i = 1..g}.
  1. Theorem C family (g = 2n-7, m = 3n-8): dim F = n and dim F^2 = 4n-8.
  2. Proposition D: a pencil X = <p,q> of degree kappa with p/q equal at p_i and q_i for every i
     gives Z = {z : pz, qz in F} of dimension >= m - kappa + 1 - g; a random pencil does not.
  3. Theorem E examples: a space on a scroll and a space V^2 both have dim F^2 = 3n-3.
  4. Proposition G: injectivity of F (x) I_2 -> Sym^3 F certifies that F has no configuration.
Tests 1-3 do not test configuration-freeness; test 4 does. Usage: python3 -I nodal_check.py
"""
import random

P = 65537
random.seed(40)


def rank(rows):
    rows = [r[:] for r in rows if any(r)]
    rk, col, ncol = 0, 0, len(rows[0]) if rows else 0
    while rk < len(rows) and col < ncol:
        piv = next((i for i in range(rk, len(rows)) if rows[i][col] % P), None)
        if piv is None:
            col += 1
            continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        inv = pow(rows[rk][col], P - 2, P)
        rows[rk] = [x * inv % P for x in rows[rk]]
        for i in range(len(rows)):
            if i != rk and rows[i][col] % P:
                c = rows[i][col]
                rows[i] = [(x - c * y) % P for x, y in zip(rows[i], rows[rk])]
        rk += 1
        col += 1
    return rk


def nullspace(rows, ncol):
    """Basis of {v : rows . v = 0} over F_P."""
    rows = [r[:] for r in rows]
    pivots, rk = [], 0
    for col in range(ncol):
        piv = next((i for i in range(rk, len(rows)) if rows[i][col] % P), None)
        if piv is None:
            continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        inv = pow(rows[rk][col], P - 2, P)
        rows[rk] = [x * inv % P for x in rows[rk]]
        for i in range(len(rows)):
            if i != rk and rows[i][col] % P:
                c = rows[i][col]
                rows[i] = [(x - c * y) % P for x, y in zip(rows[i], rows[rk])]
        pivots.append(col)
        rk += 1
    basis = []
    for free in [c for c in range(ncol) if c not in pivots]:
        v = [0] * ncol
        v[free] = 1
        for r, pc in enumerate(pivots):
            v[pc] = (-rows[r][free]) % P
        basis.append(v)
    return basis


def ev(f, x):
    y = 0
    for c in reversed(f):
        y = (y * x + c) % P
    return y


def mul(f, h):
    out = [0] * (len(f) + len(h) - 1)
    for i, a in enumerate(f):
        if a:
            for j, b in enumerate(h):
                out[i + j] = (out[i + j] + a * b) % P
    return out


def nodal(m, nodes):
    rows = [[(pow(p, j, P) - c * pow(q, j, P)) % P for j in range(m + 1)] for p, q, c in nodes]
    return nullspace(rows, m + 1)


def dim_square(B):
    return rank([mul(B[i], B[j]) for i in range(len(B)) for j in range(i, len(B))])


def dim_Z(m, kappa, nodes, p, q):
    rows = []
    for a, b, c in nodes:
        for x in (p, q):
            rows.append([(ev(x, a) * pow(a, j, P) - c * ev(x, b) * pow(b, j, P)) % P
                         for j in range(m - kappa + 1)])
    return (m - kappa + 1) - rank(rows)


def rnd_nodes(g):
    pts = random.sample(range(1, P), 2 * g)
    return [(pts[2 * i], pts[2 * i + 1], random.randrange(1, P)) for i in range(g)]


print("1. Theorem C family: n, g, m, dim F, dim F^2, 4n-8")
for n in range(5, 10):
    g, m = 2 * n - 7, 3 * n - 8
    B = nodal(m, rnd_nodes(g))
    print("  ", n, g, m, len(B), dim_square(B), 4 * n - 8)

print("2. Proposition D: n, g, m, kappa, dim F, dim F^2, dim Z (adapted pencil), dim Z (random pencil)")
for n, g in ((6, 4), (7, 6), (8, 8), (9, 10)):
    m, kappa = n - 1 + g, (g + 3) // 2
    while True:
        p = [random.randrange(P) for _ in range(kappa + 1)]
        q = [random.randrange(P) for _ in range(kappa + 1)]
        nodes, used = [], set()
        for s in random.sample(range(1, P), 400):
            if len(nodes) == g:
                break
            ps, qs = ev(p, s), ev(q, s)
            t = next((t for t in range(1, P) if t != s and t not in used
                      and (ev(p, t) * qs - ev(q, t) * ps) % P == 0), None)
            if t is None or s in used:
                continue
            used |= {s, t}
            nodes.append((s, t, random.randrange(1, P)))
        if len(nodes) == g:
            break
    B = nodal(m, nodes)
    rp = [random.randrange(P) for _ in range(kappa + 1)]
    rq = [random.randrange(P) for _ in range(kappa + 1)]
    print("  ", n, g, m, kappa, len(B), dim_square(B), dim_Z(m, kappa, nodes, p, q),
          dim_Z(m, kappa, nodes, rp, rq))

print("3. Theorem E examples (n = 6): dim F, dim F^2, 3n-3")
h = [random.randrange(P) for _ in range(6)]
w = [random.randrange(P) for _ in range(8)]
pw = [[1], h, mul(h, h)]
scroll = pw + [mul(w, x) for x in pw]
L = max(len(x) for x in scroll)
scroll = [x + [0] * (L - len(x)) for x in scroll]
print("   scroll S(2,2):", rank(scroll), dim_square(scroll), 15)
V = [[random.randrange(P) for _ in range(6)] for _ in range(3)]
ver = [mul(V[i], V[j]) for i in range(3) for j in range(i, 3)]
print("   Veronese V^2: ", rank(ver), dim_square(ver), 15)


# 4. Certificate (Proposition G): if F (x) I_2 -> Sym^3 F is injective, F has no configuration.
#    Integer data, reduced mod P; a full rank mod P is a full rank over Q (see NOTE-40.md).
from itertools import combinations_with_replacement as cwr


def syzygy_test(B):
    n = len(B)
    pairs = list(cwr(range(n), 2))
    prods = [mul(B[i], B[j]) for i, j in pairs]
    L = len(prods[0])
    I2 = nullspace([[pr[d] for pr in prods] for d in range(L)], len(pairs))   # quadrics on C
    cub = {t: k for k, t in enumerate(cwr(range(n), 3))}
    rows = []
    for Q in I2:
        for l in range(n):
            v = [0] * len(cub)
            for a, (i, j) in zip(Q, pairs):
                if a:
                    k = cub[tuple(sorted((i, j, l)))]
                    v[k] = (v[k] + a) % P
            rows.append(v)
    return n, len(pairs) - len(I2), len(I2), len(rows), (rank(rows) if rows else 0)


def mono(E):
    return [[1 if d == e else 0 for d in range(max(E) + 1)] for e in E]


print("4. Certificate: n, dim F^2, dim I_2, n*dim I_2, rank of F (x) I_2 -> Sym^3 F  (equal = no configuration)")
random.seed(5)
for n in (5, 6):
    g, m = 2 * n - 7, 3 * n - 8
    pts = random.sample(range(-12, 13), 2 * g)
    nodes = [(pts[2 * i] % P, pts[2 * i + 1] % P, random.randrange(2, 8)) for i in range(g)]
    shown = [(pts[2 * i], pts[2 * i + 1], nodes[i][2]) for i in range(g)]
    print("   nodal, (p_i, q_i, c_i) =", shown, "->", syzygy_test(nodal(m, nodes)))
print("   monomial {0,1,2,4,7}      ->", syzygy_test(mono([0, 1, 2, 4, 7])))
print("   monomial {0,3,5,6,7,11}   ->", syzygy_test(mono([0, 3, 5, 6, 7, 11])))
sc = [[1], h, mul(h, h), w, mul(w, h)]
Lm = max(len(x) for x in sc)
print("   control, scroll S(2,1)    ->", syzygy_test([x + [0] * (Lm - len(x)) for x in sc]))
print("   control, Veronese V^2     ->", syzygy_test(ver))
