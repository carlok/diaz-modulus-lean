"""Pre-checks for PROMPT-R3.md (2026-12-06). Exact linear algebra over F_P, random data.

A space F in P_m (polynomials of degree <= m) is given by a matrix R of linear conditions.
  1. Cuspidal family F = {f : f'(r_j) = c_j f(r_j)}, g = 2n-7, m = 3n-8:
     dim F = n, dim F^2 = 4n-8; Proposition G certificate at n = 5, 6 (integer data).
  2. n = 6, m = 8, three shapes predicted to have dim F^2 = 15, each with a pencil h of
     degree 2 adapted to it: tau_h = dim {z : pz, qz in F} should be 3 (a configuration).
       a. two nodes on fibres of h, plus one random condition
       b. one node on a fibre of h, plus 4 points whose images are collinear (a = h there)
       c. 5 points whose images are collinear (a = h there); c'. the same with random a
  3. Canonical nodal space, n = g = 6, m = 10, six nodes on fibres of a pencil of degree 4:
     dim F = 6, dim F^2 = 15, tau_h = 3.
Tests of tau use one pencil; they do not test configuration-freeness.
Usage: python3 -I r3_precheck.py
"""
import random
from itertools import combinations_with_replacement as cwr

P = 65537
random.seed(3)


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


def dim_square(B):
    return rank([mul(B[i], B[j]) for i in range(len(B)) for j in range(i, len(B))])


def syzygy_test(B):
    n = len(B)
    pairs = list(cwr(range(n), 2))
    prods = [mul(B[i], B[j]) for i, j in pairs]
    I2 = nullspace([[pr[d] for pr in prods] for d in range(len(prods[0]))], len(pairs))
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


def inv(x):
    return pow(x % P, P - 2, P)


def evrow(t, m, coef=1):
    return [coef * pow(t, j, P) % P for j in range(m + 1)]


def add(u, v):
    return [(a + b) % P for a, b in zip(u, v)]


def tau(R, p, q, m):
    """dim {z of degree <= m-k : pz, qz in F}, where F = nullspace(R) and k = deg of the pencil."""
    k = len(p) - 1
    rows = [[sum(x[i] * r[i + j] for i in range(k + 1)) % P for j in range(m - k + 1)]
            for r in R for x in (p, q)]
    return (m - k + 1) - rank(rows)


def rnd_poly(k):
    return [random.randrange(P) for _ in range(k)] + [random.randrange(1, P)]


def fibre_pairs(p, q, count, used):
    """Disjoint pairs (s, t), s != t, with p(s)q(t) = p(t)q(s)."""
    out = []
    while len(out) < count:
        s = random.randrange(1, P)
        if s in used:
            continue
        ps, qs = ev(p, s), ev(q, s)
        t = next((t for t in range(1, P) if t != s and t not in used
                  and (ev(p, t) * qs - ev(q, t) * ps) % P == 0), None)
        if t is None:
            continue
        used |= {s, t}
        out.append((s, t))
    return out


def collinear_rows(pts, units, a, m):
    """Conditions saying (f(b_i)/u_i)_i lies in the span of 1 and a."""
    lam = nullspace([[1] * len(pts), a], len(pts))
    rows = []
    for l in lam:
        row = [0] * (m + 1)
        for li, b, u in zip(l, pts, units):
            row = add(row, evrow(b, m, li * inv(u) % P))
        rows.append(row)
    return rows


def report(label, R, m, p, q):
    B = nullspace(R, m + 1)
    rp, rq = rnd_poly(len(p) - 1), rnd_poly(len(p) - 1)
    print(f"   {label}: dim F = {len(B)}, dim F^2 = {dim_square(B)}, "
          f"tau adapted = {tau(R, p, q, m)}, tau random pencil = {tau(R, rp, rq, m)}")
    return B


def cusp_rows(m, cusps):
    return [[((j * pow(r, j - 1, P) if j else 0) - c * pow(r, j, P)) % P for j in range(m + 1)]
            for r, c in cusps]


print("1. Cuspidal family: n, g, m, dim F, dim F^2, 4n-8")
for n in range(5, 10):
    g, m = 2 * n - 7, 3 * n - 8
    cusps = [(r, random.randrange(1, P)) for r in random.sample(range(1, P), g)]
    B = nullspace(cusp_rows(m, cusps), m + 1)
    print("  ", n, g, m, len(B), dim_square(B), 4 * n - 8)
print("   certificate: n, dim F^2, dim I_2, n*dim I_2, rank (equal = no configuration)")
for n in (5, 6):
    g, m = 2 * n - 7, 3 * n - 8
    data = [(r, random.randrange(2, 8)) for r in random.sample(range(-12, 13), g)]
    B = nullspace(cusp_rows(m, [(r % P, c) for r, c in data]), m + 1)
    print("   cusps (r_j, c_j) =", data, "->", syzygy_test(B))

print("2. n = 6, m = 8, pencil of degree 2")
m = 8
p, q = rnd_poly(2), rnd_poly(2)
used = set()
(s1, t1), (s2, t2) = fibre_pairs(p, q, 2, used)
node1 = add(evrow(s1, m), evrow(t1, m, -random.randrange(1, P)))
node2 = add(evrow(s2, m), evrow(t2, m, -random.randrange(1, P)))
extra = [random.randrange(P) for _ in range(m + 1)]
report("a. two nodes + 1 condition   ", [node1, node2, extra], m, p, q)
pts = random.sample([x for x in range(1, P) if x not in used], 5)
units = [random.randrange(1, P) for _ in pts]
a = [ev(p, b) * inv(ev(q, b)) % P for b in pts]
report("b. node + 4 collinear points ", [node1] + collinear_rows(pts[:4], units[:4], a[:4], m), m, p, q)
report("c. 5 collinear points        ", collinear_rows(pts, units, a, m), m, p, q)
ra = [random.randrange(P) for _ in pts]
report("c'. 5 collinear, a random    ", collinear_rows(pts, units, ra, m), m, p, q)

print("3. Canonical nodal space, n = g = 6, m = 10, pencil of degree 4")
m = 10
p, q = rnd_poly(4), rnd_poly(4)
nodes = fibre_pairs(p, q, 6, set())
allpts = [x for pr in nodes for x in pr]


def wprime(x):
    y = 1
    for z in allpts:
        if z != x:
            y = y * (x - z) % P
    return y


R = [add(evrow(s, m, inv(wprime(s))), evrow(t, m, inv(wprime(t)))) for s, t in nodes]
B = report("six nodes on fibres of h     ", R, m, p, q)
print("   syzygies: n, dim F^2, dim I_2, n*dim I_2, rank ->", syzygy_test(B))
