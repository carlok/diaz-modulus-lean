"""Global tests on rational curves (normalisation P^1) with prescribed singular points.
A sheaf = {point_key: Mod} (local module at every special point, coordinate s = T - p per branch)
plus d = allowed pole order at infinity.  Sections are f = num(T)/prod (T-p)^a_p."""
import random, sys
from math import comb
from lib import *

rng = random.Random(77)
inv = lambda a: pow(a % P, P - 2, P)


def ser_shift_poly(coeffs, p, n):
    """g(p+s) truncated to n terms; coeffs low->high"""
    out = [0] * n
    for j, c in enumerate(coeffs):
        if c == 0:
            continue
        # (p+s)^j
        for k in range(0, min(j, n - 1) + 1):
            out[k] = (out[k] + c * comb(j, k) * pow(p, j - k, P)) % P
    return out


def ser_inv_pow(c, a, n):
    """(c+s)^(-a) truncated"""
    ci = inv(c)
    base = pow(ci, a, P)
    return [base * ((-1) ** k * comb(a + k - 1, k)) % P * pow(ci, k, P) % P for k in range(n)]


def ser_mul(u, v, n):
    out = [0] * n
    for i, a in enumerate(u[:n]):
        if a:
            for j, b in enumerate(v[:n - i]):
                out[i + j] = (out[i + j] + a * b) % P
    return out


class Curve:
    def __init__(self, sings):
        # sings: list of (key, [branch points], O Mod)
        self.sings = sings


def all_branch_points(sheaf_pts):
    pts = []
    for key, (brs, M) in sheaf_pts.items():
        pts += brs
    return pts


def expand(num, den, brs):
    """window vector (r = len(brs)) of num/prod(T-q)^den[q] expanded at each branch point"""
    r = len(brs)
    v = [0] * (r * W)
    for b, p in enumerate(brs):
        a = den.get(p, 0)
        n = HI + a + 2
        s = ser_shift_poly(num, p, n)
        for q, aq in den.items():
            if q == p or aq == 0:
                continue
            s = ser_mul(s, ser_inv_pow(p - q, aq, n), n)
        for k in range(n):
            e = k - a
            if e >= HI:
                break
            if s[k] == 0:
                continue
            if e < LO:
                raise ValueError("pole too deep")
            v[idx(b, e)] = s[k]
    return v


def H0(sheaf, d):
    """sheaf: {key: (branches, Mod)}; returns list of sections (num, den)"""
    den = {}
    for key, (brs, M) in sheaf.items():
        vm = M.vmin()
        for p, e in zip(brs, vm):
            if e < 0:
                den[p] = -e
    D = d + sum(den.values())
    if D < 0:
        return []
    nunk = D + 1
    cols = []
    for j in range(nunk):
        num = [0] * j + [1]
        col = []
        for key, (brs, M) in sheaf.items():
            v = expand(num, den, brs)
            col += reduce_mod(M, v)
        cols.append(col)
    eqs = [[cols[j][i] for j in range(nunk)] for i in range(len(cols[0]))] if cols and cols[0] else []
    sols = nullspace(eqs, nunk) if eqs else [[1 if i == j else 0 for i in range(nunk)] for j in range(nunk)]
    return [(s, dict(den)) for s in sols]


def reduce_mod(M, v):
    v = v[:]
    for row, p in zip(M.B, M.piv):
        if v[p] != 0:
            c = v[p]
            v = [(a - c * b) % P for a, b in zip(v, row)]
    return [v[j] for j in range(M.n) if j not in M.piv]


def deg_num(num):
    d = -1
    for i, c in enumerate(num):
        if c % P:
            d = i
    return d


def in_sheaf(sec, sheaf, d):
    num, den = sec
    if deg_num(num) == -1:
        return True
    if deg_num(num) - sum(den.values()) > d:
        return False
    allpts = set(all_branch_points(sheaf))
    for q, a in den.items():
        if a > 0 and q not in allpts:
            # pole at a point where sheaf is O: check numerator vanishing
            s = ser_shift_poly(num, q, a)
            if any(s):
                return False
    for key, (brs, M) in sheaf.items():
        if not M.contains_vec(expand(num, den, brs)):
            return False
    return True


def smul(s1, s2):
    n1, d1 = s1
    n2, d2 = s2
    num = [0] * (len(n1) + len(n2))
    for i, a in enumerate(n1):
        if a:
            for j, b in enumerate(n2):
                num[i + j] = (num[i + j] + a * b) % P
    den = dict(d1)
    for q, a in d2.items():
        den[q] = den.get(q, 0) + a
    return (num, den)


