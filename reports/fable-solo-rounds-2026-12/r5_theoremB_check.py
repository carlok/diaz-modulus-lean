"""Round 5, 2026-12-07. Machine check of Theorem B of NOTE-R5 on one curve.

Curve K3 over F_P: P^1 with {0,1,2} glued to a spatial triple point x (type 2, non-Gorenstein)
and three nodes {3,4}, {5,6}, {7,8}; arithmetic genus 5. L random of degree 11, N = H^0(L), n = 7.
Theorem B predicts: for every smooth point p, X = {differentials in m_x.omega vanishing at p}
has dimension >= 2 and Z = {z : Xz in N} has dimension >= 3.
Control: X = differentials vanishing at three smooth points (no reason for dim Z >= 3).
Usage: python3 -I r5_theoremB_check.py P [trials]
"""
import sys, os, random
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "r4_kunz_check.py")).read()
exec(src.split("\nwhich = sys.argv")[0])        # helpers only; P, M, random.seed set there

TR = int(sys.argv[2]) if len(sys.argv) > 2 else 3
w, B = points_curve([[0, 1, 2], [3, 4], [5, 6], [7, 8]])
rho = len(w) - 1
top = rho - 1
Om = nullspace([[pmod(pmul([0] * j + [1], b), w)[top] for j in range(rho)] for b in B], rho)
g = len(Om)
smooth = [x for x in range(P) if x > 8]
print("genus", g, "smooth rational points", smooth)


def ev(f, a):
    return sum(c * pow(a, j, P) for j, c in enumerate(f)) % P


def pencil(points):
    cs = nullspace([[ev(r, a) for r in Om] for a in points], g)
    return [[sum(c[k] * Om[k][j] for k in range(g)) % P for j in range(rho)] for c in cs]


def dim_z(a1, a2, N):
    n = len(N)
    rows = [pmul(a2, f) for f in N] + [[(-c) % P for c in pmul(a1, f)] for f in N]
    L = max(len(r) for r in rows)
    return 2 * n - rank([r + [0] * (L - len(r)) for r in rows], L)


for trial in range(TR):
    while True:
        g0 = [random.randrange(P) for _ in range(rho)]
        if all(ev(g0, x) for x in range(9)):
            break
    N = nullspace([[pmod(pmul(pmul([0] * i + [1], g0), r), w)[top] for i in range(M + 1)] for r in Om], M + 1)
    n = len(N)
    N2 = rank([pmul(N[i], N[j]) + [0] * 0 for i in range(n) for j in range(i, n)], 2 * M + 1)
    out = []
    for p in smooth:
        X = pencil([0, 1, 2, p])
        out.append((p, len(X), dim_z(X[0], X[1], N)))
    ctl = []
    for i in range(len(smooth)):
        pts = [q for j, q in enumerate(smooth) if j != i][:3]
        X = pencil(pts)
        ctl.append((tuple(pts), len(X), dim_z(X[0], X[1], N)))
    print("L #%d: dim N = %d, dim N^2 = %d" % (trial, n, N2))
    print("   theorem B (p, dim X, dim Z):", out)
    print("   control (points, dim X, dim Z):", ctl)
