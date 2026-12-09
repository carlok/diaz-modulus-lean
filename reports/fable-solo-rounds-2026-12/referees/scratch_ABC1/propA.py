# Exact test of Proposition A (g = 5) with a zero scheme through a cusp, where I' = I'' = m_x at the cusp
# (not invertible).  C = P^1 with five A2 cusps a_1..a_5 (Gorenstein, g = 5).
# I = (t^2) at a_1 (Cartier, colength 2) times I_{p1 p2 p3}: colength 5 = 2g - 5.
# I'' = m_{a1} I_{p1} (colength 2 = g - 3), I' = (I : I'') = m_{a1} I_{p2 p3} (colength 3 = g - 2).
# L = omega^2 I.  Claim: h0(omega I') >= 2, h0(omega I'') >= 3, and N = H0(L) has dim(N ∩ h^-1 N) >= 3
# for h = ratio of two sections of omega I'.
from fractions import Fraction as Fr
import random, sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from caseAB import pmul, shift, series_div, rank, P

def ppow(p, k):
    r = [Fr(1)]
    for _ in range(k): r = pmul(r, p)
    return r
def lin(a): return [Fr(-a), Fr(1)]
def evalp(p, x): return sum(c * Fr(x) ** i for i, c in enumerate(p))

def kernel(rows, n):
    M = [r[:] for r in rows]; piv = []; rk = 0
    for col in range(n):
        p_ = next((i for i in range(rk, len(M)) if M[i][col] != 0), None)
        if p_ is None: continue
        M[rk], M[p_] = M[p_], M[rk]
        M[rk] = [x / M[rk][col] for x in M[rk]]
        for i in range(len(M)):
            if i != rk and M[i][col] != 0:
                f = M[i][col]; M[i] = [x - f * y for x, y in zip(M[i], M[rk])]
        piv.append(col); rk += 1
    basis = []
    for fc in [c for c in range(n) if c not in piv]:
        v = [Fr(0)] * n; v[fc] = Fr(1)
        for i, pc in enumerate(piv): v[pc] = -M[i][fc]
        basis.append(v)
    return basis

def run(cusps, pts):
    a1 = cusps[0]
    W = [Fr(1)]
    for a in cusps: W = pmul(W, ppow(lin(a), 2))
    # omega = {g/W : deg g <= 8, res_a(g/W) = 0}; extra: double root at a1, zeros at given points
    def omega_sub(zeros, mx):
        n = 9; rows = []
        for a in cusps:
            others = [Fr(1)]
            for b in cusps:
                if b != a: others = pmul(others, ppow(lin(b), 2))
            u = series_div([Fr(1)], shift(others, Fr(a)), 2)  # t^2 / W at a
            row = []
            for j in range(n):
                s = pmul(shift([Fr(0)] * j + [Fr(1)], Fr(a)), u)
                row.append(s[1])
            rows.append(row)
        if mx:
            rows.append([Fr(a1) ** j for j in range(n)])
            rows.append([j * Fr(a1) ** (j - 1) if j else Fr(0) for j in range(n)])
        for z in zeros: rows.append([Fr(z) ** j for j in range(n)])
        return kernel(rows, n)
    h0w = len(omega_sub([], False))
    Xs = omega_sub(pts[1:], True)   # omega I'
    Zs = omega_sub(pts[:1], True)   # omega I''
    # N = H0(omega^2 I): phi = F (T-a1)^2 prod(T-p) / W^2, F in P_11, local generator conditions at cusps
    m = 11
    Pp = [Fr(1)]
    for p in pts: Pp = pmul(Pp, lin(p))
    def rows_for(offset, ncols):
        rows = []
        for a in cusps:
            # phi in (T-a)^-4 O_a (a != a1) or (T-a1)^-2 O_a1; write phi = F * G_a with G_a = series
            G_num = pmul(ppow(lin(a1), 2), Pp)
            G_den = [Fr(1)]
            for b in cusps:
                G_den = pmul(G_den, ppow(lin(b), 4 if b != a else 0))
            # phi * (T-a)^k with k = 4 (a != a1) or 2 (a = a1): F * G_num * (T-a)^k / (W^2) -> W^2 = (T-a)^4 * G_den
            k = 2 if a == a1 else 4
            num = pmul(G_num, ppow(lin(a), k))
            # divide num by (T-a)^4 symbolically: num/( (T-a)^4 G_den )
            ns = shift(num, Fr(a)); assert all(c == 0 for c in ns[:4])
            ns = ns[4:]
            ds = shift(G_den, Fr(a))
            u = series_div(ns, ds, 1)
            row = [Fr(0)] * ncols
            for j in range(m + 1):
                s = pmul(shift([Fr(0)] * j + [Fr(1)], Fr(a)), u)
                row[offset + j] = s[1]
            rows.append(row)
        return rows
    dimN = (m + 1) - rank(rows_for(0, m + 1), m + 1)
    x1, x2 = Xs[0], Xs[1]
    n = 2 * (m + 1)
    rows = rows_for(0, n) + rows_for(m + 1, n)
    D = m + 9
    for k in range(D + 1):
        row = [Fr(0)] * n
        for j in range(m + 1):
            if 0 <= k - j < len(x2): row[j] -= x2[k - j]
            if 0 <= k - j < len(x1): row[m + 1 + j] += x1[k - j]
        rows.append(row)
    d = n - rank(rows, n)
    return h0w, len(Xs), len(Zs), dimN, d

random.seed(7)
out = []
configs = [([0, 1, -1, 2, 3], [5, -2, 4])]
for _ in range(3):
    s = random.sample(range(-9, 10), 8)
    configs.append((s[:5], s[5:]))
for cusps, pts in configs:
    h0w, hX, hZ, dN, d = run(cusps, pts)
    out.append(f"cusps={cusps} pts={pts}: h0(omega)={h0w} (5), h0(omega I')={hX} (>=2), h0(omega I'')={hZ} (>=3), "
               f"dim N={dN} (7), dim(N ∩ h^-1 N)={d} (>=3)")
open(__file__.replace('.py', '.out'), 'w').write('\n'.join(out) + '\n')
print('\n'.join(out))
