# Exact tests of Theorem B (Cases A and B) on rational curves with prescribed singular points.
# Curve: P^1 with local rings O_a = {u regular at a : Taylor coeffs of u at a vanish at gap positions}.
# L = f0 * O near the singular points, O(m) elsewhere; N = H^0(L) inside P_m.
from fractions import Fraction as Fr
import random

def pmul(p, q):
    r = [Fr(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] += a * b
    return r

def shift(p, a):  # p(T) -> coefficients of p(t + a)
    n = len(p); r = [Fr(0)] * n
    # Horner with (t + a)
    for c in reversed(p):
        # r = r*(t+a) + c
        new = [Fr(0)] * n
        for i in range(n):
            new[i] += r[i] * a
            if i + 1 < n:
                new[i + 1] += r[i]
        new[0] += c
        r = new
    return r

def series_div(num, den, order):  # power series num/den up to t^order, den[0] != 0
    num = num + [Fr(0)] * (order + 1); den = den + [Fr(0)] * (order + 1)
    out = []
    rem = num[:order + 1]
    for k in range(order + 1):
        c = rem[k] / den[0]; out.append(c)
        for j in range(k, order + 1):
            rem[j] -= c * den[j - k]
    return out

def rank(rows, ncols):
    M = [r[:] for r in rows]; rk = 0; col = 0
    while rk < len(M) and col < ncols:
        piv = next((i for i in range(rk, len(M)) if M[i][col] != 0), None)
        if piv is None:
            col += 1; continue
        M[rk], M[piv] = M[piv], M[rk]
        for i in range(len(M)):
            if i != rk and M[i][col] != 0:
                f = M[i][col] / M[rk][col]
                M[i] = [x - f * y for x, y in zip(M[i], M[rk])]
        rk += 1; col += 1
    return rk

def local_rows(m, f0, pts, offset, ncols, extra_zero_at=None):
    """rows imposing f in L at each point; f has coeffs in columns offset..offset+m.
    pts: list of (a, gaps). extra_zero_at: point a where additionally (f/f0)(a)=0 (m_x L)."""
    rows = []
    for a, gaps in pts:
        g2 = list(gaps) + ([0] if extra_zero_at == a else [])
        if not g2: continue
        order = max(g2)
        f0s = shift(f0, Fr(a))
        cols = []
        for j in range(m + 1):
            mono = [Fr(0)] * j + [Fr(1)]
            cols.append(series_div(shift(mono, Fr(a)), f0s, order))
        for e in g2:
            row = [Fr(0)] * ncols
            for j in range(m + 1):
                row[offset + j] = cols[j][e]
            rows.append(row)
    return rows

def dimN(m, f0, pts, mx=None):
    n = m + 1
    return n - rank(local_rows(m, f0, pts, 0, n, mx), n)

def dim_N_cap(m, f0, pts, p, q, mx=None):
    """dim {f in N : (p/q) f in N}; unknowns f (m+1) and r (m+1), r q = p f."""
    n = 2 * (m + 1)
    rows = local_rows(m, f0, pts, 0, n, mx) + local_rows(m, f0, pts, m + 1, n, mx)
    D = m + max(len(p), len(q))
    for k in range(D + 1):
        row = [Fr(0)] * n
        for j in range(m + 1):  # - p f
            if 0 <= k - j < len(p): row[j] -= p[k - j]
        for j in range(m + 1):  # + r q
            if 0 <= k - j < len(q): row[m + 1 + j] += q[k - j]
        rows.append(row)
    return n - rank(rows, n)

def P(*c): return [Fr(x) for x in c]

random.seed(1)
def rand_f0(deg, pts):
    while True:
        f0 = [Fr(random.randint(-5, 5)) for _ in range(deg + 1)]
        if all(sum(c * Fr(a) ** i for i, c in enumerate(f0)) != 0 for a, _ in pts):
            return f0

out = []
# ---------- Case B: <3,4,5> at 0 (delta 2, eta 1, type 2), A2 cusps at +-1; g = 4, m = 2g+1 = 9.
ptsB = [(0, [1, 2]), (1, [1]), (-1, [1])]
m = 9
for trial in range(4):
    f0 = P(1) if trial == 0 else rand_f0(random.randint(1, 4), ptsB)
    nN = dimN(m, f0, ptsB); nNp = dimN(m, f0, ptsB, mx=0)
    # X = H^0(omega_1) = span((1+T^2), T)/(T^2-1)^2 -> h = T/(1+T^2)
    dB = dim_N_cap(m, f0, ptsB, P(0, 1), P(1, 0, 1))
    dBp = dim_N_cap(m, f0, ptsB, P(0, 1), P(1, 0, 1), mx=0)
    # control: random degree-2 h
    hr = dim_N_cap(m, f0, ptsB, P(random.randint(-3, 3), 1, 2), P(3, random.randint(-3, 3), 1))
    out.append(f"CaseB f0={[str(c) for c in f0]}: dimN={nN} (g+2=6), dim H0(m_xL)={nNp} (g+1=5), "
               f"dim(N∩h^-1N)={dB}, inside m_xL={dBp}; random deg-2 h control={hr}")

# ---------- Case B, g = 5: <3,4,5> at 0, cusps at 1, -1, 2; g1 = 3, D of degree 1 (point T = 5, smooth).
ptsB5 = [(0, [1, 2]), (1, [1]), (-1, [1]), (2, [1])]
m = 11
# H^0(omega_1(-D)): g dT / W, W = (T-1)^2 (T+1)^2 (T-2)^2, deg g <= 4, residues 0 at 1,-1,2, g(5) = 0.
# compute the space of such g by linear algebra
W = pmul(pmul(P(1, -1), P(1, -1)), pmul(pmul(P(1, 1), P(1, 1)), pmul(P(-2, 1), P(-2, 1))))
W = pmul(pmul(P(-1, 1), P(-1, 1)), pmul(pmul(P(1, 1), P(1, 1)), pmul(P(-2, 1), P(-2, 1))))
def omega_space(degg, cusps, zeros):
    rows = []
    for a in cusps:
        # residue at a of g/W: coefficient t^1 of g(t+a) * (t^2 / W(t+a)) series
        Ws = shift(W, Fr(a)); assert Ws[0] == 0 and Ws[1] == 0
        u = series_div([Fr(1)], Ws[2:], 2)  # t^2/W
        row = []
        for j in range(degg + 1):
            mono = shift([Fr(0)] * j + [Fr(1)], Fr(a))
            s = pmul(mono, u)
            row.append(s[1] if len(s) > 1 else Fr(0))
        rows.append(row)
    for z in zeros:
        rows.append([Fr(z) ** j for j in range(degg + 1)])
    # kernel
    n = degg + 1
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
    free = [c for c in range(n) if c not in piv]
    basis = []
    for fcol in free:
        v = [Fr(0)] * n; v[fcol] = Fr(1)
        for i, pc in enumerate(piv): v[pc] = -M[i][fcol]
        basis.append(v)
    return basis
Xs = omega_space(4, [1, -1, 2], [])
Xd = omega_space(4, [1, -1, 2], [5])
out.append(f"CaseB g=5: h0(omega_1)={len(Xs)} (g1=3), h0(omega_1(-D))={len(Xd)} (>=2)")
x1, x2 = Xd[0], Xd[1]
for trial in range(3):
    f0 = P(1) if trial == 0 else rand_f0(random.randint(1, 4), ptsB5)
    d = dim_N_cap(m, f0, ptsB5, x2, x1)
    dp = dim_N_cap(m, f0, ptsB5, x2, x1, mx=0)
    out.append(f"CaseB g=5 f0={[str(c) for c in f0]}: dimN={dimN(m, f0, ptsB5)} (7), "
               f"dim(N∩h^-1N)={d}, inside m_xL={dp}")

# ---------- Case A: <4,5,6,7> at 0 (delta 3, eta 2, type 3), A2 cusp at 1; g = 4, g' = 1.
ptsA = [(0, [1, 2, 3]), (1, [1])]
m = 9
for trial in range(4):
    f0 = P(1) if trial == 0 else rand_f0(random.randint(1, 4), ptsA)
    # X = H^0(M), M = O(2) on C' (cusp at 1): span(1, (T-1)^2) -> h = (T-1)^2
    d = dim_N_cap(m, f0, ptsA, P(1, -2, 1), P(1))
    out.append(f"CaseA f0={[str(c) for c in f0]}: dimN={dimN(m, f0, ptsA)} (6), dim(N∩h^-1N)={d} (>= 1+Σeta = 3)")

# ---------- Case A with two non-Gorenstein points <3,4,5> at 0 and 2 (eta 1 each), cusp... g = 4 already
ptsA2 = [(0, [1, 2]), (2, [1, 2])]
m = 9
for trial in range(3):
    f0 = P(1) if trial == 0 else rand_f0(random.randint(1, 4), ptsA2)
    # C' = P^1, M = O(1): X = span(1, T) -> h = T
    d = dim_N_cap(m, f0, ptsA2, P(0, 1), P(1))
    out.append(f"CaseA(2 pts) f0={[str(c) for c in f0]}: dimN={dimN(m, f0, ptsA2)} (6), dim(N∩T^-1 N)={d} (>=3)")

open(__file__.replace('.py', '.out'), 'w').write('\n'.join(out) + '\n')
print('\n'.join(out))
