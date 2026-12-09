"""Test F1-F3 and the Case B local claims on explicit singularities."""
import random, sys
from fractions import Fraction as Fr
from lib import *

rng = random.Random(20261209)


def vec(r, terms):
    v = [Fr(0)] * (r * W)
    for (b, e, c) in terms:
        v[idx(b, e)] = (v[idx(b, e)] + c) % P
    return v


def lines(dirs):
    """union of lines through 0 in A^n with given direction vectors"""
    r = len(dirs)
    nvar = len(dirs[0])
    gens = [vec(r, [(b, 1, dirs[b][j]) for b in range(r)]) for j in range(nvar)]
    return ring_from_generators(r, gens, HI)


def analyse(name, O):
    r = O.r
    c0 = O.cond()
    Ot = normalisation(r)
    m = maxideal(O)
    delta = length(Ot, O)
    C = colon(O, Ot)
    eta = 2 * delta - length(Ot, C)
    w = dualizing(O)
    mw = prod(m, w)
    t = length(w, mw)
    res = dict(name=name, r=r, cond=c0, delta=delta, eta=eta, t=t)
    # generic z in omega with Otilde z = Otilde omega
    vmw = w.vmin()
    for _ in range(5):
        z = random_elem(w, rng)
        if vval(z) == vmw:
            break
    assert vval(z) == vmw
    zO = scal(z, O)
    zOt = scal(z, Ot)
    zm = scal(z, m)
    ok_J = w.contains(zO) and zOt.contains(w)
    lenJO = length(w, zO)
    res['O<J<Ot'] = ok_J
    res['len(J/O)==eta'] = (lenJO == eta)
    lmJm = length(mw, zm)
    res['F1 t==eta+1-len(mJ/m)'] = (t == eta + 1 - lmJm)
    res['len(mJ/m)'] = lmJm
    # (J:Ot) = C  <=>  (omega : Ot) = z C
    res['(J:Ot)==C'] = (colon(w, Ot) == scal(z, C))
    res['(J:J)==O'] = (colon(w, w) == O)
    # F2
    B1 = colon(O, m)
    B2 = colon(m, m)
    res['F2 (O:m)==(m:m)'] = (B1 == B2)
    res['F2 len(B/O)==t'] = (length(B1, O) == t)
    res['F2 B ring'] = (prod(B1, B1) == B1)
    res['F2 Bm==m'] = (prod(B1, m) == m)
    # F3
    wB = colon(w, B1)
    res['F3 (w:B)==mw'] = (wB == mw)
    res['(w:B) canonical for B: ((wB:wB)==B)'] = (colon(wB, wB) == B1)
    if eta == 1:
        res['caseB mw==zm'] = (mw == zm)
        Nn = colon(m, mw)
        inv = colon(B1, Nn)
        res['caseB N invertible over B'] = (prod(Nn, inv) == B1)
        res['caseB N*w1 == m'] = (prod(Nn, mw) == m)
        res['caseB delta(B)==delta-2'] = (length(Ot, B1) == delta - 2)
    return res


cases = []
for gens in [(3, 4, 5), (4, 5, 7), (3, 5, 7), (4, 5, 6, 7), (5, 6, 7, 8, 9), (4, 5, 11),
             (5, 7, 9), (4, 7, 9), (5, 6, 7), (5, 6, 8, 9), (6, 7, 8, 9, 10), (3, 4), (4, 5, 6), (2, 5), (3, 7, 8)]:
    O, S = ring_from_semigroup(gens)
    cases.append((f"<{','.join(map(str, gens))}>", O))
# non-monomial unibranch rings
cases.append(("k[[t^3+t^4, t^5]]", ring_from_generators(1, [vec(1, [(0, 3, 1), (0, 4, 1)]), vec(1, [(0, 5, 1)])], HI)))
cases.append(("k[[t^4+t^6, t^5, t^7+t^9]]", ring_from_generators(1, [vec(1, [(0, 4, 1), (0, 6, 1)]), vec(1, [(0, 5, 1)]), vec(1, [(0, 7, 1), (0, 9, 1)])], HI)))
cases.append(("k[[t^4, t^5+t^6, t^7]]", ring_from_generators(1, [vec(1, [(0, 4, 1)]), vec(1, [(0, 5, 1), (0, 6, 1)]), vec(1, [(0, 7, 1)])], HI)))
cases.append(("k[[t^4, t^6+t^7, t^9]] ", ring_from_generators(1, [vec(1, [(0, 4, 1)]), vec(1, [(0, 6, 1), (0, 7, 1)]), vec(1, [(0, 9, 1)])], HI)))
# multibranch
cases.append(("spatial triple point (3 axes A^3)", lines([(1, 0, 0), (0, 1, 0), (0, 0, 1)])))
cases.append(("4 axes in A^4", lines([(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)])))
cases.append(("4 general lines in A^3", lines([(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 2, 3)])))
cases.append(("5 general lines in A^3", lines([(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 2, 3), (1, -1, 5)])))
cases.append(("3 general lines in A^2 (D4)", lines([(1, 0), (0, 1), (1, 1)])))
cases.append(("cusp u line in A^3", ring_from_generators(2, [vec(2, [(0, 2, 1)]), vec(2, [(0, 3, 1)]), vec(2, [(1, 1, 1)])], HI)))
cases.append(("<3,4,5> u line in A^4", ring_from_generators(2, [vec(2, [(0, 3, 1)]), vec(2, [(0, 4, 1)]), vec(2, [(0, 5, 1)]), vec(2, [(1, 1, 1)])], HI)))
cases.append(("two cusps glued transversally A^4", ring_from_generators(2, [vec(2, [(0, 2, 1)]), vec(2, [(0, 3, 1)]), vec(2, [(1, 2, 1)]), vec(2, [(1, 3, 1)])], HI)))
cases.append(("tacnode-like (s,s+s^2),(s^3,0)", ring_from_generators(2, [vec(2, [(0, 1, 1), (1, 1, 1), (1, 2, 1)]), vec(2, [(0, 3, 1)])], HI)))

only = sys.argv[1:] if len(sys.argv) > 1 else None
bad = 0
for name, O in cases:
    res = analyse(name, O)
    flags = {k: v for k, v in res.items() if isinstance(v, bool)}
    fails = [k for k, v in flags.items() if not v]
    bad += len(fails)
    print(flush=True, end="")
    print(f"{name:40s} r={res['r']} cond={res['cond']} delta={res['delta']} eta={res['eta']} t={res['t']} len(mJ/m)={res['len(mJ/m)']}  checks={len(flags)} FAIL={fails}")
print("total failures:", bad)
