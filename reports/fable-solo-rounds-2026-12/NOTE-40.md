# From 3n − 3 to 4n − 8: configuration-free spaces as curves (40-minute solo attempt, 2026-12-06)

Written by Claude (Fable 5.2) in one sitting of 40 minutes, with no Lean and no agents.
**Unrefereed. No literature check was made** beyond three web queries at the end (see
the section on them). It continues `NOTE.md` (the 20-minute round) and keeps its
notation. Three classical theorems are used as black boxes, **quoted from memory**, and
must be checked on the page before anything here is relied on:

- **[Cas]** Castelnuovo: m points of P^r, any r + 1 of them spanning P^r, impose at least
  min(m, 2r + 1) conditions on quadrics; if m ≥ 2r + 3 and they impose exactly 2r + 1,
  they lie on a rational normal curve.
- **[dPB]** del Pezzo–Bertini: an irreducible surface of degree N − 1 spanning P^N is a
  rational normal scroll (cones included) or, for N = 5, the Veronese surface.
- **[GH]** Griffiths–Harris 1980: for g general chords of the rational normal curve in
  P^d, the planes of codimension r + 1 that meet all of them form a family of dimension
  at most (r + 1)(d − r) − rg, empty if that number is negative.

## Setting and dictionary

k = Q̄, K = k(T), F ⊂ K of dimension n, m(n) as in `NOTE.md`. Multiplying F by a function
changes neither dim F² nor its configurations, so take F ⊂ k[T] with no common factor;
its **degree** m is the largest degree in F, and P_m is the space of polynomials of degree
≤ m. Say F **generates K** if the ratios of its elements do. (If not, they generate some
k(s) by Lüroth, F sits in k(s) up to a factor, and a configuration found there is one in
K.) Then t ↦ (f₁(t) : … : fₙ(t)) maps P¹ birationally onto a curve C of degree m spanning
P^{n−1}. Elements of F are the linear forms on C, and F² the quadratic forms on C:

  dim F² = n(n + 1)/2 − dim I₂,  I₂ = the quadrics containing C.

A configuration is a 2 × 3 matrix of linear forms, the first row independent, whose second
row is a non-constant multiple of the first on C.

## Lemma (Castelnuovo's bound)

If F generates K and has degree m, then dim F² ≥ n + min(m, 2n − 3).

**Proof.** A general hyperplane H cuts C in m points, any n − 1 of which span H (general
position, characteristic 0). A quadric containing C and vanishing on H would be H ∪ H′
with C ⊂ H′, so restriction to H is injective on I₂. By [Cas] with r = n − 2, the
quadrics of H through the m points have codimension ≥ min(m, 2n − 3) among the n(n − 1)/2
quadrics of H. Hence dim I₂ ≤ n(n − 1)/2 − min(m, 2n − 3). ∎

With the remark of `NOTE.md` (degree ≤ 2n − 5 forces a configuration) this gives
dim F² ≥ 3n − 4 for configuration-free F. The corpus's C9 is one better.

## Theorem E (the spaces with dim F² = 3n − 3)

Let n ≥ 5, let F generate K, with degree m and dim F² = 3n − 3. If m ≥ 2n − 1 then, up to
a factor, F is one of

1. span(1, h, …, h^a) + w·span(1, h, …, h^b), with a + b = n − 2 and h ∉ k;
2. V² with dim V = 3 (only for n = 6).

Both have a configuration. So **a configuration-free F with dim F² = 3n − 3 has degree
2n − 4, 2n − 3 or 2n − 2.**

**Proof.** Equality in the Lemma means the m ≥ 2r + 3 points of C ∩ H impose exactly
2r + 1 conditions (r = n − 2) and every quadric of H through them extends to one through
C. By [Cas] the points lie on a rational normal curve R of degree n − 2. Since
m > 2(n − 2), a quadric through the points contains R (Bézout), and such quadrics cut out
R. So the common zeros of I₂ meet a general H exactly in R: they contain one irreducible
surface S of degree n − 2, and C ⊂ S because C ∩ H ⊂ R for general H. By [dPB], S is a
scroll or the Veronese surface.