def lin(secs, coefs):
    """linear combination of sections with possibly different denominators -> common den"""
    den = {}
    for _, dd in secs:
        for q, a in dd.items():
            den[q] = max(den.get(q, 0), a)
    tot = [0]
    for (num, dd), c in zip(secs, coefs):
        extra = [1]
        for q, a in den.items():
            for _ in range(a - dd.get(q, 0)):
                extra = [((extra[i - 1] if i > 0 else 0) - q * (extra[i] if i < len(extra) else 0)) % P for i in range(len(extra) + 1)]
        nm = smul((num, {}), (extra, {}))[0]
        if len(nm) > len(tot):
            tot += [0] * (len(nm) - len(tot))
        for i, a in enumerate(nm):
            tot[i] = (tot[i] + c * a) % P
    return (tot, den)


def rank_of_sections(secs, brs_probe=(123457, 98765, 4242, 31337, 777, 999331, 55555, 1212121, 8, 9)):
    """rank by evaluating at many random points"""
    pts = [rng.randint(10 ** 5, 10 ** 9) for _ in range(len(secs) + 5)]
    rows = []
    for (num, den) in secs:
        row = []
        for x in pts:
            val = sum(c * pow(x, i, P) for i, c in enumerate(num)) % P
            dv = 1
            for q, a in den.items():
                dv = dv * pow(x - q, a, P) % P
            row.append(val * inv(dv) % P)
        rows.append(row)
    R, _ = rref(rows, len(pts))
    return len(R)


def series_vec(r, b, coeffs, shift=0):
    v = [0] * (r * W)
    for e, c in enumerate(coeffs):
        if LO <= e + shift < HI:
            v[idx(b, e + shift)] = c % P
    return v


def poly_twist(f0, brs, Mloc):
    """f0 * Mloc where f0 polynomial (low->high), expanded at branches"""
    r = len(brs)
    u = [0] * (r * W)
    for b, p in enumerate(brs):
        s = ser_shift_poly(f0, p, HI)
        for e in range(HI):
            u[idx(b, e)] = s[e]
    return scal(u, Mloc)


def smooth_pt_module(k):
    """s^k k[[s]] at a smooth point"""
    return Mod(1, tailrows(1, k))


def check_config(N_sheaf, m, X, Z, label):
    ok = all(in_sheaf(smul(x, z), N_sheaf, m) for x in X for z in Z)
    rX, rZ = rank_of_sections(X), rank_of_sections(Z)
    print(f"  [{label}] dim X = {rX}, dim Z = {rZ}, all XZ in N: {ok}", flush=True)
    return ok and rX == 2 and rZ == 3


def local_invariants(O):
    Ot = normalisation(O.r)
    m = maxideal(O)
    delta = length(Ot, O)
    C = colon(O, Ot)
    eta = 2 * delta - length(Ot, C)
    w = dualizing(O)
    t = length(w, prod(m, w))
    return dict(Ot=Ot, m=m, delta=delta, C=C, eta=eta, w=w, t=t)


def semigroup(gens):
    return ring_from_semigroup(gens)[0]


def triple(brs):
    r = 3
    gens = []
    for j in range(3):
        v = [0] * (r * W)
        v[idx(j, 1)] = 1
        gens.append(v)
    return ring_from_generators(r, gens, HI)


def random_f0(m, avoid):
    while True:
        f0 = [rng.randint(1, P - 1) for _ in range(m + 1)]
        if all(ser_shift_poly(f0, p, 1)[0] != 0 for p in avoid):
            return f0


def setup(sings, m):
    """sings: list of (key, brs, O). returns dict with omega, L sheaves, genus"""
    inv_ = {key: local_invariants(O) for key, brs, O in sings}
    g = sum(v['delta'] for v in inv_.values())
    allb = [p for _, brs, _ in sings for p in brs]
    f0 = random_f0(m, allb)
    L = {key: (brs, poly_twist(f0, brs, O)) for key, brs, O in sings}
    omega = {key: (brs, inv_[key]['w']) for key, brs, O in sings}
    return inv_, g, L, omega, f0


