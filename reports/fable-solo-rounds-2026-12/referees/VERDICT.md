# Blind referees on the solo-round results (2026-12-09)

Four independent Claude agents (Opus), two per packet, each given only the packet and
`../RANKING_RUBRIC.md`. Packets: `PACKET_D.md` (NOTE-R3 §1, §3.1, §4), `PACKET_ABC.md`
(NOTE-R3 §1, Lemma H; NOTE-R4 §2; NOTE-R5 §2–3). Self-grading and file pointers removed.

| object | referee | verdict | score | tier |
|---|---|---|---|---|
| Theorem D | R_D1 (step by step) | correct with fixable gaps | 9/12 (2/3/2/2) | 1, borderline |
| Theorem D | R_D2 (adversarial) | correct with fixable gaps | 8/12 (2/3/2/1) | 1, borderline |
| Prop. A, Th. B, C | R_ABC1 (step by step) | correct with fixable gaps | 7/12 | 2 |
| Prop. A, Th. B, C | R_ABC2 (adversarial) | correct with fixable gaps | 7/12 (2/2/2/1) | 2 |

**No mathematical error found.** Gaps to fix in the notes:
- D: cite Sylvester (Iarrobino–Kanev Th. 1.44) and Serre GACC IV §1; Lemma G needs duality for
  h⁰(M) ≥ 2; Step 7: say 𝔠 is the conductor, and the final quadratic needs k algebraically closed.
- A–C: cite Max Noether for Gorenstein curves and the hyperelliptic dichotomy; write out
  a(h) = 6 − 3 at g = 4 and End(ω₁) = O₁ in Case B; "dim N² = 3g + 3" is stated, unused.
- Packet artefact, not a gap: Lemma G was cut off in PACKET_ABC (it is not used there).

**Machine checks by the referees:** D: 71 test spaces over F₇, F₁₁ (n = 6, 7), no counterexample;
one F₇ case has its configuration only over F₄₉, as Step 7 predicts; Sylvester's form tested
exhaustively over F_p. A–C: 28 local rings and 10 rational curves of genus 4–6, two of them with
two non-Gorenstein points (Case A, which the note had not run).

**Prior art.** D: nearest is Couvreur–Zémor, arXiv:2408.00183 (function-field 3k − 4); Theorem D
is one step past it (3n − 3). Closest in method: Tanısalı–Wessel, arXiv:2609.06822 (abstract only
read by both); its body must be read before any "not found" claim. A–C: same L = L₁ ⊗ L₂ method as
Saint-Donat and Eisenbud–Koh–Stillman; Case B's local fact is the printed almost-Gorenstein
characterisation. Statements not found in the sources read.

**Blindness note.** R_D1 first saw the Tanısalı–Wessel title in the shared ctx search index (put
there by R_D2), then fetched it itself; it read no other referee material.

**Status.** All four pass at the usual level (correct; 7–9/12). Theorem D: two referees say tier 1,
borderline; this is a candidate, not a claim, until Tanısalı–Wessel is read and Carlo's gate.
A–C: tier 2, "not found in the sources read, routine".

**Prior-art read (2026-12-09; the full report is kept locally with the errata list).** Tanısalı–Wessel (arXiv:2609.06822) and
Couvreur–Zémor (arXiv:2408.00183) read in full from the TeX sources. Both need dim S² ≤ 3k − 4.
Theorem D, the 3n − 3 range, configurations and Lemma K: not found in the sources read. Overlap:
TW's weight is the Sylvester rank in genus 0 and their Prop. [prop:m_dimension] is Step 1's
isotropy bound; in genus 0, TW Theorem B gives Step 3's F² ⊇ w·P_{2m−ρ} only for dim F² = 3n − 4
and n ≤ 8. Not in TW: the kernels of B_ψ, Step 2, Steps 4–7. So the two referees' borderline
tier 1 for Theorem D survives this read; it still needs Carlo's gate.

**Errata candidates** in the two papers: a list from one reader is kept locally until a second reader checks it.

**Carlo's gate (2026-12-09).** Lean scope: Sylvester's Hankel-kernel theorem first, as a standalone
Apache-2.0 library piece, then Theorem D in stages, each released on Prove2Me and in the mirror;
A–C wait. Tier: Theorem D becomes tier 1 ("not found in the sources read, not routine") once it
is formalised and in the blueprint (the Theorem E condition); until then tier 2 everywhere.
