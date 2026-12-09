# Brute-force search for configurations X (dim 2, X in P_r) , Z (dim 3) with XZ in F.
import itertools
import lin

def perp(F, m):
    return lin.nullspace([lin.vec(f, m + 1) for f in F], m + 1)

def pencils(r):
    """all 2-dim subspaces of F_p^{r+1}, as pairs of RREF rows"""
    p = lin.P
    n = r + 1
    for a in range(n):
        for b in range(a + 1, n):
            # row1: pivot a, free entries at positions >a except b ; row2: pivot b, free >b
            free1 = [j for j in range(a + 1, n) if j != b]
            free2 = list(range(b + 1, n))
            for v1 in itertools.product(range(p), repeat=len(free1)):
                r1 = [0] * n
                r1[a] = 1
                for j, x in zip(free1, v1):
                    r1[j] = x
                for v2 in itertools.product(range(p), repeat=len(free2)):
                    r2 = [0] * n
                    r2[b] = 1
                    for j, x in zip(free2, v2):
                        r2[j] = x
                    yield r1, r2

def zdim(Fp, m, r, x1, x2):
    p = lin.P
    nz = m - r + 1
    rows = []
    for x in (x1, x2):
        for row in Fp:
            rows.append([sum(x[i] * row[i + j] for i in range(r + 1)) % p for j in range(nz)])
    return nz - lin.rank(rows)

def find_config(F, m, rmax=3):
    Fp = perp(F, m)
    for r in range(1, rmax + 1):
        if m - r + 1 < 3:
            break
        for x1, x2 in pencils(r):
            if zdim(Fp, m, r, x1, x2) >= 3:
                return r, x1, x2
    return None
