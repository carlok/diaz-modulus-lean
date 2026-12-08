"""Checks for NOTE-R3.md, Theorem D, case n = 6, m = 8 (2026-12-06). Exact arithmetic over F_P.

F in P_8 (polynomials of degree <= 8) is cut out by three functionals; dim F = 6.
  A. node {s,t} + four points whose images are collinear, with a random parameter a
     (the reduced "4-secant line plus a node" shape of the proof, case (c2)).
  B. node {s,t} + a line through the node and two more points + one tangential condition
     (the degenerate shape where the line passes through the node).
  C. cusp at r + four points with collinear images.
  D. control: three random functionals.
For each space: dim F, dim F^2, and the list of g in P(<1,T>) (g = T + t, or g = 1) for which
  Z = {z of degree <= 6 : pi0*z in F and g*z in F}
has dimension >= 3, where pi0 is the conductor polynomial of the node or cusp.
The proof predicts: dim F^2 = 15 and the good g are the roots of a binary quadratic form,
so 0, 1 or 2 of them over F_P (2 over the algebraic closure), or all of them.
Usage: python3 -I r3_degree8_check.py
"""
import random

P = 1009
M = 8
random.seed(8)


def rank(rows):
    rows = [r[:] for r in rows if any(r)]
    rk, col, ncol = 0, 0, len(rows[0]) if rows else 0
    while rk < len(rows) and col < ncol:
        piv = next((i for i in range(rk, len(rows)) if rows[i][col] % P), None)
        if piv is None:
            col += 1
            continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        iv = pow(rows[rk][col], P - 2, P)
        rows[rk] = [x * iv % P for x in rows[rk]]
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
        iv = pow(rows[rk][col], P - 2, P)
        rows[rk] = [x * iv % P for x in rows[rk]]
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


def mul(f, h):
    out = [0] * (len(f) + len(h) - 1)
    for i, a in enumerate(f):
        if a:
            for j, b in enumerate(h):
                out[i + j] = (out[i + j] + a * b) % P
    return out


def ev(t, coef=1):          # functional f -> coef * f(t)
    return [coef * pow(t, j, P) % P for j in range(M + 1)]


def dv(t, coef=1):          # functional f -> coef * f'(t)
    return [(coef * j * pow(t, j - 1, P)) % P if j else 0 for j in range(M + 1)]


def add(*vs):
    return [sum(x) % P for x in zip(*vs)]


def dim_square(B):
    return rank([mul(B[i], B[j]) for i in range(len(B)) for j in range(i, len(B))])


def dim_Z(R, p, q):
    k = len(p) - 1
    rows = [[sum(x[i] * r[i + j] for i in range(k + 1)) % P for j in range(M - k + 1)]
            for r in R for x in (p, q)]
    return (M - k + 1) - rank(rows)


def good_g(R, pi0):
    out = []
    for t in range(P):
        if dim_Z(R, pi0, [t, 1, 0]) >= 3:
            out.append("T+%d" % t)
    if dim_Z(R, pi0, [1, 0, 0]) >= 3:
        out.append("1")
    return out


def nz():
    return random.randrange(1, P)


def report(label, R, pi0):
    B = nullspace(R, M + 1)
    gg = good_g(R, pi0)
    shown = gg if len(gg) <= 4 else "%d values" % len(gg)
    print("  %s dim F = %d, dim F^2 = %d, good g: %s" % (label, len(B), dim_square(B), shown))
    return len(gg)


counts = {"A": [], "B": [], "C": [], "D": []}
for trial in range(8):
    pts = random.sample(range(1, P), 8)
    s, t, b = pts[0], pts[1], pts[2:6]
    node = add(ev(s), ev(t, -nz()))
    pi0 = mul([(-s) % P, 1], [(-t) % P, 1])
    a = random.sample(range(P), 4)
    u = [nz() for _ in b]
    lam = nullspace([[1, 1, 1, 1], a], 4)
    four = [add(*[ev(bi, li * pow(ui, P - 2, P) % P) for li, bi, ui in zip(l, b, u)]) for l in lam]
    counts["A"].append(report("A%d" % trial, [node] + four, pi0))

    r1, r2 = pts[6], pts[7]
    th2 = add(ev(s, nz()), ev(r1, nz()), ev(r2, nz()))
    th3 = add(dv(s, nz()), dv(t, nz()), ev(s, nz()), ev(r1, nz()))
    counts["B"].append(report("B%d" % trial, [node, th2, th3], pi0))

    cusp = add(dv(s), ev(s, -nz()))
    pi_c = mul([(-s) % P, 1], [(-s) % P, 1])
    counts["C"].append(report("C%d" % trial, [cusp] + four, pi_c))

    rnd = [[random.randrange(P) for _ in range(M + 1)] for _ in range(3)]
    counts["D"].append(report("D%d" % trial, rnd, pi0))

print("number of good g per trial:")
for key in "ABCD":
    print("  ", key, counts[key])


# Second check: over the algebraic closure. dim Z >= 3 iff the 6 x 7 matrix of conditions has
# rank <= 4, iff all its 5 x 5 minors vanish. With g = T + t the minors are polynomials in t of
# degree <= 3. Their gcd in F_P[t] should have degree 2 for the shapes A, B, C (two good g over
# the closure, possibly conjugate) and degree 0 for the control D.
from itertools import combinations


