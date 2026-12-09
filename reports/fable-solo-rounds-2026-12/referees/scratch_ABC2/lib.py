"""Exact (Fraction) linear algebra for fractional ideals of reduced one-dimensional
local rings with r branches, inside prod_i k((s_i)), truncated to a window [LO, HI).
A module M is stored as a row-reduced basis of (M + tail)/tail, tail = prod s^HI k[[s]];
invariant: every module considered contains the tail and lies in s^LO.
Also: global sections on rational curves (normalisation P^1)."""
P = 2147483647  # exact arithmetic in F_P (char P >> all lengths involved)
def Fr(x):
    return x % P
import random

LO, HI = -16, 30
W = HI - LO


def idx(b, e):
    return b * W + (e - LO)


def rref(rows, ncols):
    rows = [list(r) for r in rows]
    piv = []
    out = []
    for r in rows:
        r = r[:]
        for (pc, pr) in zip(piv, out):
            if r[pc] != 0:
                c = r[pc]
                r = [(a - c * b) % P for a, b in zip(r, pr)]
        nz = next((j for j in range(ncols) if r[j] != 0), None)
        if nz is None:
            continue
        c = r[nz]
        ci = pow(c, P - 2, P)
        r = [a * ci % P for a in r]
        # reduce existing
        for k in range(len(out)):
            if out[k][nz] != 0:
                cc = out[k][nz]
                out[k] = [(a - cc * b) % P for a, b in zip(out[k], r)]
        out.append(r)
        piv.append(nz)
    return out, piv


def nullspace(eqs, n):
    """solutions x (length n) of eqs (list of rows length n) . x = 0"""
    R, piv = rref(eqs, n)
    free = [j for j in range(n) if j not in piv]
    sols = []
    for f in free:
        x = [Fr(0)] * n
        x[f] = Fr(1)
        for row, p in zip(R, piv):
            x[p] = (-row[f]) % P
        sols.append(x)
    return sols


class Mod:
    def __init__(self, r, rows):
        self.r = r
        self.n = r * W
        self.B, self.piv = rref(rows, self.n)

    def dim(self):
        return len(self.B)

    def contains_vec(self, v):
        v = v[:]
        for row, p in zip(self.B, self.piv):
            if v[p] != 0:
                c = v[p]
                v = [(a - c * b) % P for a, b in zip(v, row)]
        return all(a == 0 for a in v)

    def contains(self, other):
        return all(self.contains_vec(v) for v in other.B)

    def __eq__(self, other):
        return self.dim() == other.dim() and self.contains(other)

    def vmin(self):
        out = []
        for b in range(self.r):
            m = HI
            for row in self.B:
                for e in range(LO, HI):
                    if row[idx(b, e)] != 0:
                        m = min(m, e)
                        break
            out.append(m)
        return out

    def cond(self):
        """per-branch-uniform conductor exponent: least c with s^c (all branches) inside"""
        c = HI
        while c > LO:
            ok = all(self.contains_vec(unit(self.r, b, c - 1)) for b in range(self.r))
            if not ok:
                break
            c -= 1
        return c


def unit(r, b, e):
    v = [Fr(0)] * (r * W)
    v[idx(b, e)] = Fr(1)
    return v


def tailrows(r, c):
    return [unit(r, b, e) for b in range(r) for e in range(max(c, LO), HI)]


def mulvec(r, u, v, strict=True):
    """product of two window vectors, truncated at HI; below LO must vanish"""
    w = [Fr(0)] * (r * W)
    for b in range(r):
        uu = [(e, u[idx(b, e)]) for e in range(LO, HI) if u[idx(b, e)] != 0]
        vv = [(e, v[idx(b, e)]) for e in range(LO, HI) if v[idx(b, e)] != 0]
        for e1, a in uu:
            for e2, c in vv:
                e = e1 + e2
                if e >= HI:
                    continue
                if e < LO:
                    raise ValueError("below window")
                w[idx(b, e)] = (w[idx(b, e)] + a * c) % P
    return w


def prod(M1, M2):
    rows = [mulvec(M1.r, a, b) for a in M1.B for b in M2.B]
    return Mod(M1.r, rows + tailrows(M1.r, HI))


def add(M1, M2):
    return Mod(M1.r, M1.B + M2.B)


def scal(u, M):
    return Mod(M.r, [mulvec(M.r, u, b) for b in M.B] + tailrows(M.r, M.cond() + min(vval(u))))


def vval(u, r=None):
    n = len(u) // W
    out = []
    for b in range(n):
        m = HI
        for e in range(LO, HI):
            if u[idx(b, e)] != 0:
                m = e
                break
        out.append(m)
    return out