def caseA(name, sings, gprime_extra=None):
    print(f"== Case A test: {name}", flush=True)
    inv_ = {key: local_invariants(O) for key, brs, O in sings}
    g = sum(v['delta'] for v in inv_.values())
    m = 2 * g + 1
    _, _, L, omega, f0 = setup(sings, m)
    N = H0(L, m)
    print(f"  g = {g}, eta's = {[(k, v['eta'], v['t']) for k, v in inv_.items()]}, h0(L) = {len(N)} (expect {g + 2}), h0(omega) = {len(H0(omega, -2))} (expect {g})", flush=True)
    nonG = [k for k, v in inv_.items() if v['eta'] > 0]
    gp = g - sum(inv_[k]['delta'] for k in nonG)
    CL = {}
    Mmod = {}
    for key, brs, O in sings:
        if key in nonG:
            CL[key] = (brs, prod(inv_[key]['C'], L[key][1]))
            Mmod[key] = (brs, inv_[key]['Ot'])
        else:
            CL[key] = L[key]
            Mmod[key] = (brs, O)
    H_CL = H0(CL, m)
    chi_pred = g + 2 - sum(inv_[k]['delta'] - inv_[k]['eta'] for k in nonG)
    print(f"  g' = {gp}, h0(CL) = {len(H_CL)} (chi = {chi_pred})", flush=True)
    HM = H0(Mmod, gp + 1)
    # Z = H0(CL (x) M^-1): M = O_{C'}((g'+1) inf) so same modules, d = m - g' - 1
    Zs = H0(CL, m - gp - 1)
    print(f"  h0(M) = {len(HM)} (>=2), h0(CL M^-1) = {len(Zs)} (>= 1+sum eta = {1 + sum(inv_[k]['eta'] for k in nonG)})", flush=True)
    return check_config(L, m, HM[:2], Zs[:3], name)


def caseB(name, sings, Dpts):
    print(f"== Case B test: {name}", flush=True)
    inv_ = {key: local_invariants(O) for key, brs, O in sings}
    g = sum(v['delta'] for v in inv_.values())
    m = 2 * g + 1
    _, _, L, omega, f0 = setup(sings, m)
    N = H0(L, m)
    nonG = [k for k, v in inv_.items() if v['eta'] > 0]
    assert len(nonG) == 1 and inv_[nonG[0]]['eta'] == 1
    x = nonG[0]
    print(f"  g = {g}, (eta,t) at x = {(inv_[x]['eta'], inv_[x]['t'])}, h0(L) = {len(N)} (expect {g + 2})", flush=True)
    g1 = g - 2
    assert len(Dpts) == g1 - 2
    mx = inv_[x]['m']
    w1 = {}
    mL = {}
    Nn = {}
    for key, brs, O in sings:
        if key == x:
            w1[key] = (brs, prod(mx, inv_[key]['w']))
            mL[key] = (brs, prod(mx, L[key][1]))
        else:
            w1[key] = omega[key]
            mL[key] = L[key]
        Nn[key] = (brs, colon(mL[key][1], w1[key][1]))
    # local checks at x
    B = colon(O_of(sings, x), mx)
    Nx = Nn[x][1]
    print(f"  at x: N_x invertible over B: {prod(Nx, colon(B, Nx)) == B};  N_x * w1_x == mL_x: {prod(Nx, w1[x][1]) == mL[x][1]}", flush=True)
    print(f"  h0(w1) = {len(H0(w1, -2))} (g1 = {g1}), h0(m_x L) = {len(H0(mL, m))} (chi = {g + 1})", flush=True)
    w1D = dict(w1)
    ND = dict(Nn)
    for i, q in enumerate(Dpts):
        w1D[('D', i)] = ([q], smooth_pt_module(1))
        ND[('D', i)] = ([q], smooth_pt_module(-1))
    Xs = H0(w1D, -2)
    # deg N = 4 at infinity bookkeeping: N = Hom(w1, mL) has d = m + 2
    Zs = H0(ND, m + 2)
    print(f"  h0(w1(-D)) = {len(Xs)} (>=2), h0(N(D)) = {len(Zs)} (>=3)", flush=True)
    # degree of N via chi: h0(N(D)) - h1 ... report h0(N(D - more)) to see degree
    return check_config(L, m, Xs[:2], Zs[:3], name)


def O_of(sings, key):
    for k, brs, O in sings:
        if k == key:
            return O


