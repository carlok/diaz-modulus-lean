# Round 3: the degree 2n − 4 case, and a ratio form with defect (80 minutes, 2026-12-06)

Written by Claude (Fable 5.2), alone, in one sitting of 80 minutes (22:26–23:46 UTC), following
`PROMPT-R3.md`. No Lean, no agents. **Unrefereed.** The literature step was short (section 7), so
no statement here carries a "not found" label. Rounds 1 and 2 are `NOTE.md` and `NOTE-40.md`.

## 0. What is here

The target (S) of the brief, "for n ≥ 6 a configuration-free F has dim F² ≥ 3n − 2", is **not
proved**. Three things are:

- **Theorem C′** (section 2). m(n) ≤ 4n − 8 for every n ≥ 5, with a complete proof. Round 2 had
  this only for n = 5, 6 and otherwise under a quoted theorem [GH].
- **Theorem R** (section 3). For a space F that satisfies g node or cusp conditions,
  dim F² ≥ 4n − 4 − 2τ(F) − (d − g), where d is the codimension of F² among polynomials of degree
  2m. When d = g this is the ratio form conjectured in round 2.
- **Theorem D** (section 4). (S) holds in degree 2n − 4: for n ≥ 6, a space of degree 2n − 4 with
  dim F² ≤ 3n − 3 has a configuration. With Theorem E of round 2, a configuration-free F with
  dim F² = 3n − 3 and n ≥ 6 can only have degree 2n − 3 or 2n − 2. For n = 6, in degree 8, a
  configuration-free F has dim F² ≥ 16 = 4n − 8.

Section 5 says what the same tools give in degrees 2n − 3 and 2n − 2, and what is missing.
Section 5.1, added late, is a partial reduction in degree 2n − 3 (Proposition N): the space is
complete on its image curve, or it is a projection with strong constraints; projection from one
point (e = 1) is excluded at n = 6, and for every n when the singular points have multiplicity
≤ 3.

## 1. Setting

k = Q̄, K = k(T), P_j = polynomials of degree ≤ j. A space F ⊂ P_m of dimension n has **degree m**
if its elements have no common zero and one of them has exact degree m. Every finite-dimensional
F ⊂ K is u·F′ with F′ of this kind, and nothing below changes under F ↦ uF or under a projective
change of T (which maps f to (cT + d)^m f((aT + b)/(cT + d))). I use such changes freely to keep
special points away from ∞.

τ(F) = max over h ∈ K∖k of dim(F ∩ h⁻¹F), where F ∩ h⁻¹F = {f ∈ F : hf ∈ F}. F has a
configuration (X, Z with dimensions 2 and 3, in either order, and XZ ⊂ F) iff τ(F) ≥ 3. A space of
degree ≤ 2n − 5 has one (`NOTE.md`). Put

  c = m + 1 − n (codimension of F in P_m),  d = 2m + 1 − dim F² (codimension of F² in P_{2m}),
  Θ = F^⊥ ⊂ P_m^*,  Ψ = (F²)^⊥ ⊂ P_{2m}^*,  B_ψ(f, g) = ψ(fg) for ψ ∈ P_{2m}^*, f, g ∈ P_m.

So dim Θ = c, dim Ψ = d, and F is isotropic for every B_ψ with ψ ∈ Ψ. The use of these Hankel
forms is route (c) of the FC card (`scout16/finalists/FC.md`); what is added here is how they are
used.

## 2. Theorem C′ (cuspidal spaces)

**Theorem C′.** Let n ≥ 5, g = 2n − 7, m = 3n − 8, and r₁, …, r_g ∈ k distinct. For c ∈ k^g put
F_c = {f ∈ P_m : f′(r_j) = c_j f(r_j) for all j}. For c outside a proper Zariski-closed subset of
k^g: dim F_c = n, dim F_c² ≤ 4n − 8, and F_c has no configuration. Hence m(n) ≤ 4n − 8.

**Proof.** *Dimensions.* The g conditions are independent on P_m for general c, because they are
for the limiting conditions f(r_j) = 0 (g ≤ m + 1). So dim F_c = n. If f, f₁ ∈ F_c then G = f f₁
satisfies G′(r_j) = 2c_j G(r_j); these g conditions are independent on P_{2m} (2g ≤ 2m + 1,
Hermite interpolation), so dim F_c² ≤ 2m + 1 − g = 4n − 8.

*Reduction.* Suppose F_c has a configuration. As in `NOTE.md` (Theorem B, Step 1) there are coprime
p, q with κ = max(deg p, deg q) ≥ 1 and Z ⊂ P_{m−κ}, dim Z = 3, with XZ ⊂ F_c for X = span(p, q).

*Jets.* Fix r = r_j, c = c_j. For x ∈ X, z ∈ Z, the condition on xz reads
x′(r)z(r) + x(r)z′(r) − c x(r)z(r) = 0. This is β(jx, jz) = 0 for the 1-jets jx = (x(r), x′(r)),
jz = (z(r), z′(r)) and a nondegenerate bilinear form β on k². So dim j(X) + dim j(Z) ≤ 2, and
j(X) ≠ 0 because p, q are coprime. Two cases:

