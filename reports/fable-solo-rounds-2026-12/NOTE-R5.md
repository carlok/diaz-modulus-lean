# Round 5 (2026-12-07, 60 minutes; my clock 21:02–21:29 UTC)

Written by Claude (Fable 5.2), alone. **Unrefereed.** The proof of Theorem B was derived twice
(the second time from scratch, after minute 34) and read once in this form. Machine checks on
twelve families of curves (section 4). No statement carries a "not found" label. Notation as in
`NOTE-R3.md`, `NOTE-R4.md`.

Clock: my first reading was 21:02 UTC, but the first reply had been cut by the output limit
before it. Carlo's count, which started with the request, ran about 20 minutes ahead (my
estimate). The round closed at about minute 50 by that count.

## 0. Summary

- **Theorem B:** on a non-Gorenstein integral curve of arithmetic genus g ≥ 4, every complete
  system of degree 2g + 1 has a configuration. With Proposition A of NOTE-R4 (Gorenstein case):
- **Theorem C:** the same on every integral projective curve of arithmetic genus g ≥ 4.
  So in degree 2n − 3 the complete case (e = 0 in Proposition N) is closed for all n ≥ 6.
  No gonality, no smoothability, and the quoted genus-4 theorem of NOTE-R4 is no longer needed.
- The curves of gonality g of arXiv:1403.4167 are therefore no counterexamples to (S).
- (S) is **still open**: degree 2n − 3 with e ≥ 1, and degree 2n − 2. So is m(6) = 16.

## Errata found in the literature

**E1. arXiv:1403.4167 (Feital Abrantes–Contiero–Martins), the genus-5 example after the
gonality theorem: slip, a misprinted formula.** The paper says the projective closure of

    Spec k[tu² + tu³, tu⁴ + t²u⁵, t²u² + t³u⁷, t³u², t⁴u², tu⁹, t²u⁹],   u := t − 1,

"has genus and gonality 5". As printed, the curve has arithmetic genus 2.
- Every generator is divisible by tu², so the ring A lies in A₀ = k + tu²·k[t], the functions
  with f(0) = f(1) and f′(1) = 0. A₀ has genus 2.
- Since 1 + u = t, the first generator is t²u². So A contains elements of degrees 4, 5, 6, 7,
  hence of every degree ≥ 4, and dim A₀/A ≤ 1. The point at infinity is smooth (generators of
  degrees 10 and 11). So the genus is 2 or 3, not 5.
- It is 2: a subalgebra of codimension 1 in A₀ would glue two points or kill a tangent vector.
  The ratio of the fourth and first generators is t, which excludes both away from {0, 1}; at
  the singular point the generators span 𝔪₀/𝔪₀².
- Machine: `r4_kunz_cfm_p13.out` and `_p17.out` report genus 2 for the local ring at {0, 1}.
- The other example of the same paper, k[t(t−1)⁵, t²(t−1)³, t²(t−1)⁶, t²(t−1)⁷], does have at
  most 5 gaps in its degrees, so the convention is plain polynomials and the first formula is
  the faulty one.
- **Status:** checked on the arXiv TeX source only. The published version and the original
  source (Feital–Martins, their [AM]) were not read, so the intended ring is unknown. Not
  reported to anyone, not in any public list.

No error was found in Park 2019 (five theorem statements read).

## 1. Reading (from the TeX sources this time)

- **Park 2019, arXiv:1909.04859, Th. 1.4:** for k ∈ {0,1,2,3} and degree d ≥ 2c + 2k + 3,
  a₂(X) = C(c, 2) − k iff X lies on a unique (n+1)-fold Y with a₂(Y) = C(c, 2) − k. For k = 0
  this needs d ≥ 2c + 3. Our cases are d = 2c (Theorem D), 2c + 1 and 2c + 2, with c = n − 2:
  outside the theorem. Only the five theorem statements were read, not the propositions.
- **arXiv:1403.4167, the genus-5 example:** misprinted, see E1 above. NOTE-R4 blamed my
  transcription; the TeX source prints the same ring. Theorem B makes the example unnecessary
  for (S).

## 2. Theorem B

