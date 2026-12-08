"""Monomial test of the ratio form in NOTE-40.md: is |E+E| + 2*tau(E) >= 4n - 4 ?

For F_E = span(T^e : e in E), tau(F_E) = max over d != 0 of #{e : e, e+d in E} (order argument of Theorem A).
Exhaustive over E in [0, L] containing 0. Usage: python3 -I ratio_form_check.py
"""
from itertools import combinations

for n, L in ((3, 12), (4, 14), (5, 16), (6, 18), (7, 19), (8, 20), (9, 20), (10, 20)):
    best, arg, count = None, None, 0
    for rest in combinations(range(1, L + 1), n - 1):
        E = (0,) + rest
        d = {}
        for a, b in combinations(E, 2):
            d[b - a] = d.get(b - a, 0) + 1
        tau = max(d.values())
        v = len({a + b for a in E for b in E}) + 2 * tau - (4 * n - 4)
        count += 1
        if best is None or v < best:
            best, arg = v, (E, tau)
    print(f"n={n} window=[0,{L}] sets={count} min of |2E|+2tau-(4n-4) = {best} at E={arg[0]} tau={arg[1]}")
