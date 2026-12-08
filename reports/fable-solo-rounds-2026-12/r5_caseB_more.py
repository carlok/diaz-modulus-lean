"""Round 5, 2026-12-07. Case B of Theorem B (NOTE-R5) on more curves, over F_P.

Rational curves with one Kunz point x (eta = 1, type 2) and some nodes:
  triple : {0,1,2} glued to a spatial triple point;   cusp : O_x = k + t^3 k[[t]] at t = 0.
L random invertible of degree 2g + 1, N = H^0(L).
Prediction: X = {differentials in m_x.omega vanishing at g - 4 smooth points} has dimension 2
and Z = {z : Xz in N} has dimension >= 3.  Control: differentials vanishing at g - 2 smooth points.
Usage: python3 -I r5_caseB_more.py P
"""
import sys, os, random
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "r4_kunz_check.py")).read()
exec(src.split("\nwhich = sys.argv")[0])


def ev(f, a):
    return sum(c * pow(a, j, P) for j, c in enumerate(f)) % P


def dim_z(a1, a2, N):
    rows = [pmul(a2, f) for f in N] + [[(-c) % P for c in pmul(a1, f)] for f in N]
    L = max(len(r) for r in rows)
    return 2 * len(N) - rank([r + [0] * (L - len(r)) for r in rows], L)


def run(kind, nnodes, trials=3):
    special, start = ([0, 1, 2], 3) if kind == "triple" else ([0], 1)
    nodes = [(start + 2 * i, start + 2 * i + 1) for i in range(nnodes)]
    used = start + 2 * nnodes
    w = pmul(pmul([0, 1], [P - 1, 1]), [P - 2, 1]) if kind == "triple" else [0, 0, 0, 1]
    for a, b in nodes:
        w = pmul(pmul(w, [(-a) % P, 1]), [(-b) % P, 1])
    rho = len(w) - 1
    top = rho - 1
    conds = [[(pow(a, j, P) - pow(b, j, P)) % P for j in range(rho)] for a, b in nodes]
    if kind == "triple":
        conds += [[(pow(0, j, P) - pow(x, j, P)) % P for j in range(rho)] for x in (1, 2)]
    else:
        conds += [[1 if j == i else 0 for j in range(rho)] for i in (1, 2)]
    B = nullspace(conds, rho)
    Om = nullspace([[pmod(pmul([0] * j + [1], b), w)[top] for j in range(rho)] for b in B], rho)
    g = len(Om)
    deg = 2 * g + 1
    smooth = list(range(used, P))

    def sub(functionals):
        cs = nullspace([[phi(r) for r in Om] for phi in functionals], g)
        return [[sum(c[k] * Om[k][j] for k in range(g)) % P for j in range(rho)] for c in cs]

    at_x = ([lambda r, a=a: ev(r, a) for a in special] if kind == "triple"
            else [lambda r, i=i: r[i] for i in range(3)])
    res = []
    for trial in range(trials):
        while True:
            g0 = [random.randrange(P) for _ in range(rho)]
            if all(ev(g0, a) for a in range(used)):
                break
        N = nullspace([[pmod(pmul(pmul([0] * i + [1], g0), r), w)[top] for i in range(deg + 1)]
                       for r in Om], deg + 1)
        X = sub(at_x + [lambda r, a=a: ev(r, a) for a in smooth[:g - 4]])
        item = [len(N), len(X), dim_z(X[0], X[1], N)]
        if len(smooth) >= g - 2:
            Xc = sub([lambda r, a=a: ev(r, a) for a in smooth[:g - 2]])
            item += [len(Xc), dim_z(Xc[0], Xc[1], N)]
        res.append(tuple(item))
    print("%-6s + %d nodes: g = %d, deg L = %d; (dim N, dim X, dim Z[, control dim X, dim Z]): %s"
          % (kind, nnodes, g, deg, res))


for kind, nn in [("triple", 2), ("cusp", 2), ("triple", 3), ("cusp", 3), ("triple", 4), ("cusp", 4)]:
    run(kind, nn)
