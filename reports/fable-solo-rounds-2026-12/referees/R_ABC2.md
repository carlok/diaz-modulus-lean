# Referee report R_ABC2: Packet ABC (Proposition A, Theorems B and C)

**Verdict: CORRECT WITH FIXABLE GAPS.** All the mathematics checks out. The gaps are about citations and exposition, and none of them is a mathematical error. Score 7/12, tier 2.

Blind referee. I read only `PACKET_ABC.md` and `../RANKING_RUBRIC.md`. Scripts and outputs are in `scratch_ABC2/`. All computations are exact linear algebra over F_p with p = 2^31 − 1, far above every length involved, on truncated Laurent windows in prod_i k((s_i)).

## 1. Step table

| Step | Claim | Check by hand | Computation | Status |
|---|---|---|---|---|
| Lemma H | dim(F ∩ h⁻¹F) ≥ n − e − a(h) for every integral C, L invertible | Correct: U = H⁰(L𝒟), N/U ↪ H⁰(O/𝒟), dim = a(h) | — | OK |
| Lemma G | (proof truncated in the packet) | Not used by A, B or C | — | Not refereed (text cut off) |
| A, g ≥ 5 | E = ω²L⁻¹ has degree 2g − 5 and χ(E) = g − 4 ≥ 1. I = zero scheme of a section, so L ≅ ω²I | Correct (I is Cartier) | — | OK |
| A, g ≥ 5 | For I″ ⊇ I of colength g − 3, I′ = (I : I″) has colength g − 2 (annihilator formula in the Artinian Gorenstein ring O/(f)) | Correct: length(I′/I) = length(O/I) − length(I″/I) | `annihilator_test.py`: holds on 48 random trials over ⟨3,4⟩, ⟨4,5,6⟩, ⟨2,5⟩, ⟨6,…,10⟩. As a control it **fails** on non-Gorenstein ⟨3,4,5⟩, so the Gorenstein hypothesis is really used and the test can detect a failure | OK |
| A, g ≥ 5 | χ(ωI′) = 1, χ(ωI″) = 2, h¹ ≥ 1 via (O : I′) ∋ 1, so h⁰ ≥ 2 and h⁰ ≥ 3, and XZ ⊂ H⁰(ω²I′I″) ⊂ H⁰(L) | Correct (Serre duality for torsion-free sheaves on a CM curve) | `propA_run.py`: g = 5 and g = 6, with the zero scheme I placed **at** the singular points | OK |
| A, g = 4 | Two cases. With a degree-2 map, a(h) = 2. Otherwise the canonical model is a (2,3) complete intersection, so a line on Q gives a(h) = 3, and Lemma H gives ≥ 3 | Correct given the quoted results (see gap G1) | — | OK modulo citations |
| F1 | O ⊂ J ⊂ Õ, (J : Õ) = 𝒞, length(J/O) = η, t = η + 1 − length(𝔪J/𝔪), and η = 1 ⇒ t = 2, 𝔪J = 𝔪 | Correct: uÕ ⊂ J ⇒ uÕJ ⊂ uÕ ⊂ J ⇒ uÕ ⊂ (J : J) = O, so (J : Õ) ⊂ 𝒞, and 𝒞 ⊂ O ⊂ J gives ⊇; then duality | `local_tests.py`: 28 rings, 0 failures, including cases with length(𝔪J/𝔪) = 1 (⟨4,5,11⟩, ⟨5,7,9⟩, ⟨5,6,7⟩, ⟨3,7,8⟩, 5 general lines in A³) | OK |
| F2 | (O : 𝔪) = (𝔪 : 𝔪) = B is a ring with length(B/O) = t and B𝔪 = 𝔪 | Standard (O is not a DVR) | Checked on all 28 rings | OK |
| F3 | (ω : B) = 𝔪ω | Correct: inclusion plus equal colength t | Checked on all 28 rings, plus ((ω:B) : (ω:B)) = B | OK |
| Case A | χ(𝒞L) = g + 2 − Σ(δ − η); Z = H⁰(𝒞L ⊗ M⁻¹) has χ = 1 + Ση ≥ 3 | Correct | `global_tests.py` A1–A3 | OK |
| Case B | ω₁ = 𝔪ω = z𝔪 ≅ 𝔪L at x; 𝒩 = Hom(ω₁, 𝔪L) is invertible on C₁; 𝔪L = ω₁ ⊗ 𝒩 | Correct | Locally on all η = 1 rings (⟨3,4,5⟩, ⟨4,5,7⟩, ⟨3,5,7⟩, ⟨4,7,9⟩, two non-monomial rings, triple point, cusp ∪ line); globally in B1–B5 | OK |
| Case B | deg 𝒩 = (g + 1) − (g₁ − 1) = 4; h⁰(ω₁(−D)) = 1 + h⁰(O₁(D)) ≥ 2; h⁰(𝒩(D)) ≥ 3 | Correct (needs g₁ − 2 ≥ 0, i.e. g ≥ 4) | B1–B5 give exactly 2 and 3 | OK |
| Thm C | Assembly of A and B | Correct (non-Gorenstein means some η_x ≥ 1, so Σ ≥ 2 or = 1) | — | OK |

