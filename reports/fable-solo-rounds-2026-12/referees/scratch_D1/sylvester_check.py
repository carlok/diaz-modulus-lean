# Exhaustive check of the form of Sylvester's theorem used in Step 1:
# for psi != 0 in P_{2m}^*, with Hankel form B(f,g) = psi(fg) on P_m of rank rho,
# either rho = m+1, or ker B = w P_{m-rho} for a form w of degree rho (affine degree <= rho)
# and psi vanishes on w P_{2m-rho}.
import itertools, sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from ff import rank, kernel, pgcd, pmul, pad


def check(p, m):
    bad = 0
    count = {}
    for psi in itertools.product(range(p), repeat=2 * m + 1):
        if not any(psi):
            continue
        H = [[psi[i + j] for j in range(m + 1)] for i in range(m + 1)]
        rho = rank(H, p)
        count[rho] = count.get(rho, 0) + 1
        if rho == m + 1:
            continue
        K = kernel(H, m + 1, p)
        g = K[0]
        for v in K[1:]:
            g = pgcd(g, v, p)
        ok = len(K) == m - rho + 1 and len(g) - 1 <= rho
        # kernel == g * P_{m-rho}
        span = [pad(pmul(g, [0] * j + [1], p), m + 1) for j in range(m - rho + 1)]
        ok = ok and all(len(s) == m + 1 for s in span)
        ok = ok and rank(span, p) == len(K) and rank(span + K, p) == len(K)
        # psi vanishes on g * P_{2m-rho}
        for j in range(2 * m - rho + 1):
            q = pad(pmul(g, [0] * j + [1], p), 2 * m + 1)
            if len(q) > 2 * m + 1 or sum(a * b for a, b in zip(q, psi)) % p:
                ok = False
        if not ok:
            bad += 1
            if bad < 5:
                print('counterexample', psi, rho, g)
    print(f'p={p} m={m}: functionals by rank {dict(sorted(count.items()))}, failures {bad}')


check(5, 3)
check(3, 4)
check(2, 5)
