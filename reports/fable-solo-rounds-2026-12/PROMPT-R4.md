# Round 4 brief (written 2026-12-07, after round 3; run the same day, stopped at 34 minutes)

> **Correction after round 4 (see `NOTE-R4.md`).** Read this before reusing the brief.
> - **T3 is false as written.** Rational curves of genus 5 with gonality 5 are in print
>   (arXiv:1403.4167, section 5), so "a(h) ≤ p − 1 on every rational curve of genus p ≥ 4"
>   fails at p = 5. Use the mechanism of Proposition A instead (a section of ω²L⁻¹ and linkage),
>   and the sketches of NOTE-R4 §3 for non-Gorenstein curves.
> - **T1(a) is settled** (Gorenstein: NOTE-R4 §2; non-Gorenstein: a quoted theorem). T1(b) and
>   T2 are untouched.
> - Section 3, item 2 asked about the wrong genus: the examples start at genus 5, and the
>   candidate counterexample to (S) is in degree 11 (n = 7), not degree 9. The machine test on
>   it is void (curve mis-transcribed); take the equations from the PDF.
> - Section 3, item 1 is unfinished: the statement of Park's Th. 1.4 must be read from the PDF
>   (the HTML reader drops displayed statements).

For Claude, working alone. Budget: what Carlo gives at launch (128 minutes was mentioned).
Read this file, then `NOTE-R3.md` sections 3, 4, 5.1 and 6. Do not re-derive them.

## 0. Rules (unchanged)

- Plain English mathematics with complete proofs. No Lean. No agents unless Carlo says so.
- Exact machine checks are welcome and cheap (see section 4). Python stdlib, PARI at
  `gp`. curl, wget and WebFetch are blocked: use the context-mode tools.
- Clock: `date -u` at the start and after every block. Thinking costs little wall-clock time;
  tool calls and long writes cost most. Re-read the main proof at half time.
- Deliverables: `NOTE-R4.md`, scripts with outputs, memory note updated, final message under
  500 words. Nothing is published, pushed or posted. No contact with anyone.
- Wording: never "new", "novel", "first". "Not found in the sources read", and only after the
  reading in section 3. State that Claude wrote it. Grade honestly at the end.

## 1. Where things stand

k = Q̄, F ⊂ k(T) of dimension n, degree m (F ⊂ P_m, no common zero). Configuration: X, Z of
dimensions 2 and 3 with XZ ⊂ F; τ(F) = max dim(F ∩ h⁻¹F). m(n) = min dim F² over
configuration-free F. Known: m(n) ≥ 3n − 3 (C9, by the referees from Park 2015), m(5) = 12,
m(n) ≤ 4n − 8 (Theorem C′, unconditional).

**Target (S):** for n ≥ 6, configuration-free ⟹ dim F² ≥ 3n − 2. Test bed: m(6) = 16.

| degree | spaces with dim F² = 3n − 3, n ≥ 6 |
|---|---|
| ≤ 2n − 5 | configuration (trivial) |
| 2n − 4 | configuration (Theorem D, NOTE-R3 §4; unrefereed) |
| 2n − 3 | open; see below |
| 2n − 2 | open; scouting only |
| ≥ 2n − 1 | configuration (Theorem E of NOTE-40, conditional on two quoted theorems) |

Tools already proved (NOTE-R3): Lemma H (F ⊂ H⁰(C, L), e = codimension:
dim(F ∩ h⁻¹F) ≥ n − e − a(h)); Lemma G (a(h) ≤ p for some h, p ≥ 2); Lemma P (nodes and cusps:
a(h) ≤ ⌊(g + 3)/2⌋); Lemma K; Lemma M (Green's H⁰-lemma on an integral curve, also with a
torsion-free second factor); the Hankel kernel facts of §4 Steps 1–3.

Degree 2n − 3, from Proposition N. C₀ = image curve, p₀ its arithmetic genus,
N = H⁰(C₀, O(1)), e = n − 2 − p₀ = codimension of F in N = codimension of F² in N².
- e = 0: F complete, genus p = n − 2, degree 2p + 1. Configuration as soon as a(h) ≤ p − 1.
- e = 1: impossible if the base point has multiplicity ≤ 3 or 𝔪 = conductor. Never at n = 6.
- e ≥ 2: every ψ ∈ (N²)^* killing F² has F_ψ (dimension ≥ p₀ + 2) with a base point.
- e = n − 2 occurs: F = P_a + wP_b (curve on a scroll), with a configuration.
- F₂ enumerations at n = 6 found no space with e = 1, 2, 3.

## 2. Targets, in this order

**T1. n = 6, degree 9: every F with dim F² = 15 has a configuration.**

(a) e = 0. Claim to prove: *every integral projective curve of arithmetic genus 4 has h with
a(h) ≤ 3.* Sketch, **unverified**:
- Gorenstein, not hyperelliptic: the canonical model in P³ is a complete intersection of a
  quadric and a cubic. A line of the quadric meets the cubic in a scheme D of length 3 on C.
  With Hartshorne's generalized divisors and Riemann–Roch, O(D) is torsion-free of degree 3 with
  two sections. Hyperelliptic: degree 2.