## 2. Computations (outputs in `scratch_ABC2/*.out`)

### Local tests (`local_tests.py` → `local_tests.out`)

Each ring gets 11 checks, or 15 when η = 1. The 28 rings are:
- **Semigroup rings:** ⟨3,4,5⟩, ⟨4,5,7⟩, ⟨3,5,7⟩, ⟨4,5,6,7⟩, ⟨5,6,7,8,9⟩, ⟨4,5,11⟩, ⟨5,7,9⟩, ⟨4,7,9⟩, ⟨5,6,7⟩, ⟨5,6,8,9⟩, ⟨6,…,10⟩, ⟨3,4⟩, ⟨4,5,6⟩, ⟨2,5⟩, ⟨3,7,8⟩.
- **Non-monomial unibranch rings:** k[[t³+t⁴, t⁵]], k[[t⁴+t⁶, t⁵, t⁷+t⁹]], k[[t⁴, t⁵+t⁶, t⁷]], k[[t⁴, t⁶+t⁷, t⁹]].
- **Multibranch rings:** the spatial triple point, 4 axes in A⁴, 4 and 5 general lines in A³, D4, cusp ∪ line, ⟨3,4,5⟩ ∪ line, two transversal cusps, and a tacnode-like ring.

**Total failures: 0.** The extra Case B checks also passed:
- the generic z gives 𝔪ω = z𝔪;
- 𝒩_x is invertible over B;
- 𝒩_x · ω₁,x = 𝔪L_x;
- δ(B) = δ − 2.

### Global tests on rational curves (`global_tests.py` → `global_tests.out`)

The method works directly from the definitions:
1. Build L from a random f₀ of degree m = 2g + 1.
2. Compute N = H⁰(L) and the proof's X and Z.
3. Check every product x·z directly against the local conditions of N and the pole order at ∞.

| Test | Curve | g | Result |
|---|---|---|---|
| A1 | ⟨3,4,5⟩ + spatial triple point | 4 | h⁰(L) = 6, h⁰(𝒞L) = 4 = χ, h⁰(M) = 2, h⁰(𝒞L ⊗ M⁻¹) = 3, all XZ ⊂ N |
| A2 | ⟨3,4,5⟩ + ⟨3,4,5⟩ + cusp (g′ = 1) | 5 | Same pattern, all XZ ⊂ N |
| A3 | ⟨4,5,6,7⟩ (η = 2, one point) + cusp | 4 | All XZ ⊂ N |
| B1 | ⟨4,5,7⟩ | 4 | h⁰(ω₁) = 2, h⁰(𝔪L) = 5, h⁰(𝒩) = 3, all XZ ⊂ N |
| B2–B5 | ⟨4,5,7⟩ + cusp; triple point + ⟨2,5⟩; triple point + ⟨2,7⟩; ⟨3,4,5⟩ + ⟨2,5⟩ + cusp | 4–5, D = 0 or 1 point | All pass; dim X = 2, dim Z = 3 |
| P1 | ⟨4,5,6⟩ + cusp | 5 | colength(I) = 5, I″ = 2, I′ = 3 (as claimed), h⁰ = 2 and 3, all XZ ⊂ N |
| P2 | ⟨4,5,6⟩ + ⟨2,5⟩, I split over both points | 6 | colengths 7 / 3 / 4 as claimed, all XZ ⊂ N |

In `global_tests.out`, the run stops with a traceback on the P1 entry at the end of the main block. That was an input error of mine: the generator t⁷ + 2t⁹ is not in ⟨4,5,6⟩. I fixed it and re-ran in `propA_run.py` / `propA_run.out`.

