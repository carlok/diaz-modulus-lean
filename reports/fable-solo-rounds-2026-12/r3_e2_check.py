"""Exploration for NOTE-R3.md, section 5.1, case e = 2 at n = 6, over F_2. 2026-12-06.

C0 = a rational curve of arithmetic genus 2, N = H^0(L) of degree 9, dim N = 8.
All 10795 subspaces F of codimension 2 in N are examined. For those with dim F^2 <= 15 the
triple (dim F^2, dim F^3, dim F^4) is recorded; dim F^4 = 35 means that F has degree 9 and its
image curve is C0 itself (e = 2). For such F the rank of I_2(F) (x) F -> Sym^3 F is printed:
rank = 6 * dim I_2 would mean no linear syzygy, hence no configuration.
Characteristic 2 and F_2-rational subspaces only: an exploration, no proof of anything.
Usage: python3 -I r3_e2_check.py
"""
from collections import Counter
from itertools import combinations_with_replacement as cwr
from math import comb

M = 9


def clmul(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r


def basis_of(vecs):
    bas = {}
    for v in vecs:
        while v:
            h = v.bit_length() - 1
            if h in bas:
                v ^= bas[h]
            else:
                bas[h] = v
                break
    return list(bas.values())


def nullspace_bits(rows, ncol):
    """rows: ints (bit j = column j). Returns the null space as ints."""
    rows = list(rows)
    pivots, red = [], []
    for col in range(ncol):
        piv = next((r for r in rows if (r >> col) & 1), None)
        if piv is None:
            continue
        rows = [r ^ piv if (r >> col) & 1 and r is not piv else r for r in rows if r is not piv]
        red = [r ^ piv if (r >> col) & 1 else r for r in red]
        red.append(piv)
        pivots.append(col)
    out = []
    for free in [c for c in range(ncol) if c not in pivots]:
        v = 1 << free
        for r, pc in zip(red, pivots):
            if (r >> free) & 1:
                v |= 1 << pc
        out.append(v)
    return out


def ev(t):
    return sum((pow(t, j, 2) if (t or j == 0) else 0) << j for j in range(M + 1))


def tj(s, j):
    return sum(((comb(i, j) * (s ** (i - j) if i > j else 1)) % 2) << i for i in range(j, M + 1))


def linear_syzygy(F):
    n = len(F)
    prs = list(cwr(range(n), 2))
    pp = [clmul(F[i], F[j]) for i, j in prs]
    rows = [sum(((x >> d) & 1) << k for k, x in enumerate(pp)) for d in range(2 * M + 1)]
    I2 = nullspace_bits(rows, len(prs))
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


def run(label, conds):
    print("==", label)
    B = nullspace_bits(conds, M + 1)
    N2 = basis_of([clmul(B[i], B[j]) for i in range(len(B)) for j in range(i, len(B))])
    N3 = basis_of([clmul(b, g) for b in B for g in N2])
    print("dim N, N^2, N^3:", len(B), len(N2), len(N3), "(expected 8, 17, 26)")
    if (len(B), len(N2), len(N3)) != (8, 17, 26):
        print("   skipped: not a curve of genus 2 with these conditions")
        return
    tally, examples, count = Counter(), {}, 0
    for a in range(1, 256):
        for b in range(a + 1, 256):
            if not b < a ^ b:
                continue
            count += 1
            F = []
            for c in nullspace_bits([a, b], 8):
                f = 0
                for i in range(8):
                    if (c >> i) & 1:
                        f ^= B[i]
                F.append(f)
            F2 = basis_of([clmul(F[i], F[j]) for i in range(6) for j in range(i, 6)])
            if len(F2) > 15:
                continue
            F3 = basis_of([clmul(f, g) for f in F for g in F2])
            F4 = basis_of([clmul(F2[i], F2[j]) for i in range(len(F2)) for j in range(i, len(F2))])
            key = (len(F2), len(F3), len(F4))
            tally[key] += 1
            examples.setdefault(key, F)
    print("subspaces examined:", count)
    for key in sorted(tally):
        extra = ""
        if key[2] == 35:
            extra = "  <- e = 2; (dim I_2, linear syzygy rank) = %s; F = %s" % (
                linear_syzygy(examples[key]), [bin(f) for f in examples[key]])
        print("  ", key, tally[key], extra)
    print("   subspaces with dim F^2 <= 15 and dim F^4 = 35:", sum(v for k, v in tally.items() if k[2] == 35))


run("two cusps at 0 and 1 (c = 1, 0)", [tj(0, 1) ^ ev(0), tj(1, 1)])
run("two cusps at 0 and 1 (c = 0, 0)", [tj(0, 1), tj(1, 1)])
run("tacnode at {0,1}", [ev(0) ^ ev(1), tj(0, 1) ^ ev(1) ^ tj(1, 1)])
run("cusp with semigroup <2,5> at 0", [tj(0, 1) ^ ev(0), tj(0, 3) ^ tj(0, 2) ^ ev(0)])
run("cusp at 0 and node {1, infinity}", [tj(0, 1) ^ ev(0), ev(1) ^ (1 << M)])
