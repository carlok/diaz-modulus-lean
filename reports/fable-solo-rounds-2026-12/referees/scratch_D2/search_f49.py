# Brute-force configurations of degree <= 2 over F_49 = F_7[i]/(i^2 - 3) for a saved F_7 case.
import json, sys, itertools
d = json.load(open(sys.argv[1]))
p = d['p']; m = d['m']; n = d['n']
NR = 3  # non-residue mod 7
assert p == 7
# element = (a, b) meaning a + b*i, i^2 = NR
def add(x, y): return ((x[0]+y[0]) % p, (x[1]+y[1]) % p)
def sub(x, y): return ((x[0]-y[0]) % p, (x[1]-y[1]) % p)
def mul(x, y): return ((x[0]*y[0] + NR*x[1]*y[1]) % p, (x[0]*y[1] + x[1]*y[0]) % p)
def inv(x):
    nrm = (x[0]*x[0] - NR*x[1]*x[1]) % p
    ni = pow(nrm, p-2, p)
    return ((x[0]*ni) % p, (-x[1]*ni) % p)
Z = (0, 0); O = (1, 0)
def rank(M):
    M = [list(r) for r in M]; r = 0
    if not M: return 0
    for c in range(len(M[0])):
        k = next((i for i in range(r, len(M)) if M[i][c] != Z), None)
        if k is None: continue
        M[r], M[k] = M[k], M[r]
        iv = inv(M[r][c]); M[r] = [mul(v, iv) for v in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != Z:
                f = M[i][c]; M[i] = [sub(a, mul(f, b)) for a, b in zip(M[i], M[r])]
        r += 1
        if r == len(M): break
    return r
# F_7 annihilator of F (computed over F_7 is fine; extends)
sys.path.insert(0, '.')
import lin
lin.setp(p)
Fp7 = lin.nullspace([lin.vec(f, m+1) for f in d['F']], m+1)
Fp = [[(x, 0) for x in row] for row in Fp7]
elts = [(a, b) for a in range(p) for b in range(p)]
def zdim(x1, x2, r):
    nz = m - r + 1
    rows = []
    for x in (x1, x2):
        for row in Fp:
            rr = []
            for j in range(nz):
                s = Z
                for k in range(r+1):
                    s = add(s, mul(x[k], row[k+j]))
                rr.append(s)
            rows.append(rr)
    return nz - rank(rows)
found = 0; cnt = 0; rational = 0
for r in (1, 2):
    N = r + 1
    for pa in range(N):
        for pb in range(pa+1, N):
            f1 = [j for j in range(pa+1, N) if j != pb]; f2 = list(range(pb+1, N))
            for v1 in itertools.product(elts, repeat=len(f1)):
                for v2 in itertools.product(elts, repeat=len(f2)):
                    x1 = [Z]*N; x1[pa] = O
                    for j, v in zip(f1, v1): x1[j] = v
                    x2 = [Z]*N; x2[pb] = O
                    for j, v in zip(f2, v2): x2[j] = v
                    cnt += 1
                    dz = zdim(x1, x2, r)
                    if dz >= 3:
                        found += 1
                        israt = all(v[1] == 0 for v in x1 + x2)
                        rational += israt
                        if found <= 6:
                            print(f"config r={r} X=span({x1}, {x2}) dimZ={dz} F7-rational={israt}")
print(f"pencils over F_49 tested: {cnt}; configurations found: {found} (F_7-rational: {rational})")