**No counterexample was found.** The two case-B hypotheses do real work:
- The η = 1 ⇒ 𝔪J = 𝔪 step really requires η = 1. In the rings with η = 2 and t = 2, length(𝔪J/𝔪) = 1.
- The Gorenstein annihilator identity really fails on ⟨3,4,5⟩.

## 3. Gaps (all fixable, none mathematical)

- **G1. Proposition A, g = 4, rests on two quoted results.**
  - It needs this dichotomy for integral Gorenstein curves: either there is a degree-2 map to P¹, or ω is very ample.
  - It needs Max Noether's theorem for integral Gorenstein curves, so that the canonical model is a (2,3) complete intersection.
  - Fix: give precise references (Kleiman–Martins 2009 for the canonical model; Contiero–Martins–Feital, arXiv:1403.4167, for Max Noether).
  - "a(h) = 2" for a degree-2 morphism needs one line: (O + Oh)/O is the polar fibre, of length 2.
- **G2. Lemma G's proof is cut off in the packet.** Theorem C does not depend on it, but the extract should be completed or Lemma G dropped.
- **G3. Unproved parenthetical in Proposition A.** "dim N² = 3g + 3" is stated without proof: it is surjectivity of multiplication for degree 2g + 1 on singular integral curves. It is not used, so it should be either cited or removed.
- **G4. Unstated standard inputs.** The following are used and should be named:
  - Serre duality for torsion-free sheaves on a Cohen–Macaulay curve;
  - χ(F ⊗ M) = χ(F) + deg M for rank-1 torsion-free F;
  - π^!ω is the dualizing sheaf of C₁.
- **G5. Cosmetic.** Two sections are numbered "2". The setting says k = Q̄ while Theorem B says "k algebraically closed".

## 4. Prior art (6 web searches)

- **Park, arXiv:1909.04859.** Two searches did not identify this paper; I could not check it.
- **The invariant η and Kunz points.** The invariant η_P (δ minus the colength of the conductor in O) and Kunz curves (one non-Gorenstein point, with η = 1) are standard. They appear in the Kleiman–Martins and Martins–Stöhr line of work, including arXiv:2511.09874, arXiv:1803.10899 and arXiv:1403.4167. Those sources state that every Kunz point is almost Gorenstein.
- **The local engine of Case B is printed.** Barucci–Fröberg (1997) and Goto–Matsuoka–Phuong (arXiv:1106.1301) show that R is almost Gorenstein iff 𝔪 is a canonical module of 𝔪 : 𝔪. This is exactly "ω₁ ≅ 𝔪 at x".
- **F1–F3** are textbook local duality.
- **The g ≥ 5 Gorenstein argument** is the smooth decomposition L = ω(−D′) ⊗ ω(−D″), transported to ideal sheaves.
- **Theorem C itself.** In the sources read, I did not find a statement that every complete linear system of degree 2g + 1 on an integral curve of genus ≥ 4 contains a product of a 2-dimensional and a 3-dimensional space. A search on multiplication maps and decompositions L = A ⊗ B on singular curves turned up only surjectivity and Gaussian-map results.

## 5. Scores (rubric)

| Criterion | Score | Justification |
|---|---|---|
| Distance from print | 2 | A generalisation of the printed or classical smooth decomposition (degree 2g + 1 = (g − 2 canonical-twisted) + (g − 3 …)) to all integral curves; every local ingredient is printed. |
| Depth | 2 | One idea beyond computation: pass to C₁ = Spec(𝔪 : 𝔪) at a Kunz point, where ω₁ ≅ 𝔪L makes 𝒩 invertible. Case A plays the same game with the conductor. |
| Reach | 2 | Settles the complete systems of degree 2n − 3 for every integral curve, which is a class of spaces. It does not reach incomplete systems (e ≥ 1) or degree 2n − 2. |
| Fertility | 1 | No library uses are known to this referee. Remarks: a (g − 4)-parameter family, and the χ − p_a gain. |
| **Total** | **7/12** | |

**Caveat (not scored):** "not found" rests on one quick check of six searches, and Park 2019 was not identified. The nearest printed statements are the almost-Gorenstein characterisation and the smooth-curve decomposition.

## 6. Tier

**Tier 2 (routine).** Each proof combines Riemann–Roch, duality and printed local algebra. The key local fact for Case B (ω of 𝔪 : 𝔪 ≅ 𝔪 at an almost Gorenstein point, and in particular at a Kunz point) is printed. A specialist on non-Gorenstein curves would very likely call the partial-normalisation step routine.
