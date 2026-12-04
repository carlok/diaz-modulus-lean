# F4: exact brute-force test of REDUCTIONS.md section 1.4 (the characterization), over k = F_p, K = k(T).
# Field-independent logic: sub-pairs are k-subspaces; theta is computed by enumerating EVERY k-subspace R0 of
# the row-index space (no use of K-lines), and compared with
#   (C) theta_formula = min(l/d, min_{N: x_N>=1} (l - beta_N)/x_N)        [corrected formula, REDUCTIONS 1.4]
#   (A) x_N <= 1 and beta_N <= 1 for all N  ==>  M fails                     [no configuration hypothesis]
#   (B) M fails  ==>  (A)-condition holds, or an explicit configuration from steps (i)/(ii) exists.
# Exact arithmetic over F_p throughout.
import itertools, random, sys
from fractions import Fraction

p = int(sys.argv[1]) if len(sys.argv) > 1 else 3
NTRIALS = int(sys.argv[2]) if len(sys.argv) > 2 else 300
SEED = int(sys.argv[3]) if len(sys.argv) > 3 else 1
random.seed(SEED)

def padd(a, b):
    n = max(len(a), len(b)); a = a + [0]*(n-len(a)); b = b + [0]*(n-len(b))
    return [(x+y) % p for x, y in zip(a, b)]
def pmul(a, b):
    if not a or not b: return [0]
    r = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b): r[i+j] = (r[i+j] + x*y) % p
    return r
def pscale(c, a): return [(c*x) % p for x in a]
def pneg(a): return pscale(p-1, a)
def iszero(a): return all(x == 0 for x in a)
def dot(r, c): return padd(pmul(r[0], c[0]), pmul(r[1], c[1]))
def det2(r, s): return padd(pmul(r[0], s[1]), pneg(pmul(r[1], s[0])))
def comb(vecs, e):  # sum e_i vecs_i, vecs are pairs of polys
    a, b = [0], [0]
    for ei, v in zip(e, vecs):
        if ei: a = padd(a, pscale(ei, v[0])); b = padd(b, pscale(ei, v[1]))
    return (a, b)

def rank_mod(rows):
    rows = [list(r) for r in rows if any(r)]
    if not rows: return 0
    m = len(rows[0]); rk = 0
    for col in range(m):
        piv = next((i for i in range(rk, len(rows)) if rows[i][col] % p), None)
        if piv is None: continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        inv = pow(rows[rk][col], p-2, p)
        rows[rk] = [(x*inv) % p for x in rows[rk]]
        for i in range(len(rows)):
            if i != rk and rows[i][col] % p:
                f = rows[i][col]; rows[i] = [(x - f*y) % p for x, y in zip(rows[i], rows[rk])]
        rk += 1
    return rk

def coeffvec(poly, L): return (poly + [0]*L)[:L]

def subspaces(n):  # all nonzero subspaces of F_p^n, as lists of basis vectors (RREF)
    for k in range(1, n+1):
        for piv in itertools.combinations(range(n), k):
            free = [(i, j) for i in range(k) for j in range(n) if j > piv[i] and j not in piv]
            for vals in itertools.product(range(p), repeat=len(free)):
                B = [[0]*n for _ in range(k)]
                for i in range(k): B[i][piv[i]] = 1
                for (i, j), v in zip(free, vals): B[i][j] = v
                yield B

def projpoints(n):
    for v in itertools.product(range(p), repeat=n):
        if any(v):
            first = next(x for x in v if x)
            if first == 1: yield list(v)