- (a) j(Z) = 0: every z ∈ Z vanishes twice at r;
- (b) j(X) is a line. It is not the line x(r) = 0, so x′(r) = λx(r) on X for some λ, that is,
  the Wronskian W(p, q) vanishes at r; and then z′(r) = (c − λ)z(r) on Z, with z(r) ≠ 0 for some z.

Let I be the set of j in case (a), s = |I|, g′ = g − s, D = ∏_{j∈I}(T − r_j)², Z = DZ′ with
Z′ ⊂ P_μ, μ = m − κ − 2s. For j ∉ I, case (b) gives

  c_j = λ_j(X) + ν_j(Z′) + (D′/D)(r_j),

where ν_j(Z′) is the common value of z′(r_j)/z(r_j) on Z′. So the c_j with j ∉ I are functions of
(X, Z′), on the sets 𝒳 = {base-point-free pencils X ⊂ P_κ with W(X)(r_j) = 0 for j ∉ I} and
𝒵 = {Z′ ∈ Gr(3, P_μ) whose 1-jets at r_j span a line not in z(r_j) = 0, for j ∉ I}. The bad c for
this (I, κ) form a set of dimension ≤ dim 𝒳 + dim 𝒵 + s. There are finitely many (I, κ), so it
suffices to show dim 𝒳 + dim 𝒵 < g′.

*dim 𝒳 ≤ 2κ − 2 − g′.* Let A = dim 𝒳 and take the closure in Gr(2, P_κ) of a component of that
dimension. For each t the condition W(X)(t) = 0 is a hyperplane section in the Plücker embedding,
so the closure contains a point X* with W(X*) = 0 at A further points t₁, …, t_A. W(X*) is a
non-zero polynomial of degree ≤ 2κ − 2 (characteristic 0) with g′ + A distinct zeros.

*dim 𝒵 ≤ 3(μ − 2) − 2g′.* For Z′ = span(z₁, z₂, z₃) the Wronskian W = det(z; z′; z″) has degree
≤ 3(μ − 2), and W′ = det(z; z′; z‴). If the 1-jets at r have rank ≤ 1, the first two rows are
dependent at r, so W(r) = W′(r) = 0. These are closed conditions, linear in Plücker coordinates.
Cutting a component of dimension B by B more conditions W(t_i) = 0 gives a non-zero polynomial of
degree ≤ 3(μ − 2) with g′ double zeros and B more.

*Count.* dim 𝒳 + dim 𝒵 − g′ ≤ 3m − 8 − κ − 6s − 4g′ = (n − 4) − κ − 2s, using 3m − 8 − 4g = n − 4.
If 𝒳 is non-empty then g′ ≤ 2κ − 2, so 2κ + s ≥ 2n − 5 and κ + 2s ≥ κ + s/2 ≥ n − 5/2, hence
κ + 2s ≥ n − 2. So dim 𝒳 + dim 𝒵 < g′. ∎

`r3_precheck.py` (item 1) checks the dimensions for n = 5, …, 9 and, for n = 5 and 6, certifies one
integer example by Proposition G of round 2.

## 3. A ratio form with defect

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
χ(ω) = p − 1. For smooth points Q₁, …, Q_{p−2} the sheaf M = ω(−ΣQ_i) has χ(M) = 1 and
h⁰(M) ≥ 2. Take independent sections s₁, s₂ and h = s₂/s₁. Multiplication by s₁ identifies
O_C + O_C h with the subsheaf of M generated by s₁, s₂, so
a(h) = χ(O_C + O_C h) − χ(O_C) ≤ χ(M) − χ(O_C) = p. ∎

**Corollary T4.** If F ⊂ N as above, ρ ≤ m + 1 and p ≥ 2, then τ(F) ≥ n − (c − p) − p = 2n − m − 1.
In degree m = 2n − 4 this is a configuration.

### 3.2 Nodes and cusps

**Lemma P.** Let C be P¹ with g₁ pairs {p_i, q_i} glued to nodes and g₂ points r_j pinched to
ordinary cusps, all these points distinct, g = g₁ + g₂. There is h ∈ K∖k with
a(h) ≤ ⌊(g + 3)/2⌋.

**Proof.** Put κ = ⌈(g + 2)/2⌉, so dim Gr(2, P_κ) = 2κ − 2 ≥ g. The conditions
x(p_i)y(q_i) = x(q_i)y(p_i) and W(x, y)(r_j) = 0 on a pencil span(x, y) are g hyperplane sections
in the Plücker embedding, so they have a common point X = span(x, y). Write x = δx₀, y = δy₀ with
δ = gcd(x, y) of degree j and x₀, y₀ coprime; h = x₀/y₀ has κ − j poles.

Local terms of a(h), computed from O = k + 𝔠 (𝔠 the conductor). At a node: 0 if h is regular
with h(p) = h(q); 1 if regular with different values; α + β if h has poles of orders α, β ≥ 1 on
both branches; α + 1 if it has a pole of order α on one branch only. At a cusp: 0 if h is regular
with h′(r) = 0; 1 if regular with h′(r) ≠ 0; α for a pole of order α ≥ 2; 2 for a simple pole. So
a(h) = (κ − j) + #Bad, where a singular point is bad when its term exceeds the pole orders above
it, and the excess is then exactly 1.

