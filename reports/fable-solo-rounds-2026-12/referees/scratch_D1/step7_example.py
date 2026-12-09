# An explicit instance of the n = 6 case (Steps 1-7) over F_p, built independently of the packet's script:
# w = T^4 (T^2 - 1), pi0 = T^2, iota = pi0 (T^2 - 1), a = T^2 + T^3, S = span(1, a, iota) in A = k[T]/(w),
# F = {f in P_8 : f mod w in S} (f0 = 1). Checks each intermediate claim and then runs the Step 7 recipe.
import random, sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from ff import rank, kernel, pmul, pmod, pgcd, pad, ptrim

p = 10007
random.seed(1)
n, m = 6, 8
CASE = sys.argv[1] if len(sys.argv) > 1 else 'cusp'
SEED = int(sys.argv[2]) if len(sys.argv) > 2 else 1
random.seed(SEED)
if CASE == 'cusp':
    w = [0, 0, 0, 0, p - 1, 0, 1]      # T^4 (T^2 - 1)
    pi0 = [0, 0, 1]                   # T^2
else:
    # w = T(T-1)(T-2)(T-3)(T-4)(T-5), pi0 = T(T-1): a node
    w = [1]
    for r in range(6):
        w = pmul(w, [p - r, 1], p)
    pi0 = pmul([0, 1], [p - 1, 1], p)
q = [1]
# Ann(pi0) = (w/pi0) A ; w/pi0 by exact division
def pdiv(a_, b_):
    a_ = list(a_); out = [0] * (len(a_) - len(b_) + 1)
    inv = pow(b_[-1], p - 2, p)
    for i in range(len(out) - 1, -1, -1):
        c = a_[i + len(b_) - 1] * inv % p; out[i] = c
        for j, y in enumerate(b_):
            a_[i + j] = (a_[i + j] - c * y) % p
    assert not any(a_)
    return out
wq = pdiv(w, pi0)
ann = [wq, pmul([0, 1], wq, p)]
r1, r2 = random.randrange(1, p), random.randrange(p)
if CASE == 'cusp':
    # any element of Ann(T^2) = T^2 (T^2 - 1) span(1, T) lies in B = k + T^2 A and squares to 0
    iota = ptrim([(r1 * x + r2 * y) % p for x, y in zip(pad(ann[0], 6), pad(ann[1], 6))])
else:
    # node: iota must lie in B = k + pi0 A and in Ann(pi0): the idempotent of the roots {0, 1}
    iota = [0]
    for r0 in (0, 1):
        L = [1]
        for r in range(6):
            if r != r0:
                L = pmul(L, [(-r) % p, 1], p)
                L = [x * pow((r0 - r) % p, p - 2, p) % p for x in L]
        iota = [(x + y) % p for x, y in zip(pad(iota, 6), pad(L, 6))]
    iota = ptrim([r1 * x % p for x in iota])
u = [random.randrange(p) for _ in range(4)]
a = ptrim(pmod(pmul(pi0, u, p), w, p))
print('case', CASE, 'seed', SEED, 'w', w, 'pi0', pi0, 'iota', iota, 'a', a)
Sb = [[1], a, iota]
Fb = [[1], a, iota, w, pmul([0, 1], w, p), pmul([0, 0, 1], w, p)]
FbV = [pad(f, m + 1) for f in Fb]
assert rank(FbV, p) == 6
modw = lambda f: pad(pmod(f, w, p), 6)

# dim F^2
F2 = [pad(pmul(f, g, p), 2 * m + 1) for i, f in enumerate(Fb) for g in Fb[i:]]
dF2 = rank(F2, p)
print('dim F^2 =', dF2, '(3n-3 =', 3 * n - 3, ')')
Psi = kernel(F2, 2 * m + 1, p)
print('dim Psi = d =', len(Psi), '(c-1 =', n - 3 - 1, ')')

# random psi in Psi: rank, kernel = w P_2 ?
for trial in range(3):
    co = [random.randrange(p) for _ in Psi]
    psi = [sum(c * v[i] for c, v in zip(co, Psi)) % p for i in range(2 * m + 1)]
    H = [[psi[i + j] for j in range(m + 1)] for i in range(m + 1)]
    rho = rank(H, p)
    K = kernel(H, m + 1, p)
    g = K[0]
    for v in K[1:]:
        g = pgcd(g, v, p)
    dFK = len(FbV) + len(K) - rank(FbV + K, p)
    print(f'psi #{trial}: rank {rho}, gcd of kernel = {g} (w monic = {w}), dim F cap ker = {dFK}')

# S, S^2, S^3 in A
S2 = [modw(pmul(x, y, p)) for x in Sb for y in Sb]
S3 = [modw(pmul(z, y, p)) for z in S2 for y in Sb]
print('dim S, S^2, S^3 =', rank([modw(x) for x in Sb], p), rank(S2, p), rank(S3, p))

