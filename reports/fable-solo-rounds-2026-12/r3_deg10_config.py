"""For the five spaces listed in r3_deg10_genus3.out: search for a configuration X.Z in F with
X = span(x1, x2), x1, x2 polynomials over F_2 of degree <= k (k = 1..5), Z in P_(10-k), dim Z >= 3.
Only F_2-rational pencils are tried. Usage: python3 -I r3_deg10_config.py
"""
import re


def clmul(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r


def parse(term):
    v = 0
    for mono in term.strip().split("+"):
        v ^= 1 if mono == "1" else 1 << int(mono[2:])
    return v


spaces = [[parse(t) for t in line.split("F:")[1].split("|")]
          for line in open("r3_deg10_genus3.out") if line.strip().startswith("F:")]
for idx, F in enumerate(spaces):
    span = {0}
    for f in F:
        span |= {x ^ f for x in span}
    best = (0, None)
    for k in range(1, 6):
        zs = range(1, 1 << (11 - k))
        for x1 in range(1, 1 << (k + 1)):
            good1 = [z for z in zs if clmul(x1, z) in span]
            if len(good1) + 1 < 8:
                continue
            for x2 in range(x1 + 1, 1 << (k + 1)):
                cnt = 1 + sum(1 for z in good1 if clmul(x2, z) in span)
                d = cnt.bit_length() - 1
                if d > best[0]:
                    best = (d, (k, bin(x1), bin(x2)))
    print("space", idx + 1, "| largest dim Z over F_2-rational pencils of degree <= 5:", best[0], "at", best[1],
          "->", "CONFIGURATION" if best[0] >= 3 else "none found")
