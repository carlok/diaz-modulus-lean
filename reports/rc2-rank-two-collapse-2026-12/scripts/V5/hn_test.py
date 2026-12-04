# V5: exact test of REDUCTIONS §1.1 (HN + Jordan-Holder reduction to a stable failing piece),
# of Roy's theta read as on p. 37 (0 < d' <= d, 0 <= l' <= l, PMQ = (M' 0; N M'')), and of the
# rank-1 / non-stable coverage. Field k = F_p in place of Q-bar, K = k(T). Everything exact.
# M = X Y with X in k[T]^{d x 2}, Y in k[T]^{2 x l}, so rank_K M <= 2.
import itertools, random, sys
from fractions import Fraction

p = int(sys.argv[1]) if len(sys.argv) > 1 else 2
TRIALS = int(sys.argv[2]) if len(sys.argv) > 2 else 400
DS = [int(x) for x in sys.argv[4].split(',')] if len(sys.argv) > 4 else [2, 3, 4]
LS = [int(x) for x in sys.argv[5].split(',')] if len(sys.argv) > 5 else [3, 4, 5]
SEED = int(sys.argv[3]) if len(sys.argv) > 3 else 1
random.seed(SEED)

# ---- polynomials over F_p: lists of coefficients (low to high) ----
def ptrim(a):
    a = [x % p for x in a]
    while a and a[-1] == 0: a.pop()
    return a
def padd(a, b):
    n = max(len(a), len(b)); return ptrim([(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)])
def pmul(a, b):
    if not a or not b: return []
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): r[i + j] += x * y
    return ptrim(r)
def pscal(c, a): return ptrim([c * x for x in a])

# ---- linear algebra over F_p ----
def inv(x): return pow(x % p, p - 2, p)
def rref(rows, ncols):
    rows = [list(r) for r in rows]; piv = []; r = 0
    for c in range(ncols):
        pr = next((i for i in range(r, len(rows)) if rows[i][c] % p), None)
        if pr is None: continue
        rows[r], rows[pr] = rows[pr], rows[r]
        iv = inv(rows[r][c]); rows[r] = [(x * iv) % p for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] % p:
                f = rows[i][c]; rows[i] = [(x - f * y) % p for x, y in zip(rows[i], rows[r])]
        piv.append(c); r += 1
        if r == len(rows): break
    return rows[:r], piv
def kernel(rows, ncols):
    R, piv = rref(rows, ncols); free = [c for c in range(ncols) if c not in piv]; basis = []
    for f in free:
        v = [0] * ncols; v[f] = 1
        for i, c in enumerate(piv): v[c] = (-R[i][f]) % p
        basis.append(v)
    return basis
def complement(basis, n):
    # vectors e_i completing basis to k^n
    R, piv = rref(basis, n) if basis else ([], [])
    return [[1 if j == i else 0 for j in range(n)] for i in range(n) if i not in piv]

def subspaces(n):
    # all nonzero subspaces of k^n, as RREF bases
    out = []
    for dim in range(1, n + 1):
        for piv in itertools.combinations(range(n), dim):
            freepos = [(i, c) for i in range(dim) for c in range(piv[i] + 1, n) if c not in piv]
            for vals in itertools.product(range(p), repeat=len(freepos)):
                B = [[0] * n for _ in range(dim)]
                for i in range(dim): B[i][piv[i]] = 1
                for (i, c), v in zip(freepos, vals): B[i][c] = v
                out.append(B)
    return out
SUBS = {}
def subs(n):
    if n not in SUBS: SUBS[n] = subspaces(n)
    return SUBS[n]

# ---- matrices over k[T] ----
def matmul_poly(A, B):
    return [[ptrim(sum_poly([pmul(A[i][k], B[k][j]) for k in range(len(B))])) for j in range(len(B[0]))] for i in range(len(A))]
def sum_poly(lst):
    r = []
    for a in lst: r = padd(r, a)
    return r
def const_combo_rows(P, M):  # P: list of constant row vectors, M poly matrix -> P M
    return [[sum_poly([pscal(P[a][i], M[i][j]) for i in range(len(M))]) for j in range(len(M[0]))] for a in range(len(P))]
def const_combo_cols(M, Q):  # Q: list of constant column vectors -> M Q (columns)
    return [[sum_poly([pscal(Q[b][j], M[i][j]) for j in range(len(M[0]))]) for b in range(len(Q))] for i in range(len(M))]
def rank_K(M):
    d = len(M); l = len(M[0]) if d else 0
    if all(not M[i][j] for i in range(d) for j in range(l)): return 0
    for i1, i2 in itertools.combinations(range(d), 2):
        for j1, j2 in itertools.combinations(range(l), 2):
            if padd(pmul(M[i1][j1], M[i2][j2]), pscal(-1, pmul(M[i1][j2], M[i2][j1]))): return 2
    return 1
def coeff_rows(rowpolys, l):  # list of polynomial rows -> constant linear conditions on c in k^l
    deg = max((len(a) for r in rowpolys for a in r), default=0); out = []
    for r in rowpolys:
        for s in range(deg):
            out.append([(r[j][s] if s < len(r[j]) else 0) for j in range(l)])
    return out
def maxC(M, R0):  # maximal C0 with R0^T M C0 = 0
    l = len(M[0]); rp = const_combo_rows(R0, M); cond = coeff_rows(rp, l)
    return kernel(cond, l) if cond else [[1 if j == i else 0 for j in range(l)] for i in range(l)]

