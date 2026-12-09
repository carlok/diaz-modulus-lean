# Second reader (R2): prior art for Theorem D, an attempt to refute

v1, 2026-12-09. Research only. Sources read on the page are marked **[read]**. Full texts came
from arXiv PDFs converted with pdftotext, kept in the session scratchpad and not in the repo.
Scratch code and output: `sharp_n6.py` and `sharp_n6.out` in this folder.

**Verdict: CONFIRMED, with three refinements.** I found no printed theorem whose hypotheses
Theorem D satisfies and whose conclusion gives the 2 × 3 configuration. The first reader's
claims (a)–(d) check out at the source. Points the first reader missed (§B):

1. **The trivial reductions.** If F has a base point, or max deg F ≤ 2n − 5, a configuration
   exists by linear algebra alone, with no hypothesis on F². The map φ_F is always birational.
   So the whole content of Theorem D is base-point-free F of degree exactly 2n − 4 with
   dim F² ∈ {3n − 4, 3n − 3}.
2. **One printed route does give a configuration**, but only for dim F² ≤ 3n − 5. It is the
   generalized Castelnuovo lemma (Fano, Eisenbud–Harris) applied to points of C, not to a
   hyperplane section. It needs no degree hypothesis and char 0. By Park (1.1), this range is
   empty in the essential case, so it does not reach Theorem D. The first reader's "m = r, so
   the whole space" is right for 3n − 3 but hides this window.
3. **A printed source for the class-2H claim:** Han–Kwak–Lee, arXiv:2512.14454 (Dec 2025),
   Thms. A and F. It is also the most recent survey of the β_{1,1} staircase (Tables 1–2). Its
   tables mark our row (d ≤ 2e, below the extremal value) as not classified.

## A. Independent search (before reading the first reader's notes)

Translation: r = n − 1, c = e = r − 1 (codimension of C). The hypothesis is
a₂(C) := h⁰(I_C(2)) ≥ C(r+2,2) − 3r = C(c,2) = C(c+1,2) − c.

| Source | Statement (as printed) | Why it does not give Theorem D |
|---|---|---|
| Park, arXiv:1909.04859 **[read]**, (1.1) p. 2 | a₂(X) ≤ C(c+1,2) − min{d − c − 1, c} | Only a bound. At d = 2c it gives a₂ ≤ C(c,2) + 1, i.e. dim F² ≥ 3n − 4 |
| same, Thm. 1.3 p. 2; Thm. 1.2 (from [Pa3]) | Classification for a₂ = C(c+1,2) − 2 and − 3 (c ≥ 3, resp. c ≥ 4) | Our deficit is c ≥ 4 > 3 (n ≥ 6) |
| same, Prop. 3.1 p. 5 (from [Pa3, Cors. 4.3, 4.4]) | For 1 ≤ k ≤ c: (1) a₂ = C(c+1,2) + 1 − k ⇒ d ≤ c + k; (2) if d = c + k, then a₂ = C(c+1,2) + 1 − k ⇔ depth X = n + 1 | Our case is k = c + 1, outside 1 ≤ k ≤ c. With k = c, d = 2c, it covers only the extremal a₂ = C(c,2) + 1 (ACM) |
| same, Thm. 1.4 p. 3 | d ≥ 2c + 2k + 3 and a₂ = C(c,2) − k (k ≤ 3) ⇒ X lies in an (n+1)-fold Y with a₂(Y) = C(c,2) − k | Needs d ≥ 2c + 3; ours is d ≤ 2c |
| Han–Kwak–Lee, arXiv:2512.14454 **[read]**, Tables 1–2 pp. 2–3, Thm. A, Cor. B, Thm. F | Hierarchy of β_{p,1} bounds. Thm. A: d ≥ e + 1 + m ⇒ β_{1,1} ≤ C(e+1,2) − m, with equality for all p iff X is an ACM divisor in a VMD. Cor. B needs d ≥ 2e + 1. Thm. F (d = e + 1 + m, 3 ≤ m ≤ e − 1): ACM in VMD ⇔ Veronese divisor (e = 4, d = 8) or class 2H + (1 − e + m)F on a scroll | Classifies only the extremal values. Our case at d = 2e (m = e − 1) is one below the extremal value; the table marks it as not classified |
| Petrakiev, arXiv:math/0604517 **[read]**, Lemma 3.3 p. 10 (Fano, Eisenbud–Harris; Rem. 3.4: uniform position suffices) | d ≥ 2n + 2m + 1 points in Pⁿ in symmetric position, m ≤ n − 2, h_Γ(2) = 2n + m ⇒ Γ lies on an m-fold rational normal scroll | See §B.2. Applied to points of C it gives a configuration only when dim F² ≤ 3r − 2 = 3n − 5. Theorems 2.16 and 2.17 there are about hyperplane sections of high-degree curves |
| Pereira–Pirio, arXiv:1107.0595 (a book) **[read]**, Prop. 2.3.2 p. 66, Prop. 2.3.14 p. 73 | Castelnuovo lemma; generalized Castelnuovo lemma (k ≥ 2n + 1 + 2m points imposing 2n + m conditions ⇒ m-fold scroll) | Same as Petrakiev's Lemma 3.3 |
| Couvreur–Zémor, arXiv:2408.00183 **[read]**, Thm. 1 | dim S² = 2k − 1 + γ with γ ≤ k − 3 (that is, ≤ 3k − 4) ⇒ small genus, small codimension in L(D) | Stops at 3k − 4. The "3k − 3" in the text is only Tao–Vu's name for Freiman's 3k − 4 theorem (Introduction, p. 1) |
| Wessel, arXiv:2405.10724 **[read]**, abstract and Conj. 1.3 | The Bachoc–Couvreur–Zémor conjecture (γ ≤ dim S − 3) for rational function fields when dim S² = 2 dim S + 1 | Far below |
| Tanısalı–Wessel, arXiv:2609.06822 **[read]**, abstract | Conjecture at dim S² ≤ 3 dim S − 4, proved when S ⊆ L(D) with dim L(D) ≤ (3/2) dim S + 1 | 3k − 4. Here dim L(D) = 2n − 3 > (3/2)n + 1 for n ≥ 9 anyway |