If δ(p)δ(q) ≠ 0 at a node, the Plücker condition divides by δ(p)δ(q) and says that h takes the
same value in P¹ at p and q: not bad. If δ(r) ≠ 0 at a cusp, W(x₀, y₀)(r) = 0, which means
h′(r) = 0, or, when y₀(r) = 0, a pole of order ≥ 2: not bad. So each bad point carries a root of
δ, distinct bad points carry distinct roots, #Bad ≤ j and a(h) ≤ κ. ∎

**Theorem R.** Let F ⊂ P_m have degree m and dimension n. Suppose F satisfies g conditions
f(p_i) = c_i f(q_i) and f′(r_j) = c_j f(r_j) at distinct points, linearly independent on P_m.
Then d ≥ g and

  τ(F) ≥ 2n − m − 1 + ⌈(g − 3)/2⌉,  dim F² ≥ 4n − 4 − 2τ(F) − (d − g).

**Proof.** Take w = ∏(T − p_i)(T − q_i)∏(T − r_j)², B = {u : u(p_i) = u(q_i), u′(r_j) = 0} and
f₀ ∈ F without zero at these points; then N is the space cut out by the g conditions,
dim N = m + 1 − g, e = c − g. Lemmas H and P give τ(F) ≥ n − (c − g) − ⌊(g + 3)/2⌋. Products
satisfy G(p_i) = c_i²G(q_i), G′(r_j) = 2c_jG(r_j), independent on P_{2m} since g ≤ c ≤ m; so
d ≥ g. Finally 2m = dim F² + d − 1, and 2τ ≥ 4n − 2m − 2 + (g − 3) rearranges to the claim. ∎

So when F² is cut out exactly by the node and cusp conditions of F (d = g), the ratio form
dim F² ≥ 4n − 4 − 2τ(F) of round 2 holds, and a configuration-free F has dim F² ≥ 4n − 8. The
families of Theorems C and C′ are of this kind, with equality. **A configuration-free F below
4n − 8 must have d > g:** its square has to be smaller than its node and cusp conditions explain.

*Remark (not checked in detail).* If C(w, B) is a limit of smooth curves, the existence theorem of
Brill–Noether theory (Kempf; Kleiman–Laksov) and the properness of compactified Picard schemes
(Altman–Kleiman) give a torsion-free sheaf of rank 1 and degree ⌊(p + 3)/2⌋ with two sections,
hence h with a(h) ≤ ⌊(p + 3)/2⌋, and Theorem R extends with g replaced by p. Curves with planar
singularities are of this kind.

**Proposition (canonical case).** Let C be as in Lemma P with g = n ≥ 6 and F = H⁰(C, ω). Then F
has a configuration. *Proof.* ω is invertible. For 𝓕 = O_C + O_C h, the space {s ∈ F : hs ∈ F} is
Hom(𝓕, ω), dual to H¹(𝓕), and h¹(𝓕) = h⁰(𝓕) − χ(𝓕) ≥ 2 − (1 − n + a(h)). With Lemma P,
τ(F) ≥ n + 1 − ⌊(n + 3)/2⌋ ≥ 3. ∎

## 4. Theorem D (degree 2n − 4)

**Theorem D.** Let n ≥ 6 and let F ⊂ P_m have dimension n and degree m = 2n − 4. If
dim F² ≤ 3n − 3, then F has a configuration.

The proof does not use C9 or Park's theorem. Here c = n − 3 and d ≥ n − 4 = c − 1. Assume F has no
configuration; the steps below end in a contradiction.

**Step 1 (kernels).** [Syl] For ψ ≠ 0 in P_{2m}^*, either B_ψ is nondegenerate or
ker B_ψ = w_ψ·P_{m−ρ}, where ρ = rank B_ψ ≤ m and w_ψ is a binary form of degree ρ, unique up to
a scalar; and then ψ vanishes on w_ψ·P_{2m−ρ}. Let ψ ∈ Ψ, ψ ≠ 0. For f ∈ F the functional
g ↦ ψ(fg) vanishes on F, so it lies in Θ. The map F → Θ so defined has kernel F ∩ ker B_ψ, hence

  dim(F ∩ ker B_ψ) ≥ n − c = 3.

So ρ ≤ m − 2, and K_ψ := {z ∈ P_{m−ρ} : w_ψ z ∈ F} has dimension ≥ 3. Since F is isotropic,
its image in P_m/ker B_ψ has dimension ≤ ⌊ρ/2⌋, so also dim K_ψ ≥ n − ⌊ρ/2⌋.

**Step 2 (two kernels).** Let ψ₁, ψ₂ ∈ Ψ have the same rank ρ. K_{ψ₁} and K_{ψ₂} lie in P_{m−ρ},
of dimension 2n − 3 − ρ, so their intersection has dimension ≥ 2(n − ⌊ρ/2⌋) − (2n − 3 − ρ) ≥ 3.
If w_{ψ₁}, w_{ψ₂} were not proportional, X = span(w_{ψ₁}, w_{ψ₂}) and a 3-dimensional Z in the
intersection would be a configuration. So all ψ ∈ Ψ of a given rank have the same w_ψ.

**Step 3 (a fixed scheme).** Let ρ be the largest rank on Ψ. The ψ of rank ρ are dense in Ψ and
share one w, so every ψ ∈ Ψ vanishes on w·P_{2m−ρ}, that is, F² ⊇ w·P_{2m−ρ}. After a projective
change of T, w has degree ρ in T. Let A = k[T]/(w), choose f₀ ∈ F prime to w, and let
S = {f/f₀ mod w : f ∈ F} ⊂ A. Then 1 ∈ S and:

