# Theorem D and Castelnuovo theory: prior-art check (v2, 2026-12-09)

Research-only note. Sources read on the page are marked **[read]**; statements taken from a
secondary source are marked with that source; anything from memory is marked **(memory)**.

**Verdict.** Theorem D does **not** follow from the printed Castelnuovo-type results that were
checked. Each of them needs the curve to be long compared with its ambient space (degree
d ≥ 2c + 1, 2c + 3 or 2c + 5, where c = r − 1 is the codimension of the curve), or it needs
the number of quadrics to be within 3 of the maximum. Theorem D's curve has d = 2c and sits
c quadrics below the maximum. The standard reductions (hyperplane section, points of C,
inner projection) all lose the information. Theorem D is not in the function-field Freiman
literature either, which stops at 3k − 4. **Sharpness:** 3n − 3 is sharp for n = 6: there is
a configuration-free F of degree 8 with dim F² = 16 = 3n − 2 (§5, with a certificate). For
n ≥ 7 sharpness is open.

## 0. The dictionary, checked

Notation: F ⊂ P_m with dim F = n and m = 2n − 4. Put r = n − 1, so m = 2r − 2. Then
φ_F : P¹ → P^r, and C is the image curve. Linear forms restricted to C are the elements of F,
and quadrics restricted to C are the elements of F². So h_C(2) = dim F² and
a₂(C) := h⁰(I_C(2)) = C(r+2, 2) − dim F² (NOTE-40, §Setting). If F does not generate K, then
C has degree m/deg φ and the argument is the same (Lüroth).

- dim F² ≤ 3n − 3 = 3r ⇔ a₂(C) ≥ C(r+2,2) − 3r = C(r − 1, 2) = C(c, 2), where c = r − 1 is
  the codimension of C. **Correct.** C(c, 2) is the number of quadrics through a surface of
  minimal degree r − 1 in P^r. Its Hilbert polynomial is (r−1)t(t+1)/2 + t + 1, which gives
  3r at t = 2.
- **Where Theorem D sits.** Park's bound is a₂(X) ≤ C(c+1, 2) − min{d − c − 1, c} for X
  nondegenerate and irreducible of codimension c and degree d. It is stated as (1.1) in Park,
  arXiv:1909.04859, §1, citing [Pa3, Prop. 4.2 and Cor. 4.3] **[read]**. With d = 2c it gives
  a₂ ≤ C(c,2) + 1, which is dim F² ≥ 3n − 4. This is NOTE-40's "Castelnuovo bound" and the
  "Park 2015" of `../README.md`. Theorem D therefore covers exactly a₂ ∈ {C(c,2) + 1,
  C(c,2)}: the extremal case and the case one below it.
- **The extremal case a₂ = C(c,2) + 1 is classified.** Park 1909.04859, Prop. 3.1(2), citing
  [Pa3, Cors. 4.3, 4.4] **[read]**, takes k = c with 1 ≤ k ≤ c. When d = c + k, it says
  a₂ = C(c+1,2) + 1 − k ⇔ depth = n + 1, that is, C is arithmetically Cohen–Macaulay. For our
  curve this means C is linearly normal of arithmetic genus r − 2. This is Castelnuovo's
  maximum π(2r−2, r) = r − 2 (memory: m₀ = 1, ε = r − 2). In the packet's language it is the
  complete case F = N with p = c, which is Step 4 of Theorem D. Even here the curve does not
  lie on a surface scroll in general (§1). The case **a₂ = C(c,2)** is k = c + 1, which lies
  outside Prop. 3.1 (k ≤ c) and outside Park's Theorems 1.2–1.3, which need
  a₂ ≥ C(c+1,2) − 3 **[read]**. We have c ≥ 4 because n ≥ 6, so the deficit is c ≥ 4 > 3.

## 1. Configuration versus scroll

A configuration is a 2 × 3 matrix M = (xᵢyⱼ) of linear forms on P^r whose 2 × 2 minors vanish
on C.

- **M is automatically 1-generic on C.** A generalized entry is
  (Σλᵢxᵢ)(Σμⱼyⱼ) ≠ 0 in K, because the xᵢ are independent, the yⱼ are independent, and K is a
  field. Since C is nondegenerate, no generalized entry vanishes as a form. So the worry about
  a matrix that is not 1-generic does not arise.