A full-text grep of the three function-field papers for "3k − 3", "3 dim S − 3" and the
like found no theorem at 3k − 3. A web search found no function-field statement at
3k − 3 either.

Green's K_{p,1} theorem, Eisenbud–Koh–Stillman, and the Green–Lazarsfeld nonvanishing theorem
all go the wrong way: from a factorisation L = L₁ ⊗ L₂ to equations or syzygies. The
Ein–Lazarsfeld gonality theorem needs a linearly normal curve, deg L ≫ g, and a hypothesis on
K_{p,1} rather than on β_{1,1}. None turns a count of quadrics into a pencil in this degree
range (from memory, not re-read).

## B. What the first reader missed

### B.1 Trivial reductions (proved here; they are elementary)

- **Low degree.** Let m = max deg F ≤ 2n − 5 and F′ = F ∩ P_{m−1}, so dim F′ ≥ n − 1. In
  P_m we have dim(tF′ ∩ F) ≥ (n − 1) + n − (m + 1) ≥ 3. Take y₁, y₂, y₃ independent in
  F′ ∩ t⁻¹F and x = (1, t). This needs no hypothesis on F².
- **Base points.** A base point a ∈ k reduces to the low-degree case: F = (t − a)F″.
- **Birationality.** If φ_F were composite with a map of degree e ≥ 2, then
  dim F ≤ (2n − 4)/e + 1 ≤ n − 1. So φ_F is always birational, and the first reader's
  "if F does not generate K" case is empty.
- **Control.** A generic 6-dimensional F ⊂ P₇ has dim F² = 15 and a non-injective K_{2,1} map
  (rank 34/36), as predicted (`sharp_n6.out`).
- **Consequence.** The essential case is a base-point-free birational map of degree
  d = 2n − 4 = 2c. There, Park (1.1) forces dim F² ∈ {3n − 4, 3n − 3}. This sharpens the
  first reader's §0.

### B.2 Eisenbud–Harris applied to points of C

- **The argument.** Take k ≫ 0 general points Γ ⊂ C. In char 0 they are in uniform position
  and in linear general position. For k ≥ dim F² we have I(Γ)₂ = I(C)₂ and
  h_Γ(2) = dim F² = 2r + m.
- **What it gives.** If m ≤ r − 2, that is dim F² ≤ 3n − 5, Petrakiev's Lemma 3.3 gives an
  m-fold scroll. Its 2 × 2 minors are quadrics through C, from a 1-generic 2 × (r − m + 1)
  matrix with at least 3 columns. Pull back a 2 × 3 block to k[t]. A rank-1 matrix over a UFD
  factors as (xᵢyⱼ). 1-genericity and nondegeneracy make the xᵢ and yⱼ independent. That is a
  configuration.
- **Why it stops.** The lemma needs m ≤ n − 2 in its own notation, which excludes 3n − 4 and
  3n − 3. In the essential case, those are the only values that occur (B.1). So this route is
  vacuous for Theorem D.
- **What to write.** A paper should say this explicitly: "below 3n − 4 the configuration
  follows from the generalized Castelnuovo lemma; Theorem D concerns the two values the lemma
  excludes."

## C. Check of the first reader's concrete claims

