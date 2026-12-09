# Ranking rubric for chapter 14 (fixed 2026-10-15, before any ranking)

Evidence: `RANKING_EVIDENCE.md` (statements, source lines, sketches and numbers for every candidate). Background:
`NOT_IN_LITERATURE.md`, `R4_CHECK.md` (referee report on Theorems A and B), `R6_LIT_CHECK.md`, `R8_LIT_CHECK.md`,
`R10_LIT_CHECK.md`, `R12_LIT_CHECK.md`, and the notes `R4_NOTES.md`, `R8_NOTES.md`, `R10_NOTES.md`, `R12_NOTES.md`.

## Tiers

The approved plan proposed "more than a page on paper" as the tier-1 test. That would demote Theorem A, whose proof is
about ten lines, so length is not used. Instead:

- **Tier 1, not routine:** the result is not a substitution into a printed theorem or an immediate combination of
  earlier results, and its proof contains at least one step that a specialist would not call routine (a
  classification, a new invariant, a structural or extremal argument), whatever its length.
- **Tier 2, short:** a substitution into a printed theorem, an immediate corollary of earlier results (printed or in
  the library), or a direct computation.

## Entries (one per idea; special cases checked against the statements and folded in)

Current tier 1:
- **E1. Theorem B** (10.6) with its key Lemma 10.2: the four-dimensional extensions of H₀ that carry a configuration
  are exactly those containing u², ū² or some 1/(u − a).
- **E2. Separation** (10.16), with its consequences Theorem A (10.1, via Corollary 10.21 at K = Q̄) and the period
  theorem 12.3 (w = iπ over F = Q̄(u)): numbers algebraically independent over F never enter a configuration.
- **E3. Laurent hulls** (10.28), with the power hulls (10.14, the case S = {0, ±1, ±k}: "the strong six exponentials
  route stops at u³") and their tier-2 consequences 10.30, 10.31.
- **E4. The normal form** of 2×2 configurations in H₀ (10.22).
- **E5. Generic quadratic relations** (12.2): every quadratic relation at (1, u, ū, iπ) is a multiple of the norm
  form.
- **E6. The shape of a counterexample** (12.5, 12.6): no vanishing coefficient; the only singular pencil is the norm
  form.

Promotion candidates from tier 2:
- **C1. Case I classified** (10.38–10.40 every involution, 10.47 index one, 10.48 degree bound, 10.49 index two, 10.50): a five-dimensional space
  containing a four-term progression with rational ratio is visible to Theorem B or is an involution space.
- **C2. Case II, degree one** (10.42–10.45): the conjugation-stable spaces with a degree-one configuration are exactly
  the real pencil spaces W(λ, f), and one of them is invisible with no progression.
- **C3. Case II beyond degree one** (10.52–10.61): W₁ (conjugation-stable, invisible, no degree-one factor), the
  two-orbit family, no factor of degree ≥ 3, visibility for Laurent f.
- **C4. Everything else in the second list** (10.9/10.10, 10.21/10.23/10.26, 10.30/10.31, 10.35, 11.1/11.2, 13.3/13.4,
  13.6/13.7/13.10, 13.11, 13.20–13.22): a yes/no on promotion only, one line each.

## Scores (1–3 each; one sentence of justification per score, citing the evidence)

1. **Distance from print.** 1: an extension of a printed statement by one step; 2: a converse or a generalisation of
   printed special cases; 3: no printed statement of the same kind.
2. **Depth.** 1: a direct computation; 2: one idea beyond computation; 3: a classification or a structural argument with
   several ideas.
3. **Reach.** What it settles about the configuration method (Roy's strong six exponentials theorem, the six
   exponentials theorem) near a point of a circle, and how general it is. 1: one family; 2: a class of spaces or a field
   of definition beyond Q̄; 3: a complete answer to a natural question (a classification or a barrier).
4. **Fertility.** Use and generalisation inside the library (the "users" numbers, and later results that build on it).
   1: none; 2: some; 3: the base of later work.

**Caveat column (not scored): robustness of "not found".** Refereed (R4_CHECK), several literature checks, or one
check; and how close the nearest printed statement is.

## Output of each referee

1. A table: entry, four scores, total, caveat.
2. The ranking of the tier-1 entries (E1–E6, plus any C-entry promoted), with one sentence per place.
3. For each C-entry: promote or not, with the reason. For C4, one line per item.
4. Anything in the evidence that looks wrong (a misstatement, a wrong special-case relation): list it.

Ranks are editorial judgments; the chapter will say so.

## 2026-11-22 re-examinations (Carlo's gates)

- Theorem F with NF: tier 2 (`nf-reexam/VERDICT.md`).
- Case I (C1): tier 2 (`casei-reexam/VERDICT.md`).
- Theorem E: tier 2 (`e-reexam/VERDICT.md`). **Tier 1 is empty.** Public texts: one list by referee totals.
