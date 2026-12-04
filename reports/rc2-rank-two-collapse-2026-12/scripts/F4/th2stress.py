# F4: exact stress test (over F_p) of S2 Theorem 1 (d >= 3: l - beta <= N - 1) and Theorem 2
# (d >= 4, x_max <= 1: l - beta <= N - 2), with N = dim W, W = span of all r.c.
# Theorem 1's proof works verbatim over F_p (any non-base point t in P^1(F_p)); Theorem 2 needs F_p-bar, so a
# violation of (2) over F_p must be re-checked over the closure before it counts.
import sys, random, itertools
src = open(sys.argv[4]).read()
src = "def padd" + src.split("def padd", 1)[1].split("def analyse")[0]
p = int(sys.argv[1]); NT = int(sys.argv[2]); random.seed(int(sys.argv[3]))
exec(src)
def randpoly(deg): return [random.randrange(p) for _ in range(deg+1)]
def randvec(deg): return (randpoly(deg), randpoly(deg))
cnt = {}; viol = []
for trial in range(NT):
    d = random.choice([3, 4, 5]); l = random.choice([3, 4, 5, 6, 7])
    dx = random.choice([1, 2, 3]); dy = random.choice([0, 1, 2, 3])
    if 2*(dx+1) < d or 2*(dy+1) < l: continue
    X = [randvec(dx) for _ in range(d)]; Y = [randvec(dy) for _ in range(l)]
    L = dx + dy + 1
    Rl = rank_mod([coeffvec(X[i][0], L) + coeffvec(X[i][1], L) for i in range(d)])
    Cl = rank_mod([coeffvec(Y[j][0], L) + coeffvec(Y[j][1], L) for j in range(l)])
    if Rl != d or Cl != l: continue
    N = rank_mod([coeffvec(dot(X[i], Y[j]), L) for i in range(d) for j in range(l)])
    xs = []; bs = []
    for e in projpoints(d):
        r = comb(X, e)
        xs.append(d - rank_mod([coeffvec(det2(X[i], r), 2*L) for i in range(d)]))
        bs.append(l - rank_mod([coeffvec(dot(r, Y[j]), 2*L) for j in range(l)]))   # dim C cap (Kr)^perp
    for f in projpoints(l):
        c = comb(Y, f)
        bs.append(l - rank_mod([coeffvec(det2(Y[j], c), 2*L) for j in range(l)]))
    xmax, bmax = max(xs), max(bs)
    if xmax >= d: continue  # R in one K-line
    k1 = l - bmax <= N - 1
    key = ('d=%d' % d, 'x<=1' if xmax <= 1 else 'x>=2')
    cnt[key] = cnt.get(key, 0) + 1
    if not k1: viol.append(('Th1', d, l, N, xmax, bmax, X, Y))
    if d >= 4 and xmax <= 1 and not (l - bmax <= N - 2): viol.append(('Th2', d, l, N, xmax, bmax, X, Y))
    if d >= 4 and xmax <= 1:
        cnt[('Th2 tight (l-b = N-2)',)] = cnt.get(('Th2 tight (l-b = N-2)',), 0) + (l - bmax == N - 2)
print(sorted(cnt.items(), key=str)); print('p =', p, 'violations:', len(viol))
for v in viol[:3]: print(v)
