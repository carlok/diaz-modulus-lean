"""Smallest |E+E| over E in [0,L], |E| = n, 0 in E, with no positive difference
represented three times (the monomial model of a configuration-free space).
Usage: python3 -I sumset_search.py"""
from itertools import combinations

def ok(E):
    d = {}
    for a, b in combinations(E, 2):
        d[b - a] = d.get(b - a, 0) + 1
    return max(d.values()) <= 2

def run(n, L):
    best, hits = None, []
    for rest in combinations(range(1, L + 1), n - 1):
        E = (0,) + rest
        if not ok(E):
            continue
        s = len({a + b for a in E for b in E})
        if best is None or s < best:
            best, hits = s, [E]
        elif s == best and len(hits) < 2:
            hits.append(E)
    return best, hits

for n, L in ((5, 8), (5, 16), (6, 10), (6, 18), (7, 20)):
    print(n, L, 3 * n - 3, run(n, L))
