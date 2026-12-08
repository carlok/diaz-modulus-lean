"""Round 4, 2026-12-07. Complete systems of degree 2g+1 on rational curves of genus 5 (n = 7).

Three glued curves C(w, B) over F_P:
  CFM : the curve of Feital Abrantes-Contiero-Martins (arXiv:1403.4167, section 5), projective
        closure of Spec k[tu^2+tu^3, tu^4+t^2u^5, t^2u^2+t^3u^7, t^3u^2, t^4u^2, tu^9, t^2u^9],
        u = t-1; they state genus 5 and gonality 5 (in characteristic 0).
  K3  : three points glued to a spatial triple point, plus three nodes (Kunz point, genus 5).
  G5  : five nodes (Gorenstein, genus 5).
For each curve and several random invertible L of degree 11: N = H^0(L), dim N = 7, and the script
looks for configurations with X = {differentials vanishing on D'}, D' the zero scheme of a monic
cubic c over F_P (all P^3 cubics).  dim Z = dim{(f1, f2) in N x N : r2 f1 = r1 f2}.
Theory of NOTE-R4: on a curve of gonality 5 every configuration has X inside H^0(omega).
Usage: python3 -I r4_kunz_check.py P [trials]
"""
import sys, random, time
from collections import Counter

P = int(sys.argv[1]) if len(sys.argv) > 1 else 19
TRIALS = int(sys.argv[2]) if len(sys.argv) > 2 else 4
M = 11
random.seed(2026)


def pmul(a, b):
    if not a or not b:
        return []
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                out[i + j] = (out[i + j] + x * y) % P
    return out


def pmod(f, g):
    """remainder of f modulo g (leading coefficient non-zero); list of length deg g"""
    dg = len(g) - 1
    f = [x % P for x in f] + [0] * max(0, dg - len(f))
    iv = pow(g[-1], P - 2, P)
    for i in range(len(f) - 1, dg - 1, -1):
        c = f[i] * iv % P
        if c:
            for j in range(dg + 1):
                f[i - dg + j] = (f[i - dg + j] - c * g[j]) % P
    return f[:dg]


def ppow(a, e):
    out = [1]
    for _ in range(e):
        out = pmul(out, a)
    return out


def padd(a, b):
    n = max(len(a), len(b))
    return [((a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)) % P for i in range(n)]


def rref(rows, ncol):
    rows = [r[:] for r in rows]
    piv, rk = [], 0
    for col in range(ncol):
        if rk == len(rows):
            break
        p_ = None
        for i in range(rk, len(rows)):
            if rows[i][col] % P:
                p_ = i
                break
        if p_ is None:
            continue
        rows[rk], rows[p_] = rows[p_], rows[rk]
        iv = pow(rows[rk][col], P - 2, P)
        rows[rk] = [x * iv % P for x in rows[rk]]
        for i in range(len(rows)):
            if i != rk and rows[i][col] % P:
                c = rows[i][col]
                rows[i] = [(x - c * y) % P for x, y in zip(rows[i], rows[rk])]
        piv.append(col)
        rk += 1
    return rows[:rk], piv


def nullspace(rows, ncol):
    red, piv = rref(rows, ncol)
    out = []
    for free in range(ncol):
        if free in piv:
            continue
        v = [0] * ncol
        v[free] = 1
        for r, pc in zip(red, piv):
            v[pc] = (-r[free]) % P
        out.append(v)
    return out


def rank(rows, ncol):
    return len(rref(rows, ncol)[0])


def algebra_from_generators(gens, w):
    rho = len(w) - 1
    basis = []
    one = [1] + [0] * (rho - 1)
    basis, _ = rref([one], rho)
    gens = [pmod(g, w) for g in gens]
    frontier = [one]
    while frontier:
        new = []
        for b in frontier:
            for g in gens:
                v = pmod(pmul(b, g), w)
                rows, _ = rref(basis + [v], rho)
                if len(rows) > len(basis):
                    basis = rows
                    new.append(v)
        frontier = new
    return basis


def in_span(basis, v, ncol):
    return len(rref(basis + [v], ncol)[0]) == len(basis)


T = [0, 1]
U = [P - 1, 1]