*Scroll.* In suitable coordinates S is where the matrix with rows
(x₀ … x_{a−1}, y₀ … y_{b−1}) and (x₁ … x_a, y₁ … y_b) has rank 1. On C the second row is h
times the first, so xᵢ = x₀hⁱ, yⱼ = y₀hʲ: form 1 with w = y₀/x₀. If h were a constant λ,
the n − 2 independent forms x_{i+1} − λxᵢ, y_{j+1} − λyⱼ would vanish on C. The first row
restricts to n − 2 ≥ 3 independent elements Y of F with hY ⊂ F: a configuration.

*Veronese.* C is the image of a plane curve, and linear forms on S are the quadratic
forms in the plane coordinates a, b, c; so F = V², V = span(a, b, c). Then
span(a, b)·V ⊂ F is a configuration. ∎

This is Freiman's 3k − 3 theorem (quoted from memory, as in `NOTE.md`) with sets replaced
by spaces: a set with |2A| = 3|A| − 3 is in a progression of length ≤ 2|A| − 1 (here:
degree ≤ 2n − 2), or is two progressions with one difference (form 1), or is the 6-point
triangle (form 2). `nodal_check.py` confirms dim F² = 15 for random examples of forms 1
and 2 with n = 6.

## Theorem C (m(n) ≤ 4n − 8)

Let n ≥ 5, g = 2n − 7, m = 3n − 8. For distinct p₁, q₁, …, p_g, q_g ∈ k and cᵢ ∈ k^× put

  F = { f ∈ P_m : f(pᵢ) = cᵢ f(qᵢ), i = 1, …, g }.

(F is the space of sections of a line bundle of degree m on a rational curve with g
nodes.) Then dim F ≥ n and dim F² ≤ 4n − 8, and for general pᵢ, qᵢ, cᵢ the space F is
configuration-free. Hence **m(n) ≤ 4n − 8 for every n ≥ 5.**

**Proof.** F is cut out by g conditions, so dim F ≥ m + 1 − g = n. Products satisfy
f(pᵢ) = cᵢ² f(qᵢ); these g conditions are independent on P_{2m} because 2g ≤ 2m + 1, so
dim F² ≤ 2m + 1 − g = 4n − 8. A subspace of a configuration-free space is
configuration-free, so it is enough to show the last claim.

Suppose F has a configuration. As in Step 1 of Theorem B there are coprime p, q with
κ = max(deg p, deg q) ≥ 1 and a 3-dimensional Z ⊂ P_{m−κ} with pZ, qZ ⊂ F. Put
aᵢ = (p(pᵢ), q(pᵢ)) and bᵢ = (p(qᵢ), q(qᵢ)), non-zero vectors of k². The conditions read
z(pᵢ)·aᵢ = cᵢ z(qᵢ)·bᵢ for all z ∈ Z. So each node is of one of two types:

- (a) every z ∈ Z vanishes at pᵢ and at qᵢ;
- (b) aᵢ = λᵢbᵢ, and z(pᵢ) = (cᵢ/λᵢ) z(qᵢ) on Z, not identically zero.

Let I be the set of nodes of type (a), s = |I|, J the others, g′ = g − s. Then Z = d·Z′
with d = ∏_{i∈I}(T − pᵢ)(T − qᵢ) and Z′ ⊂ P_μ, μ = m − κ − 2s, and for i ∈ J the
evaluations at pᵢ and qᵢ are proportional on Z′, say z′(pᵢ) = μᵢ z′(qᵢ). Therefore

  cᵢ = λᵢ μᵢ d(pᵢ)/d(qᵢ)  (i ∈ J).

On the rational normal curve of P(P_κ*), "aᵢ ∥ bᵢ" says that the codimension-2 plane
{p = q = 0} meets the chord through the points of pᵢ and qᵢ. Likewise the codimension-3
plane {Z′ = 0} in P(P_μ*) meets the chord of each i ∈ J. By [GH], for general nodes the
pairs span(p, q) form a family of dimension ≤ A = 2(κ − 1) − g′ and the Z′ a family of
dimension ≤ B = 3(μ − 2) − 2g′, both empty if negative. So (cᵢ)_{i∈J} lies in the image
of a variety of dimension ≤ A + B, and

  A + B − g′ = 3m − 4g − 8 − κ − 2s = (n − 4) − κ − 2s.