- **Scroll ⇒ configuration (n ≥ 5).** Suppose C lies on a rational normal scroll S(a,b)
  (cones included), cut out by the 2 × 2 minors of a 1-generic 2 × (r−1) matrix. On C its
  second row is h times its first row, with h ∉ k, and any 3 columns give a configuration.
  For the Veronese surface (r = 5), F = V² and span(a,b)·V is a configuration (NOTE-40,
  proof of Theorem E).
- **Configuration ⇏ scroll.** When the 2 × 2 minors of M define a codimension-2 locus, it has
  degree 3: it is a cone over a Segre P¹ × P² ⊂ P⁵, over a cubic scroll, or over a twisted
  cubic (Eisenbud, *Linear sections of determinantal varieties*, Amer. J. Math. 110 (1988);
  general facts, memory). It is not a surface of degree r − 1. In curve terms, a
  configuration is a pencil h together with three sections of the residual series that land
  in F. That is a 2 × 3 piece of the multiplication matrix H⁰(L₁) ⊗ H⁰(L₂) → H⁰(L) whose
  minors define the scrolls swept by a pencil (Eisenbud–Koh–Stillman, Amer. J. Math. 110
  (1988) 513–539, memory). The scroll swept by a pencil of degree k has dimension k, not 2.
- **The difference is real in degree 2r − 2.** Take a curve that is extremal for Castelnuovo
  (the a₂ = C(c,2) + 1 case): a rational curve with r − 2 general nodes, embedded linearly
  normally. If it lay on a surface scroll it would have to be a quadric section of that scroll
  (class 2H, the only class giving degree 2r − 2 and genus r − 2), and then it would be
  hyperelliptic. Its gonality is about ⌈(r−2)/2⌉ + 1 > 2 for r ≥ 6 (memory, Brill–Noether
  for nodal curves). So for r ≥ 6 such a curve lies on no surface of minimal degree, but it
  does have a configuration (Theorem D, Step 4: Lemma G and Corollary T4). **Any derivation
  of Theorem D through "C lies on a surface scroll" is therefore impossible.** The classical
  hypothesis d ≥ 2r + 1 (codimension form: d ≥ 2c + 3) is necessary for that conclusion, not
  a technicality.

## 2. The printed statements and the hypothesis each one misses

| Printed statement | Location | Missing hypothesis |
|---|---|---|
| Castelnuovo's lemma: k ≥ 2s + 3 points of P^s in general position that impose only 2s + 1 conditions on quadrics lie on a rational normal curve | Pereira–Pirio, *An invitation to web geometry*, arXiv:1107.0595, Prop. 2.3.2 **[read]** | Point count. A hyperplane section of C is 2r − 2 = 2s points of P^s (s = r − 1), and such points impose independent conditions on quadrics (2s ≤ 2s + 1), so the lemma says nothing about them |
| Generalized Castelnuovo lemma: k ≥ 2s + 1 + 2m points in general position that impose 2s + m conditions lie on an m-dimensional rational normal scroll | same, Prop. 2.3.14 **[read]**; proof from Eisenbud–Harris, *Curves in projective space* (Montréal 1982), pp. 103–106, as cited there | For hyperplane sections, k = 2s < 2s + 1 for every m ≥ 0. For points on C itself (s = r), they impose up to 3r = 2r + r conditions, so m = r and the "scroll" is the whole space |
| a₂(X) = C(c,2) with d ≥ 2c + 3 ⇒ X is a divisor on a variety of minimal degree (classical Castelnuovo) | Park 1909.04859, §1, after Thm. 1.3 **[read]** | d = 2c < 2c + 3. Moreover the conclusion is false at d = 2c (§1) |
| Fano: d ≥ 2c + 5 and a₂ = C(c,2) − 1 ⇒ X lies on a del Pezzo variety | same place **[read]** | degree |
| Eisenbud–Harris conjecture (points in uniform position imposing few conditions lie on a low-degree curve); Petrakiev proves the first open case | Petrakiev, arXiv:math/0604517, abstract **[read]** (the theorem itself not read) | Concerns hyperplane sections of curves of high genus, with many points. Same point-count obstruction |
| Classification for a₂ ≥ C(c+1,2) − 3 | Park 1909.04859, Thms. 1.2, 1.3 **[read]** | Our deficit is c ≥ 4 |
| Green's K_{p,1} theorem: K_{e,1} ≠ 0 ⇒ minimal degree; K_{e−1,1} ≠ 0 ⇒ on an (n+1)-fold of minimal degree or one of the listed exceptions | Green, J. Diff. Geom. 19 (1984), Th. 3.c.1; statement as recalled in arXiv:2404.03293, Thm. 1.1 (seen through a search summary only) | The hypothesis is a syzygy, K_{r−2,1}(C) ≠ 0, and a count of quadrics does not imply it. Its conclusion (a surface scroll) is false in our setting (§1) |
| Eisenbud–Koh–Stillman: for L = L₁ ⊗ L₂ of large degree (≥ 4g + 2) the ideal is generated by the 2 × 2 minors | Amer. J. Math. 110 (1988) (memory) | It goes the other way: from a factorisation to equations. It does not produce a factorisation from a count of quadrics |

