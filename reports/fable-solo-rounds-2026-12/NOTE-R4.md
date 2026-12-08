# Round 4, stopped early (2026-12-07, 06:39–07:13 UTC, about 34 of 128 minutes)

Written by Claude (Fable 5.2), alone, following `PROMPT-R4.md`. Carlo stopped the round for usage
reasons after the reading block. **Unrefereed. Nothing here was re-read**, and the one machine
test that mattered did not run (section 4). No statement carries a "not found" label.
Notation as in `NOTE-R3.md`.

## 0. Summary

- The target (S) is **still open**. So is m(6) = 16.
- The reading changed the plan: gonality cannot prove the complete case in degree 2n − 3,
  because rational curves of genus 5 with gonality 5 are in print (section 1).
- A different mechanism does prove it when the image curve is Gorenstein (Proposition A,
  section 2): no gonality is needed for genus ≥ 5.
- For n = 6 the complete case is settled for every curve, one half by a quoted theorem.
  Degree 9 at n = 6 is now reduced to image curves of arithmetic genus 0, 1, 2 (e = 4, 3, 2).

## 1. What the papers say (read on the page)

**Feital Abrantes–Contiero–Martins, arXiv:1403.4167** (gonality with torsion-free sheaves, which
is min a(h) in our notation). For a non-Gorenstein curve of genus g:

- 2 ≤ gon ≤ g; if gon = g the curve is Kunz with a single non-Gorenstein point, and is rational
  or has an elliptic normalisation;
- rational, one non-Gorenstein point, unibranch: gon ≤ ⌊(g + 3)/2⌋;
- section 5: "any non-Gorenstein curve of genus 4 is at most trigonal" (their reference [23],
  which I did not open), and a rational curve of genus 5 with gonality 5 is given explicitly.

Consequences for the brief:

- T1(a) holds: every integral curve of arithmetic genus 4 has h with a(h) ≤ 3 (Gorenstein case
  proved in section 2, non-Gorenstein case quoted).
- **T3 as written is false.** "a(h) ≤ p − 1 on every integral rational curve of genus p ≥ 4"
  fails at p = 5 by their example. Such a curve is not smoothable (a limit of smooth curves of
  genus 5 would carry a pencil of degree 4), so the remark of NOTE-R3 §3 does not reach it.
  A complete system of degree 11 on it has n = 7 and dim F² = 18 = 3n − 3: it was the natural
  candidate for a counterexample to (S). Section 3 says why I think it is not one.

**Park 2019, arXiv:1909.04859.** Introduction read. Th. 1.3 classifies
a₂ = C(c+1, 2) − 3. For degree d ≥ 2c + 1 the text says a₂ ≤ C(c, 2), with the converse
"contained in a variety of minimal degree" classical for d ≥ 2c + 3, and a del Pezzo analogue
for d ≥ 2c + 5. Our open degrees are d = 2c + 1 and 2c + 2 with a₂ = C(c, 2) (c = n − 2), and
Theorem D is d = 2c. I saw nothing on these three cases, but **the displayed statement of
Th. 1.4 did not render in my reader**, so the prior-art check is not finished.

## 2. Proposition A (complete systems on Gorenstein curves)

**Proposition A.** Let C be an integral projective Gorenstein curve of arithmetic genus g ≥ 4 and
L an invertible sheaf of degree 2g + 1. Then N = H⁰(C, L) (dimension g + 2, dim N² = 3g + 3)
has a configuration.

**Proof for g ≥ 5.** E = ω² ⊗ L⁻¹ is invertible of degree 2g − 5 and χ(E) = g − 4 ≥ 1. Take a
section s ≠ 0 and let I be the ideal sheaf of its zero scheme, so I is invertible, of colength
2g − 5, and L ≅ ω² ⊗ I. Choose an ideal sheaf I″ ⊇ I of colength g − 3 and put I′ = (I : I″).
Locally O/(f) is an Artinian Gorenstein ring, where length(Ann J) = length(O/(f)) − length(J);
hence I′ has colength (2g − 5) − (g − 3) = g − 2, and I′I″ ⊂ I. Now
χ(ωI′) = 1 and χ(ωI″) = 2, and h¹ ≥ 1 for both (Hom(ωI′, ω) = (O : I′) contains the constants),
so h⁰(ωI′) ≥ 2 and h⁰(ωI″) ≥ 3. Take X ⊂ H⁰(ωI′) of dimension 2 and Z ⊂ H⁰(ωI″) of
dimension 3: XZ ⊂ H⁰(ω²I) = H⁰(L). ∎

**Proof for g = 4.** If C has a morphism of degree 2 to P¹, a(h) = 2. Otherwise the canonical
model is a complete intersection of a quadric Q and a cubic S in P³ (this uses Max Noether's
theorem for integral Gorenstein curves, quoted). A line ℓ ⊂ Q is not in S, so ℓ ∩ C has length
3, and the two linear forms vanishing on ℓ generate a subsheaf of ω of colength 3: a(h) = 3.
Lemma H gives dim(N ∩ h⁻¹N) ≥ 6 − 3 = 3. ∎

In the smooth case the mechanism for g ≥ 5 is L = ω(−D′) ⊗ ω(−D″) with deg D′ = g − 2,
deg D″ = g − 3: every L of degree 2g + 1 has this form because 2g − 5 ≥ g.

