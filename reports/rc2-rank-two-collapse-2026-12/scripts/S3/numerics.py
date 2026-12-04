# S3: exact enumeration of the intersection-number bookkeeping in pieces/S3.md.
# (4,5): components of Z (pure dim 2 in P^3 x P^4), multiplicity mu, numbers a=h1^2, b=h1h2, c=h2^2.
# Totals: sum mu*a = 5, sum mu*b = 10, sum mu*c = 10  (from (h1+h2)^5).
# Every component: a>=1, c>=1, b>=0, b^2 >= a*c (Hodge), hW = 4h1-h2 nef: 4a-b>=0, 4b-c>=0, 16a-8b+c>=0.
# Type I : 16a-8b+c = 0.
# Type II: kappa = h2-h1 nef: p=b-a>=0, s=c-2b+a>=0, p^2 >= a*s (Hodge).
# Claim: no multiset of components reaches the totals. Control: dropping the type constraints, solutions exist.
import itertools

def atoms(tot, typed=True):
    A, B, Cc = tot
    out = []
    for mu in range(1, A + 1):
        for a in range(1, A // mu + 1):
            for b in range(0, B // mu + 1):
                for c in range(1, Cc // mu + 1):
                    if b * b < a * c or 4 * a - b < 0 or 4 * b - c < 0 or 16 * a - 8 * b + c < 0:
                        continue
                    kinds = []
                    if not typed:
                        kinds = ['any']
                    else:
                        if 16 * a - 8 * b + c == 0:
                            kinds.append('I')
                        p, s = b - a, c - 2 * b + a
                        if p >= 0 and s >= 0 and p * p >= a * s:
                            kinds.append('II')
                    for k in kinds:
                        out.append((mu * a, mu * b, mu * c, (k, mu, a, b, c)))
    return out

def solutions(tot, atoms_):
    sols = []
    def rec(i, rem, chosen):
        if rem == (0, 0, 0):
            sols.append(list(chosen)); return
        for j in range(i, len(atoms_)):
            x, y, z, lab = atoms_[j]
            if x <= rem[0] and y <= rem[1] and z <= rem[2]:
                chosen.append(lab)
                rec(j, (rem[0] - x, rem[1] - y, rem[2] - z), chosen)
                chosen.pop()
    rec(0, tot, [])
    return sols

tot = (5, 10, 10)
typed = solutions(tot, atoms(tot, True))
print("(4,5) typed solutions:", len(typed))
for s in typed: print("  ", s)
untyped = solutions(tot, atoms(tot, False))
print("(4,5) control, Hodge + nef hW only, solutions:", len(untyped), " e.g.", untyped[:3])

# (5,5): components pure dim 3 in P^4 x P^4, x_j = h1^(3-j) h2^j, totals (5,10,10,5).
# hW = 4h1-h2, hW' = 4h2-h1. Row type I: hW^2 == 0 (both 16x0-8x1+x2 and 16x1-8x2+x3 vanish);
# row type II: kappa=h2-h1 nef (x0<=x1<=x2<=x3, kappa^2.h1, kappa^2.h2, kappa^3 >= 0).
# Column type I': hW'^2 == 0; column type II': h1-h2 nef. Row II and column II' together: h1 == h2.
T5 = (5, 10, 10, 5)
def ok55(x, rowt, colt):
    x0, x1, x2, x3 = x
    if x0 < 1 or x3 < 1 or x1 < 0 or x2 < 0: return False
    if x1 * x1 < x0 * x2 or x2 * x2 < x1 * x3: return False   # Khovanskii-Teissier for nef big h1, h2
    if rowt == 'I' and not (16 * x0 - 8 * x1 + x2 == 0 and 16 * x1 - 8 * x2 + x3 == 0): return False
    if colt == 'I' and not (16 * x3 - 8 * x2 + x1 == 0 and 16 * x2 - 8 * x1 + x0 == 0): return False
    if rowt == 'II':
        if not (x0 <= x1 <= x2 <= x3 and x2 - 2 * x1 + x0 >= 0 and x3 - 2 * x2 + x1 >= 0 and x3 - 3 * x2 + 3 * x1 - x0 >= 0): return False
    if colt == 'II':
        if not (x3 <= x2 <= x1 <= x0 and x1 - 2 * x2 + x3 >= 0 and x0 - 2 * x1 + x2 >= 0 and x0 - 3 * x1 + 3 * x2 - x3 >= 0): return False
    return True

at55 = []
for mu in range(1, 6):
    for x in itertools.product(range(0, 6), range(0, 11), range(0, 11), range(0, 6)):
        if mu * x[0] > 5 or mu * x[1] > 10 or mu * x[2] > 10 or mu * x[3] > 5: continue
        for rt in ('I', 'II'):
            for ct in ('I', 'II'):
                if ok55(x, rt, ct):
                    at55.append((tuple(mu * v for v in x), (rt, ct, mu, x)))
sols55 = []
def rec55(i, rem, ch):
    if rem == (0, 0, 0, 0): sols55.append(list(ch)); return
    for j in range(i, len(at55)):
        v, lab = at55[j]
        if all(v[k] <= rem[k] for k in range(4)):
            ch.append(lab); rec55(j, tuple(rem[k] - v[k] for k in range(4)), ch); ch.pop()
rec55(0, T5, [])
print("(5,5) admissible component atoms:", len(at55), " typed solutions:", len(sols55))
for s in sols55: print("  ", s)

# ---- intersection numbers of Z = (h1+h2)^5 in P^(d-1) x P^(l-1), exact, and the key classes ----
from math import comb
from fractions import Fraction
def inum(d, l, i, j):
    # integral over P^(d-1) x P^(l-1) of h1^i h2^j (h1+h2)^5 ; needs i + j + 5 = d + l - 2
    k = (d - 1) - i
    return comb(5, k) if 0 <= k <= 5 and j + (5 - k) == l - 1 else 0
def quad(d, l, u, v):  # (u h1 + v h2)^2 on Z (surface case)
    return u*u*inum(d,l,2,0) + 2*u*v*inum(d,l,1,1) + v*v*inum(d,l,0,2)
print("(4,5): h1^2, h1h2, h2^2 =", inum(4,5,2,0), inum(4,5,1,1), inum(4,5,0,2))
print("(4,5): (h2-h1)^2 =", quad(4,5,-1,1), "  (4h1-h2)^2 =", quad(4,5,4,-1))
x = [inum(3,7,3-j,j) for j in range(4)]
print("(3,7): h1^3, h1^2h2, h1h2^2, h2^3 =", x, " (h2-h1)^3 =", x[3]-3*x[2]+3*x[1]-x[0])
# (3,7) via the kernel bundle: 0 -> K -> C(x)O -> W(x)O(1) -> 0 on P^2, c(K) = (1+h)^-5 ; G = K(1)
c1K, c2K = -5, 15  # (1+h)^-5 = 1 - 5h + 15h^2
c1G, c2G = c1K + 2, c2K + c1K + 1
print("(3,7): c(K) = 1 %+dh %+dh^2 ; c(K(1)) = 1 %+dh %+dh^2 ; dual: c1^2 - c2 = %d (must be >= 0 if K(1) sits in a trivial bundle)" % (c1K, c2K, c1G, c2G, c1G*c1G - c2G))
y = [inum(5,5,3-j,j) for j in range(4)] if False else None