If A ≥ 0 then 2κ ≥ g′ + 2 = 2n − 5 − s, so κ + 2s ≥ n − 5/2 + 3s/2 > n − 4 and
A + B < g′. Thus for each of the finitely many types (κ, I) the constants (cᵢ)_{i∈J} of a
space with a configuration lie in a proper closed subset; general cᵢ avoid them all. ∎

`nodal_check.py` finds dim F = n and dim F² = 4n − 8 exactly for random data, n = 5..9.

## Proposition G (a certificate that does not use [GH])

If the multiplication map F ⊗ I₂ → Sym³F is injective, F is configuration-free.

**Proof.** Let h ∉ k and y₁, y₂, y₃ ∈ F be independent with hyⱼ ∈ F. The quadrics
M_{jk} = yⱼ·(hy_k) − y_k·(hyⱼ) are non-zero in Sym²F and vanish on C, and
y₁M₂₃ + y₂M₃₁ + y₃M₁₂ = 0 in Sym³F, each term cancelling. So y₁ ⊗ M₂₃ + y₂ ⊗ M₃₁ +
y₃ ⊗ M₁₂ is a non-zero element of the kernel. ∎

The test is linear algebra, so it can be run by machine. `nodal_check.py` runs it on
the spaces of Theorem C with integer data:

- n = 5, nodes (pᵢ, qᵢ, cᵢ) = (7, −4, 5), (−1, 8, 3), (4, −12, 7): dim F² = 12, rank 15 of 15;
- n = 6, nodes (−11, −7, 2), (−9, −1, 7), (3, −5, 3), (0, 5, 5), (10, 7, 4): dim F² = 16,
  rank 30 of 30.

So these two spaces are configuration-free with dim F² = 4n − 8, whatever [GH] says.
(The computation is mod 65537. The dimensions found for F and F² are the largest
possible, so they hold over ℚ, I₂ reduces to I₂, and a map injective mod p is injective
over ℚ.) The test is sufficient only: the monomial space on {0, 3, 5, 6, 7, 11} is
configuration-free by Theorem A and has rank 29 of 30. Controls: a scroll gives 13 of
15 and V² gives 28 of 36, the expected numbers of linear syzygies (2 and 8).

## Proposition D (below the threshold every nodal space has a configuration)

Let F be as in Theorem C but with any g, any m, any distinct nodes and any cᵢ. If
m ≥ g + 2 + ⌈(g + 2)/2⌉, then F has a configuration. When dim F = n = m + 1 − g this
condition is g ≤ 2n − 8.

**Proof.** Put κ = ⌈(g + 2)/2⌉, so g ≤ 2κ − 2. For a 2-dimensional X = span(p, q) ⊂ P_κ
the numbers p(pᵢ)q(qᵢ) − p(qᵢ)q(pᵢ) are g linear forms in the Plücker coordinates of X.
The Grassmannian of such X is a projective variety of dimension 2κ − 2 ≥ g, so they have
a common zero X. For it, aᵢ and bᵢ are proportional at every node, so the two conditions
"pz ∈ F, qz ∈ F" at node i are at most one condition on z. Hence
Z = {z ∈ P_{m−κ} : pz, qz ∈ F} has dimension ≥ m − κ + 1 − g ≥ 3. ∎

**Limits.** Having a configuration is a closed condition on F in the Grassmannian of
n-dimensional subspaces of P_m: the triples (X, Z, F) with X ⊂ P_κ, Z ⊂ P_{m−κ} of
dimensions 2 and 3 and XZ ⊂ F form a closed subset of a product of projective varieties,
and by Step 1 of Theorem B every configuration comes from one, for some κ ≤ m − 2. So
Proposition D also holds for every limit of such spaces with the same g and m. Cusps are
an example: letting qᵢ → pᵢ turns a node condition into f′(pᵢ) = c f(pᵢ).

