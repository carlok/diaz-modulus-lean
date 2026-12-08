"""Round 5, 2026-12-07. Case B of Theorem B (NOTE-R5) where End(m_x) is not Gorenstein, or x has
two branches. Rational curves over F_P with one Kunz point x and some nodes.

  s457 : monomial point with semigroup <4,5,7> at t = 0 (delta 4); End(m_x) has semigroup <3,4,5>.
  two  : the two-branch point {f(0) = f(1), f'(1) = 0} (delta 2); End(m_x) is the normalisation.
omega_1 = differentials of the curve C1 with local ring End(m_x) at x (= m_x.omega by (F3)).
Prediction: X = {sections of omega_1 vanishing at g - 4 smooth points} has dimension 2 and
Z = {z : Xz in N} has dimension >= 3, N = H^0(L), deg L = 2g + 1.
Usage: python3 -I r5_caseB_endm.py P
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
    if kind == "s457":
        w, start = [0] * 7 + [1], 1
    else:
        w, start = pmul([0, 1], pmul([P - 1, 1], [P - 1, 1])), 2
    nodes = [(start + 2 * i, start + 2 * i + 1) for i in range(nnodes)]
    used = start + 2 * nnodes
    for a, b in nodes:
        w = pmul(pmul(w, [(-a) % P, 1]), [(-b) % P, 1])
    rho = len(w) - 1
    top = rho - 1
    coef = lambda i: [1 if j == i else 0 for j in range(rho)]
    nodec = [[(pow(a, j, P) - pow(b, j, P)) % P for j in range(rho)] for a, b in nodes]
    if kind == "s457":
        cB, cB1 = [coef(i) for i in (1, 2, 3, 6)], [coef(i) for i in (1, 2)]
    else:
        cB = [[(pow(0, j, P) - 1) % P for j in range(rho)], [j % P for j in range(rho)]]
        cB1 = []
    B = nullspace(nodec + cB, rho)
    B1 = nullspace(nodec + cB1, rho) if nodec + cB1 else [coef(i) for i in range(rho)]
    dual = lambda A: nullspace([[pmod(pmul([0] * j + [1], b), w)[top] for j in range(rho)] for b in A], rho)
    Om, Om1 = dual(B), dual(B1)
    g, g1 = len(Om), len(Om1)
    deg = 2 * g + 1
    smooth = list(range(used, P))
    res = []
    for trial in range(trials):
        while True:
            g0 = [random.randrange(P) for _ in range(rho)]
            if all(ev(g0, a) for a in range(used)):
                break
        N = nullspace([[pmod(pmul(pmul([0] * i + [1], g0), r), w)[top] for i in range(deg + 1)]
                       for r in Om], deg + 1)
        pts = smooth[:g - 4]
        cs = nullspace([[ev(r, a) for r in Om1] for a in pts], g1) if pts else [[1, 0], [0, 1]]
        X = [[sum(c[k] * Om1[k][j] for k in range(g1)) % P for j in range(rho)] for c in cs]
        res.append((len(N), len(X), dim_z(X[0], X[1], N)))
    print("%-4s + %d nodes: g = %d, g1 = %d, deg L = %d; (dim N, dim X, dim Z): %s"
          % (kind, nnodes, g, g1, deg, res))


for kind, nn in [("s457", 0), ("s457", 1), ("s457", 2), ("two", 2), ("two", 3), ("two", 4)]:
    run(kind, nn)
