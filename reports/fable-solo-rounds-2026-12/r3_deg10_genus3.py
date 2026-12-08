"""Exploration for a round 4: n = 6, degree 10 = 2n - 2, over F_2. 2026-12-06.

N = H^0(L) of degree 10 on a rational curve of arithmetic genus 2 (kind cc: cusps at 0 and 1;
kind cn: cusp at 0 and node {1, infinity}), dim N = 9. All 788 035 subspaces F of codimension 3
are examined; for dim F^2 <= 15 the triple (degree of F, dim F^2, dim F^4) is tallied. For F of
degree 10, dim F^4 = 41 - (arithmetic genus of the image curve) when F is 4-normal.
Characteristic 2, F_2-rational subspaces only: an exploration, no proof.
Usage: python3 -I r3_deg10_check.py cc|cn
"""
import sys
from collections import Counter
from itertools import combinations

M = 10


def clmul(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r


def basis_of(vecs, cap=10 ** 9):
    bas = {}
    for v in vecs:
        while v:
            h = v.bit_length() - 1
            if h in bas:
                v ^= bas[h]
            else:
                bas[h] = v
                if len(bas) > cap:
                    return None
                break
    return list(bas.values())


def pgcd(a, b):
    while b:
        while a.bit_length() >= b.bit_length():
            a ^= b << (a.bit_length() - b.bit_length())
        a, b = b, a
    return a


def rows_for(c, i, N):
    free = [j for j in range(c[i] + 1, N) if j not in c]
    out = []
    for a in range(1 << len(free)):
        r = 1 << c[i]
        for t, j in enumerate(free):
            if (a >> t) & 1:
                r |= 1 << j
        out.append(r)
    return out


kind = sys.argv[1]
par = [bin(x).count("1") & 1 for x in range(1 << (M + 1))]
ev0, ev1, t1_0 = 1, (1 << (M + 1)) - 1, 2
t1_1 = sum(1 << i for i in range(1, M + 1, 2))
conds = [t1_0 ^ ev0, t1_1] if kind == "cc" else [t1_0 ^ ev0, ev1 ^ (1 << M)]
B = basis_of([x for x in range(1, 1 << (M + 1)) if not par[x & conds[0]] and not par[x & conds[1]]])
N2 = basis_of([clmul(B[i], B[j]) for i in range(len(B)) for j in range(i, len(B))])
N3 = basis_of([clmul(b, g) for b in B for g in N2])
print(kind, "dim N, N^2, N^3:", len(B), len(N2), len(N3), "(expected 9, 19, 29)")
tally, count, found = Counter(), 0, []
for c in combinations(range(9), 3):
    R0, R1, R2 = rows_for(c, 0, 9), rows_for(c, 1, 9), rows_for(c, 2, 9)
    for r0 in R0:
        ok0 = [x for x in range(1, 512) if not par[x & r0]]
        for r1 in R1:
            ok1 = [x for x in ok0 if not par[x & r1]]
            for r2 in R2:
                count += 1
                coords = basis_of([x for x in ok1 if not par[x & r2]])
                F = []
                for cc in coords:
                    f, i = 0, 0
                    while cc:
                        if cc & 1:
                            f ^= B[i]
                        cc >>= 1
                        i += 1
                    F.append(f)
                F2 = basis_of([clmul(F[i], F[j]) for i in range(6) for j in range(i, 6)], cap=15)
                if F2 is None:
                    continue
                F4 = basis_of([clmul(F2[i], F2[j]) for i in range(len(F2)) for j in range(i, len(F2))])
                g = 0
                for f in F:
                    g = pgcd(g, f) if g else f
                deg = max(f.bit_length() for f in F) - 1 - (g.bit_length() - 1)
                tally[(deg, len(F2), len(F4))] += 1
                if deg == 10 and len(F2) == 15 and len(F4) >= 37:
                    found.append(F)
print(kind, "subspaces examined:", count)
for key in sorted(tally):
    note = "  image genus %d" % (4 * key[0] + 1 - key[2]) if key[1] == 15 else ""
    print("   (degree, dim F^2, dim F^4) =", key, ":", tally[key], note)


from itertools import combinations_with_replacement as cwr


def nullvecs(rows, ncol):
    """null space over F_2 of rows given as ints (bit j = column j), by elimination."""
    piv = {}
    for r in rows:
        for c, pr in piv.items():
            if (r >> c) & 1:
                r ^= pr
        if r:
            c = (r & -r).bit_length() - 1
            for c2 in list(piv):
                if (piv[c2] >> c) & 1:
                    piv[c2] ^= r
            piv[c] = r
    out = []
    for free in [c for c in range(ncol) if c not in piv]:
        v = 1 << free
        for c, pr in piv.items():
            if (pr >> free) & 1:
                v |= 1 << c
        out.append(v)
    return out


def linear_syzygy(F):
    n = len(F)
    prs = list(cwr(range(n), 2))
    pp = [clmul(F[i], F[j]) for i, j in prs]
    rows = [sum(((x >> d) & 1) << k for k, x in enumerate(pp)) for d in range(2 * M + 1)]
    I2 = nullvecs(rows, len(prs))
    cub = {t: k for k, t in enumerate(cwr(range(n), 3))}
    vecs = []
    for q in I2:
        for l in range(n):
            v = 0
            for k, (i, j) in enumerate(prs):
                if (q >> k) & 1:
                    v ^= 1 << cub[tuple(sorted((i, j, l)))]
            vecs.append(v)
    return len(I2), len(basis_of(vecs))


def polystr(f):
    return "+".join(("T^%d" % i if i else "1") for i in range(f.bit_length()) if (f >> i) & 1)


print("spaces of degree 10 with dim F^2 = 15 and dim F^4 >= 37:", len(found))
for F in found:
    red = sorted(basis_of(F))
    F3 = basis_of([clmul(f, g) for f in F for g in basis_of([clmul(F[i], F[j]) for i in range(6) for j in range(i, 6)])])
    print("  dim F^3 =", len(F3), " (dim I_2, rank of I_2 (x) F -> Sym^3 F) =", linear_syzygy(F), "(36 = no linear syzygy)")
    print("     F:", " | ".join(polystr(f) for f in red))
