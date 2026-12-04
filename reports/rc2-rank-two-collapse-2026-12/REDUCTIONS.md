# REDUCTIONS: proof-check pre-check of rFB1 §5 and rFB2 §5.1, §5.3 (agent pcR)

Version 2, 16:22Z (final). Checked by hand, plus two exact gp scripts in `precheck/pcR/`
(`checks.gp`, `hulls.gp`; both run through compute.py, wall < 1 s, outputs quoted below).
Read: FB.md; rFB1.md §5 (and §3, §6 where cited); rFB2.md §5.1–5.4 (and §6); n3/MATH_REPORT.md §1–3.

**Conventions** (MATH_REPORT §1). M is d × l over W, n = rank over K ⊃ Q̄. A zero block (R₀, C₀), R₀ ≠ 0, is the
sub-pair (C₀, E = R₀^⊥), of ratio **(l − dim C₀)/dim R₀**. Stable failure at rank 2 ⟺ (d − 2)(l − 2) > 4.
"Configuration" = 2×3 configuration; "2×2 configuration" = 2-dim X, Y ⊂ K with XY ⊆ W, counted up to
(X, Y) ~ (tX, t⁻¹Y), t ∈ K^×.

## 0. Verdict

- Every step of rFB1 §5 (lemma, addendum, Chern counts) and of rFB2 §5.1 and §5.3 is **correct**.
- One formula is **wrong**: rFB1 §5 "Two more remarks", θ(M) = min(l/d, min_N (l − β_N)/(d − x_N)). The
  denominator must be x_N. Exact counterexample in §1.4. No conclusion of rFB1 depends on it.
- Two statements are **stronger than needed / slightly off**, harmless: rFB2 §6.1 says the reduction to a stable
  piece needs King's closed-orbit step (it does not: Harder–Narasimhan plus Jordan–Hölder suffice, §1.1); rFB1's
  "column analogue" remark is (ii) again, not a new constraint.
- **Residual after both reports:** (4,5) and (5,5) (and (5,4)) for every configuration-free 5-dim W, unconditionally;
  (3,7) (and (7,3)) only for configuration-free W with infinitely many 2×2 configuration classes. Families A (all
  a, b) and B (m ≥ 3, or m ≤ 2 and deg v ≥ 4) are not in the (3,7) residue.

## 1. rFB1 §5, step by step

### 1.1 Reduction to a stable piece (used by the lemma; rFB1 §6.2, rFB2 §6.1)
**Correct, elementary.** Take a sub-pair attaining θ = θ(M): quotient M′ semistable of slope θ, sub M″ with
θ(M″) ≥ θ (MATH_REPORT §2.3, which uses no grading). Iterating gives semistable pieces S_i, slopes ≥ θ, Σ d_i = d,
Σ n_i ≤ n (fact (b): block-triangular rank). Then Σ[(d_i − n_i)θ − n_i] ≥ (d − n)θ − n > 0 picks a failing S_i; a
Jordan–Hölder filtration of S_i (same slope) and the same sum pick a failing stable factor. All pieces are blocks of
PMQ with P, Q constant, so they are matrices over W. No GIT/closed-orbit step is needed (that step only buys grading).
A stable rank-1 failing piece is a configuration (free rows/columns, d ≥ 2, l ≥ 3). So: **a rank-≤ 2 failure over
configuration-free W yields a stable rank-2 failure of a shape with (d − 2)(l − 2) > 4.**

### 1.2 The lemma (any field K ⊃ Q̄, dim W = N, configuration-free, M stable, rank 2, d ≤ l)
| step | verdict | note |
|---|---|---|
| Set-up M = XY, dim_Q̄ R = d, dim_Q̄ C = l | correct | Σ r_i x_i = 0 ⟺ Σ r_i (row i) = 0 because Y has rank 2. |
| (i) x_N ≥ 2, l − β_N ≥ 3 ⇒ configuration | correct | r = p·v, image of c ↦ v·c has dim l − β_N; products r·c are Q̄-combinations of entries, so lie in W. |
| (ii) d − x_N ≥ 3 & β_N ≥ 2 (or ≥ 2 & ≥ 3) ⇒ configuration | correct | kernel of r ↦ r·v′ is R ∩ (v′)^⊥ = R ∩ N (N^⊥⊥ = N in K²). |
| (iii) d(l − β_N) > l·x_N for 1 ≤ x_N | correct | x_N = d would give rank 1; so the block is a proper non-zero sub-pair. |
| x_N ≤ 1 for all N | correct | x_N ≥ 2 ⇒ l − β_N ≤ 2 by (i), but (iii) and l ≥ d give l − β_N > l·x_N/d ≥ x_N ≥ 2. |
| β_N ≤ 2 (d = 3), β_N ≤ 1 (d ≥ 4) | correct | from (ii) with d − x_N ≥ d − 1. |
| dim Z ≤ (d − 1) + (β_max − 1) | correct | fibre over [r] is P(C ∩ (Kr)^⊥), Kr a K-line. |
| dim Z ≥ d + l − 2 − N | correct | Segre variety (dim d + l − 2) cut by a linear space of codim ≤ N in P^{dl−1}. |
| l ≤ N + β_max | correct | if Z = ∅ the bound is stronger (d + l − 2 − N < 0). |
| lists for N = 5, 4, ≤ 3 | correct | N = 5: d = 3 ⇒ l = 7; d = 4, 5 ⇒ l ∈ {5, 6}; d = 6 ⇒ l = 6; d ≥ 7 impossible. |