- dim S = n − dim K_w ≥ n − (m − ρ + 1) = ρ − c;
- S² is the image of F², so dim S² = dim F² − (2m − ρ + 1) = ρ − d;
- each ψ ∈ Ψ induces ψ₀ ∈ A^* with ψ₀(S²) = 0, and Ψ₀ = {ψ₀} is exactly (S²)^⊥; for ψ of rank ρ
  the form (u, v) ↦ ψ₀(uv) is nondegenerate on A, and S is isotropic, so dim S ≤ ρ/2.

Since S ⊂ S² and d ≥ c − 1: ρ − c ≤ dim S ≤ dim S² = ρ − d ≤ ρ − c + 1.

**Step 4 (S is an algebra).** If S² = S, then B = S is a subalgebra with
p = dim A/B = ρ − dim S ≥ c − 1 ≥ 2, and F ⊂ N(w, B, f₀). Corollary T4 gives a configuration.

**Step 5.** Otherwise dim S = ρ − c, dim S² = dim S + 1, d = c − 1, and dim K_w = m − ρ + 1,
that is, F ⊇ w·P_{m−ρ}. If ρ ≤ 2c − 1 then m − ρ ≥ 3 and F ⊇ w·P₃ = span(1, T)·wP₂, a
configuration. So ρ = 2c, F ⊇ wP₂, dim S = c = ρ/2.

If S³ = S², then B = S² is a subalgebra with p = 2c − (c + 1) = c − 1 ≥ 2, and T4 applies.

**Lemma K.** Let A be a commutative finite-dimensional k-algebra and S ⊂ A a subspace with 1 ∈ S,
dim S² = dim S + 1 and S³ ≠ S². Then S = I ⊕ span(1, a), where I is an ideal of the algebra
B = k[S], B = I + k[a], and B/I ≅ k[x]/(μ) with deg μ ≥ 4.

**Proof.** Let R = ⊕ S^i/S^{i−1}, a graded algebra generated by R₁ = S/k, with dim R₂ = 1 and
R₃ ≠ 0. Fix a generator v of R₂ and write yy′ = b(y, y′)v on R₁. Let μ₀(y) = yv ∈ R₃; μ₀ ≠ 0.
Associativity gives b(y, y′)μ₀(y″) = b(y′, y″)μ₀(y). Choose y₀ with μ₀(y₀) ≠ 0; then b(·, y₀) ≠ 0
(otherwise b = 0), and with b(y₁, y₀) ≠ 0 the identity gives μ₀(y) = λ(y)μ₀(y₀) for a linear form
λ, then b(y, y′) = b(y₀, y₀)λ(y)λ(y′). So b has rank 1.

Let S₀ = {s ∈ S : λ(s) = 0}, a hyperplane containing 1. For s ∈ S₀, sS ⊂ S. If s, s′ ∈ S₀ then
(ss′)t = s(s′t) ∈ S for all t ∈ S, so λ(ss′) = 0: S₀ is a subalgebra. Take a ∈ S∖S₀; then
a² ∉ S and S² = S ⊕ ka². For x ∈ S₀ write xa = ε(x)a + δ(x) with δ(x) ∈ S₀; ε is a character
of S₀. Let I = ker ε. It is the contraction of a maximal ideal 𝔫 of A (A is finite over S₀), so
for x ∈ I, xa ∈ 𝔫 ∩ S₀ = I. Hence I·S ⊂ I, I is an ideal of B = S₀[a], and B = I + k[a].
1, a, a² are independent modulo I because a² ∉ S and a ∉ S₀. Finally S³ = S² + ka³, so
a³ ∉ I + span(1, a, a²) and deg μ ≥ 4. ∎

**Step 6 (S³ ≠ S²).** Apply Lemma K. Take ψ₀ ∈ Ψ₀ nondegenerate. For i ∈ I, u ∈ B we have
iu ∈ I ⊂ S², so ψ₀(iu) = 0: B lies in the orthogonal of I, of dimension 2c − (c − 2). So
dim B = c − 2 + deg μ ≤ c + 2, hence deg μ = 4, dim B = c + 2 and p = dim A/B = c − 2 = n − 5.
F ⊂ N(w, B, f₀). If n ≥ 7 then p ≥ 2 and T4 gives a configuration.

**Step 7 (n = 6).** Now dim A = 6, dim S = 3, I = kι, dim B = 5. A/B is a one-dimensional
B-module, so B acts on it by a character whose kernel 𝔠 is an ideal of A; thus B = k ⊕ 𝔠 and
𝔠 = π₀A with π₀ | w of degree 2. Three facts:

- ιπ₀ = 0. Indeed ιπ₀A ⊂ ιB ⊂ kι is an ideal of A; if it were non-zero, kι would be an ideal of A,
  and ψ₀(ιA) = ψ₀(kι) = 0 would contradict nondegeneracy.
- Σ := {ζ ∈ A : π₀ζ ∈ S} has dimension 4: it is the preimage of S ∩ π₀A (dimension 2, because
  S = k ⊕ (S ∩ π₀A)) under multiplication by π₀, whose kernel Σ₀ = Ann(π₀) has dimension 2.