def colon(A, M):
    """(A : M) = {u : u M subset A}, u searched in window [LO+off, HI)"""
    r = A.r
    n = r * W
    # unknown u restricted to exponents >= LO - min(vmin(M)) so u*m stays >= LO
    vm = min(M.vmin())
    lo_u = max(LO, LO - vm)
    unknowns = [(b, e) for b in range(r) for e in range(lo_u, HI)]
    # quotient map: reduce vector modulo A, take coords at non-pivot positions
    nonpiv = [j for j in range(n) if j not in A.piv]

    def red(v):
        v = v[:]
        for row, p in zip(A.B, A.piv):
            if v[p] != 0:
                c = v[p]
                v = [(a - c * b) % P for a, b in zip(v, row)]
        return [v[j] for j in nonpiv]

    cols = []
    for (b, e) in unknowns:
        uvec = unit(r, b, e)
        col = []
        for m in M.B:
            col += red(mulvec(r, uvec, m))
        cols.append(col)
    neq = len(cols[0]) if cols else 0
    eqs = [[cols[j][i] for j in range(len(unknowns))] for i in range(neq)]
    sols = nullspace(eqs, len(unknowns))
    rows = []
    for s in sols:
        v = [Fr(0)] * n
        for (b, e), c in zip(unknowns, s):
            v[idx(b, e)] = c
        rows.append(v)
    return Mod(r, rows)


def length(Mbig, Msmall):
    assert Mbig.contains(Msmall), "not a submodule"
    return Mbig.dim() - Msmall.dim()


# ---------- rings -----------
def ring_from_semigroup(gens):
    S = {0}
    changed = True
    while changed:
        changed = False
        for s in list(S):
            for g in gens:
                if s + g < HI and s + g not in S:
                    S.add(s + g)
                    changed = True
    rows = [unit(1, 0, e) for e in sorted(S)]
    return Mod(1, rows), S


def ring_from_generators(r, gens, conductor):
    """subalgebra generated by window vectors gens + constants, plus tail s^conductor on each branch"""
    one = [Fr(0)] * (r * W)
    for b in range(r):
        one[idx(b, 0)] = Fr(1)
    M = Mod(r, [one] + gens + tailrows(r, conductor))
    while True:
        M2 = add(M, prod(M, M))
        if M2.dim() == M.dim():
            return M
        M = M2


def normalisation(r):
    return Mod(r, tailrows(r, 0))


def maxideal(O):
    r = O.r
    # elements with zero constant term on every branch... m = elements of O vanishing at the point
    # the point: all branches meet, value is the same constant; m = O cap (prod s k[[s]])
    tgt = Mod(r, tailrows(r, 1))
    # intersection: solve
    return intersect(O, tgt)


def intersect(A, C):
    r = A.r
    n = r * W
    # x in A cap C: combos of A.B lying in C
    nonpiv = [j for j in range(n) if j not in C.piv]

    def red(v):
        v = v[:]
        for row, p in zip(C.B, C.piv):
            if v[p] != 0:
                c = v[p]
                v = [(a - c * b) % P for a, b in zip(v, row)]
        return [v[j] for j in nonpiv]

    cols = [red(a) for a in A.B]
    eqs = [[cols[j][i] for j in range(len(cols))] for i in range(len(nonpiv))]
    sols = nullspace(eqs, len(cols))
    rows = []
    for s in sols:
        v = [Fr(0)] * n
        for c, a in zip(s, A.B):
            if c != 0:
                v = [(x + c * y) % P for x, y in zip(v, a)]
        rows.append(v)
    return Mod(r, rows)


def dualizing(O):
    """Rosenlicht: omega = {u : sum_b res(u f) = 0 for all f in O}, u ds"""
    r = O.r
    n = r * W
    eqs = []
    for f in O.B:
        row = [Fr(0)] * n
        # res(u f) = sum_b sum_e u_{b,e} f_{b,-1-e}
        for b in range(r):
            for e in range(LO, HI):
                e2 = -1 - e
                if LO <= e2 < HI:
                    row[idx(b, e)] = (row[idx(b, e)] + f[idx(b, e2)]) % P
        eqs.append(row)
    sols = nullspace(eqs, n)
    return Mod(r, sols)


def random_elem(M, rng):
    v = [Fr(0)] * M.n
    for row in M.B:
        c = Fr(rng.randint(-9, 9))
        v = [(a + c * b) % P for a, b in zip(v, row)]
    return v