def analyse(X, Y):
    d, l = len(X), len(Y)
    M = [[dot(X[i], Y[j]) for j in range(l)] for i in range(d)]
    L = max(len(M[i][j]) for i in range(d) for j in range(l)) + 1
    # rank over K
    n = 0
    if any(not iszero(M[i][j]) for i in range(d) for j in range(l)): n = 1
    for (i1, i2) in itertools.combinations(range(d), 2):
        for (j1, j2) in itertools.combinations(range(l), 2):
            mn = padd(pmul(M[i1][j1], M[i2][j2]), pneg(pmul(M[i1][j2], M[i2][j1])))
            if not iszero(mn): n = 2
    # dim W
    dimW = rank_mod([coeffvec(M[i][j], L) for i in range(d) for j in range(l)])
    # free rows / columns (over k): R and C dims
    Rl = rank_mod([coeffvec(X[i][0], L) + coeffvec(X[i][1], L) for i in range(d)])
    Cl = rank_mod([coeffvec(Y[j][0], L) + coeffvec(Y[j][1], L) for j in range(l)])
    # brute-force theta over all nonzero subspaces R0 of k^d
    theta = None
    for B in subspaces(d):
        # map f in k^l -> (e^T M f)_{e in B}, coefficient vectors
        cols = []
        for j in range(l):
            col = []
            for e in B:
                poly = [0]
                for i in range(d):
                    if e[i]: poly = padd(poly, pscale(e[i], M[i][j]))
                col += coeffvec(poly, L)
            cols.append(col)
        rho = rank_mod(cols)  # = l - dim C0
        val = Fraction(rho, len(B))
        theta = val if theta is None or val < theta else theta
    # K-line data, via rows and via columns
    lines = []  # (x_N, beta_N)
    for e in projpoints(d):
        r = comb(X, e)
        if iszero(r[0]) and iszero(r[1]): continue
        xN = d - rank_mod([coeffvec(det2(X[i], r), 2*L) for i in range(d)])
        bN = l - rank_mod([coeffvec(dot(r, Y[j]), 2*L) for j in range(l)])
        lines.append((xN, bN))
    for f in projpoints(l):
        c = comb(Y, f)
        if iszero(c[0]) and iszero(c[1]): continue
        bN = l - rank_mod([coeffvec(det2(Y[j], c), 2*L) for j in range(l)])
        xN = d - rank_mod([coeffvec(dot(X[i], c), 2*L) for i in range(d)])
        lines.append((xN, bN))
    tf = Fraction(l, d)
    for (xN, bN) in lines:
        if xN >= 1: tf = min(tf, Fraction(l - bN, xN))
    cond = all(xN <= 1 and bN <= 1 for (xN, bN) in lines)
    config = any((xN >= 2 and l-bN >= 3) or (xN >= 3 and l-bN >= 2) or (bN >= 2 and d-xN >= 3) or (bN >= 3 and d-xN >= 2)
                 for (xN, bN) in lines)
    fails = (d - n) * theta > n
    return dict(n=n, dimW=dimW, Rl=Rl, Cl=Cl, theta=theta, tf=tf, cond=cond, config=config, fails=fails)

def randpoly(deg): return [random.randrange(p) for _ in range(deg+1)]
def randvec(deg): return (randpoly(deg), randpoly(deg))

stats = {}
bad = []
for trial in range(NTRIALS):
    d = random.choice([4, 5]); l = 5
    dx, dy = random.choice([(2, 2), (2, 3), (3, 2), (3, 3), (2, 4), (4, 2)])
    X = [randvec(dx) for _ in range(d)]; Y = [randvec(dy) for _ in range(l)]
    # plant K-proportional rows / columns sometimes
    if random.random() < 0.5:
        k = random.randint(2, d)
        v = randvec(dx);
        for i in range(k):
            q = randpoly(max(dx-1, 0)); X[i] = (pmul(q, v[0]), pmul(q, v[1]))
    vperp = None
    if random.random() < 0.5:
        vr = randvec(dx); kr = random.randint(1, d)
        for i in range(kr):
            q = randpoly(max(dy-1, 0)); X[i] = (pmul(q, vr[0]), pmul(q, vr[1]))
        vperp = (pneg(vr[1]), vr[0])
    if random.random() < 0.5:
        k = random.randint(1, l)
        v = randvec(dy) if vperp is None else vperp
        for j in range(k):
            q = randpoly(max(dy-1, 0)); Y[j] = (pmul(q, v[0]), pmul(q, v[1]))
    a = analyse(X, Y)
    if a['n'] != 2 or a['Rl'] != d or a['Cl'] != l:
        stats['skipped (rank<2 or rows/cols not free)'] = stats.get('skipped (rank<2 or rows/cols not free)', 0) + 1
        continue
    key = (d, l, 'fails' if a['fails'] else 'ok', 'cond' if a['cond'] else 'nocond', 'cfg' if a['config'] else 'nocfg', 'dimW=%d' % a['dimW'] if a['cond'] else '')
    stats[key] = stats.get(key, 0) + 1
    okC = a['theta'] == a['tf']
    okA = (not a['cond']) or a['fails']
    okB = (not a['fails']) or a['cond'] or a['config']
    if not (okC and okA and okB): bad.append((X, Y, a))
for k_, v_ in sorted(stats.items(), key=str): print(k_, v_)
print('p =', p, 'trials =', NTRIALS, 'violations =', len(bad))
for b in bad[:3]: print(b)