**(a) Hypotheses attributed to the classical results and to Park: correct.**
- (1.1) p. 2 as stated. At d = 2c, min{c − 1, c} = c − 1, so a₂ ≤ C(c,2) + 1.
- Prop. 3.1(2) is quoted correctly, including 1 ≤ k ≤ c and "depth X = n + 1".
- Thm. 1.3 is at exactly C(c+1,2) − 3 with c ≥ 4.
- Classical Castelnuovo needs d ≥ 2c + 3 and Fano needs d ≥ 2c + 5 (Park p. 2, and
  Han–Kwak–Lee Table 1).
- Pereira–Pirio Props. 2.3.2 and 2.3.14 are quoted correctly.
- Caveat 1: Park, Petrakiev and Han–Kwak–Lee all assume **char 0**, while Theorem D is over any
  algebraically closed k. That is one more hypothesis they miss.
- Caveat 2: the first reader's "the theorem itself not read" for Petrakiev is now read (Lemma
  3.3, p. 10). It does not change the verdict.

**(b) "Configuration ⇏ scroll" (rational, r − 2 general nodes, degree 2r − 2): correct for
r ≥ 6.**
- On a scroll, degree 2r − 2 and p_a = r − 2 force class 2H. Class H + (r − 1)F gives p_a = 0,
  by adjunction with K = −2H + (r − 3)F. Han–Kwak–Lee Thm. F(α) with m = e − 1 independently
  prints the class 2H.
- Class 2H means the ruling gives a degree-2 map P¹ → P¹ whose fibres include all r − 2 node
  pairs. An involution of P¹ is fixed by 2 pairs, so r − 2 ≥ 3 general pairs are impossible.
  This simpler argument works for r ≥ 5, without the gonality formula.
- The Veronese surface occurs only for r = 5, and only when O_C(1) ≅ ω_C^{⊗2}, i.e. the
  canonical plane quartic. Han–Kwak–Lee Thm. F(1) is the case e = 4, d = 8.
- **Wording fix:** the suggested paper sentence (CASTELNUOVO.md, lines 130–131) drops the
  restriction "r ≥ 6, or r = 5 with O_C(1) ≇ ω_C²". At n = 6 some extremal curves do lie on
  the Veronese surface.

**(c) Sharpness at n = 6: re-verified exactly over ℚ.**
- Script: `sharp_n6.py`, pure-Python `Fraction` arithmetic. Output:
  `sharp_n6.out`.
- One node f(3) = 7f(−5), F of codimension 2 in N, 3 seeds: dim F = 6, dim F² = 16,
  dim I₂ = 5, and V ⊗ I₂ → Sym³V has rank 30/30 every time.
- The same holds for the cusp f′(4) = 9f(4) and for another node (2, 11, −3).
- Controls match the first reader: two nodes give 15 and 33/36; generic codimension 3 in P₈
  gives 17 and 24/24.
- Since the computation is exact over ℚ, no mod-p lifting is needed. The rank is the same over
  any algebraically closed field of characteristic 0.
- **Independent proof that injectivity ⇒ no configuration** (I did not rely on NOTE-40 Prop. G):
  - Given (xᵢyⱼ), the three minors Δⱼ are nonzero in Sym²V. Each is ℓ₁ℓ₂ − ℓ₃ℓ₄; it vanishes
    only if {ℓ₁, ℓ₂} = {ℓ₃, ℓ₄} up to scalars, which would force xᵢ ∝ xⱼ or yₐ ∝ y_b.
  - The Laplace expansion Σⱼ ±M₁ⱼ ⊗ Δⱼ is a nonzero kernel element of V ⊗ I₂ → Sym³V, because
    the M₁ⱼ = x₁yⱼ are independent.
  - Hence an injective map rules out a configuration.
- **Claim (c) holds:** at n = 6 the bound 3n − 3 is sharp.

**(d) Function-field papers stop at 3k − 4: correct.** See §A. Couvreur–Zémor Thm. 1 is
γ ≤ k − 3. Tanısalı–Wessel's conjecture and theorem are at 3 dim S − 4. Wessel 2024 is at
2k + 1. The "3k − 3" in Couvreur–Zémor is only a naming remark.

## D. Sources

- Park, arXiv:1909.04859v1, pp. 1–7.
- Han–Kwak–Lee, arXiv:2512.14454v2, pp. 1–4.
- Petrakiev, arXiv:math/0604517v1, §§1, 3.2.
- Pereira–Pirio, arXiv:1107.0595, §2.3.
- Couvreur–Zémor, arXiv:2408.00183v2.
- Wessel, arXiv:2405.10724v1.
- Tanısalı–Wessel, arXiv:2609.06822v1.
- Also downloaded and only skimmed: Han–Kwak arXiv:1304.6376; Ahn–Han–Kwak arXiv:2011.06785;
  arXiv:2208.12481 (rank-3 quadrics). These concern linear syzygies and quadric rank for
  linearly normal or high-degree varieties, and nothing in them applies to d ≤ 2c below the
  extremal value.