def theta(M):
    d = len(M); l = len(M[0]); best = None; arg = None
    for R0 in subs(d):
        C0 = maxC(M, R0); r = Fraction(l - len(C0), len(R0))
        if best is None or r < best: best, arg = r, (R0, C0)
    return best, arg
def fails(M):
    d = len(M); n = rank_K(M); th, _ = theta(M)
    return (d - n) * th > n, n, th

def split(M, R0, C0):
    d = len(M); l = len(M[0]); S = complement(R0, d); Cc = complement(C0, l)
    Mq = const_combo_cols(const_combo_rows(R0, M), Cc)  # quotient M' (dim R0) x (l - dim C0)
    Ms = const_combo_cols(const_combo_rows(S, M), C0)   # sub M''     (d - dim R0) x dim C0
    # sanity: R0 M C0 = 0
    Z = const_combo_cols(const_combo_rows(R0, M), C0)
    assert all(not z for row in Z for z in row)
    return Mq, Ms

def pieces(M, depth=0):
    d = len(M); l = len(M[0]) if d else 0
    if d == 0 or l == 0: return [('empty', d, l, 0, M)]
    th, (R0, C0) = theta(M)
    if th < Fraction(l, d):  # not semistable: HN step with a sub-pair attaining theta
        Mq, Ms = split(M, R0, C0)
        thq, _ = theta(Mq); assert thq == th, ('quotient slope', thq, th)
        return pieces(Mq, depth + 1) + pieces(Ms, depth + 1)
    # semistable: Jordan-Holder step
    for R0 in subs(d):
        C0 = maxC(M, R0); a, b = len(R0), len(C0)
        if a == d and b == 0: continue
        if Fraction(l - b, a) == Fraction(l, d):
            Mq, Ms = split(M, R0, C0)
            return pieces(Mq, depth + 1) + pieces(Ms, depth + 1)
    return [('stable', d, l, rank_K(M), M)]

def transpose(M): return [list(r) for r in zip(*M)]
def randpoly(deg): return ptrim([random.randrange(p) for _ in range(deg + 1)])

stats = dict(trials=0, failing=0, nonstable_failing=0, rank1_failing=0, ok=0, viol=0, stable_tr_ok=0)
viol = []
for t in range(TRIALS):
    d = random.choice(DS); l = random.choice(LS)
    deg = random.choice([1, 2])
    X = [[randpoly(deg) for _ in range(2)] for _ in range(d)]
    Y = [[randpoly(deg) for _ in range(l)] for _ in range(2)]
    mode = random.random()
    if mode < 0.25:  # rank <= 1
        for i in range(d): X[i][1] = []
    elif mode < 0.5:  # plant K-proportional rows (non-stable structure)
        v = [randpoly(1), randpoly(1)]; m = random.randint(2, d)
        for i in range(m): c = randpoly(1); X[i] = [pmul(c, v[0]), pmul(c, v[1])]
    elif mode < 0.65 and d >= 4 and l >= 6:  # block lower-triangular: two rank-1 blocks, non-stable by design
        h = d // 2; g = l // 2
        for i in range(h): X[i][1] = []
        for j in range(g): Y[1][j] = []
        for j in range(g, l): Y[0][j] = []
    elif mode < 0.8:  # plant columns on an annihilator line
        w = [randpoly(1), randpoly(1)]; m = random.randint(2, l)
        for j in range(m): c = randpoly(1); Y[0][j] = pmul(c, w[0]); Y[1][j] = pmul(c, w[1])
    M = matmul_poly(X, Y)
    # remove zero columns (constant kernel), as MATH_REPORT does; theta and rank unchanged
    stats['trials'] += 1
    f, n, th = fails(M)
    P = pieces(M)
    stab = [q for q in P if q[0] == 'stable']
    # checks
    sd = sum(q[1] for q in P); sn = sum(q[3] for q in P)
    ok = (sd == d) and (sn <= n)
    if f:
        stats['failing'] += 1
        if th < Fraction(l, d) or len(stab) > 1: stats['nonstable_failing'] += 1
        if n == 1: stats['rank1_failing'] += 1
        fs = [q for q in stab if (q[1] - q[3]) * Fraction(q[2], q[1]) > q[3]]
        ok = ok and bool(fs)
        for q in fs:
            # stable failing piece: symmetric inequality, transposes fail, rank-1 => shape of a configuration
            ok = ok and (q[1] - q[3]) * (q[2] - q[3]) > q[3] ** 2
            ok = ok and fails(transpose(q[4]))[0]
            if q[3] == 1: ok = ok and min(q[1], q[2]) >= 2 and max(q[1], q[2]) >= 3
            if q[3] == 2: ok = ok and (q[1] - 2) * (q[2] - 2) > 4
            stats['stable_tr_ok'] += 1
        # slopes of stable pieces >= theta
        ok = ok and all(Fraction(q[2], q[1]) >= th for q in stab)
    if ok: stats['ok'] += 1
    else:
        stats['viol'] += 1; viol.append((d, l, n, th, [(q[0], q[1], q[2], q[3]) for q in P]))
print('p =', p, 'seed =', SEED, stats)
for v in viol[:5]: print('VIOLATION', v)