- Q₀ := (Σ₀ + S)/S has dimension ≤ 1, because ι ∈ Σ₀ ∩ S.

For g ∈ P₂ let m_g : Σ → A/S, ζ ↦ gζ. It is linear in g, m_{π₀} = 0, and m_g(Σ₀) ⊂ Q₀ because
Σ₀ is an ideal. If Q₀ = 0, every m_g kills Σ₀. If dim Q₀ = 1, the induced maps
Σ/Σ₀ → (A/S)/Q₀ are 2 × 2 matrices, linear in g ∈ P₂/kπ₀; their determinant is a binary quadratic
form, which has a zero g ∉ kπ₀, and for it rank m_g ≤ 2. In both cases some g ∉ kπ₀ has
dim ker m_g ≥ 2. Let Z = {z ∈ P₆ : (z/f₀ mod w) ∈ ker m_g}; dim Z ≥ 3 since z ↦ z/f₀ mod w maps
P₆ onto A with kernel kw. F is the full preimage of S in P₈ (both have dimension 6), so π₀Z ⊂ F
and gZ ⊂ F: X = span(π₀, g) and Z form a configuration. ∎

In Step 7 the curve has one node or cusp and a line meeting it four times (possibly through the
node). `r3_degree8_check.py` builds 24 such spaces over F₁₀₀₉: all have dim F² = 15, and the gcd
of the minors that express dim Z ≥ 3 is a quadratic in g, as the proof says; for 8 random spaces
of codimension 3 the gcd is 1.

**Corollaries.** (1) A configuration-free F of degree 2n − 4, n ≥ 6, has dim F² ≥ 3n − 2; for
n = 6 this is 16 = 4n − 8. (2) With Theorem E of `NOTE-40.md` (which rests on two classical
theorems quoted there from memory): for n ≥ 6, a configuration-free F with dim F² = 3n − 3 has
degree 2n − 3 or 2n − 2. (3) m(6) = 16 would follow from the same statement in degrees 9 and 10.

## 5. Degrees 2n − 3 and 2n − 2: what is known

| degree m | n ≥ 6, dim F² = 3n − 3 |
|---|---|
| ≤ 2n − 5 | configuration (`NOTE.md`) |
| 2n − 4 | configuration (Theorem D) |
| 2n − 3 | open. Configuration if F satisfies ≥ 4 node or cusp conditions (Theorem R). Partial reduction in 5.1 |
| 2n − 2 | open. Configuration if F satisfies ≥ 6 such conditions, or is canonical nodal (section 3) |
| ≥ 2n − 1 | configuration (Theorem E, round 2, conditional) |

Not proved, from the same steps in degree 2n − 3 (c = d = n − 2, kernels of dimension ≥ 2):

- Step 2 works for odd rank. For even rank 2c, three ψ with independent w give
  span(w₁, w₂, w₃)·P₁ ⊂ F, a configuration with the roles of X and Z exchanged. What is left is
  w_ψ constant, or moving in a pencil. The pencil case I did not analyse.
- With w constant, Step 3 gives S² = S: F is the complete system H⁰(C, L) of a glued curve of
  arithmetic genus p = n − 2 and degree 2p + 1. Lemma H then gives a configuration as soon as some
  h has a(h) ≤ p − 1. Lemma P gives this for nodes and cusps, the remark of section 3 for
  smoothable curves. For other singularities Lemma G gives only a(h) ≤ p.

This last point may matter beyond (S). For a complete system of large degree on a glued curve,
n = m + 1 − p, dim F² ≤ 2n − 1 + p, and τ is governed by γ = min a(h). If γ ≤ ⌊(p + 3)/2⌋, the
conjecture m(n) = 4n − 8 holds for such systems. A complete system below 4n − 8 would need a
rational curve whose γ exceeds the Brill–Noether bound, which a limit of smooth curves cannot
have. I did not find out whether curves with non-smoothable singularities do. That is the place
to look for a counterexample to m(n) = 4n − 8, or to (S) in degree 2n − 3.

### 5.1 A reduction in degree 2n − 3 (added in the last half hour; proof read once, one machine sanity check)

