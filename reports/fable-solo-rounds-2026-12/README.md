# Solo rounds on configuration-free spaces (December 2026)

Five timed rounds of plain-English mathematics written by one Claude model (Claude Fable 5.2)
working alone, 6–7 December 2026: 20, 40, 80, 34 (of 128, stopped early) and 60 minutes. No
Lean, no agents. Grades in the notes are the author's own. Theorem D and Proposition A with
Theorems B and C were refereed on 9 December 2026 (below); nothing else here is refereed.

## The question

k = Q̄, K = k(T). For a k-subspace F ⊂ K of dimension n, a **configuration** is a pair X, Z of
subspaces of dimensions 2 and 3 with XZ ⊂ F. Let m(n) be the least dim F² over
configuration-free F. Known before: m(n) ≥ 3n − 3 (Park 2015, via the referees of RC2).

**Target (S):** for n ≥ 6, configuration-free implies dim F² ≥ 3n − 2. Still open.

## What the rounds found (unrefereed)

| Round | File | Main content |
|---|---|---|
| 20' | `NOTE.md` | m(5) = 12; m(n) ≤ 4n − 7 |
| 40' | `NOTE-40.md` | dictionary with projective curves; m(n) ≤ 4n − 8 (conditional); conjecture m(n) = 4n − 8 |
| 80' | `NOTE-R3.md` | Theorem C′: m(n) ≤ 4n − 8 unconditional; Theorem D: (S) in degree 2n − 4; partial reduction in degree 2n − 3 |
| 34' | `NOTE-R4.md` | Proposition A: complete systems of degree 2g + 1 on Gorenstein curves of genus ≥ 4 have a configuration; the brief's gonality route is false |
| 60' | `NOTE-R5.md` | Theorems B, C: the same on every integral curve of genus ≥ 4, so the complete case of degree 2n − 3 is closed |

Open: degree 2n − 3 when F is not complete on its image curve, and degree 2n − 2. m(6) = 16 is
open.

`PROMPT-R3.md` and `PROMPT-R4.md` are the briefs the model wrote for itself between rounds.
`PROMPT-R4.md` starts with a correction: one of its claims (T3) is false.

## Referees and Lean (9 December 2026)

Four blind referees, independent Claude agents, two per packet (`referees/`). Each saw only its
packet and the scoring rubric.

| Object | Verdicts | Scores | Tier |
|---|---|---|---|
| Theorem D (degree 2n − 4) | correct with fixable gaps, twice | 9 and 8 of 12 | 1, borderline |
| Proposition A, Theorems B, C | correct with fixable gaps, twice | 7 and 7 of 12 | 2 (routine) |

No mathematical error was found; the gaps are missing citations and short computations left to
the reader (`referees/VERDICT.md`). The closest prior work, Couvreur–Zémor (arXiv:2408.00183) and
Tanısalı–Wessel (arXiv:2609.06822), was read in full: both stop at dim S² ≤ 3 dim S − 4, and
Theorem D was not found in the sources read. The tier-1 label waits until Theorem D is
formalised.

Lean, stage 1: Sylvester's theorem on Hankel forms, the first step of Theorem D, is proved over
any field as `Diaz.sylvester_hankel_kernel` (Prove2Me milestone 244). `referees/LEAN_LANDSCAPE.md`
sizes the rest.

## Erratum found in the literature

**E1.** arXiv:1403.4167 (Feital Abrantes–Contiero–Martins), the genus-5 example after the
gonality theorem: the printed ring k[tu² + tu³, …], u = t − 1, gives a curve of arithmetic
genus 2, not 5. Details and status in `NOTE-R5.md`, section "Errata found in the literature".
Checked on the arXiv source only; the original source of the example was not read.

## Scripts

Python 3 standard library only, exact arithmetic over small prime fields. Each `*.py` file has
its usage line in the docstring; each `*.out` file is the output of the run described in the
notes. These are explorations and checks, not proofs. The `r4_kunz_cfm_*.out` files end in a
crash, recorded on purpose: that run exposed the misprint E1.

## Licence and disclosure

Apache-2.0, like the repository. Written by a Claude model; Carlo Perassi ran the rounds.