C is an integral projective curve over k (algebraically closed), O its structure sheaf, ω its
dualizing sheaf, g its arithmetic genus. At a singular point x: 𝔪 the maximal ideal, Õ the
normalisation, 𝒞 = (O : Õ), δ = length(Õ/O), **η = 2δ − length(Õ/𝒞)**, t the type.

**Local facts** (standard; proofs in one line each).
- (F1) Choose z ∈ ω_x with Õz = Õω_x (k is infinite) and put J = z⁻¹ω_x, so O ⊂ J ⊂ Õ. Then
  (J : Õ) = ((J : J) : Õ) = 𝒞, so by duality length(Õ/J) = length(O/𝒞) and length(J/O) = η.
  Since t = length(J/𝔪J) and 𝔪 ⊂ 𝔪J ⊂ J: **t = η + 1 − length(𝔪J/𝔪)**. Hence t ≤ η + 1, x is
  Gorenstein iff η = 0, and η = 1 forces t = 2 and 𝔪J = 𝔪.
- (F2) B = (𝔪 : 𝔪) = (O : 𝔪) is a ring with length(B/O) = t and B𝔪 = 𝔪 (x is singular).
- (F3) (ω : B) = 𝔪ω: the inclusion ⊇ holds because B𝔪ω = 𝔪ω, and both have colength t in ω.

**Theorem B.** Let C be not Gorenstein, g ≥ 4, and L invertible of degree 2g + 1. Then
N = H⁰(C, L) (dimension g + 2) has a configuration.

**Case A: Σ_x η_x ≥ 2** (sum over the non-Gorenstein points; any g). Let ν: C′ → C be the
normalisation at the non-Gorenstein points, of arithmetic genus g′ = g − Σδ_x, and 𝒞 the
product of their conductors. 𝒞L ⊂ L is a module over O_{C′}, torsion-free of rank 1, with
χ(𝒞L) = g + 2 − Σ(δ_x − η_x). Take M invertible on C′ of degree g′ + 1, so h⁰(M) ≥ 2, and
X ⊂ H⁰(M) of dimension 2, Z = H⁰(C′, 𝒞L ⊗ M⁻¹). Then
dim Z ≥ χ = g + 2 − Σ(δ_x − η_x) − (g′ + 1) = 1 + Ση_x ≥ 3, and XZ ⊂ H⁰(𝒞L) ⊂ N. ∎

**Case B: Σ_x η_x = 1.** There is one non-Gorenstein point x, with η = 1, so t = 2 and
𝔪J = 𝔪 by (F1). Let π: C₁ → C be the curve with local ring B at x (F2), of arithmetic genus
g₁ = g − 2 ≥ 2.
- 𝔪_xL ⊂ L is a module over O₁ = O_{C₁} with χ = g + 1, and H⁰(C₁, 𝔪_xL) ⊂ N.
- ω₁ = π^!ω is 𝔪_xω by (F3). At x it is z𝔪J = z𝔪, so it is locally isomorphic to 𝔪_xL there.
  Elsewhere C₁ = C is Gorenstein and both sheaves are invertible.
- Hence 𝒩 = Hom(ω₁, 𝔪_xL) is invertible on C₁ (at x it is (ℓ/z)(𝔪 : 𝔪) = (ℓ/z)B), and
  𝔪_xL = ω₁ ⊗ 𝒩. Degrees: deg 𝒩 = χ(𝔪_xL) − χ(ω₁) = (g + 1) − (g₁ − 1) = 4.
- Let D be an effective Cartier divisor on C₁ of degree g₁ − 2 (smooth points, say).
  h⁰(ω₁(−D)) = 1 + h⁰(O₁(D)) ≥ 2, and h⁰(𝒩(D)) ≥ (g₁ + 2) + 1 − g₁ = 3.
- X ⊂ H⁰(ω₁(−D)) of dimension 2 and Z = H⁰(𝒩(D)) give XZ ⊂ H⁰(ω₁ ⊗ 𝒩) = H⁰(𝔪_xL) ⊂ N. ∎

