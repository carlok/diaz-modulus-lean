# Minimal exact linear algebra and polynomial arithmetic over F_p (no sympy available).

def rref(rows, p):
    """Row-reduce a list of row vectors mod p; return (reduced rows, pivot cols)."""
    M = [[x % p for x in r] for r in rows]
    piv = []
    r = 0
    ncols = len(M[0]) if M else 0
    for c in range(ncols):
        k = None
        for i in range(r, len(M)):
            if M[i][c]:
                k = i
                break
        if k is None:
            continue
        M[r], M[k] = M[k], M[r]
        inv = pow(M[r][c], p - 2, p)
        M[r] = [x * inv % p for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c]:
                f = M[i][c]
                M[i] = [(a - f * b) % p for a, b in zip(M[i], M[r])]
        piv.append(c)
        r += 1
    return M[:r], piv


def rank(rows, p):
    if not rows:
        return 0
    return len(rref(rows, p)[0])


def kernel(rows, ncols, p):
    """Basis of {x : rows . x = 0}."""
    if not rows:
        return [[int(i == j) for j in range(ncols)] for i in range(ncols)]
    R, piv = rref(rows, p)
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [0] * ncols
        v[f] = 1
        for i, c in enumerate(piv):
            v[c] = (-R[i][f]) % p
        basis.append(v)
    return basis


def pmul(a, b, p):
    if not a or not b:
        return []
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                r[i + j] = (r[i + j] + x * y) % p
    return r


def ptrim(a):
    a = list(a)
    while a and a[-1] == 0:
        a.pop()
    return a


def pmod(a, m, p):
    a = ptrim([x % p for x in a])
    m = ptrim(m)
    inv = pow(m[-1], p - 2, p)
    while len(a) >= len(m):
        f = a[-1] * inv % p
        s = len(a) - len(m)
        for i, y in enumerate(m):
            a[s + i] = (a[s + i] - f * y) % p
        a = ptrim(a)
    return a


def pgcd(a, b, p):
    a, b = ptrim(a), ptrim(b)
    while b:
        a, b = b, pmod(a, b, p)
    if a:
        inv = pow(a[-1], p - 2, p)
        a = [x * inv % p for x in a]
    return a


def pad(a, n):
    a = list(a)
    return a + [0] * (n - len(a))
