# Referee D2: experiments on Theorem D (n = 6, 7; degree m = 2n - 4) over F_p.
import random, sys, itertools, time
import lin
from conf import find_config, perp

p = int(sys.argv[1]) if len(sys.argv) > 1 else 11
seed = int(sys.argv[2]) if len(sys.argv) > 2 else 1
lin.setp(p)
random.seed(seed)
out = []
def log(*a):
    s = " ".join(str(x) for x in a)
    print(s, flush=True)

def hankel(psi, m):
    return [[psi[i + j] for j in range(m + 1)] for i in range(m + 1)]

# ---------- E1: Sylvester / Hankel kernel check ----------
def e1(trials=30):
    m = 8
    bad = 0
    for _ in range(trials):
        rho = random.randint(1, m)
        w = lin.randpoly(rho, monic=True)
        # psi on P_{2m} vanishing on w P_{2m-rho}: random functional on complement
        rows = [lin.vec(lin.pmul(w, [0] * j + [1]), 2 * m + 1) for j in range(2 * m - rho + 1)]
        ann = lin.nullspace(rows, 2 * m + 1)  # functionals killing w P_{2m-rho}
        psi = [0] * (2 * m + 1)
        for a in ann:
            s = random.randrange(p)
            psi = [(x + s * y) % p for x, y in zip(psi, a)]
        H = hankel(psi, m)
        r = lin.rank(H)
        ker = lin.nullspace(H, m + 1)
        wP = [lin.vec(lin.pmul(w, [0] * j + [1]), m + 1) for j in range(m - rho + 1)]
        same = lin.rank(ker + wP) == len(wP) == len(ker)
        if ker and r < rho:
            g = ker[0]
            for k in ker[1:]:
                g = lin.pgcd(g, k)
            g = lin.trim(g)
            gP = [lin.vec(lin.pmul(g, [0] * j + [1]), m + 1) for j in range(m - r + 1)]
            same = lin.rank(ker + gP) == len(gP) == len(ker)
        if r <= m and not same:
            bad += 1
            log("  E1 mismatch rho", rho, "rank", r, "dimker", len(ker))
        if r > rho:
            bad += 1
            log("  E1 rank exceeds rho", rho, r)
    # random psi: kernel structure
    for _ in range(trials):
        psi = [random.randrange(p) for _ in range(2 * m + 1)]
        H = hankel(psi, m)
        ker = lin.nullspace(H, m + 1)
        r = m + 1 - len(ker)
        if ker:
            g = ker[0]
            for k in ker[1:]:
                g = lin.pgcd(g, k)
            g = lin.trim(g)
            gP = [lin.vec(lin.pmul(g, [0] * j + [1]), m + 1) for j in range(m - r + 1)]
            if not (lin.rank(ker + gP) == len(gP) == len(ker)):
                bad += 1
                log("  E1 random psi kernel not of form gP")
    log("E1 Sylvester/Hankel kernel check, m=8:", trials, "trials, mismatches:", bad)

# ---------- helpers ----------
def preimage(S, w, f0, m):
    """F = {f in P_m : f/f0 mod w in S}, i.e. f mod w in f0*S."""
    rho = len(w) - 1
    f0S = [lin.pmod(lin.pmul(f0, s), w) for s in S]
    # f mod w lies in span(f0S): f = sum a_i T^i ; linear map P_m -> A
    cols = [lin.pmod([0] * i + [1], w) for i in range(m + 1)]
    perpS = lin.nullspace(f0S, rho)  # functionals on A killing f0S
    rows = [[sum(phi[k] * cols[i][k] for k in range(rho)) % p for i in range(m + 1)] for phi in perpS]
    return lin.nullspace(rows, m + 1)

def Amul(a, b, w):
    return lin.pmod(lin.pmul(a, b), w)

def products(S, w):
    return [Amul(S[i], S[j], w) for i in range(len(S)) for j in range(i, len(S))]

def f0_prime_to(w, m):
    while True:
        f0 = lin.randpoly(m)
        g = lin.pgcd(f0, w)
        if len(lin.trim(g)) == 1 and f0[m] % p:
            return f0

def report_F(F, m, n, label):
    d2 = lin.rank(lin.span_products(F, m))
    t = time.time()
    cf = find_config(F, m, rmax=3)
    return d2, cf, time.time() - t

# ---------- E2: extremal family n = 6 (rho = 2c = 6, F contains w P_2) ----------
def e2(n=6, n_s1=60, max_hits=25):
    m = 2 * n - 4
    c = n - 3
    rho = 2 * c
    hits = 0
    stats = {"S3=S2": 0, "S3!=S2": 0}
    nocfg = 0
    for it in range(n_s1):
        w = lin.randpoly(rho, monic=True)
        f0 = f0_prime_to(w, m)
        one = [1] + [0] * (rho - 1)
        s1 = [random.randrange(p) for _ in range(rho)]
        base = [one, s1]
        if lin.rank(base) < 2:
            continue
        # enumerate s2 in A modulo span(1, s1), projectively
        comp = [e for e in ([0] * i + [1] + [0] * (rho - 1 - i) for i in range(rho)) if lin.rank(base + [e]) > lin.rank(base)]
        # choose complement basis greedily
        cb = []
        for e in comp:
            if lin.rank(base + cb + [e]) > len(base) + len(cb):
                cb.append(e)
        for coeffs in itertools.product(range(p), repeat=len(cb)):
            nz = [x for x in coeffs if x]
            if not nz or nz[0] != 1:
                continue
            s2 = [0] * rho
            for a, e in zip(coeffs, cb):
                s2 = [(x + a * y) % p for x, y in zip(s2, e)]
            S = [one, s1, s2]
            S2 = products(S, w)
            r2 = lin.rank(S2)
            if r2 <= c + 1:
                S3 = [Amul(x, y, w) for x in S for y in S2]
                r3 = lin.rank(S3)
                kind = "S3=S2" if r3 == r2 else "S3!=S2"
                F = preimage(S, w, f0, m)
                d2, cf, dt = report_F(F, m, n, "E2")
                fac = None
                hits += 1
                stats[kind] += 1
                if cf is None:
                    nocfg += 1
                    import json
                    with open(f'none_p{p}_seed{seed}_hit{hits}.json','w') as fh:
                        json.dump({'p':p,'w':w,'f0':f0,'S':S,'F':F,'m':m,'n':n}, fh)
                log(f"E2 n={n} hit {hits}: w={w} dimS2={r2} {kind} dimF={len(F)} dimF2={d2} "
                    f"(bound {3*n-3}) config={'NONE' if cf is None else ('deg', cf[0], cf[1], cf[2])} t={dt:.1f}s")
                if hits >= max_hits:
                    log("E2 summary:", stats, "without config:", nocfg)
                    return
    log("E2 summary:", stats, "without config:", nocfg, "s1 tried:", n_s1)

