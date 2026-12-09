# Packet ABC: Proposition A, Theorems B and C (complete systems of degree 2g + 1)

Source: two working notes, extracts verbatim. Setting and Lemma H come from the earlier note.

## 1. Setting

k = Q̄, K = k(T), P_j = polynomials of degree ≤ j. A space F ⊂ P_m of dimension n has **degree m**
if its elements have no common zero and one of them has exact degree m. Every finite-dimensional
F ⊂ K is u·F′ with F′ of this kind, and nothing below changes under F ↦ uF or under a projective
change of T (which maps f to (cT + d)^m f((aT + b)/(cT + d))). I use such changes freely to keep
special points away from ∞.

τ(F) = max over h ∈ K∖k of dim(F ∩ h⁻¹F), where F ∩ h⁻¹F = {f ∈ F : hf ∈ F}. F has a
configuration (X, Z with dimensions 2 and 3, in either order, and XZ ⊂ F) iff τ(F) ≥ 3. A space of
degree ≤ 2n − 5 has one. Put

  c = m + 1 − n (codimension of F in P_m),  d = 2m + 1 − dim F² (codimension of F² in P_{2m}),
  Θ = F^⊥ ⊂ P_m^*,  Ψ = (F²)^⊥ ⊂ P_{2m}^*,  B_ψ(f, g) = ψ(fg) for ψ ∈ P_{2m}^*, f, g ∈ P_m.

So dim Θ = c, dim Ψ = d, and F is isotropic for every B_ψ with ψ ∈ Ψ. 
### 3.1 Glued curves

Let w ∈ k[T] be monic of degree ρ, A = k[T]/(w), and B ⊂ A a subalgebra, p = dim A/B. Let O_B be
the ring of u ∈ K that are regular at the roots of w and whose class in A lies in B. There is an
integral projective curve C = C(w, B) with normalisation P¹ which is P¹ away from the roots of w
and has O_B as its ring of functions near them; its arithmetic genus is p ([Se], Ch. IV, §1). For
f₀ ∈ P_m prime to w, let L be the invertible sheaf equal to f₀·O_C near the roots of w and to O(m)
elsewhere. Then

  N := H⁰(C, L) = {f ∈ P_m : (f/f₀ mod w) ∈ B},  and dim N = m + 1 − p if ρ ≤ m + 1.

For h ∈ K let a(h) = dim H⁰((O_C + O_C h)/O_C). It is the number of poles of h away from the roots
of w (with multiplicity) plus dim (O_B + O_B h)/O_B.

**Lemma H.** Let F ⊂ N have dimension n and put e = dim N − n. For every h ∈ K∖k,
dim(F ∩ h⁻¹F) ≥ n − e − a(h).

**Proof.** Let 𝒟 = O_C ∩ h⁻¹O_C. The map O_C → (O_C + O_C h)/O_C, u ↦ uh, is onto with kernel 𝒟.
U = {f ∈ N : hf ∈ N} equals H⁰(L𝒟), and N/U embeds in H⁰(L/L𝒟) ≅ H⁰(O_C/𝒟), of dimension a(h).
So dim(F ∩ U) ≥ n − a(h), and f ↦ hf mod F maps F ∩ U to N/F with kernel F ∩ h⁻¹F. ∎

**Lemma G.** If p ≥ 2 there is h ∈ K∖k with a(h) ≤ p.

**Proof.** The dualizing sheaf ω of C is torsion-free of rank 1 with h⁰(ω) = p and

(Lemma H is stated for C = C(w, B) but its proof works for any integral projective curve C, L invertible, N = H⁰(C, L) ⊂ K after a trivialisation.)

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
H⁰(C, L) has a configuration. (Proposition A if C is Gorenstein, Theorem B if not.)
