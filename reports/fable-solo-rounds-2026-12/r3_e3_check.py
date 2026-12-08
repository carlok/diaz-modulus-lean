"""Exploration for NOTE-R3.md, section 5.1: n = 6, degree 9, image curve of genus 1, over F_2.

N = H^0(L) on a rational curve with one node or one cusp, dim N = 9. All 788 035 subspaces F of
codimension 3 are examined. For dim F^2 <= 15 the value dim F^4 is tallied: for F of degree 9,
dim F^4 = 37 - (arithmetic genus of the image curve), so 36 means e = 3, 35 e = 2, 34 e = 1,
33 e = 0. Characteristic 2, F_2-rational subspaces only: an exploration, no proof.
Usage: python3 -I r3_e3_check.py node|cusp
"""
import sys
from collections import Counter
from itertools import combinations

M = 9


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


def null1(row, ncol):
    piv = (row & -row).bit_length() - 1
    return [(1 << j) | ((1 << piv) if (row >> j) & 1 else 0) for j in range(ncol) if j != piv]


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
ev0 = 1
ev1 = (1 << (M + 1)) - 1
t1_0 = 1 << 1
cond = (ev0 ^ ev1) if kind == "node" else (t1_0 ^ ev0)
B = null1(cond, M + 1)
N2 = basis_of([clmul(B[i], B[j]) for i in range(9) for j in range(i, 9)])
N3 = basis_of([clmul(b, g) for b in B for g in N2])
print(kind, "dim N, N^2, N^3:", len(B), len(N2), len(N3), "(expected 9, 18, 27)")
par = [bin(x).count("1") & 1 for x in range(512)]
tally, count = Counter(), 0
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
                tally[(len(F2), len(F4))] += 1
print(kind, "subspaces examined:", count)
for key in sorted(tally):
    print("   (dim F^2, dim F^4) =", key, ":", tally[key])
print(kind, "with dim F^2 <= 15 and dim F^4 in {34, 35, 36}:", sum(v for k, v in tally.items() if k[1] in (34, 35, 36)))