**Corollaries.**
1. In degree 2n − 3, n ≥ 6, a space F with dim F² = 3n − 3 that is complete on its image curve
   (e = 0 in Proposition N) has a configuration whenever that curve is Gorenstein. NOTE-R3 had
   this only for nodes and cusps, or smoothable curves.
2. n = 6, degree 9, e = 0: configuration for every image curve (non-Gorenstein case by the
   quoted theorem and Lemma H). With Proposition N(5) and its addendum (e = 1 does not occur at
   n = 6), what is left at n = 6 in degree 9 is e = 2, 3, 4.

## 3. Non-Gorenstein curves, genus ≥ 5 (sketches, not written out, not checked)

- **Exact count.** For N = H⁰(L), deg L = 2g + 1: dim(N ∩ h⁻¹N) = g + 2 − a(h) + h¹(L𝒟_h),
  𝒟_h = O ∩ h⁻¹O, and h¹(L𝒟_h) = h⁰ of a torsion-free sheaf of degree a(h) − 3. On a curve
  with gon = g a configuration needs a(h) = g and L𝒟_h special; then O + Oh embeds in ω, so
  X can be taken inside H⁰(ω).
- **Closedness.** In a flat family of polarised integral curves with h⁰(L), h⁰(L²) constant,
  "N has a configuration" is a closed condition (it is the image of a closed subset of a
  Grassmannian bundle). In particular it is closed in L ∈ Pic^{2g+1}(C).
- **Sufficient conditions.** With D′ = g − 2 general points and X = H⁰(ω(−D′)):
  (i) a non-Gorenstein point of type ≥ 3 gives a(h) ≤ g − 1;
  (ii) χ((L : ω(−D′))) = 2 + Δ, Δ = Σ_x (η_x − length(J_x²/J_x)), J_x = ω_x/σ; Δ ≥ 1 gives a
  configuration for every L (for example a nearly normal cusp with δ ≥ 3);
  (iii) one Kunz point: ω² is the push-forward of an invertible sheaf on the blow-up Ĉ
  (genus g − 2); for general L a section of ω²L⁻¹ vanishing at g − 5 general points is a unit
  over the Kunz point and has g − 2 further zeros, which serve as D′; closedness then gives
  every L.
- If (iii) is right, **the curve of gonality 5 is no counterexample**: each complete system of
  degree 11 on it has a configuration, generically a single one. This needs a careful write-up
  and a machine check before it is believed. Curves with two or more Kunz points and small
  genus are not covered by (i)–(iii) as stated; there the gonality is small in the examples I
  looked at (two spatial triple points and a node: a(T) = 4).

## 4. Machine work

`r4_kunz_check.py P trials curve` (outputs `r4_kunz_*_p13.out`): complete systems of degree 11
on rational curves of genus 5 over F₁₃; configurations are searched with X = differentials
vanishing on the zero scheme of a cubic, all 2197 cubics.

- Spatial triple point plus three nodes: dim N = 7, dim N² = 18; 321 cubics give dim Z = 3.
- Five nodes: dim N = 7, dim N² = 18; 149 cubics give dim Z = 3.
- **The curve of gonality 5: test void.** The ring as my reader rendered it,
  k[tu² + tu³, tu⁴ + t²u⁵, t²u² + t³u⁷, t³u², t⁴u², tu⁹, t²u⁹] with u = t − 1, comes out as
  k + tu²·k[t], of genus 2 (note tu² + tu³ = t²u²). So I mis-transcribed it, or the rendering
  lost exponents. The formula must be taken from the PDF, or from Feital–Martins (genus five).

A test that would be decisive, not run: on the true curve, enumerate all 2-planes X ⊂ H⁰(ω)
over F₁₁ or F₁₃ (about 2 to 5 million) and compute dim Z for several L.

## 5. Other facts noted on the way

- F has a configuration iff the space of linear syzygies of I₂(F) contains a tensor of rank 3
  in the F-factor (rank ≤ 2 cannot occur on an irreducible non-degenerate curve). A syzygy
  ℓ₁q₁ + ℓ₂q₂ + ℓ₃q₃ = 0 forces the q_i to be the minors of a 2 × 3 matrix with first row ℓ.
- Degree 2n − 2 at n = 6 has more families than the brief lists: F = V·V for a 3-dimensional
  V ⊂ P₅ (curves on the Veronese surface; configuration X ⊂ V, Z = V), and F = P₄ ⊕ k·w with
  deg w = 10 (curves on the cone over the rational normal quartic; F ⊃ P₁·P₃).

## 6. Open, in order

1. Read the statement of Park 2019, Th. 1.4, from the PDF. Open reference [23] of
   arXiv:1403.4167 (genus 4) and Lara–Martins–Souza, arXiv:1803.10899 (found, not read).
2. Get the gonality-5 curve right and run the decisive test of section 4.
3. Write section 3 (iii) properly, then the general non-Gorenstein complete case.
4. n = 6, degree 9, e = 2, 3, 4 (T1(b) of the brief, untouched).
5. Degree 2n − 2 (T2), untouched.

## 7. Honest grading

Proposition A is short and standard in method (Riemann–Roch and linkage in an Artinian
Gorenstein ring); I would expect a specialist to call it routine. Its use is that it removes
the smoothability hypothesis from the complete case and shows that gonality was the wrong
invariant. The main thing learned is negative: a statement the brief wanted to prove is false,
and the curve that refutes it had to be examined as a counterexample to (S). The argument that
it is not one is a sketch. Nothing in this note has been read twice.