**Why the standard reductions fail.** We have dim F² = h_C(2) = h⁰(O_C(2)) − h¹(I_C(2)). The
smallness of F² can come from the arithmetic genus of the image curve (the term h⁰(O_C(2))),
from failure of quadratic normality (the term h¹(I_C(2)), large when C is not linearly
normal), or from both. Castelnuovo theory controls the first term through the general
hyperplane section. That section is too short here: 2s points in P^s are independent for
quadrics.

- **Inner projection from a point of C.** The degree and the space both drop by one, but up
  to r quadrics can be lost, while the target count C(r−2, 2) asks for losing only r − 2. The
  count gets worse at every step.
- **Points of C.** As in the table, the conclusion is a scroll of full dimension.

Theorem D's proof instead finds the singular curve C′ (the glued curve C(w, B)) of which F is
a subspace of a complete linear series. This is an argument with Hankel/Sylvester kernels. It
then gets the pencil from the dualizing sheaf (Lemma G). That second step is a
Castelnuovo-flavoured argument in spirit ("canonical pencil"), but no printed theorem packages
it.

## 3. No short derivation

None was found. §1 shows that every route through a minimal-degree surface fails, and §2
shows that the theorems on points and on syzygies do not apply. The nearest printed
statements are Park's bound (1.1) together with Prop. 3.1(2). Together they give:

- dim F² ≥ 3n − 4;
- in the boundary case 3n − 4, C is arithmetically Cohen–Macaulay of arithmetic genus r − 2.
  A configuration still needs Lemma G and Corollary T4 (Riemann–Roch on the singular curve),
  which is short.

The gap is the case dim F² = 3n − 3 (a₂ = C(c,2), not ACM in general), which is Steps 5–7
of the packet. No printed result covers it.

**Sentence for a "Relation to Castelnuovo theory" section:**

> Through the curve dictionary, Theorem D concerns a rational curve C ⊂ P^r of degree
> ≤ 2r − 2 lying on at least C(r−1, 2) quadrics, that is, at or one below Park's bound
> a₂ ≤ C(c+1,2) − min{d−c−1, c} [Park, arXiv:1909.04859, (1.1)]. The classical statements
> that turn such quadric counts into a scroll (Castelnuovo's lemma and its generalisation
> [Eisenbud–Harris 1982; Pereira–Pirio, Props. 2.3.2, 2.3.14], Fano, Petrakiev, Park's
> classification down to C(c+1,2) − 3) all need d ≥ 2c + 3 or a deficit ≤ 3. In degree 2c,
> the hyperplane section imposes independent conditions on quadrics, and the extremal curves
> (rational, with r − 2 general nodes) lie on no surface of minimal degree. So Theorem D
> replaces "C lies on a surface scroll" with the weaker conclusion that the 2 × 2 minors of
> a 1-generic 2 × 3 matrix vanish on C, and proves it by a different route.

## 4. The function-field Freiman side

- Wessel, arXiv:2405.10724, abstract **[read]**: the conjecture of Bachoc–Couvreur–Zémor
  (a 3k − 4 analogue) holds for rational function fields when dim S² = 2 dim S + 1.
- Couvreur–Zémor, arXiv:2408.00183, abstract **[read]**: if dim S² ≤ 3k − 4, then K(S) has
  small genus and S has small codimension in a Riemann–Roch space.
