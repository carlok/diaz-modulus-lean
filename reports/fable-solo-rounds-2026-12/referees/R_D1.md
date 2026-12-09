# Referee report R_D1 on PACKET_D (Theorem D, degree 2n − 4)

**Verdict: CORRECT WITH FIXABLE GAPS.** The gaps are presentational: missing citations and implicit hypotheses. I found no mathematical error. Score 9/12, tier 1 (borderline; see section 4).

Read: `PACKET_D.md` (all of it) and `../RANKING_RUBRIC.md`. I opened nothing else under `research/`. Scripts and outputs are in `scratch_D1/`. sympy is not installed, so I wrote exact F_p linear algebra in `ff.py`.

## 1. Step-by-step check

| Item | Verdict | Notes |
|---|---|---|
| Setting (τ ⇔ configuration, c, d, Θ, Ψ) | correct | If dim(F ∩ h⁻¹F) ≥ 3, then X = span(1, h) with Z of dimension 3 inside it is a configuration. Conversely, from X = span(x₁, x₂) take h = x₂/x₁. For m = 2n − 4: c = n − 3, and dim F² ≤ 3n − 3 gives d ≥ n − 4 = c − 1. |
| Glued curve C(w, B), genus p | correct (standard) | O_B ⊇ w·O with finite colength. δ = dim O/O_B = dim A/B = p, so p_a = 0 + p (Serre, *GACC* IV §1, the curve attached to a modulus; the note quotes it from memory). N = preimage of B under the map P_m → A, which is onto when ρ ≤ m + 1, so dim N = m + 1 − p. This needs w to have no root at ∞; Step 3 arranges that. |
| Lemma H | correct | L is invertible, so L ∩ h⁻¹L = L𝒟. The sequence 0 → L𝒟 → L → L/L𝒟 is exact, L/L𝒟 ≅ O_C/𝒟 ≅ (O_C + O_C h)/O_C, and these are skyscrapers, so the dimension of the quotient is a(h). The rest is linear algebra. |
| Lemma G | correct; gap: cite | For an integral projective curve, ω is torsion-free of rank 1, h⁰(ω) = h¹(O) = p and χ(ω) = p − 1 (duality for CM curves: Hartshorne III.7, or Altman–Kleiman). Then χ(M) = 1 and h⁰(M) ≥ 2. G := O s₁ + O s₂ ⊂ M has finite colength, so χ(G) ≤ χ(M). This gives a(h) = χ(G) − χ(O) ≤ p. h is non-constant because s₁, s₂ are independent. The cited facts should get a reference. |
| Corollary T4 | correct | e = c − p (implicitly ≥ 0), so τ ≥ n − (c − p) − p = n − c = 2n − m − 1 = 3 at m = 2n − 4. |
| Step 1 (Sylvester) | correct | The quoted form holds: the kernel of the catalecticant is Ann(ψ)_m = g₁·P_{m−ρ} when ρ = deg g₁ ≤ m, because deg g₂ = 2m + 2 − ρ > m. Ann(ψ)_{2m} = ker ψ, so ψ(wP_{2m−ρ}) = 0. **Checked exhaustively** over all ψ ≠ 0 in three cases: F₅ with m = 3, F₃ with m = 4, F₂ with m = 5. That is 78124, 19682 and 2047 functionals, with **0 failures** (`sylvester_check.out`); when w has a root at ∞, its affine degree drops below ρ. The map F → Θ, its kernel, and the bounds dim ≥ n − c = 3, ρ ≤ m − 2 and dim K_ψ ≥ n − ⌊ρ/2⌋ (maximal isotropic subspace of a non-degenerate symmetric form over Q̄) are all right. The theorem number Iarrobino–Kanev 1.44 is quoted from memory; I did not verify it. |
| Step 2 | correct | dim(K₁ ∩ K₂) ≥ 3 + ρ − 2⌊ρ/2⌋ ≥ 3. If w₁ and w₂ are not proportional, they give a configuration. |
| Step 3 | correct; gap: implicit | The rank-ρ locus is Zariski-open and non-empty in Ψ. That needs Ψ ≠ 0, which holds because d ≥ n − 4 ≥ 2; say so. Then F² ⊇ wP_{2m−ρ}. f₀ prime to w exists because F has no common zero. dim S ≥ ρ − c, dim S² = ρ − d and Ψ₀ = (S²)^⊥ all check (kernel wP_{2m−ρ}, map onto A). Rank ρ makes ψ₀ non-degenerate on A, so dim S ≤ ρ/2. |
| Step 4 | correct | p = ρ − dim S ≥ d ≥ c − 1 ≥ 2, because n ≥ 6. |
| Step 5 | correct | d = c − 1 and dim K_w = m − ρ + 1. If ρ ≤ 2c − 1, then m − ρ ≥ 3 and span(1, T)·wP₂ ⊂ F. Otherwise ρ = 2c. If S³ = S², then S² is a unital subalgebra (S⁴ = S²) with p = c − 1 ≥ 2. |
| Lemma K | correct | I checked each line. The associativity identity holds. b(·, y₀) ≠ 0. Then μ₀ = λ·μ₀(y₀) and b = b(y₀, y₀)λ⊗λ, so b has rank 1. S₀ is a subalgebra, ε is a character, and I = ker ε is lying-over-contracted from a maximal ideal of A (integral extension). This gives I·a ⊂ I, I·B ⊂ I and B = I + k[a]. 1, a, a² are independent mod I, and S³ = S² + ka³, so deg μ ≥ 4. |
| Step 6 | correct | iB ⊂ I ⊂ S², so B ⊂ I^⊥, which has dimension 2c − (c − 2). Hence deg μ = 4 and p = c − 2 = n − 5 ≥ 2 for n ≥ 7. |
| Step 7 (n = 6) | correct, over Q̄ only | I checked each claim in turn. The conductor 𝔠 is an ideal of A with B = k ⊕ 𝔠, so 𝔠 = π₀A with deg π₀ = 2. ιπ₀ = 0 by the non-degeneracy argument. dim Σ = 4 and dim Q₀ ≤ 1. The 2 × 2 determinant is a binary quadratic, and it has a zero over an algebraically closed k. Then dim Z ≥ 3, and F is the full preimage of S. **Tested** on six explicit instances built independently of the note's script (`step7_example.py`, `.out`): three cusp instances, w = T⁴(T² − 1), π₀ = T²; and three node instances, w = ∏(T − i), π₀ = T(T − 1). In all six: dim F² = 15, d = 2, generic ψ has rank 6 with kernel wP₂, dim S/S²/S³ = 3/4/5, dim Σ = 4, dim Σ₀ = 2, ι ∈ Σ₀ and dim Q₀ = 1. The gcd of the minors is a quadratic in g, as the note says. When its roots lie in F_p (2 of 6 instances), Z has dimension 3 and X·Z ⊂ F, which I verified. In the other four the quadratic is irreducible over F_p, so the configuration only appears over F_{p²}. Hence **the algebraic closure of k is genuinely needed in Step 7**; the note should say so explicitly. |