# ---------- E3: T4 stress test, genus-2 glued curves, random F in N ----------
def subalg_N(kind, m):
    """return (w, B basis in A=k[T]/(w)) for a codim-2 subalgebra"""
    pts = random.sample(range(p), 4)
    def lin_(a):
        return [(-a) % p, 1]
    if kind == "two nodes":
        a1, b1, a2, b2 = pts
        w = lin.pmul(lin.pmul(lin_(a1), lin_(b1)), lin.pmul(lin_(a2), lin_(b2)))
        conds = [(a1, b1), (a2, b2)]
        rho = 4
        # B = {u : u(a1)=u(b1), u(a2)=u(b2)}
        ev = lambda u, x: sum(cf * pow(x, i, p) for i, cf in enumerate(u)) % p
        rows = []
        for (a, b) in conds:
            rows.append([(pow(a, i, p) - pow(b, i, p)) % p for i in range(rho)])
        return w, lin.nullspace(rows, rho)
    if kind == "triple point":
        a1, a2, a3 = pts[:3]
        w = lin.pmul(lin.pmul(lin_(a1), lin_(a2)), lin_(a3))
        return w, [[1, 0, 0]]  # B = k
    if kind == "cusp t^3":
        a = pts[0]
        w = lin.pmul(lin.pmul(lin_(a), lin_(a)), lin_(a))
        return w, [[1, 0, 0]]
    if kind == "node+cusp":
        a1, b1, a2 = pts[:3]
        w = lin.pmul(lin.pmul(lin_(a1), lin_(b1)), lin.pmul(lin_(a2), lin_(a2)))
        rho = 4
        rows = [[(pow(a1, i, p) - pow(b1, i, p)) % p for i in range(rho)],
                [(i * pow(a2, i - 1, p)) % p if i else 0 for i in range(rho)]]  # u'(a2)=0
        return w, lin.nullspace(rows, rho)
    if kind == "tacnode":
        # A = k[T]/((T-a)^2 (T-b)^2), B = {u: u(a)=u(b), u'(a)=u'(b)}: genus 2
        a, b = pts[:2]
        w = lin.pmul(lin.pmul(lin_(a), lin_(a)), lin.pmul(lin_(b), lin_(b)))
        rho = 4
        rows = [[(pow(a, i, p) - pow(b, i, p)) % p for i in range(rho)],
                [(i * (pow(a, i - 1, p) - pow(b, i - 1, p))) % p if i else 0 for i in range(rho)]]
        return w, lin.nullspace(rows, rho)

def e3(n, kinds, per_kind=4):
    m = 2 * n - 4
    for kind in kinds:
        for t in range(per_kind):
            w, B = subalg_N(kind, m)
            # check B is a subalgebra
            prods = [Amul(x, y, w) for x in B for y in B]
            assert lin.rank(B + prods) == len(B), "not subalgebra"
            f0 = f0_prime_to(w, m)
            N = preimage(B, w, f0, m)
            # random n-dim subspace of N
            F = []
            while lin.rank(F) < n:
                v = [0] * (m + 1)
                for b in N:
                    s = random.randrange(p)
                    v = [(x + s * y) % p for x, y in zip(v, b)]
                if lin.rank(F + [v]) > len(F):
                    F.append(v)
            d2, cf, dt = report_F(F, m, n, "E3")
            log(f"E3 n={n} {kind}: dimN={len(N)} dimF2={d2} config={'NONE' if cf is None else ('deg', cf[0], cf[1], cf[2])} t={dt:.1f}s")

# ---------- E4: control, random F in P_m ----------
def e4(n, trials=3):
    m = 2 * n - 4
    for _ in range(trials):
        F = [lin.randpoly(m) for _ in range(n)]
        d2, cf, dt = report_F(F, m, n, "E4")
        log(f"E4 control n={n}: random F, dimF2={d2} config={'NONE' if cf is None else ('deg', cf[0], cf[1], cf[2])} t={dt:.1f}s")

if __name__ == "__main__":
    which = sys.argv[3] if len(sys.argv) > 3 else "all"
    log(f"p={p} seed={seed}")
    if which in ("all", "e1"):
        e1()
    if which in ("all", "e4"):
        e4(6); e4(7, 2)
    if which in ("all", "e3"):
        e3(6, ["two nodes", "triple point", "cusp t^3", "node+cusp", "tacnode"], 3)
        e3(7, ["two nodes", "triple point", "tacnode"], 2)
    if which in ("all", "e2"):
        e2(6)