No generality is needed here. `nodal_check.py` builds such pencils for (n, g) = (6, 4),
(7, 6), (8, 8), (9, 10) and finds dim Z = 3, against 0 for a random pencil.

So inside the nodal family the answer is exact: with g ≤ 2n − 8 nodes there is always a
configuration, with 2n − 7 general nodes there is none, and with 2n − 7 nodes
dim F² ≤ 4n − 8 (equal in every run). In curve language the threshold is the Brill–Noether number of a pencil
of degree n − 3 on a curve of genus g: 2(n − 3) − g − 2 < 0.

## Theorem F (pairs of ratios)

If dim F² ≤ 4n − 7, there is h ∉ k with dim(F ∩ h⁻¹F) ≥ 2.

**Proof.** Such an h exists if and only if C lies on a quadric of rank ≤ 4: from
hy₁, hy₂ ∈ F one gets the quadric (hy₁)y₂ − (hy₂)y₁, non-zero as a form; conversely
ℓ₁ℓ₂ = ℓ₃ℓ₄ on C gives h = ℓ₁/ℓ₃ = ℓ₄/ℓ₂ (and ℓ₁ℓ₂ = ℓ₃² gives h = ℓ₁/ℓ₃). Quadrics of
rank ≤ 4 in n variables have codimension (n − 3)(n − 4)/2, and P(I₂) has dimension
n(n + 1)/2 − dim F² − 1 ≥ (n − 3)(n − 4)/2, so they meet. Rank ≤ 2 is impossible, since
C spans P^{n−1}. (Here C is the image curve; F need not generate K.) ∎

The same count gives a family of such quadrics of dimension ≥ 4n − 7 − dim F². Call
X = span(x₁, x₂) ⊂ K, taken up to a factor, a pencil, and put Z_X = {z : Xz ⊂ F}. If F is
configuration-free, dim Z_X ≤ 2, so a pencil gives at most one quadric, and a quadric
gives at most two pencils (X and Z_X, its two rulings). So a configuration-free F with
dim F² ≤ 4n − 9 would carry a two-parameter family of pencils with dim Z_X = 2 and none
with dim Z_X = 3.

## A possible general form

Put τ(F) = max over h ∉ k of dim(F ∩ h⁻¹F). Then 1 ≤ τ ≤ n − 1, and configuration-free
means τ ≤ 2. Everything above fits one inequality:

  dim F² ≥ 4n − 4 − 2τ(F).  (conjecture)

It says that a space with a small square has a ratio h carrying a large part of F into F.

- τ = 1 is Theorem F. τ = 2 is the statement m(n) ≥ 4n − 8.
- It holds for every nodal space with dim F = m + 1 − g and dim F² = 2m + 1 − g: the
  proof of Proposition D gives τ ≥ n − ⌈(g + 2)/2⌉, so g ≥ 2n − 2τ − 3 and
  dim F² = 2n − 1 + g ≥ 4n − 4 − 2τ.
- For monomial spaces τ is the largest number r(δ) of representations of a difference
  δ ≠ 0 (order argument of Theorem A), and the inequality reads
  |E + E| + 2·max r(δ) ≥ 4n − 4. `ratio_form_check.py` tests every E ⊂ [0, 20] containing
  0 with n ≤ 10 (smaller windows for n ≤ 7): no counterexample, equality at
  E = {0, 1, …, n − 2, n}.

Not proved beyond these cases, and not looked for in the literature.

## Proposition P (what a counterexample must look like)

If dim F² ≤ 4n − 9, then for all but finitely many points p there are h ∉ k and
independent z₁, z₂ such that z₁, z₂, hz₁, hz₂ lie in F and all vanish at p. In curve
language: a quadric of rank ≤ 4 through C that is singular at the point p of C.

**Proof.** Put F_p = {f ∈ F : f(p) = 0}, of dimension n − 1. Outside a finite set of p,
F has an element f₀ with f₀(p) ≠ 0 and an element f₁ with a simple zero at p (otherwise
the Wronskian of any two elements of F vanishes at infinitely many points, so F has
dimension 1). Every element of F_p² vanishes to order ≥ 2 at p, while f₀² and f₀f₁ do
not, so dim F_p² ≤ dim F² − 2 ≤ 4(n − 1) − 7. Apply Theorem F to F_p. ∎

