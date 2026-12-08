# How small can F² be for a configuration-free F? (20-minute solo attempt, 2026-12-06)

Written by Claude (Fable 5.2) in one sitting of about 20 minutes, with no Lean and no
agents. **Unrefereed. No literature check was made** beyond the two corpus files read
(`scout16/REPORT.md`, `scout16/finalists/FC.md`). The question comes from FC's open
pieces P14 and P15 ("sharpness of 3n − 3").

## Setting

k = Q̄, K = k(T). For a k-subspace F of K of dimension n, F² is the span of all products.
F is **configuration-free** if there is no h ∈ K∖k with dim(F ∩ h⁻¹F) ≥ 3, that is, no
X, Y ⊂ K with dim X = 2, dim Y = 3 and XY ⊂ F. Put

  m(n) = min { dim F² : F ⊂ K, dim F = n, F configuration-free }.

The corpus has m(n) ≥ 3n − 3 for n ≥ 5 (FC, C9: dim F² ≤ 3n − 4 forces a configuration).
I take that bound as given and do not re-prove it. (Added after round 2: the FC card
states C9 as a conjecture; the proof is the blind referees', from Park 2015, Th. 3.5(2),
in `scout16/referees/rFC2.md` §5. I had not read it when this note was written.)

## Theorem A (monomial spaces)

Let E ⊂ ℤ be finite, |E| = n, and F_E = span(T^e : e ∈ E).

1. F_E is configuration-free if and only if no integer δ ≠ 0 is a difference e′ − e of
   elements of E in three ways.
2. In that case dim F_E² = |E + E| ≥ n³/(3n − 2).
3. For n = 5 the value 3n − 3 = 12 is attained: E = {−1, 0, 1, 3, 6}. So
   F = span(T⁻¹, 1, T, T³, T⁶) contains H₀ = span(1, T, T⁻¹), is configuration-free, and
   has dim F² = 12. Hence **m(5) = 12**.
4. For n ≥ 7 no monomial configuration-free space has dim F² = 3n − 3. For n = 6 the
   same holds, with minimum 16 (attained by E = {−6, −3, −1, 0, 1, 5}), but this case
   rests on Freiman's 3k − 3 theorem, quoted from memory, and on a machine search.

**Proof.** (1) If δ ≠ 0 has three representations e_j + δ ∈ E with e₁, e₂, e₃ ∈ E
distinct, then X = span(1, T^δ) and Y = span(T^{e₁}, T^{e₂}, T^{e₃}) give XY ⊂ F_E.
Conversely let XY ⊂ F_E with dim X = 2, dim Y = 3. Expand everything in k((T)). A
finite-dimensional subspace of k((T)) has a basis whose orders at T = 0 are pairwise
distinct, so choose x₁, x₂ ∈ X with orders a₁ ≠ a₂ and y₁, y₂, y₃ ∈ Y with distinct
orders b₁, b₂, b₃. Each x_i y_j is a non-zero element of F_E, so its order a_i + b_j
lies in E. With δ = a₂ − a₁ ≠ 0, the three pairs (a₁ + b_j, a₂ + b_j) are three
representations of δ.

(2) dim F_E² = |E + E| because products of monomials are monomials. Let ρ(δ) be the
number of ordered pairs (a, c) ∈ E² with a − c = δ, and r(s) the number with a + c = s.
The number Q of quadruples with a + b = c + d equals Σ_s r(s)², and also Σ_δ ρ(δ)²,
since a + b = c + d means a − c = d − b. Here ρ(0) = n, ρ(δ) ≤ 2 for δ ≠ 0, and
Σ_{δ≠0} ρ(δ) = n² − n, so Q ≤ n² + 2(n² − n) = 3n² − 2n. By Cauchy–Schwarz
n⁴ = (Σ_s r(s))² ≤ |E + E| · Q, which gives the bound.

(3) The differences of {−1, 0, 1, 3, 6} are 1, 1, 2, 2, 3, 3, 4, 5, 6, 7: none occurs
three times. Its sumset is {−2, −1, 0, 1, 2, 3, 4, 5, 6, 7, 9, 12}, of size 12. With
m(5) ≥ 12 from C9, m(5) = 12.

(4) For n ≥ 7, n³/(3n − 2) > 3n − 3: this is n³ > 9n² − 15n + 6, true at n = 7
(343 > 342), at n = 8 (512 > 462), and for n ≥ 9 because n³ ≥ 9n². For n = 6 the bound
of (2) only gives 14. Freiman's 3k − 4 and 3k − 3 theorems put a set with |2E| ≤ 15 in
a progression of length ≤ 11, or make it a union of two progressions with one
difference (which then occurs 4 times), or the exceptional 6-point set (where one
difference occurs 3 times). The search over the window of length 11 finds minimum 17,
and over [0, 18] minimum 16 (`sumset_search.py`). ∎

So in the additive model, asked for in P15: sharp at n = 5, never for n ≥ 6, and
configuration-free monomial spaces have dim F² of order n².

