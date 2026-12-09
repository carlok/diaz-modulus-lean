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
Theorem D was not found in the sources read. The tier-1 label waited until Theorem D was
formalised; it now is (next section).

Lean, stage 1: Sylvester's theorem on Hankel forms, the first step of Theorem D, is proved over
any field as `Diaz.sylvester_hankel_kernel` (Prove2Me milestone 244). `referees/LEAN_LANDSCAPE.md`
sizes the rest.

## Theorem D in Lean (9 December 2026)

Theorem D is proved in Lean as
`Diaz.two_by_three_configuration_of_degree_2n_sub_4_of_finrank_sq_le`: over an algebraically
closed field k, an n-dimensional space F ⊆ k[X] of polynomials of degree ≤ 2n − 4, n ≥ 6, with
dim F² ≤ 3n − 3, has a 2 × 3 configuration. The configuration is stated in k[X]. It uses only
Lean's three standard axioms. Claude agents did the work: the plan, the statements, the proofs,
the publication and this port. Carlo Perassi set the scope.

**The plan.** 53 statements were frozen before any proof, in nine groups: configurations and the
reduction to degree exactly 2n − 4; generic linear algebra; the change of variable; Steps 1–3
(Hankel forms); bookkeeping in A = k[X]/(w); Lemma K and Step 6; Step 7 (n = 6); Corollary T4;
the two assemblies. The notes' projective change of T became one explicit map,
T_m f = X^m f(t + 1/X) at a t with w(t) ≠ 0, with its inverse, and "degree m" is not a
hypothesis of the headline: a common zero or a missing top degree is handled by the reduction.

**Lemmas G and H without curves.** The notes prove Corollary T4 with the singular curve C(w, B)
of arithmetic genus p and its dualizing sheaf. The Lean proof replaces Lemmas G and H by linear
algebra in A = k[X]/(w), over any field. The function is the ratio q₂/q₁ of two independent
polynomials of degree ≤ ρ − p whose classes lie in B^⊥, the orthogonal of the subalgebra B for the
residue pairing τ(uv), τ = coefficient of X^{ρ−1} of the remainder (Lemma Q:
`two_le_finrank_residue_orthogonal_degreeLT`). Proposition U
(`finrank_pencil_ker_subalgebra_mul_add_ge`) bounds the pencil by one duality count, the codimension
of a kernel being the rank of the transpose, and one family of relations (q̄₂b, −q̄₁b), b ∈ B. In
curve language this is Lemma G with all p − 2 auxiliary points at infinity.

**Two frozen statements were false.** The two-kernel lemma of Step 2 had no lower bound on n and
fails for n ≤ 1 (m = 2n − 4 truncates to 0 in ℕ; a counterexample with F = 0, w₁ = 1, w₂ = X). Its
form for n ≥ 2 is proved inside `hankel_ker_generators_dependent_of_not_two_by_three_configuration`,
its only user. The linear step of Lemma H had N and F exchanged in its conclusion (counterexample:
F = 0, N = U = constants). The corrected form is proved inside Corollary T4
(`exists_pencil_finrank_ker_ge_of_le_subalgebra_mul`), its only user. Both statements were dropped,
not edited, because frozen statements are not changed. A third, the equivalence of configurations
over k(X) and over k[X], is off the path and was not proved.

**The assembled check.** The other 50 statements were proved, published on Prove2Me and accepted,
and the headline was compiled with its whole import closure. In this library the 50 nodes are
`Diaz/Mirror/*.lean`, ported mechanically from the accepted submissions. One of them,
`hankel_form_eq_zero_on_degreeLT_iff`, is proved but used by no other node.

**On Prove2Me.** The headline is theorem `cd0e36e2-2036-5876-bd35-18aaf5c3108e`, milestone 245.
Milestones 246–249: Steps 1–3 (`exists_fixed_scheme_of_not_two_by_three_configuration`,
`7a8d978b-2de6-5359-b677-7660590881c7`), Corollary T4 in pencil form
(`exists_pencil_finrank_ker_ge_of_le_subalgebra_mul`, `08e9a65d-211e-526d-b831-f31d1281b219`),
Lemma K (`exists_codim_two_ideal_of_finrank_sq_eq_succ`, `8b2bc088-25ca-58db-a0ae-cc663fce85b3`)
and Step 7 (`exists_quadratic_divisor_pencil_of_finrank_eq_six`,
`f7951796-7bb4-5bc1-9b2f-2930748783cf`).