def cfm_curve():
    def mono(i, j):
        return pmul(ppow(T, i), ppow(U, j))
    gens = [padd(mono(1, 2), mono(1, 3)), padd(mono(1, 4), mono(2, 5)), padd(mono(2, 2), mono(3, 7)),
            mono(3, 2), mono(4, 2), mono(1, 9), mono(2, 9)]
    a, b = 10, 14
    w = mono(a, b)
    B = algebra_from_generators(gens, w)
    rho = a + b
    print("CFM: big algebra in k[t]/(t^%d u^%d): codimension %d" % (a, b, rho - len(B)))
    best = None
    for i in range(a + 1):
        for j in range(b + 1):
            if best and i + j >= best[0] + best[1]:
                continue
            ok = True
            for i2 in range(i, a):
                for j2 in range(j, b):
                    if not in_span(B, pmod(mono(i2, j2), w), rho):
                        ok = False
                        break
                if not ok:
                    break
            if ok:
                best = (i, j)
    a0, b0 = best
    w0 = mono(a0, b0)
    B0 = algebra_from_generators(gens, w0)
    print("CFM: conductor t^%d u^%d, degree %d; dim A/B = %d" % (a0, b0, a0 + b0, a0 + b0 - len(B0)))
    return w0, B0


def points_curve(groups):
    """groups: lists of points glued together (ordinary, independent branches)"""
    pts = [x for g in groups for x in g]
    w = [1]
    for x in pts:
        w = pmul(w, [(-x) % P, 1])
    rho = len(pts)
    conds = []
    for g in groups:
        for x in g[1:]:
            conds.append([(pow(g[0], j, P) - pow(x, j, P)) % P for j in range(rho)])
    return w, nullspace(conds, rho)


def study(label, w, B, trials):
    rho = len(w) - 1
    top = rho - 1
    # differentials r dt / w : top coefficient of (r b mod w) vanishes for all b in B
    rows = []
    for b in B:
        rows.append([pmod(pmul([0] * j + [1], b), w)[top] for j in range(rho)])
    Om = nullspace(rows, rho)
    g = len(Om)
    print("== %s: deg w = %d, dim B = %d, genus = %d" % (label, rho, len(B), g))
    for trial in range(trials):
        t0 = time.time()
        while True:
            g0 = [random.randrange(P) for _ in range(rho)]
            if g0[0] % P and sum(g0) % P and all(sum(c * pow(x, j, P) for j, c in enumerate(g0)) % P
                                                   for x in range(min(P, 12))):
                break
        rowsN = [[pmod(pmul(pmul([0] * i + [1], g0), r), w)[top] for i in range(M + 1)] for r in Om]
        N = nullspace(rowsN, M + 1)
        n = len(N)
        N2 = rref([pmul(N[i], N[j]) for i in range(n) for j in range(i, n)], 2 * M + 1)[0]
        prods = [[pmul(r, f) for f in N] for r in Om]      # prods[k][i] = r_k * N_i
        L = max(len(x) for row in prods for x in row)
        prods = [[x + [0] * (L - len(x)) for x in row] for row in prods]
        tally = Counter()
        hits = []
        big = 0
        for c0 in range(P):
            for c1 in range(P):
                for c2 in range(P):
                    c = [c0, c1, c2, 1]
                    cond = [pmod(r, c) for r in Om]                 # g rows of length 3
                    X = nullspace([[cond[k][e] for k in range(g)] for e in range(3)], g)
                    if len(X) > 2:
                        big += 1
                    a1, a2 = X[0], X[1]
                    mat = []
                    for i in range(n):
                        mat.append([sum(a2[k] * prods[k][i][e] for k in range(g)) % P for e in range(L)])
                    for i in range(n):
                        mat.append([(-sum(a1[k] * prods[k][i][e] for k in range(g))) % P for e in range(L)])
                    dz = 2 * n - rank(mat, L)
                    tally[dz] += 1
                    if dz >= 3:
                        hits.append((c, dz))
        print("  L #%d: dim N = %d, dim N^2 = %d; cubics by dim Z: %s; pencils of dim > 2: %d; %.0f s"
              % (trial, n, len(N2), dict(sorted(tally.items())), big, time.time() - t0))
        print("     cubics with dim Z >= 3:", hits[:12], "(%d in all)" % len(hits))
        sys.stdout.flush()


which = sys.argv[3] if len(sys.argv) > 3 else "all"
if which in ("all", "cfm"):
    w, B = cfm_curve()
    study("CFM curve (genus 5, gonality 5 in char 0)", w, B, TRIALS)
if which in ("all", "k3"):
    w, B = points_curve([[0, 1, 2], [3, 4], [5, 6], [7, 8]])
    study("K3: spatial triple point + 3 nodes", w, B, max(1, TRIALS // 2))
if which in ("all", "g5"):
    w, B = points_curve([[0, 1], [2, 3], [4, 5], [6, 7], [8, 9]])
    study("G5: five nodes", w, B, max(1, TRIALS // 2))