# Step 7 objects
A_basis = [[int(i == j) for j in range(6)] for i in range(6)]
Smat = [modw(x) for x in Sb]
mult = lambda u, v: modw(pmul(ptrim(u), ptrim(v), p))
# Sigma = {zeta : pi0 zeta in S}: solve linear system
# zeta = sum x_i e_i ; pi0 zeta mod w = sum x_i pi0 e_i ; require in span S.
img = [mult(pi0, e) for e in A_basis]
# kernel of (A -> A/S): project via complement
Sred = Smat
def modS(v):
    # coordinates of v in A/S using a fixed complement
    return v
# build matrix: unknowns x (6) and y (3): sum x_i img_i - sum y_j S_j = 0
rows = []
for k in range(6):
    rows.append([img[i][k] for i in range(6)] + [(-Smat[j][k]) % p for j in range(3)])
sol = kernel(rows, 9, p)
Sigma = [s[:6] for s in sol]
print('dim Sigma =', rank(Sigma, p))
Sigma0 = kernel([[img[i][k] for i in range(6)] for k in range(6)], 6, p)
print('dim Sigma0 = Ann(pi0) =', len(Sigma0), '; iota in Sigma0:', rank(Sigma0 + [modw(iota)], p) == len(Sigma0))
Q0 = rank(Sigma0 + Smat, p) - 3
print('dim Q0 =', Q0)

def ker_mg(gpoly):
    """kernel of m_g : Sigma -> A/S, as coefficient combos of the Sigma basis."""
    # unknowns: x (dim Sigma) and y (3): sum x_i g*Sigma_i - sum y_j S_j = 0
    gs = [mult(gpoly, s) for s in Sigma]
    rows = [[gs[i][k] for i in range(len(Sigma))] + [(-Smat[j][k]) % p for j in range(3)] for k in range(6)]
    sol = kernel(rows, len(Sigma) + 3, p)
    vecs = [[sum(s[i] * Sigma[i][k] for i in range(len(Sigma))) % p for k in range(6)] for s in sol]
    return vecs

cands = [([1], 'g=1')] + [([t, 1], f'g=T+{t}') for t in range(p)]  # g mod k*pi0 ranges over span(1, T) since pi0 is monic of degree 2
good = []
for gpoly, name in cands:
    kv = ker_mg(gpoly)
    if rank(kv, p) >= 2:
        good.append((gpoly, name, kv))
print('number of g = alpha + beta T (up to scalar, mod k pi0) with dim ker m_g >= 2:', len(good),
      [x[1] for x in good])

for gpoly, name, kv in good:
    Zb = [pad(ptrim(v), 7) for v in kv] + [pad(w, 7)]
    dZ = rank(Zb, p)
    ok = True
    for z in Zb:
        for x in (pi0, gpoly):
            prod = pad(pmul(x, z, p), m + 1)
            if len(prod) > m + 1 or rank(FbV + [prod], p) != 6:
                ok = False
    print(f'{name}: dim Z = {dZ}, X Z in F: {ok}')

# gcd over t of the 6x6 minors of [g*Sigma | S] with g = t + T (rank <= 5 <=> dim ker m_g >= 2)
def det(M):
    M = [r[:] for r in M]; N = len(M); d = 1
    for c in range(N):
        k = next((i for i in range(c, N) if M[i][c]), None)
        if k is None:
            return 0
        if k != c:
            M[c], M[k] = M[k], M[c]; d = -d
        d = d * M[c][c] % p
        inv = pow(M[c][c], p - 2, p)
        for i in range(c + 1, N):
            f = M[i][c] * inv % p
            M[i] = [(x - f * y) % p for x, y in zip(M[i], M[c])]
    return d % p

def interp(xs, ys):
    res = [0]
    for i, xi in enumerate(xs):
        L = [1]; den = 1
        for j, xj in enumerate(xs):
            if j != i:
                L = pmul(L, [(-xj) % p, 1], p); den = den * (xi - xj) % p
        c = ys[i] * pow(den, p - 2, p) % p
        res = [(x + c * y) % p for x, y in zip(pad(res, len(L)), pad(L, len(L)))]
    return ptrim(res)

pts = list(range(1, 12))
minors_vals = {}
for t in pts:
    cols = [mult([t, 1], s) for s in Sigma] + Smat
    for drop in range(7):
        sub = [c for i, c in enumerate(cols) if i != drop]
        M = [[sub[j][k] for j in range(6)] for k in range(6)]
        minors_vals.setdefault(drop, []).append(det(M))
G = []
for drop, ys in minors_vals.items():
    P = interp(pts, ys)
    G = pgcd(G, P, p) if G else P
print('gcd of minors in t (g = t + T):', G, 'degree', len(G) - 1)
if len(G) == 3:
    c0, c1, c2 = G
    disc = (c1 * c1 - 4 * c0 * c2) % p
    print('discriminant is a square mod p:', pow(disc, (p - 1) // 2, p) == 1)