**Tier.** Carlo's gate (9 December 2026): Theorem D is tier 1, "not found in the sources read, not
routine", once it is in Lean and in the blueprint. Both now hold. The sources read are
Couvreur–Zémor (arXiv:2408.00183), Tanısalı–Wessel (arXiv:2609.06822) and Bachoc–Couvreur–Zémor
(arXiv:1709.00087); all three stop at dim F² ≤ 3n − 4. The blueprint has the proof in chapter 14
and the label in chapter 15 ("Results not found in the sources read"). The name "Theorem D" here is
the notes' name. It is not the Theorem D of `docs/results-diaz.md` (the barrier ℒ_u).

## Palomar pre-check and Castelnuovo theory (9 December 2026)

**Pre-check.** A draft Palomar submission of Theorem D went to two blind readers, Claude agents
applying Palomar's notability anchors. Both gave 3 of 5 (`rejected`), and both, independently,
named the same gap: Castelnuovo theory. Through the curve dictionary, F gives a rational curve C
of degree ≤ 2r − 2 in ℙʳ (r = n − 1); dim F² ≤ 3r says C lies on at least C(r − 1, 2) quadrics,
the count for a surface scroll; and a configuration is a 2 × 3 matrix of linear forms whose minors
vanish on C. Neither reader decided whether Theorem D follows from that theory. They also asked
for Wessel (arXiv:2405.10724). Summary: `castelnuovo/PRECHECK_VERDICT.md`.

**Two prior-art readings.** Two further Claude agents (not humans) then read the Castelnuovo
literature: the first (`castelnuovo/CASTELNUOVO.md`), and a second that tried to refute it
(`castelnuovo/CASTELNUOVO_R2.md`). The second confirmed the first, with refinements. What both
support, or what the second checked at the source:

- Theorem D does not follow from the printed results read: Park (arXiv:1909.04859: (1.1) p. 2,
  Thms. 1.2–1.4 pp. 2–3, Prop. 3.1 p. 5), Pereira–Pirio (arXiv:1107.0595, Props. 2.3.2 p. 66 and
  2.3.14 p. 73, with Eisenbud–Harris 1982 as cited there), Petrakiev (arXiv:math/0604517, Lemma 3.3
  p. 10) and Han–Kwak–Lee (arXiv:2512.14454, Tables 1–2 pp. 2–3, Thms. A, F).
- Range. The generalized Castelnuovo lemma applied to points of the curve gives a configuration
  for dim F² ≤ 3n − 5; at dim F² = 3n − 4 Park's Proposition 3.1(2), the case k = c of its
  hypothesis 1 ≤ k ≤ c in characteristic 0, gives only that the curve is arithmetically
  Cohen–Macaulay; dim F² = 3n − 3 is the case k = c + 1, beyond Proposition 3.1, and no printed
  result read reaches it. For base-point-free F of degree exactly 2n − 4, Park's (1.1) already
  forces dim F² ≥ 3n − 4, so the first range is empty there.
- Park, Petrakiev and Han–Kwak–Lee work in characteristic 0; Theorem D holds over every
  algebraically closed field.
- A configuration does not put C on a surface of minimal degree: rational curves with r − 2 general
  nodes, at 3n − 4, lie on none for r ≥ 6 (on a scroll they would have class 2H, as Han–Kwak–Lee
  Thm. F prints independently). For r = 5 the Veronese surface occurs, exactly when
  O_C(1) ≅ ω_C^{⊗2}.
- Sharpness: at n = 6 a configuration-free F of degree 8 with dim F² = 16 = 3n − 2 exists (one node
  f(3) = 7f(−5), F of codimension 2 in its space; checked exactly over ℚ in
  `castelnuovo/sharp_n6.py`, output `castelnuovo/sharp_n6.out`). For n ≥ 7 sharpness is open.
- The function-field Freiman papers (Couvreur–Zémor, Tanısalı–Wessel, Wessel 2024) stop at
  3k − 4 or below.

**Outcome.** The statement was not found in the sources read, which now include Castelnuovo
theory. Blueprint chapter 14 has a section "Relation to Castelnuovo theory" with the geometric
form and the sharpness example, and chapter 15 names these sources and the range. The tier label
is unchanged; it still rests on "not found in the sources read", and no human has checked the
readings.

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
