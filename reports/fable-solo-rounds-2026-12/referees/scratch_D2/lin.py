# Minimal exact linear algebra and polynomial arithmetic over F_p (pure Python).
import random

P = 11

def setp(p):
    global P
    P = p

def inv(a):
    return pow(a % P, P - 2, P)

def rref(rows):
    """Return (rank, reduced rows, pivot cols)."""
    M = [list(r) for r in rows]
    if not M:
        return 0, [], []
    ncol = len(M[0])
    piv = []
    r = 0
    for c in range(ncol):
        k = None
        for i in range(r, len(M)):
            if M[i][c] % P:
                k = i
                break
        if k is None:
            continue
        M[r], M[k] = M[k], M[r]
        iv = inv(M[r][c])
        M[r] = [(x * iv) % P for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] % P:
                f = M[i][c]
                M[i] = [(a - f * b) % P for a, b in zip(M[i], M[r])]
        piv.append(c)
        r += 1
        if r == len(M):
            break
    return r, M[:r], piv

def rank(rows):
    return rref(rows)[0]

def nullspace(rows, ncol):
    """Basis of {x : rows . x = 0}."""
    r, R, piv = rref(rows) if rows else (0, [], [])
    free = [c for c in range(ncol) if c not in piv]
    basis = []
    for f in free:
        v = [0] * ncol
        v[f] = 1
        for i, pc in enumerate(piv):
            v[pc] = (-R[i][f]) % P
        basis.append(v)
    return basis

# polynomials: coefficient lists, index = degree
def pmul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                out[i + j] = (out[i + j] + x * y) % P
    return out

def padd(a, b):
    n = max(len(a), len(b))
    return [((a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)) % P for i in range(n)]

def pscale(a, s):
    return [(x * s) % P for x in a]

def trim(a):
    a = list(a)
    while len(a) > 1 and a[-1] % P == 0:
        a.pop()
    return a

def pdivmod(a, b):
    a = trim(a)[:]
    b = trim(b)
    if len(a) < len(b):
        return [0], a
    q = [0] * (len(a) - len(b) + 1)
    ib = inv(b[-1])
    for i in range(len(a) - len(b), -1, -1):
        coef = (a[i + len(b) - 1] * ib) % P
        q[i] = coef
        if coef:
            for j, y in enumerate(b):
                a[i + j] = (a[i + j] - coef * y) % P
    return q, trim(a[:len(b) - 1] or [0])

def pmod(a, w):
    r = pdivmod(a, w)[1]
    out = r + [0] * (len(w) - 1 - len(r))
    return out[:len(w) - 1]

def pgcd(a, b):
    a, b = trim(a), trim(b)
    while any(x % P for x in b):
        a, b = b, pdivmod(a, b)[1]
    return a

def pinvmod(a, w):
    """inverse of a mod w (a prime to w), by linear algebra."""
    rho = len(w) - 1
    # matrix of multiplication by a on A
    cols = []
    for i in range(rho):
        e = [0] * i + [1]
        cols.append(pmod(pmul(a, e), w))
    # solve M x = 1
    rows = [[cols[j][i] for j in range(rho)] + [1 if i == 0 else 0] for i in range(rho)]
    r, R, piv = rref(rows)
    x = [0] * rho
    for i, pc in enumerate(piv):
        x[pc] = R[i][rho]
    return x

def vec(poly, length):
    poly = list(poly) + [0] * length
    return [x % P for x in poly[:length]]

def randpoly(deg, monic=False):
    a = [random.randrange(P) for _ in range(deg + 1)]
    if monic:
        a[deg] = 1
    return a

def span_products(F, m):
    """basis rows of F^2 inside P_{2m}"""
    rows = []
    for i in range(len(F)):
        for j in range(i, len(F)):
            rows.append(vec(pmul(F[i], F[j]), 2 * m + 1))
    return rows
