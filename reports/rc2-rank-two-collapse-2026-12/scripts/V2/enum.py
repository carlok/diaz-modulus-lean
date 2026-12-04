# V2: independent exact enumeration of S3 step 4, and its generalisation to shape (4,N) over N-dim W.
# Components: (type, a, b, c) = (h1^2, h1h2, h2^2) on the normalisation, multiplicity mu >= 1.
# Sums: sum mu*(a,b,c) = (N, C(N,2), C(N,3))  [class (h1+h2)^N in P^3 x P^(N-1)].
# All: a>=1, c>=1, b>=0, b^2>=a*c.  h_W = (N-1)h1 - h2.
# Type I : h_W^2 = 0.   Type II: h2 = h1 + kappa, p=b-a>=0, s=c-2b+a>=0, p^2>=a*s (unless hodgeII=False).
from math import comb
import itertools

def comps(N, A, B, Cc, hodgeII=True, needc=True):
    out = []
    for a in range(1, A+1):
        for b in range(0, B+1):
            for c in range((1 if needc else 0), Cc+1):
                if b*b < a*c: continue
                hw = (N-1)**2*a - 2*(N-1)*b + c
                if hw == 0: out.append(('I', a, b, c))
                p, s = b-a, c-2*b+a
                if p >= 0 and s >= 0 and (not hodgeII or p*p >= a*s):
                    out.append(('II', a, b, c))
    return out

def solutions(N, hodgeII=True, needc=True):
    A, B, Cc = N, comb(N,2), comb(N,3)
    cs = comps(N, A, B, Cc, hodgeII, needc)
    sols = []
    def rec(i, ra, rb, rc, acc):
        if ra == 0 and rb == 0 and rc == 0:
            sols.append(list(acc)); return
        if ra <= 0 or i >= len(cs): return
        t, a, b, c = cs[i]
        mu = 0
        while mu*a <= ra and mu*b <= rb and mu*c <= rc:
            if mu: acc.append((mu,)+cs[i])
            rec(i+1, ra-mu*a, rb-mu*b, rc-mu*c, acc)
            if mu: acc.pop()
            mu += 1
    rec(0, A, B, Cc, [])
    return sols

for N in range(3, 8):
    s = solutions(N)
    print(f"N={N}: sums=({N},{comb(N,2)},{comb(N,3)}), sum h_W^2 = {comb(N,3)}; feasible component lists: {len(s)}",
          (s[:3] if s else ''))
print("N=5 without Hodge on type II:", solutions(5, hodgeII=False))
print("N=5 allowing c=0:", solutions(5, needc=False)[:5])