def propA(name, sings, Ispec, I2spec):
    """Gorenstein; L := omega^2 I with I given locally {key: generator vector}; I'' given {key: list of extra gens}"""
    print(f"== Prop A test: {name}", flush=True)
    inv_ = {key: local_invariants(O) for key, brs, O in sings}
    g = sum(v['delta'] for v in inv_.values())
    m = 2 * g + 1
    assert all(v['eta'] == 0 for v in inv_.values())
    Imod, I2, I1, L, wI1, wI2 = {}, {}, {}, {}, {}, {}
    colI = colI2 = colI1 = 0
    for key, brs, O in sings:
        w = inv_[key]['w']
        if key in Ispec:
            I = scal(Ispec[key], O)
            J2 = Mod(O.r, I.B + [mulvec(O.r, a, b) for a in I2spec[key] for b in O.B])
            J1 = colon(I, J2)
        else:
            I = J2 = J1 = O
        colI += length(O, I); colI2 += length(O, J2); colI1 += length(O, J1)
        assert O.contains(J1) and J2.contains(I) and I.contains(prod(J1, J2))
        L[key] = (brs, prod(prod(w, w), I))
        wI1[key] = (brs, prod(w, J1))
        wI2[key] = (brs, prod(w, J2))
    print(f"  g = {g}, colength I = {colI} (2g-5 = {2 * g - 5}), I'' = {colI2} (g-3 = {g - 3}), I' = {colI1} (claim g-2 = {g - 2})", flush=True)
    N = H0(L, -4)
    print(f"  h0(L) = {len(N)} (expect {g + 2}); degree of L = 2(2g-2) - colI = {2 * (2 * g - 2) - colI}", flush=True)
    Xs = H0(wI1, -2)
    Zs = H0(wI2, -2)
    print(f"  h0(omega I') = {len(Xs)} (>=2), h0(omega I'') = {len(Zs)} (>=3)", flush=True)
    return check_config(L, -4, Xs[:2], Zs[:3], name)


if __name__ == "__main__":
    S345, S457, S456, S23, S25, S27 = map(semigroup, [(3, 4, 5), (4, 5, 7), (4, 5, 6), (2, 3), (2, 5), (2, 7)])
    T3 = triple(None)
    res = {}
    res['A1'] = caseA("<3,4,5>@0 + spatial triple pt@{1,2,-1}, g=4", [('x', [0], S345), ('y', [1, 2, P - 1], T3)])
    res['A2'] = caseA("<3,4,5>@0 + <3,4,5>@1 + cusp@2, g=5 (g'=1)", [('x', [0], S345), ('y', [1], S345), ('z', [2], S23)])
    res['A3'] = caseA("<4,5,6,7>-type single point eta=2? use <4,5,6,7>@0 + cusp@1, g=4", [('x', [0], semigroup((4, 5, 6, 7))), ('z', [1], S23)])
    res['B1'] = caseB("<4,5,7>@0, g=4", [('x', [0], S457)], [])
    res['B2'] = caseB("<4,5,7>@0 + cusp@1, g=5, D=pt 5", [('x', [0], S457), ('z', [1], S23)], [5])
    res['B3'] = caseB("triple pt@{1,2,-1} + <2,5>@3, g=4", [('x', [1, 2, P - 1], T3), ('z', [3], S25)], [])
    res['B4'] = caseB("triple pt@{1,2,-1} + <2,7>@3, g=5, D=pt 7", [('x', [1, 2, P - 1], T3), ('z', [3], S27)], [7])
    res['B5'] = caseB("<3,4,5>@0 + <2,5>@1 + cusp@2, g=5, D = pt 4", [('x', [0], S345), ('y', [1], S25), ('z', [2], S23)], [4])
    # Prop A: I supported at the singular point
    f5 = series_vec(1, 0, [0, 0, 0, 0, 0, 1, 3, 0, 2, 7, 1])  # t^5 + 3t^6 + 2t^8 + ... must lie in O
    O456 = S456
    if not O456.contains_vec(f5):
        f5 = series_vec(1, 0, [0, 0, 0, 0, 0, 1, 3, 0, 2, 7])
    a = series_vec(1, 0, [0, 0, 0, 0, 1, 0, 5])  # t^4 + 5 t^6
    res['P1'] = propA("<4,5,6>@0 + cusp@1, g=5, I at the <4,5,6> point", [('x', [0], O456), ('z', [1], S23)],
                      {'x': f5}, {"x": [f5, a, series_vec(1, 0, [0]*7 + [1, 0, 2])]})
    print("RESULTS:", res, flush=True)