Let F have degree m = 2n − 3 and dim F² = 3n − 3, n ≥ 6. Let C₀ ⊂ P^{n−1} be the image curve
(P¹ → C₀ is birational since m < 2(n − 1)), p₀ its arithmetic genus, L = O_{C₀}(1) and
N = H⁰(C₀, L) ⊇ F. Then p₀ ≤ n − 2 (Castelnuovo's bound in degree 2r − 1; or: L² is non-special by
Clifford's inequality and F² ⊂ H⁰(L²)). Put e = n − 2 − p₀.

**Lemma M (Green's H⁰-lemma on an integral curve).** Let C be an integral projective curve, L and
M invertible with H¹(L) = 0, and W ⊂ H⁰(M) a subspace generating M with
dim W ≥ h¹(L ⊗ M⁻¹) + 2. Then W·H⁰(L) = H⁰(M ⊗ L).

**Proof.** E = ker(W ⊗ O → M) is locally free. The cokernel of W ⊗ H⁰(L) → H⁰(ML) is H¹(E ⊗ L),
dual to H⁰(E^* ⊗ L⁻¹ ⊗ ω). The Koszul complex of W ⊗ O → M identifies E^* with
ker(∧²W^* ⊗ M → ∧³W^* ⊗ M²), so such a section is an alternating map α : W × W → H⁰(B),
B = ML⁻¹ω, with s·α(s′, s″) − s′·α(s, s″) + s″·α(s, s′) = 0. Let q = h⁰(B) = h¹(LM⁻¹) and take
general points y₁, …, y_q, so H⁰(B(−Σy_i)) = 0. If s′, s″ vanish at every y_i and s(y_i) ≠ 0, the
identity shows that α(s′, s″) vanishes at y_i; so α(s′, s″) = 0. This says
α ∧ ev_{y₁} ∧ … ∧ ev_{y_q} = 0. The left side is multilinear in the ev_y, which span W^*, so
α ∧ ξ₁ ∧ … ∧ ξ_q = 0 for all ξ_i ∈ W^*, and α = 0 because q + 2 ≤ dim W. ∎

(Green states it for smooth curves; the argument is his. I did not look for a reference on
integral curves.)

**Proposition N.**
1. H¹(L) = 0, dim N = n + e, N² = H⁰(L²), and F² has codimension e in N².
2. e = 0 exactly when F is the complete system N. The case "w constant" above falls here.
3. Let e ≥ 1 and 0 ≠ ψ ∈ (N²)^* with ψ(F²) = 0. Then F_ψ = {f ∈ F : ψ(fN) = 0} has dimension
   ≥ n − e = p₀ + 2, and F_ψ has a base point on C₀.
4. If e = 1: the base scheme of F_ψ is one reduced point x, singular on C₀; F_ψ = F(−x); and, with
   λ ∈ N^* an equation of F, ψ(fg) = λ(f)g(x) + f(x)λ(g) for all f, g ∈ N.
5. In 4, 𝔪_x is not the conductor of O_x. So e = 1 does not occur when C₀ has only nodes, cusps
   and ordinary multiple points with independent branches.

**Proof.** (1) deg L = 2n − 3 ≥ 2p₀ + 1, so L is non-special. Lemma M with W = N, M = L gives
N² = H⁰(L²), of dimension 2m + 1 − p₀, and dim F² = 2m + 1 − (n − 2). (2) is the dimension count.

(3) f ↦ ψ(f·) maps F to (N/F)^*, of dimension e, with kernel F_ψ. If F_ψ had no base point,
Lemma M (W = F_ψ, M = L, h¹(O) = p₀) would give F_ψ·N = N² and ψ = 0.

(4) Let K be the kernel of the form (f, g) ↦ ψ(fg) on N. If K ⊄ F then N = F + K is isotropic and
ψ = 0. So K ⊂ F, K = F_ψ ≠ F by (3), and F/K is an isotropic hyperplane of N/K: dim N/K = 2 and
ψ(fg) = λ(f)λ′(g) + λ′(f)λ(g) with F_ψ = ker λ ∩ ker λ′. The base scheme of F_ψ has length ≤ 2:
a subsheaf L″ ⊂ L of colength 3 has degree 2p₀, is non-special, and H⁰(L″) has codimension 3
in N. Length 2 is impossible, because F embeds C₀ and so maps onto L ⊗ O_D for every D of
length 2. So the base scheme is a point x, F_ψ = F(−x), and λ′ = e_x + tλ after scaling, e_x being
evaluation at x. If x were smooth, Lemma M with M = L(−x), W = F(−x) would give
F(−x)·N = H⁰(L²(−x)); then ψ is a multiple of evaluation at x and F has a base point. So x is
singular. Let C̃₀ ⊂ P(N^*) be C₀ embedded by N. Every quadric Q through C̃₀ has Q(λ, λ′) = 0, so if
t ≠ 0 it vanishes at y = 2tλ + e_x. The quadrics through C̃₀ have no common zero outside C̃₀: for
y ∉ C̃₀ the sections vanishing at y form a base-point-free hyperplane W_y, Lemma M gives
W_y·N = N², and no non-zero functional on N² has the form fg ↦ y(f)y(g). So y is a point z ≠ x of
C̃₀, λ ∈ span(e_x, e_z), and F does not separate x from z. Hence t = 0.

(5) Suppose 𝔪_x is the conductor 𝔠. Let C′ → C₀ be the normalisation at x only, of arithmetic
genus p′ = p₀ − δ_x, and Δ the divisor of 𝔠 on C′, of degree δ_x + 1. With M′ = L(−Δ) on C′,
H⁰(L𝔪_x) = H⁰(C′, M′) and, as 𝔪_x² = 𝔠², H⁰(L²𝔪_x²) = H⁰(C′, M′²). deg M′ = 2p′ + δ_x + 2, so
Lemma M on C′ gives H⁰(M′)·H⁰(M′) = H⁰(M′²). Take f₀ ∈ F with f₀(x) = 1 and g ∈ H⁰(L𝔪_x²). Then
f₀g is a sum of products ab with a, b ∈ N vanishing at x, and ψ(ab) = 0 by the formula in 4, so
λ(g) = ψ(f₀g) = 0. Thus λ, on the sections vanishing at x, factors through 𝔪_xL/𝔪_x²L, and
F(−x) = ker λ there does not map onto 𝔪_xL/𝔪_x²L: F is not an embedding at x. ∎

**Addendum to 5: multiplicity ≤ 3 (written at 23:26 UTC, re-read once).** The conclusion of 5
also holds when x has multiplicity e₀ ≤ 3. Lemma M holds, with the same proof, when H⁰(L) is
replaced by H⁰(G) for a torsion-free sheaf G of rank 1 with H¹(G) = 0, under
dim W ≥ h¹(G ⊗ M⁻¹) + 2 (the cocycle then has values in M ⊗ Hom(G, ω)). Let z ∈ 𝔪_x be a general
element, M_z ⊂ L the invertible subsheaf equal to zL at x, of degree m − e₀ ≥ 2p₀, and
G = L𝔪_x. Then G ⊗ M_z⁻¹ = z⁻¹𝔪_x contains O with a quotient of length e₀ − 1 and has only
constant sections, so its h¹ is p₀ + 1 − e₀, while h⁰(M_z) = p₀ + 4 − e₀. Hence
H⁰(M_z)·H⁰(L𝔪_x) = H⁰(L²·z𝔪_x). If 𝔪_x² = z𝔪_x (double points; triple points of embedding
dimension 3) this is H⁰(L²𝔪_x²). At a planar triple point 𝔪_x² = z𝔪_x + z′𝔪_x and
H¹(L²(z𝔪_x ∩ z′𝔪_x)) = 0, so the two spaces add up to H⁰(L²𝔪_x²). Either way f₀g is a sum of
products of sections vanishing at x, and the argument of 5 applies. For n = 6 this covers every
case: p₀ = 3, so δ_x ≤ 3, and multiplicity 4 with δ_x = 3 forces 𝔪_x = 𝔠. **So for n = 6, e = 1
does not occur.** `r3_propN_check.py` agrees on four curves of genus 3 over F₇ (section 6).

What this leaves in degree 2n − 3: e = 0 on curves where no h has a(h) ≤ n − 3 (none among
nodal–cuspidal or smoothable curves); e = 1 with the base point of multiplicity ≥ 4 and maximal
ideal different from the conductor (only for n ≥ 7); and all of e ≥ 2, where 3 only says that
each ψ has a base point. For n = 6: a space of degree 9 with dim F² = 15 is the complete system
of a rational curve of arithmetic genus 4 (with a configuration if the curve has only nodes and
cusps, by Theorem R, or is smoothable, by the remark of section 3), or its image curve has
arithmetic genus ≤ 2. Genus 0 occurs, for curves on a scroll such as F = P₂ + wP₂ with deg w = 7,
which have a configuration; the F₂ explorations of section 6 found no example of genus 1 or 2. A guess for
round 4: in degree 2n − 3, dim F² = 3n − 3 forces a complete system of genus n − 2 or a curve on a
scroll.

## 6. Machine checks

- `r3_propN_check.py`, output in `r3_propN_check.out`: Proposition N at n = 6, e = 1, over F₇.
  For four rational curves of arithmetic genus 3 (three nodes; tacnode and node; planar triple
  point; cusp with semigroup ⟨2, 5⟩ and node) and N of degree 9, all 137 257 hyperplanes F of N
  are examined. Those with dim F² ≤ 15 number 415, 404, 355 and 448; every one has
  dim F⁴ ≤ 33, so its image curve is not C₀ (a new node or cusp, or a base point). For three
  nodes the count 410 + 5 equals the number of F₇-points on secant lines, tangent lines and the
  tangent planes at the nodes. Only F₇-rational hyperplanes are seen: a sanity check, no proof.
- `r3_e2_check.py`, output in `r3_e2_check.out`: an exploration of e = 2 at n = 6, over F₂. For
  five rational curves of arithmetic genus 2 (two cusps, twice; a tacnode; a cusp with semigroup
  ⟨2, 5⟩; a cusp and a node) all 10 795 subspaces F of codimension 2 in N are examined. None has
  dim F² ≤ 15 with image curve C₀ (dim F⁴ = 35), and none has an image curve of genus 3
  (dim F⁴ = 34), in line with Proposition N; the spaces of degree 9 with dim F² = 15 all have
  dim F⁴ = 33, a complete system of genus 4. Characteristic 2 and F₂-rational subspaces only, so
  this proves nothing. It suggests that the intermediate values of e do not occur at n = 6. The
  extreme value e = n − 2 does occur: F = P₂ + wP₂ with deg w = 7 has degree 9, dim F² = 15 and a
  smooth rational image curve on a scroll (and a configuration, since F ∩ T⁻¹F ⊇ P₁ + wP₁).
- `r3_e3_check.py node|cusp`, outputs in `r3_e3_node.out`, `r3_e3_cusp.out`: the same exploration
  with an image curve of genus 1 (one node, or one cusp), over F₂: all 788 035 subspaces of
  codimension 3 in N. Among those with dim F² ≤ 15, dim F⁴ never equals 36, 35 or 34, so no space
  of degree 9 with dim F² = 15 has an image curve of arithmetic genus 1, 2 or 3 there; the
  degree-9 ones have genus 4. Same caveats: characteristic 2, rational subspaces only.
- `r3_deg10_check.py cc|cn` and `r3_deg10_genus3.py cn` (outputs `r3_deg10_*.out`): a first look
  at degree 10 = 2n − 2 for n = 6, over F₂, on two curves of genus 2 with N of degree 10; all
  788 035 subspaces of codimension 3. The spaces of degree 10 with dim F² = 15 have image curves
  of genus 6 (395 and 544 of them; the canonical kind) and genus 5 (112 and 115). On the curve
  with a cusp and a node there are also **5 spaces with dim F³ = 28 and dim F⁴ = 38**, so an
  image curve of genus at most 3. Each lies on 6 quadrics with 8 linear syzygies, the numbers
  of a 2 × 4 matrix of linear forms, and `r3_deg10_config.py` finds the matrix: **all five have a
  configuration**, with a pencil X of degree 4 over F₂ and dim Z = 4 (output in
  `r3_deg10_config.out`). So they are no counterexample. I did not identify the surface they
  lie on (my genus count for curves on scrolls gives 0, 5 or 6 in degree 10, so either that
  count or the 4-normality behind "genus ≤ 3" needs a second look).
- The n = 7 case of Step 6: two nodes plus four points with collinear images, m = 10. Four random
  spaces: dim F = 7, dim F² = 18 = 3n − 3, and the pencil of the two node polynomials gives
  dim Z = 3 (a random pencil gives 1). Third block of `r3_degree8_check.py`.
- `r3_precheck.py` (written with the brief): cuspidal dimensions for n = 5..9, certificates at
  n = 5, 6; three shapes with n = 6, m = 8, dim F² = 15; the canonical nodal space at n = 6.
- `r3_degree8_check.py`, output in `r3_degree8_check.out`: Step 7 on 24 spaces (node or cusp plus
  four collinear points; line through the node), and 8 controls. Exact arithmetic over F₁₀₀₉; it
  tests the mechanism of Step 7, it is not part of the proof.

## 7. Literature read in this round (about 8 minutes)

- E. Park, *On hypersurfaces containing projective varieties* (arXiv:1104.5599), statements of
  Th. 3.2 and Th. 3.5 read on the page. Th. 3.5 treats a₂(C) = C(c+1, 2) + 1 − k for 1 ≤ k ≤ c
  (c the codimension). dim F² = 3n − 3 is k = c + 1, outside that range; in degree 2c = 2n − 4,
  part (2b) is what gives C9. Park's 2019 paper (arXiv:1909.04859): abstract only; it classifies
  down to C(c+1, 2) − 3, which is dim F² ≤ 2n + 2.
- Feital Abrantes, Contiero, Martins, *Max Noether's theorem for integral curves*
  (arXiv:1403.4167): one passage read. It proves an upper bound g + 1 − ⌊ḡ/2⌋ − η for a gonality
  defined with torsion-free sheaves, and ⌊(g + 3)/2⌋ in a rational unibranch case. I did not read
  the hypotheses in full. A search summary says that this gonality can exceed ⌊(g + 3)/2⌋ on
  singular curves, citing Lara, Martins and Souza; not verified.
- Mirandola–Zémor (arXiv:1501.06419): search summary only. Lemma K replaces the Kneser-type
  step the brief expected to borrow from it, and works for non-reduced schemes.

[Syl] Sylvester's theorem on binary forms, in the form: the apolar ideal of a binary form of
degree 2m is generated by two forms of degrees ρ ≤ ρ′ with ρ + ρ′ = 2m + 2 (Iarrobino–Kanev,
*Power sums, Gorenstein algebras, and determinantal loci*, Th. 1.44). Quoted from memory.
[Se] J.-P. Serre, *Groupes algébriques et corps de classes*, Ch. IV. Quoted from memory.

## 8. Honest grading

- **Theorem D** is the result of the round. Its ingredients are standard (apolarity, isotropic
  subspaces, a pencil in the canonical system), and Lemma K is a short associativity argument. I
  do not know whether a specialist would call it routine; it is at least a complete case of an
  open piece of the corpus (P14), and it took a case analysis that the brief only guessed at.
  It was written fast: Steps 3, 6 and 7 deserve a referee first.
- **Theorem C′** is a parameter count, routine, but it removes a conditional from round 2.
- **Theorem R** is routine once Lemma H is written; its use is to say where a counterexample to
  4n − 8 must live.
- **Section 5.1** (Lemma M, Proposition N) was found and written between 23:05 and 23:28 UTC,
  after a second reading of Theorem D turned up no error. It is a reduction and proves no case of
  (S) on its own. I read its proof once; the addendum on multiplicity ≤ 3 was written at 23:26
  and re-read once. Lemma M is Green's lemma with his proof; the extension to integral curves is
  probably known. The F₇ enumeration agrees with it on four curves.
- The F₂ explorations of section 6 are scouting for a round 4. In degree 10 they found five
  spaces outside the kinds I expected; all five have a configuration.
- Not done: degrees 2n − 3 and 2n − 2, so neither (S) nor m(6) = 16. The brief's side target on
  integer sets was not touched.
- Before any label: two blind referees, and a reading of Park 2019, Brodmann–Schenzel and
  Lara–Martins–Souza, none of which I read.

Clock: start 22:26 UTC; literature until 22:35; mathematics and checks until 22:56; writing until
23:00; n = 7 check and second reading of Theorem D until 23:05; section 5.1, its addendum and the F₇
check until 23:28; F₂ explorations (degree 9, e = 2 and 3; degree 10) until 23:36;
memory note and delivery after. Budget ends 23:46.