Minor points to fix:
1. Cite duality on singular integral curves for Lemma G.
2. State Ψ ≠ 0 in Step 3.
3. State e = c − p ≥ 0 in T4.
4. Verify the two citations quoted from memory: the content of [Syl] is right in the form used, and [Se] is right in substance.
5. Flag that Step 7 needs k algebraically closed.

## 2. Prior art (7 searches or fetches)

- **Park, arXiv:1909.04859** (abstract, introduction, §§3 and 5 read through the HTML).
  - Translation: F gives a curve of degree 2c′ in P^{c′+1} with c′ = n − 2, and a₂ = C(n+1, 2) − dim F². The hypothesis becomes a₂ ≥ C(c′+1, 2) − c′.
  - Park classifies a₂ ≥ C(c+1, 2) − 3, and the Castelnuovo/Fano results he quotes need degree d ≥ 2c + 3. Theorem D is in low degree and far outside the −3 range, and its conclusion is a configuration, not membership in a scroll or a del Pezzo variety.
  - Classical Castelnuovo counting gives dim F² ≥ 3n − 4 here. So Theorem D treats the extremal and next-to-extremal cases (3n − 4 and 3n − 3).
- **Couvreur–Zémor, arXiv:2408.00183** (abstract, Theorem 1, overview).
  - They prove the function-field Freiman "3k − 4" theorem: if dim S² = 2k − 1 + γ with γ ≤ k − 3, then S has small codimension in a Riemann–Roch space. Their method is Kneser plus Galois theory, not Hankel forms.
  - Theorem D's hypothesis is γ ≤ n − 2, one step **beyond** that range; this is the analogue of the integer "3k − 3" situation. Step 7's exceptional n = 6 case is reminiscent of Freiman's k = 6 exception in the integer 3k − 3 theorem.
- **Wessel, arXiv:2405.10724** (abstract and introduction). The Bachoc–Couvreur–Zémor conjecture in the case dim S² = 2 dim S + 1; also 3k − 4 territory.
- **Tanısalı–Wessel, arXiv:2609.06822** (abstract only). Conjecture: dim S² ≤ 3 dim S − 4 implies S² contains a large Riemann–Roch space; they use the "annihilator of S", which is close in spirit to Θ and Ψ here. Still 3k − 4. Disclosure: I first saw this title as a label in the shared search index; I then fetched it from arXiv myself and read no other referee material.
- **Bachoc–Serra–Zémor, arXiv:1501.00602** (the Vosper analogue). Search snippet only; it covers critical pairs dim ST = dim S + dim T − 1, which is far from this range.
- **A search for "3k − 3" in function fields or field extensions** found nothing; Couvreur–Zémor note that "3k − 3" is sometimes a naming variant for "3k − 4".

Conclusion: no statement of Theorem D or Lemma K, and no use of Hankel forms plus glued curves (T4) for products of spaces, was found in the sources read. The nearest printed statements are Couvreur–Zémor (3k − 4) and Castelnuovo/Park (quadrics through curves). The "not found" rests on one check of moderate depth; I read abstracts and selected sections, not the full papers.

## 3. Scores (rubric)

| Score | Value | Reason |
|---|---|---|
| Distance from print | 2 | Next to printed theory (Couvreur–Zémor 3k − 4, Castelnuovo); Theorem D is one step past the printed γ-range in a degree-restricted rational setting. |
| Depth | 3 | A structural argument with several ideas: rigidity of the Hankel kernels (Step 2), reduction to a fixed Gorenstein algebra, the rank-one classification in Lemma K, glued curves with Riemann–Roch (T4), and a separate exceptional analysis at n = 6. |
| Reach | 2 | Settles a class of spaces (all F of degree 2n − 4 with dim F² ≤ 3n − 3, n ≥ 6), not a full classification. |
| Fertility | 2 | T4 and Lemma H are reusable and are reused inside the note (Steps 4 and 6). Use elsewhere in the library is not visible from the packet, so this score is provisional. |
| **Total** | **9/12** | |

## 4. Tier

**Tier 1 (borderline).** The result is not a substitution into a printed theorem. Lemma K together with the n = 6 analysis is a classification-type structural step that a specialist would not call routine. The individual tools (Sylvester, Serre's singular curves, duality) are classical, and T4 alone would be tier 2. A second referee should confirm the promotion.