### 1.3 Addendum (l = 6) and the 5×5 count
- **Correct.** For d ≥ 4, l = 6: A(α) (5×6, linear in α ∈ P^{d−1}) has kernel C ∩ (K r(α))^⊥ of dim ≤ 1 and ≥ 1,
  so constant rank 5; 0 → L → O⁶ → O(1)⁵ → 0 forces c(L) = (1 + h)⁻⁵ = 1 − 5h + 15h² − …, impossible for
  d − 1 ≥ 2. Kills (4,6), (5,6), (6,6). Constant rank over Q̄-points suffices (Q̄ algebraically closed).
- **Correct.** Constant rank 4 for 5×5 on P³, P⁴: h²-coefficient 5a + 10 = 0, then h³-coefficient 10a + 10 = −10 ≠ 0
  (checks.gp §5). Consequence used below: for (4,5), (5,5), det A(α) ≢ 0, so the image of Z in P(R) is a quintic
  hypersurface.
- (3,7) remark: constant rank 5 of 5×7 on P² (kernel exactly 2), c(E) = 1 − 5h + 15h², scroll degree 25 − 15 = 10:
  **correct**, and consistent (Westwick's bound for 5×7 at rank 5 is 3 ≥ 3), so no contradiction there.

### 1.4 "Two more remarks": the θ formula is wrong; the conclusion stands
- Zero blocks: R₀ ≠ 0, C₀ ≠ 0 ⇒ K·R₀ is a K-line N and C₀ ⊂ N^⊥: **correct**.
- θ(M) = min(l/d, min_N (l − β_N)/(d − x_N)): **wrong**; the ratio of the block is (l − β_N)/x_N.
  **Counterexample (exact, checks.gp §4).** K = Q̄(T), x = (1,0), (T,0), (T²,0), (0,1); y = (0,1), (0,T), (1,0), (T³,T²):
  M = [0,0,1,T³; 0,0,T,T⁴; 0,0,T²,T⁵; 1,T,0,T²], rank 2, Q̄-free rows and columns. The sub-pair C = ⟨e₁,e₂⟩,
  E = ⟨e₄⟩ has ratio (4 − 2)/(4 − 1) = 2/3, so θ ≤ 2/3. The formula gives min(1, (4−2)/(4−3) = 2, (4−1)/(4−1) = 1,
  values ≥ 1 on the lines K(p₀, c) where x_N = 1, β_N ≤ 1) = 1.
- **Conclusion still correct:** with x_N ≤ 1 and β_N ≤ 2 every block ratio is ≥ l − 2 > l/d, so θ = l/d. In fact
  (strengthening, by hand, used in §4): for (4,5) and (5,5) over configuration-free W, x_N ≥ 2 forces (by (i), then
  (ii)) x_N ≥ d − 1 and β_N ≥ 3, hence θ ≤ 2/3 resp. 1/2 and no failure. So a rank-≤ 2 matrix of shape (4,5) or (5,5)
  with free rows and columns **fails iff no two Q̄-independent rows and no two Q̄-independent columns are
  K-proportional** (x_N ≤ 1, β_N ≤ 1 for all N); such a matrix is automatically stable.
- Splitting-type bounds for hulls: **correct**, and they hold for α = β too (use any constant direction). After
  clearing poles W′ ⊂ H⁰(O_{P¹}(D)), the image bundle E ≅ O(α) ⊕ O(β), α ≥ β ≥ 0, columns in H⁰(E), rows in
  H⁰(E*(D)); then l ≤ β + 1 + y_max and d ≤ (D + 1 − α) + x_max. Family A has D = 8 (W′ = T⁴W, base-point free);
  family B with k = 0, m = 3 also has D = 8.
- "Column analogue" y_{N′} ≤ 1 (≤ 2): correct but it is (ii) again (y_{N′} = β_{N′^⊥}).

## 2. rFB2 §5.1 (Lemma Q) and §5.2

| step | verdict | note |
|---|---|---|
| 1. minors of N = (x_i y_j) are quadrics through C | correct | |
| 2. relation Σ v_k m_k = 0 ⟺ det[N; v] ≡ 0 in Sym²W | correct | |
| 3. constant column change, v = e₃ | correct | |
| 4. 2×2 linear det ≡ 0 ⇒ constant kernel/cokernel vector | correct | UFD, linear forms irreducible; contradicts independence. |
| 5. three independent quadrics contradict dim W² = 13 | correct | also for dim W² = 14 (one quadric): **dim W² ≥ 13 ⇒ configuration-free**. |
| §5.2 family A, every (a, b): dim W² = 13 | correct | symbolic rank over Q(a,b) = 13, and at 10 specialisations incl. (0,0), κ = 1, 100, 400 (checks.gp §1). |
| §5.2 family B, m ≥ 3 | correct | needs v reduced (no a_i = 1/ā_j), so pole sets of v, v⁻¹ are disjoint. |
| §5.2 family B, m ≤ 2, deg ≥ 4 | correct | top exponent ≥ 3 (resp. bottom ≤ −3) of the v-part (v⁻¹-part) occurs nowhere else; m = 0 is a monomial check. |

checks.gp §3 (ρ = 1, exact over Q(i), 40 points): dim W² = 13 for all 12 configuration-free Blaschke samples
(m = 3, k = 0: five zero sets incl. repeated and complex zeros; m = 3, k = 1; m = 4, k = −2; m = 1, k = ±3; m = 2, k = 2
twice; m = 0, k = 4); 11 for the visible deg-3 cases (m = 2, k = 1; m = 1, k = 2; m = 0, k = 3); 9 for deg 2.

## 3. rFB2 §5.3 (d = 3 or l = 3)

| step | verdict | note |
|---|---|---|
| hypothesis ⇐ pencil not identically singular (dim W² = 13) | correct | each 2×2 configuration gives det N, a rank-3/4 quadric in the pencil (rank ≤ 2 impossible: C spans P⁴); rank 4 has two rulings, rank 3 one. Family A: det(Q₁ + lQ₀) ∝ (ab + 1 + l)(4ab − l²) ≢ 0; family B: ∝ l²(l + s) ≢ 0 (checks.gp §2). |
| 1. dependent rows ⇒ θ = 0 | correct | |
| 2. dim A = 2 ⇒ θ ≤ 1 | correct | zero block 2 × (l − dim Y), ratio dim Y/2 ≤ 1. No hypothesis used. |
| 3. columns in ker(W³ → AW), dim 15 − dim AW | correct | |
| 4. dim PW = 10 − dim(W ∩ t⁻¹W); ≥ 3 ⇒ configuration; = 2 ⇒ 2×2 configuration | correct | |
| 5. Hopf: dim(A : X₀) ≤ 2, each class meets Gr(2, A) = P² in ≤ a curve; finitely many classes miss some P | correct | **the only use of the hypothesis.** |
| 6. l ≤ 6 ⇒ θ ≤ 2, failure needs θ > 2 | correct | |
| 7. d × 3: dim A = 2 gives θ ≤ 1/(d − 2); dim A = 3 gives d ≤ 6, θ ≤ 3/d, failure needs d ≥ 7 | correct | the report writes only the second case; the first is the transpose of step 2 and also kills failure. |
| (3,9) impossible for every 5-dim W | correct | Hopf alone (dim A = 2: dim Y ≤ 4, θ ≤ 2). |

**Sharpening of §5.3 for (3,7) (by hand).** Over configuration-free W (any K), a rank-≤ 2 matrix of shape (3,7)
with free columns fails **iff** its columns are a basis of ker(W³ → AW) for a 3-dim A ⊂ K with dim AW = 8
(failure ⇒ dim A = 3 and dim AW ≤ 8 by steps 2–6, and ≥ 8 because every pencil P ⊂ A has dim PW ≥ 8; conversely
the kernel module has rank 2 (rank 1 would give a configuration, or 7 independent multiples x·y_j inside W), free
rows (after a constant change a row relation reads w₃ = 0 on the kernel, which then has dim dim(W ∩ (r₂/r₁)W) ≤ 2),
x_N ≤ 1 because dim A = 3, β_N ≤ 2 by (ii), so every block ratio is ≥ 5 and θ = 7/3 > 2). Then every pencil P ⊂ A is, up to scaling, the X of a 2×2 configuration,
so W has infinitely many 2×2 configuration classes.

## 4. Reconciliation and the fixed residual list

The two reports are compatible; each closes what the other left. rFB1 (dimension count + Chern) kills every shape
except (3,7), (4,5), (5,5); it needs only configuration-freeness. rFB2 (Hopf + pencil classes) kills d = 3 and l = 3,
under the finiteness hypothesis. rFB2's open list (4,5)–(6,6) shrinks to (4,5), (5,5) by rFB1's addendum.

**Closed** (no rank-≤ 2 failure), by which argument, under which hypothesis:
- All shapes except (3,7), (4,5), (5,5) and transposes: rFB1 §5 lemma + addendum. **Every configuration-free
  5-dim W ⊂ any field K ⊃ Q̄.**
- (3,7), (7,3): rFB2 §5.3. **Every configuration-free 5-dim W with finitely many 2×2 configuration classes.** For
  hulls this holds when dim W² = 14 (only Q₀ = x₂x₃ − x₁²; one class), or dim W² = 13 with det(Q₁ + lQ₀) ≢ 0. Hence
  for **family A, every (a, b)**, and **family B with m ≥ 3, or m ≤ 2 and deg v ≥ 4**. hulls.gp: 12 sample hulls
  (polynomial and rational z, ρ = 1, real coefficients): the ten with dim W² ≥ 13 (configuration-free by Lemma Q)
  all satisfy it (six with dim W² = 13 and det ≢ 0, four with dim W² = 14); the other two have dim W² = 9, 11.

**Residual** (each item open; nothing above excludes it):

| shape | where open | proved constraints on a (stable) failing module |
|---|---|---|
| **(4,5)** (≡ (5,4)) | every configuration-free 5-dim W, incl. family A at **every** κ (not only 1, 100, 400) and family B | rank exactly 2, M = XY; failing ⟺ free rows, free columns, and no two independent rows (columns) K-proportional; then automatically stable; every zero block ≤ 1×1; Z ⊂ P³ × P⁴ is a surface mapping injectively onto the quintic surface det A(α) = 0 in P³ (det ≢ 0) and injectively into P⁴; hulls of degree D: E = O(α) ⊕ O(β), l ≤ β + 2, d ≤ D + 2 − α, so for D = 8 (families A, B): **3 ≤ β ≤ α ≤ 6**. |
| **(5,5)** | same | same characterization; Z is a threefold, mapping injectively onto a quintic hypersurface in each P⁴ (det A(α), det B(γ) ≢ 0 by the Chern count); D = 8: **3 ≤ β ≤ α ≤ 5**. |
| **(3,7)** (≡ (7,3)) | only configuration-free W with infinitely many 2×2 configuration classes; for hulls this needs dim W² ≤ 12, or dim W² = 13 with an identically singular pencil. Not families A, B. | failing ⟺ W has a 3-dim A with dim AW = 8 (module = kernel of W³ → AW); x_N ≤ 1 and β_N ≤ 2 for all N, β_N = 2 for every N meeting R; A(α) constant rank 5 on P², kernel bundle c₁ = −5, c₂ = 15; Z a degree-10 scroll in P⁶; D = 8: 4 ≤ β ≤ α ≤ 7. |

Not used anywhere: hull structure (conjugation, T ↦ 1/T) beyond D and the quadrics. rFB1's caution stands: for
(4,5), (5,5) the rationality/degree of C_z must enter.

## 5. Exact computations

Run (both < 1 s): checks.gp (family A dim W² symbolic and at 10 points; pencil determinants for A and B; 16 Blaschke
hulls; the θ-formula counterexample; Chern coefficients) and hulls.gp (reach of the finiteness hypothesis).
Outputs agree with every statement above.

Suggested, each beyond 5 minutes, for the run:
1. (4,5), (5,5) over family A with κ symbolic (normalise a = 1, b = κ): bilinear system p_i f_j + q_i g_j ∈ T⁴W per
   splitting type 3 ≤ β ≤ α ≤ 6 (resp. ≤ 5), gauge-fixed by Aut(E), with the characterization of §1.4 imposed as
   open conditions (saturate by the 2×2 proportionality minors). Same for family B (D = 8).
2. (3,7) for general hulls: search for hulls W_z that are configuration-free with dim W² ≤ 12 or an identically
   singular pencil; if none exist (a statement about quadrics through C_z), (3,7) closes for all hulls.
3. Any (4,5) attempt can first test the necessary condition det A(α) ≢ 0 with Z a surface carrying no 2×1 zero
   block; random samples cannot prove absence (FB's own warning on random pencils).

Sources: only the files listed at the top. "Not found in the sources read" applies to the §3 sharpening and the
§1.4 characterization as stated.