## Theorem B (general spaces: the growth is linear)

Let n ≥ 3, m = 2n − 4, and let P_m be the polynomials of degree ≤ m. There is a
non-empty Zariski-open set of n-dimensional subspaces W ⊂ P_m that are
configuration-free. Consequently

  3n − 3 ≤ m(n) ≤ 4n − 7  (n ≥ 5).

(m = 2n − 4 is the least possible: for W ⊂ P_{2n−5}, W and TW lie in a space of
dimension 2n − 3, so dim(W ∩ TW) ≥ 3.)

**Proof.** Work with binary forms: P_d = H⁰(P¹, O(d)). Let G = Gr(n, P_m), of dimension
n(m + 1 − n) = n(n − 3).

*Step 1.* Suppose h ∈ K∖k, Y ⊂ W, dim Y = 3, hY ⊂ W. Write h = p/q in lowest terms,
κ = max(deg p, deg q) ≥ 1. For y ∈ Y, py/q is a polynomial, so y = qz, and
deg(qz), deg(pz) ≤ m give deg z ≤ m − κ. So with X = span(p, q) ⊂ P_κ and
Z = q⁻¹Y ⊂ P_{m−κ} we get dim X = 2, dim Z = 3, XZ ⊂ W, and 1 ≤ κ ≤ m − 2.

*Step 2.* For each such κ let I_κ be the set of (X, Z, W) in
Gr(2, P_κ) × Gr(3, P_{m−κ}) × G with XZ ⊂ W. It is closed, so its image B_κ in G is
closed. By Step 1 every W outside the finite union of the B_κ is configuration-free.
It remains to show dim I_κ < dim G.

*Step 3.* The fibre of I_κ over (X, Z) is {W ⊇ XZ}, of dimension (n − t)(n − 3) with
t = dim XZ (empty if t > n). So it suffices to show that the set S_t of pairs with
dim XZ = t has dimension < t(n − 3).

Write X = d·X′, with d the base divisor of the pencil X, of degree j ≤ κ − 1, and
X′ = span(p′, q′) base-point-free of degree κ′ = κ − j. Such X form a family of
dimension 2κ − j − 2. The kernel of Z ⊕ Z → XZ, (z, z′) ↦ d(p′z + q′z′), is
{(q′w, −p′w) : w ∈ N}, where N = {w ∈ P_{m−κ−κ′} : p′w, q′w ∈ Z}, because p′ and q′
are coprime. So t = 6 − dim N. Also X′N ⊂ Z and dim X′N ≥ dim N + 1 (compare degrees,
as in Theorem A), so dim N ≤ 2 and t ∈ {4, 5, 6}.

- t = 6: dim S₆ ≤ 2(κ − 1) + 3(m − κ − 2) = 3m − κ − 8 ≤ 6n − 21 < 6(n − 3).
- t = 5: N = k·w and Z ⊇ X′w. Parameters: X (2κ − j − 2), w (m − 2κ + j), Z through
  the plane X′w (m − κ − 2). Total 2m − κ − 4 ≤ 4n − 13 < 5(n − 3).
- t = 4: dim N = 2 and Z = X′N has dimension 3, so there is one relation
  p′(aw₁ + bw₂) + q′(cw₁ + ew₂) = 0. Coprimality gives aw₁ + bw₂ = q′v and
  cw₁ + ew₂ = −p′v with v ≠ 0, hence N = X′v and Z = v·X′². Parameters: X
  (2κ − j − 2), v (m − 3κ + 2j). Total m − κ + j − 2 ≤ m − 3 = 2n − 7 < 4(n − 3).

So each B_κ is a proper closed subset of the irreducible variety G. Finally
W² ⊂ P_{2m}, so dim W² ≤ 2m + 1 = 4n − 7. ∎

## What this gives, and what it does not

- **P14 at n = 5:** yes, 3n − 3 is attained, by a space containing H₀. At n = 6 the
  answer is open: 15 ≤ m(6) ≤ 16.
- **P15:** settled as in Theorem A.
- **The additive model misleads for large n.** Monomial configuration-free spaces need
  dim F² > n²/3, general ones only ≤ 4n − 7. For n ≥ 9 the generic space beats every
  monomial one, since n³/(3n − 2) > 4n − 7 there (729 > 725 at n = 9). At n = 7 the
  search points the same way (22 against 21) but only inside the window [0, 20]; at
  n = 5 and 6 the monomial examples are the better ones.
- **Open:** the value of m(n) between 3n − 3 and 4n − 7 for n ≥ 6. Theorem B was not
  proved for spaces forced to contain H₀.

## Honest grading

Not a tier-1 result by the corpus's strict line. Theorem A is the standard energy
count for sets with bounded difference multiplicity, plus one example. Theorem B is a
stratified parameter count. Neither has a step a specialist would call non-routine.
Before any "not found" label: read Bachoc–Couvreur–Zémor, Couvreur–Zémor and Park
2015 for the generic statement, and check Freiman's 3k − 3 theorem on the page.