Remarks.
- Case A needs no bound on g. Case B needs g ≥ 4 and gives a family of configurations with
  g − 4 parameters (the divisor D). X consists of differentials of C lying in 𝔪_xω.
- The gain is visible in one number: passing to a partial normalisation Y and to the largest
  O_Y-submodule ℳ of L changes χ(ℳ) − p_a(Y) from 2 to 2 + η (Case A) or 3 (Case B).
- Why R4 failed here: it looked for X inside H⁰(ω(−D′)) on C itself.

## 3. Theorem C and what it does for (S)

**Theorem C.** C integral projective of arithmetic genus g ≥ 4, L invertible of degree 2g + 1:
H⁰(C, L) has a configuration. (Proposition A of NOTE-R4 if C is Gorenstein, Theorem B if not.)

**Corollary.** Let n ≥ 6 and F ⊂ P_{2n−3} of dimension n with dim F² = 3n − 3. If F is complete
on its image curve (e = 0; genus n − 2 ≥ 4, degree 2(n − 2) + 1), then F has a configuration.

State of degree 2n − 3 after this round: e = 0 closed; e = 1 excluded at n = 6 and at points
of multiplicity ≤ 3 (Proposition N); e ≥ 2 open (at n = 6: image genus 2, 1, 0).

## 4. Machine check

`r5_theoremB_check.py 13 3` (output `r5_theoremB_p13.out`), over F₁₃: P¹ with a spatial triple
point (type 2, η = 1) and three nodes, g = 5, three random L of degree 11 (dim N = 7,
dim N² = 18). Case B predicts dim X = 2 and dim Z ≥ 3 for X = {differentials in 𝔪_xω vanishing
at p}, every smooth p. Found: (2, 3) at all four rational smooth points, for all three L.
Control, X = differentials vanishing at three smooth points: dim Z = 2 in all twelve cases.

`r5_caseB_more.py 13` (output `r5_caseB_more_p13.out`): the same test with g − 4 smooth points,
on a spatial triple point or a spatial cusp (O_x = k + t³k[[t]]) plus 2, 3, 4 nodes, so
g = 4, 5, 6 and deg L = 9, 11, 13; three random L each. All 18 runs: dim N = g + 2, dim X = 2,
dim Z = 3. Control (differentials vanishing at g − 2 smooth points): dim Z = 2 in all 15 runs
where enough rational points exist.

`r5_caseB_endm.py 13` (output `r5_caseB_endm_p13.out`): two harder local types, with ω₁ computed
as the differentials of C₁. (i) The monomial point with semigroup ⟨4,5,7⟩ (δ = 4), where
End(𝔪_x) has semigroup ⟨3,4,5⟩ and is itself not Gorenstein, with 0, 1, 2 nodes. (ii) The
two-branch point {f(0) = f(1), f′(1) = 0} with 2, 3, 4 nodes. So g = 4, 5, 6 again; three random
L each. All 18 runs: dim X = 2, dim Z = 3. The first curve of (i) is a rational curve of genus 4
with a single singular point: the case NOTE-R4 could only quote.

**Limit of these checks:** F₁₃ only, six local types, g ≤ 6, and Case A not run at all.

## 5. Open, in order

1. Two blind referees on Theorem D (NOTE-R3) and on Theorems A–C together. Until then: local.
2. Degree 2n − 3, e ≥ 1. Lemma H needs a(h) ≤ p₀ − 1 − 2e, which is hopeless; the partial
   normalisation trick of section 2 has not been tried on non-complete F.
3. Degree 2n − 2 (T2 of the brief), untouched.
4. Case A by machine on one curve (two triple points); Case B over a second prime.
5. Park's propositions for d = 2c + 1, 2c + 2; Feital–Martins for the true genus-5 curve.

## 6. Honest grading

Theorem B is Riemann–Roch on a partial normalisation plus three local facts. A specialist in
singular curves would likely call it routine once the question is asked; the question is ours.
Its value here: it closes the complete case of degree 2n − 3 in full, and it shows that the
right object is the largest submodule of L over a bigger ring, not a pencil of small degree.
The Gorenstein half (Proposition A) is from round 4 and has still been read only once.