- Tanısalı–Wessel, arXiv:2609.06822, abstract and Conjecture A **[read]**: if
  dim S² ≤ 3 dim S − 4, then S² contains a Riemann–Roch space of dimension ≥ 2 dim S − 1 + g.
  Proved when S lies in a Riemann–Roch space of dimension ≤ (3/2) dim S + 1.
- Full-text searches of the HTML of the last two papers for "3k − 3" and for "Castelnuovo"
  found no 3k − 3 statement and no use of Castelnuovo theory. (Tanısalı–Wessel §3.3 uses
  secant varieties of curves, citing Lange, as their Thm. 3.13 **[read]**.)
- Theorem D sits at 3n − 3, one above all of these. Its conclusion is a configuration, not a
  Riemann–Roch structure.

## 5. Sharpness of 3n − 3

The notes of the solo rounds record no degree-(2n−4) example at 3n − 2. Their m(n) ≤ 4n − 8 examples
have degree 3n − 8 (NOTE-40, Theorem C; NOTE-R3, Theorem C′), and NOTE-R3 Corollary (1)
states only the lower bound.

**Computed by this reader (script run inline over F_p, p = 1000003; the second reader re-ran it exactly over Q in `sharp_n6.py`).**

- **The example.** Take n = 6 and m = 8. Let N = {f ∈ P₈ : f(3) = 7 f(−5)}, of dimension 8
  (one node). Let F ⊂ N be spanned by 6 elements with random integer coefficients in a basis
  of N, so F has codimension 2 in N.
- **Result.** In 3 out of 3 trials: dim F = 6, dim F² = 16 = 3n − 2, dim I₂ = 5, and the
  map F ⊗ I₂ → Sym³F has rank 30 out of 30.
- **Why this shows configuration-freeness.** By Proposition G of NOTE-40, injectivity of
  this map means F has no configuration.
- **Why it lifts to Q.**
  - dim F² ≤ 16 over Q, because every product satisfies one node condition.
  - The dimension can only drop mod p, so over Q it is exactly 16, and dim I₂ = 5 there too.
  - A saturated Z-basis of I₂ reduces to a basis of the I₂ found mod p.
  - So rank 30 mod p gives rank 30 over Q.
- **Same for a cusp.** f′(4) = 9 f(4) gives the same numbers.
- **Controls.**
  - Two nodes with F of codimension 1 in N: dim F² = 15 and rank 33 out of 36. This is not
    injective, as Theorem D requires.
  - Generic F of codimension 3 in P₈: dim F² = 17.

So **Theorem D is sharp for n = 6.** Since 3n − 2 = 4n − 8 at n = 6, this also realises
m(6) ≤ 16 in degree 8.

**For n ≥ 7 sharpness is open.**

- The same construction (F of codimension e = 2 in N for p = n − 5 nodes) has a
  configuration by Lemmas G and H: τ ≥ n − e − p = 3.
- One node with F of codimension 3 at n = 7 gives dim F² = 20 = 3n − 1 (checked).

## References read

1. E. Park, *On hyperquadrics containing projective varieties*, arXiv:1909.04859, §1 (1.1),
   Thms. 1.1–1.3, Prop. 3.1, Cor. 3.2.
2. J. V. Pereira, L. Pirio, *An invitation to web geometry*, arXiv:1107.0595, §2.3,
   Props. 2.3.2, 2.3.14 (citing Eisenbud–Harris, *Curves in projective space*, Montréal
   1982, pp. 103–106). Note: arXiv:1107.0595 is this book, not a paper titled "generalized
   Castelnuovo lemma".
3. I. Petrakiev, *A step in Castelnuovo theory via Gröbner bases*, arXiv:math/0604517,
   abstract.
4. M. Wessel, arXiv:2405.10724, abstract.
5. A. Couvreur, G. Zémor, arXiv:2408.00183, abstract, and a full-text search.
6. N. Tanısalı, M. Wessel, arXiv:2609.06822, abstract, Conjecture A, §3.3, and a full-text
   search.

Not read on the page (memory or summaries only): Harris, *Curves in projective space*
Ch. 3; Eisenbud 1988; Eisenbud–Koh–Stillman 1988; Green 1984 Th. 3.c.1. Read them before
quoting exact theorem numbers.
