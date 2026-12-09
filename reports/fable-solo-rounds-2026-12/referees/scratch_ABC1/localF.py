# Check local facts F1-F3 on all monomial (numerical semigroup) rings of genus <= 8.
# Modules are monomial; a module is a set of exponents closed upward; lengths = counts of differences.
def semigroups(gmax):
    # enumerate via gap sets: build tree by removing generators >= Frobenius (standard tree)
    res = []
    start = frozenset(range(0, 1))  # N itself represented by "all"
    def elems(gaps, bound):
        return [x for x in range(bound) if x not in gaps]
    stack = [frozenset()]
    while stack:
        gaps = stack.pop(); res.append(gaps)
        if len(gaps) == gmax: continue
        F = max(gaps) if gaps else -1
        bound = 2 * (F + 2) + 4
        S = set(elems(gaps, 4 * bound))
        for x in range(F + 1, 2 * (F + 2) + 2):
            if x == 0 or x not in S: continue
            # minimal generator?
            if any((x - a) in S and a in S and a != 0 and x - a != 0 for a in range(1, x)): continue
            stack.append(gaps | {x})
    return res

out = []; bad = 0; count = 0
for gaps in semigroups(8):
    if not gaps: continue
    count += 1
    F = max(gaps); c = F + 1; delta = len(gaps); R = 3 * c + 10
    S = {x for x in range(R) if x not in gaps}
    eta = 2 * delta - c
    K = {F - x for x in range(-R, R) if x not in S and F - x < R and F - x >= 0}
    K |= set(range(F + 1, R))
    assert min(K) == 0 and S <= K
    m = S - {0}
    mJ = {a + b for a in m for b in K if a + b < R} | set(range(c + 1, R))
    lenJ_m = len([x for x in range(R) if x in K and x not in m])
    t = len([x for x in range(R) if x in K and x not in mJ])  # length J / mJ
    pf = [x for x in range(-1, R) if x not in S and all((x + s) in S or x + s >= R for s in m)]
    tB = len(pf)
    B = {x for x in range(-1, R) if all((x + s) in m or x + s >= R for s in m)}
    lenB_O = len([x for x in B if x not in S and x < R - c])
    omB = {x for x in range(-R, R) if all((x + b) in K or x + b >= R for b in B if b < R - c)}
    omB = {x for x in omB if x >= 0}
    ok = (t == tB == lenB_O and t == eta + 1 - len([x for x in mJ if x not in m and x < R])
          and (eta == 0) == (t == 1)
          and omB == {x for x in mJ}
          and len(K - omB) == t
          and (eta != 1 or (t == 2 and mJ == m | set())))
    # length(J/O) = eta
    ok = ok and len(K - S) == eta
    if not ok:
        bad += 1; out.append(f"FAIL gaps={sorted(gaps)} eta={eta} t={t} tB={tB} lenBO={lenB_O}")
out.append(f"checked {count} numerical semigroups of genus <= 8; failures: {bad}")
open(__file__.replace('.py', '.out'), 'w').write('\n'.join(out) + '\n')
print('\n'.join(out[-20:]))