def det(mat):
    mat = [r[:] for r in mat]
    n, d = len(mat), 1
    for c in range(n):
        piv = next((i for i in range(c, n) if mat[i][c] % P), None)
        if piv is None:
            return 0
        if piv != c:
            mat[c], mat[piv] = mat[piv], mat[c]
            d = -d
        d = d * mat[c][c] % P
        iv = pow(mat[c][c], P - 2, P)
        for i in range(c + 1, n):
            f = mat[i][c] * iv % P
            if f:
                mat[i] = [(x - f * y) % P for x, y in zip(mat[i], mat[c])]
    return d % P


def trim(f):
    while f and f[-1] % P == 0:
        f = f[:-1]
    return f


def interp(vals):                      # values at t = 0..len-1 -> coefficient list
    n, out = len(vals), [0] * len(vals)
    for i, v in enumerate(vals):
        num, den = [1], 1
        for j in range(n):
            if j != i:
                num = mul(num, [(-j) % P, 1])
                den = den * (i - j) % P
        c = v * pow(den, P - 2, P) % P
        out = [(o + c * x) % P for o, x in zip(out, num)]
    return trim(out)


def pmod(f, g):
    f, g = trim(f[:]), trim(g[:])
    while len(f) >= len(g) and f:
        c = f[-1] * pow(g[-1], P - 2, P) % P
        sh = len(f) - len(g)
        f = trim([(x - c * (g[i - sh] if i >= sh else 0)) % P for i, x in enumerate(f)])
    return f


def pgcd(f, g):
    f, g = trim(f[:]), trim(g[:])
    while g:
        f, g = g, pmod(f, g)
    return f


def cond_matrix(R, p, q):
    k = len(p) - 1
    return [[sum(x[i] * r[i + j] for i in range(k + 1)) % P for j in range(M - k + 1)]
            for r in R for x in (p, q)]


def gcd_degree(R, pi0, tries=40):
    random.seed(1)
    picks = [(rs, cs) for rs in combinations(range(6), 5) for cs in combinations(range(7), 5)]
    g = []
    for rs, cs in random.sample(picks, tries):
        vals = []
        for t in range(5):
            mat = cond_matrix(R, pi0, [t, 1, 0])
            vals.append(det([[mat[i][j] for j in cs] for i in rs]))
        g = pgcd(g, interp(vals)) if g else interp(vals)
    return len(g) - 1 if g else "all minors zero"


print("degree of the gcd of the 5 x 5 minors, as polynomials in t (g = T + t):")
random.seed(8)
res = {"A": [], "B": [], "C": [], "D": []}
for trial in range(8):
    pts = random.sample(range(1, P), 8)
    s, t, b = pts[0], pts[1], pts[2:6]
    node = add(ev(s), ev(t, -nz()))
    pi0 = mul([(-s) % P, 1], [(-t) % P, 1])
    a = random.sample(range(P), 4)
    u = [nz() for _ in b]
    lam = nullspace([[1, 1, 1, 1], a], 4)
    four = [add(*[ev(bi, li * pow(ui, P - 2, P) % P) for li, bi, ui in zip(l, b, u)]) for l in lam]
    r1, r2 = pts[6], pts[7]
    th2 = add(ev(s, nz()), ev(r1, nz()), ev(r2, nz()))
    th3 = add(dv(s, nz()), dv(t, nz()), ev(s, nz()), ev(r1, nz()))
    cusp = add(dv(s), ev(s, -nz()))
    pi_c = mul([(-s) % P, 1], [(-s) % P, 1])
    rnd = [[random.randrange(P) for _ in range(M + 1)] for _ in range(3)]
    state = random.getstate()
    res["A"].append(gcd_degree([node] + four, pi0))
    res["B"].append(gcd_degree([node, th2, th3], pi0))
    res["C"].append(gcd_degree([cusp] + four, pi_c))
    res["D"].append(gcd_degree(rnd, pi0))
    random.setstate(state)
for key in "ABCD":
    print("  ", key, res[key])


# Third check: Step 6 of Theorem D for n = 7, m = 10. Two nodes and four points with collinear
# images: predicted dim F = 7, dim F^2 = 18 = 3n - 3, and a configuration from the pencil
# spanned by the two node polynomials (Corollary T4 with p = 2, e = 2).
print("n = 7, m = 10: two nodes + four collinear points; dim F, dim F^2, dim Z for the node pencil,"
      " dim Z for a random pencil")
M = 10
random.seed(7)
for trial in range(4):
    pts = random.sample(range(1, P), 8)
    s1, t1, s2, t2, b = pts[0], pts[1], pts[2], pts[3], pts[4:8]
    node1 = add(ev(s1), ev(t1, -nz()))
    node2 = add(ev(s2), ev(t2, -nz()))
    a = random.sample(range(P), 4)
    u = [nz() for _ in b]
    lam = nullspace([[1, 1, 1, 1], a], 4)
    four = [add(*[ev(bi, li * pow(ui, P - 2, P) % P) for li, bi, ui in zip(l, b, u)]) for l in lam]
    R = [node1, node2] + four
    B = nullspace(R, M + 1)
    pi1 = mul([(-s1) % P, 1], [(-t1) % P, 1])
    pi2 = mul([(-s2) % P, 1], [(-t2) % P, 1])
    rp = [random.randrange(P) for _ in range(3)]
    rq = [random.randrange(P) for _ in range(3)]
    print("  ", len(B), dim_square(B), dim_Z(R, pi1, pi2), dim_Z(R, rp, rq))
