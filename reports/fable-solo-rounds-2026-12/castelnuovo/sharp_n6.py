"""R2 re-check of the n = 6 sharpness example, exact arithmetic over Q (Fractions).

F subset of P_8 (polys of degree <= 8), dim F = 6.
V = abstract space with basis u_0..u_5 (u_i -> f_i).  Sym^2 V -> P_16 multiplication.
I2 = kernel.  K21 test: V (x) I2 -> Sym^3 V injective  <=>  no linear syzygy among quadrics
=> no 2x3 configuration (argument in CASTELNUOVO_R2.md section C).
"""
from fractions import Fraction as Q
import itertools, random, sys

def pmul(a, b):
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                r[i + j] += x * y
    return r

def peval(a, x):
    return sum(c * x**i for i, c in enumerate(a))

def rank(rows):
    rows = [list(map(Q, r)) for r in rows if any(r)]
    rk, col = 0, 0
    ncol = len(rows[0]) if rows else 0
    while rk < len(rows) and col < ncol:
        piv = next((i for i in range(rk, len(rows)) if rows[i][col] != 0), None)
        if piv is None:
            col += 1; continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        p = rows[rk][col]
        rows[rk] = [x / p for x in rows[rk]]
        for i in range(len(rows)):
            if i != rk and rows[i][col] != 0:
                c = rows[i][col]
                rows[i] = [x - c * y for x, y in zip(rows[i], rows[rk])]
        rk += 1; col += 1
    return rk

def kernel(M, ncols):
    """kernel of linear map given as list of column vectors? Here M = list of rows (vectors in target)
    indexed by source basis: M[s] = image of source basis vector s. Return basis of {c : sum c_s M[s] = 0}."""
    n = len(M); m = len(M[0])
    # solve A c = 0 where A[t][s] = M[s][t]
    A = [[Q(M[s][t]) for s in range(n)] for t in range(m)]
    # RREF
    piv_cols = []; r = 0
    for c in range(n):
        p = next((i for i in range(r, m) if A[i][c] != 0), None)
        if p is None: continue
        A[r], A[p] = A[p], A[r]
        pv = A[r][c]; A[r] = [x / pv for x in A[r]]
        for i in range(m):
            if i != r and A[i][c] != 0:
                cc = A[i][c]; A[i] = [x - cc * y for x, y in zip(A[i], A[r])]
        piv_cols.append(c); r += 1
        if r == m: break
    free = [c for c in range(n) if c not in piv_cols]
    basis = []
    for fcol in free:
        v = [Q(0)] * n; v[fcol] = Q(1)
        for i, pc in enumerate(piv_cols):
            v[pc] = -A[i][fcol]
        basis.append(v)
    return basis

def analyse(F, label):
    n = len(F)
    sym2 = list(itertools.combinations_with_replacement(range(n), 2))
    sym3 = list(itertools.combinations_with_replacement(range(n), 3))
    s3idx = {m: i for i, m in enumerate(sym3)}
    D = 2 * max(len(f) for f in F)
    imgs = []
    for (i, j) in sym2:
        p = pmul(F[i], F[j]); imgs.append(p + [0] * (D - len(p)))
    dimF = rank(F)
    dimF2 = rank(imgs)
    I2 = kernel(imgs, len(sym2))
    rows = []
    for a in range(n):
        for q in I2:
            v = [Q(0)] * len(sym3)
            for c, (i, j) in zip(q, sym2):
                if c:
                    v[s3idx[tuple(sorted((a, i, j)))]] += c
            rows.append(v)
    rk = rank(rows)
    print(f"{label}: dim F={dimF} dim F^2={dimF2} (3n-3={3*n-3}) dim I2={len(I2)} "
          f"rank V(x)I2->Sym3 = {rk}/{n*len(I2)} -> {'INJECTIVE (config-free)' if rk == n*len(I2) else 'NOT injective'}")
    return dimF2, rk, n * len(I2)

def node_space(conds, deg=8):
    """basis of {f in P_deg : conds} ; conds = list of linear functionals (lists over coefficients)."""
    B = [[1 if k == i else 0 for k in range(deg + 1)] for i in range(deg + 1)]
    # kernel of the map coeffs -> cond values
    M = [[c[i] for c in conds] for i in range(deg + 1)]
    return kernel(M, deg + 1)

def node(a, b, lam, deg=8):  # f(a) - lam f(b) = 0
    return [Q(a)**i - lam * Q(b)**i for i in range(deg + 1)]

def cusp(a, lam, deg=8):  # f'(a) - lam f(a) = 0
    return [(i * Q(a)**(i - 1) if i > 0 else 0) - lam * Q(a)**i for i in range(deg + 1)]

def random_sub(N, k, rng):
    out = []
    for _ in range(k):
        cs = [rng.randint(-9, 9) for _ in N]
        out.append([sum(c * v[t] for c, v in zip(cs, N)) for t in range(len(N[0]))])
    return out

if __name__ == "__main__":
    for seed in range(3):
        rng = random.Random(seed)
        N = node_space([node(3, -5, 7)])
        analyse(random_sub(N, 6, rng), f"one node, codim 2 in N, seed {seed}")
    rng = random.Random(10)
    analyse(random_sub(node_space([cusp(4, 9)]), 6, rng), "one cusp, codim 2 in N")
    rng = random.Random(11)
    analyse(random_sub(node_space([node(3, -5, 7), node(1, 2, 5)]), 6, rng), "two nodes, codim 1 in N (control)")
    rng = random.Random(12)
    P8 = [[1 if k == i else 0 for k in range(9)] for i in range(9)]
    analyse(random_sub(P8, 6, rng), "generic F codim 3 in P_8 (control)")
    # different node points, to make sure nothing special about (3,-5,7)
    rng = random.Random(13)
    analyse(random_sub(node_space([node(2, 11, -3)]), 6, rng), "one node (2,11,-3), codim 2")

if __name__ == "__main__":
    # control for the elementary reduction: max degree <= 2n-5 = 7 must always have a configuration
    for seed in range(2):
        rng = random.Random(100 + seed)
        P7 = [[1 if k == i else 0 for k in range(8)] for i in range(8)]
        analyse(random_sub(P7, 6, rng), f"generic F in P_7 (deg <= 2n-5), seed {seed} (expect NOT injective)")