- Not Gorenstein at x (type ≥ 2): take s ∈ H⁰(𝔪_xω) vanishing at p − 3 general points and at one
  more of its zeros; the pencil ⟨s, s′⟩ in H⁰(ω(−ΣQ_i)) cannot generate ω at x, so
  a(h) ≤ p − 1. To check: that the extra zero can be taken at a smooth point; that ω is
  globally generated; the case p = 3.
Then Lemma H gives τ ≥ 3. For general p the Gorenstein case needs a (p − 1)-secant P^{p−3} of
the canonical curve: Brill–Noether existence on singular curves (look it up; planar
singularities should be fine).

(b) e = 2, 3, 4 (image genus 2, 1, 0): the "moving kernel" case of NOTE-R3 §5. For ψ ∈ Ψ of
even rank 2j, the maps z ↦ (w₁ + cw₂)z from P_{m−2j} to P_m/F have rank ≤ n − 2 − j on a space
of dimension 2(n − 2 − j) + 2. This is a pencil of matrices of bounded rank: use Kronecker's
normal form. At least two minimal indices are 0; if exactly two, all others are 1 and there is
no regular part. Work out what F must contain; expected outcome: F ⊇ Z + hZ with dim Z ≥ 3 (a
scroll) or a contradiction. Odd rank with two different w is already a configuration; three
independent w of rank 2c give span(w₁, w₂, w₃)·P₁ ⊂ F.
Second handle: Proposition N(3) and a cost–gain count on the base schemes.

**T2. n = 6, degree 10.** Then m(6) = 16. Kinds seen over F₂: canonical curves of genus 6
(configuration from a pencil of degree 4: X the pencil, Z = sections of ω vanishing on it,
dimension 3; proved in NOTE-R3 §3 for nodes and cusps only); complete systems of genus 5 that
are not quadratically normal (expect a(h) = 2); five spaces with dim F⁴ = 38, each with a
configuration, not identified. Here the Hankel and H⁰-lemma counts are one short (F_ψ has
dimension ≥ p₀ + 1), so expect more cases than in degree 9.

**T3. All n in degree 2n − 3.** e = 0 needs a(h) ≤ p − 1 on every integral rational curve of
genus p ≥ 4; e = 1 at points of multiplicity ≥ 4; e ≥ 2 by the method found in T1(b).

If a counterexample appears (a configuration-free F with dim F² = 3n − 3, n ≥ 6): stop, verify
it three ways, lift it to characteristic 0, and report. That would settle P14 the other way.

## 3. Reading, first 20 minutes, on the page

1. Park 2019, arXiv:1909.04859: the theorem statements. If it classifies curves on
   C(c, 2) quadrics (our dim F² = 3n − 3), Theorem D and T1 may be in print: stop and report.
2. Feital Abrantes–Contiero–Martins, arXiv:1403.4167, and Lara–Martins–Souza: gonality defined
   with torsion-free sheaves is our min a(h). Do they have rational curves of genus 4 with
   gonality 4? Such a curve would give a candidate counterexample to (S) in degree 9.
3. Kleiman–Martins, *The canonical model of a singular curve*; Hartshorne, *Generalized
   divisors on Gorenstein curves*; a reference for Green's lemma on integral curves.
4. von Bothmer on scrollar syzygies (a configuration should be a linear syzygy of rank ≤ 3);
   Eisenbud–Popescu on the Gale transform (hyperplane sections in degree 2n − 2).
5. Brodmann–Schenzel on curves of small degree, if time remains.

## 4. Machine protocol (learned in round 3: do this at minute 5, not minute 60)

- Exhaustive enumeration over a small field takes seconds. Templates: `r3_propN_check.py`
  (hyperplanes over F₇), `r3_e2_check.py`, `r3_e3_check.py`, `r3_deg10_check.py` (subspaces over
  F₂, bitmask arithmetic, 788 035 subspaces in 25 s).
- Reading a space: dim F², F³, F⁴ give the degree and, if F is 4-normal, the image genus
  (dim F⁴ = 4·deg + 1 − genus). Compute the degree from the gcd as well.
- Configurations: `r3_deg10_config.py` searches rational pencils. The certificate "no linear
  syzygy" **cannot fire** in degree 9 with dim F² = 15: 6·dim I₂ = 36 exceeds dim I₃ = 32, so
  there are always at least 4 linear syzygies. Use instead: points of rank ≤ 3 in the space
  of linear syzygies, over F₂, F₄, F₁₆.
- **First experiment:** for every degree-9 space of genus 4 produced by the enumerations,
  decide whether it has a configuration. A space with none is a candidate counterexample.
- Remove the characteristic-2 caveat: repeat over F₃ with PARI (`matrank` on `Mod` matrices).

## 5. Traps met so far

- Lemma H is a lower bound only. A point of large δ lowers the gonality, it does not raise it.
- "e = 0 is forced" is false: curves on scrolls have e = n − 2.
- Read the referee files of a corpus card before working on it (lesson of rounds 1 and 2).
- A proof written in the last 20 minutes gets one reading at most: say so in the note.

## 6. Honest odds for 128 minutes (my estimate)

T1 complete: about 1 in 2. T1 and T2 (m(6) = 16): about 1 in 5. Degree 2n − 3 for all n: about
1 in 7. A counterexample: under 1 in 10. A result two blind referees would call not routine:
about 1 in 4, and it depends on item 1 of section 3.