So dim F² ≥ 4n − 8 for every F, configuration-free or not, such that some point of C
outside that finite set is not a singular point of a quadric of rank ≤ 4 through C. For
the spaces of Theorem C one expects no such quadric at all: the vertices of a
one-parameter family of quadrics of rank 4 sweep out a variety of codimension 3, which a
curve should miss. The same step gives an induction for the general form: if
τ(F_p) = τ(F) − 1 for general p, the inequality for F_p implies it for F.

## What this gives, and what it does not

- **m(n) ≤ 4n − 8**, one better than Theorem B of `NOTE.md`, and attained at n = 5. For
  n = 5 and 6 the examples are certified by Proposition G; for n ≥ 7 the proof rests on
  [GH].
- **Conjecture: m(n) = 4n − 8 for all n ≥ 5.** Evidence: n = 5 (proved); the nodal
  family (Theorem C with Proposition D); the monomial minimum 16 at n = 6; and the count
  after Theorem F, which changes character exactly at 4n − 9.
- **The lower bound is not proved**, not even m(6) ≥ 16. Theorem E narrows a
  configuration-free space with n = 6 and dim F² = 15 to degree 8, 9 or 10, and
  Proposition D excludes the nodal spaces of degree 9. I expect Proposition D to extend
  from nodes to every singularity (existence of pencils of low degree on a singular
  rational curve); with the degrees 2n − 4 and 2n − 2 treated as well, that would give
  m(n) ≥ 3n − 2 for n ≥ 6. None of this was done.
- **A reduction for that missing step.** If F = H⁰(C₀, L) on a singular curve C₀ with
  H¹(L) = 0, Riemann–Roch gives dim(F ∩ h⁻¹F) ≥ n − a(h), where a(h) = dim (O + Oh)/O
  counts the poles of h and its failure to lie in the local rings of C₀. Passing to a
  partial normalisation of genus 4, it would be enough that every rational curve of
  arithmetic genus 4 carries an h with a(h) ≤ 3, the analogue of "genus 4 is trigonal".
  For four nodes this is the classical fact that some line meets four given lines.
  Sketch only.
- For general F the lower bound looks hard: dim F² ≤ 4n − 9 makes the points C ∩ H
  impose at most 3r − 3 conditions on quadrics (r = n − 2). As far as I remember, that
  such points lie on a curve of low degree is a conjecture of Harris, proved only just
  above Castelnuovo's range (Fano, Petrakiev). From memory; to be checked.

## Three web queries (not a literature check)

- Couvreur–Zémor, arXiv:2408.00183, is titled "Freiman's 3k − 4 theorem for function
  fields": dim S² ≤ 3 dim S − 4 puts S with small codimension in a Riemann–Roch space of a
  field of small genus. Theorem E would be the 3k − 3 companion for K = k(T) only.
- The queries returned no 3k − 3 version and no mention of Castelnuovo next to these
  papers. That is the absence of a hit in two queries, nothing more.
- For [GH] the search confirms the main theorem (on a general curve the special linear
  series have dimension ρ and are empty for ρ < 0) and that the proof goes through
  rational curves with g nodes. It did **not** confirm the statement about chords in the
  form used in Theorem C. Until that is read in the Duke paper, Theorem C is proved for
  n = 5 and 6 (Proposition G) and conditional for n ≥ 7.

## Honest grading

Better than the first round, still not tier 1 by the corpus's strict line. The gain is
the viewpoint: dim F² is a Hilbert function, C9 sits one step above Castelnuovo's bound,
and the conjectural answer moves from 3n − 3 to 4n − 8. But each proof is a classical
theorem applied through the dictionary, and a specialist in curves would call Theorems C,
E and F exercises once the dictionary is written. Bachoc–Couvreur–Zémor or
Couvreur–Zémor may already state the link with Castelnuovo; read them before any "not
found" label. The statement that would not be routine is the lower bound m(n) ≥ 4n − 8.
