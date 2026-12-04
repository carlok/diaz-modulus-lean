# CARD32 memo (integrator I1): RC2 over a configuration-free 5-dimensional W ⊂ Q̄(T)

Version 6, final (17:45Z by `date -u`; no piece file changed after 17:33Z). Sources: every file in `RUN/pieces/` (RUN = `missions/diaz/research/card32`);
`S16/precheck/REDUCTIONS.md` (pcR, v2 16:22Z); `S16/finalists/FB.md`. All seven wave-2 files (V1–V7) read; V1–V5
returned HOLDS on everything they were assigned, V6 (exact stress test) and V7 (assembled proof) as below. A step
counts as proved only if a named checker (F4, S7, V1–V6) or the integrator (I1) says it holds; I1 checked every step
of §2 by hand as well.

## 1. Result

**Theorem (RC2 for every configuration-free W).** Let K = Q̄(T) and let W ⊂ K be a Q̄-space of dimension 5 that is
configuration-free (no Q̄-independent x₁, x₂ and Q̄-independent y₁, y₂, y₃ in K with every x_i·y_j ∈ W). Then no
matrix of rank ≤ 2 over W fails Roy's Cor. 1.

- In particular RC2 holds for every configuration-free hull W = span(1, T, ρ/T, z, z^σ), and hence for families
  A and B of FB.md wherever they are configuration-free (family A for ab ≠ 0 by FB P3; family B is in RC2's
  scope by FB P5(c); hulls with dim W² ≥ 13 by Lemma Q). The hull structure (σ, ρ, the polar degree D) is not used.
- The answer to "if it fails outside hulls, say how" is: it does not fail outside hulls, for W ⊂ Q̄(T).
- The proof rests on REDUCTIONS §1.1–§1.2 (pcR; re-checked from scratch against Roy's printed definition by V5:
  HOLDS; F4 re-derived §1.2/§1.4 for d ∈ {4,5}) and on two short lemmas about rows vanishing at points of
  P¹: a one-point lemma for d = 3 and a two-point lemma for d ≥ 4 (S2, S4, S5, S8, S15, S16; assembled into one
  proof by V7; checked by V1 (S2), V3 (S4), V4 ((3,7)), F4 (all), S7 (S2), and I1). The §1.3 Chern
  counts, the §1.4 characterization, the shape list and the polar degree are not needed (V7).
- The residual shapes are also closed by independent second routes: (5,5) by S6 for every field K ⊃ Q̄ (checked by
  S7, F4, I1); (3,7) by S10 for every field K ⊃ Q̄ (checked by F4), and by V4's extension E1 of S2's elementary
  argument to every K ⊃ Q̄ (Nullstellensatz; checked by I1); (4,5) by S3 via intersection numbers on Z (checked by
  S7 and V2: HOLDS).

**Every field K ⊃ Q̄ (V7 §5.1–5.2; checked by F4 "HOLDS modulo the reference GAP V7 flags"; I1 agrees).** The
two curve lemmas hold for every K ⊃ Q̄, so **RC2 holds for every configuration-free 5-dim W in every field K ⊃ Q̄**,
modulo one standard fact: *an irreducible variety X over Q̄ contains an irreducible curve through any finite set of
its points* (GAP: reference only; Mumford, Abelian Varieties §6 states it for two points; see §2, Step G for I1's
sketch via Jouanolou's Bertini theorem). Steps A, B, S6, S10, V4 E1 need no such fact.

**Sharpness (V6; exact, re-checked by I1).** The core lemma for (4,5) needs dim W ≤ 5: over the 6-dim
W = span(1, …, T⁵) there are R, C (dims 4, 5) meeting every K-line in dimension ≤ 1 with dim span(R·C) = 6.

**What remains open** (details in §5): for K = Q̄(T), nothing in RC2. For general K ⊃ Q̄, only the reference for the
curve-through-points fact above, and only for shape (4,5) over W with Q̄(W/g) of transcendence degree ≥ 2 (every
other shape is closed for every K by REDUCTIONS §1.2–1.3, S6, S10 and V4 E1).

No counterexample was found (F1, F2, F3, and the exact searches of X1–X4).

## 2. Proof

Notation as in REDUCTIONS: M is d × l over W, rank n over K; zero block (R₀, C₀) has ratio (l − dim C₀)/dim R₀;
θ = θ(M); a stable rank-2 piece fails iff θ = l/d and (d − 2)(l − 2) > 4. For M = XY of rank 2, r_i ∈ K² are the rows
of X, c_j ∈ K² the columns of Y, R = span_Q̄(r_i), C = span_Q̄(c_j). For a K-line N ⊂ K², x_N = dim(R ∩ N),
β_N = dim(C ∩ N^⊥). Note that C ∩ (Kr)^⊥ is the kernel of c ↦ r·c.

### Step A. Reduction to a stable rank-2 piece (REDUCTIONS §1.1; pcR; checked by V5: HOLDS, incl. rank 0, rank 1 and non-stable M)
A rank-≤ 2 failure over W yields a failing stable piece S, a block of PMQ with P, Q constant, so a matrix over W.
A stable rank-1 failing piece is a configuration (excluded). So S has rank exactly 2, free rows and free columns
(dim R = d, dim C = l), and (d − 2)(l − 2) > 4. Transposing if needed (V5: stability and failure are
transpose-symmetric), d ≤ l; then d ≥ 3, and l ≥ 7 if d = 3, l ≥ 5 if d ≥ 4.

### Step B. The lemma (REDUCTIONS §1.2; pcR; checked by V5: HOLDS; re-derived for d ∈ {4,5} by F4 phase 1)
For a stable rank-2 failing piece with d ≤ l over a configuration-free W:
- x_N ≤ 1 for every K-line N;
- β_N ≤ 1 for every N if d ≥ 4, and β_N ≤ 2 if d = 3.
(Proof in REDUCTIONS §1.2: (i) R ∩ N = P·v with dim P = x_N, and P·(v·C) ⊂ W, so x_N ≥ 2 and l − β_N ≥ 3 give a
configuration; (ii) C ∩ N^⊥ = B·v′ and (R·v′)·B ⊂ W with dim R·v′ = d − x_N, so (d − x_N, β_N) ≥ (3, 2) or (2, 3)
gives a configuration; (iii) stability gives d(l − β_N) > l·x_N, which with (i) forces x_N ≤ 1, and then (ii) gives
the bounds on β_N. I1 re-read (i)–(iii) and agrees.)

So it suffices to show: **no Q̄-subspaces R, C ⊂ K² with dim R = d ≥ 3, dim C = l, every r·c ∈ W (dim W = 5),
x_N ≤ 1 for all N, and β_N ≤ β (β = 1 if d ≥ 4, β = 2 if d = 3), satisfy (d − 2)(l − 2) > 4, d ≤ l.**
By Step 1 below, every r ≠ 0 in R has dim r·C ≥ l − β.

### Step C. Normalisation: W ∋ 1 and Q̄(W) = K (S2 Step 6; S4 step 0; S5 (B) Step 0; S16 step 0; checked by V1, V3, F4, I1)
Pick g ∈ W ∖ 0, W′ = W/g ∋ 1, F = Q̄(W′) ⊂ K. By Lüroth F = Q̄(s). M/g has entries in W′ ⊂ F and rank 2 over F
(rank does not change under field extension), so M/g = X′Y′ over F. Q̄-relations among rows of X′ are the
Q̄-relations among rows of M (Y′ has rank 2), so dim R′ = d, dim C′ = l. Two rows are K-proportional iff the
corresponding rows of M are, iff they are F-proportional (entries in F); so x_N ≤ 1 and β_N ≤ β pass to F-lines.
Hence WLOG 1 ∈ W and W generates K. Then the morphism φ_W: B = P¹ → P(W*) = P⁴ of the linear system W is
birational onto its image; so (B1) for all but finitely many t, φ_W⁻¹(φ_W(t)) = {t}, and (B2) for all but finitely
many t, dφ_W(t) ≠ 0.

### Step D. Sheaves (S2 Step 0; S4 step 1; V7 (L1), (L2); checked by V1, V3, F4, I1)
For a Q̄-space V ⊂ K^n let 𝒪V be the 𝒪_B-submodule of the constant sheaf K^n generated by V: locally free, generated
by V. L := 𝒪W is a line bundle generated by W, so W(−t) := W ∩ H⁰(L(−t)) is a hyperplane of W for every t ∈ B.
𝒪R ⊂ K² has rank 2 (R spans K², since x_N ≤ 1 < d), so 𝒪R ≅ O(a) ⊕ O(b), a ≥ b ≥ 0. Products of local sections of
𝒪R and 𝒪C are O-combinations of the r_i·c_j ∈ W, so (𝒪R)·(𝒪C) ⊂ L. Hence, for an effective divisor Z:
(*) if r ∈ H⁰(𝒪R(−Z)) then r·C ⊂ W(−Z) := W ∩ H⁰(L(−Z)).
For a length-2 subscheme Z = t + t″, dim W(−Z) = 3 unless φ_W(t) = φ_W(t″) (t ≠ t″) or dφ_W(t) = 0 (t″ = t).

### Step 1. Rank of r ↦ r·C (S2 Step 1; S4 2(a); S5 Fact (col)). Trivial: dim r·C = l − dim(C ∩ (Kr)^⊥) ≥ l − β.

### Step E. Shape d = 3: the one-point lemma (S2 Theorem 1 and Corollary 3; S4 Corollary 2; checked by V4, V1, V3, F4, I1)
For any t ∈ B, R → 𝒪R ⊗ k(t) is a map from a 3-dim space to a 2-dim space, so some r ≠ 0 lies in H⁰(𝒪R(−t)).
By (*), r·C ⊂ W(−t), of dim 4, so l − β ≤ dim r·C ≤ 4 (Step 1) and l ≤ 4 + β ≤ 6. A failure of shape (3, l) needs l − 2 > 4, l ≥ 7.
Contradiction. (Equivalently, S4 Cor. 2: dim(C ∩ (Kr)^⊥) ≥ 3 and x_{Kr} = 1 give a 2×3 configuration by (ii).)
This closes (3,7) and (7,3) for every configuration-free W ⊂ Q̄(T), **without** the hypothesis "finitely many 2×2
classes" of REDUCTIONS §4.
Elementary form (S2 Cor. 3; checked by F4, V4, I1): if A = span(a₁, a₂, a₃) ⊂ K and dim AW = 8, put V =
ker(W³ → AW) (dim 7), α_i = a_i/a₃, and pick t ∈ Q̄ off the poles of α₁, α₂, W and off the common zeros of W. Then
w ↦ α₁(t)w₁ + α₂(t)w₂ + w₃ = (α₁(t) − α₁)w₁ + (α₂(t) − α₂)w₂ maps V into W(−t) (dim 4), with kernel V_t of dim ≥ 3; on
V_t, w₂ = μw₁ with μ = −(α₁ − α₁(t))/(α₂ − α₂(t)) ∉ Q̄ (else A is dependent), and w ↦ w₁ is injective. So
{1, μ} × {w₁ : w ∈ V_t} is a 2×3 configuration in W. Hence **a configuration-free 5-dim W ⊂ Q̄(T) has no 3-dim A
with dim AW ≤ 8**, which with REDUCTIONS §3 steps 1–3 (failure ⇒ 3-dim A and 7 free columns in V, so
dim AW ≤ 8; only this direction is used, V4 (m1)) closes (3,7) a second way.
Every field K ⊃ Q̄ (V4 E1; checked by I1): take S = Q̄[α₁, α₂, w₁, …, w₅, 1/w₁] ⊂ K (w_i a basis of W) and, by the
Nullstellensatz, a Q̄-algebra map ev: S → Q̄; ev(w₁) ≠ 0, so W ∩ ker ev has dim 4, and the same computation with
ev(α_i) in place of α_i(t) gives the configuration. So **for every field K ⊃ Q̄, a configuration-free 5-dim W has
dim AW ≥ 9 for every 3-dim A ⊂ K**, and (3,7) never fails.
Third route, also for every field K ⊃ Q̄ (S10, Theorem S10, by a uniform-bundle argument on P(A*); checked by F4;
consistent with S9's elementary partial route, V4).

### Step F. Shapes with d ≥ 4: the two-point lemma (S2 Theorem 2, Steps 3–5; S4 step 3; S5 (B) Steps 2–4;
V7 Lemma B, written with valuations only; checked by V1 (S2: HOLDS), F4 (S2: HOLDS), S7 (S2: CORRECT), I1;
V3 (S4: HOLDS))
Here β = 1 and l ≥ 5 (since (d − 2)(l − 2) > 4 and l ≥ d ≥ 4), so dim r·C ≥ l − 1 ≥ 4 for every r ≠ 0 (Step 1).
1. deg 𝒪R ≥ 4 (S2 Step 3, S4 2(b)): sections of the summand O(a) lie in one K-line, so dim R ∩ H⁰(O(a)) ≤ 1 and
   R → H⁰(O(b)) has kernel of dim ≤ 1; d ≤ b + 2, so b ≥ 2 and e := a + b ≥ 4.
2. Fix t ∈ B outside the finite sets of (B1), (B2). R(−t) = ker(R → 𝒪R ⊗ k(t)) has dim ≥ d − 2 ≥ 2. Take
   Q̄-independent r, r′ ∈ R(−t). They are not K-proportional (x_N ≤ 1), so δ = det(r, r′) is a non-zero section of
   det(𝒪R(−t)) = O(e − 2), of positive degree; δ has a zero t″ ∈ B (Q̄ algebraically closed). At t″ the fibre vectors
   of r, r′ in 𝒪R(−t) are dependent, so some r₀ = λr + μr′ ≠ 0 lies in H⁰(𝒪R(−t − t″)).
3. By (*) r₀·C ⊂ W(−t − t″). By the choice of t, Z = t + t″ imposes two conditions on W whatever t″ is (t″ ≠ t:
   φ_W(t″) ≠ φ_W(t) by (B1); t″ = t: dφ_W(t) ≠ 0 by (B2)). So dim r₀·C ≤ 3 < 4. Contradiction.
This closes (4,5), (5,4), and also (5,5), (4,6), (5,6), (6,6) (all shapes with d ≥ 4) in one stroke. With Step E,
every shape allowed by Steps A–B is closed, which proves the Theorem. ∎

### Step G (extension to every field K ⊃ Q̄; V7 §5.1–5.2; checked by F4; not needed for K = Q̄(T))
5.1: if F = Q̄(W/g) has transcendence degree 1, run Steps C–F on the smooth projective model of F: deg 𝒪R ≥ 4 from
h⁰(det 𝒪R) ≥ 5 (the Klein quadric meets every line of P(Λ²R′), S4 2(b)) and dim L(G) ≤ deg G + 1; a positive-degree
line bundle section has a zero; the map given by W ∋ 1 is birational onto its image, hence injective and unramified
off a finite set. 5.2: in general, let A ⊂ K be the Q̄-algebra generated by coordinates of bases of R, C, W, and V ⊂ A
the finite span of W, these coordinates and all det(r, r′), det(c, c′). Pick p₁, …, p_m ∈ X(Q̄), X = Spec A, with
evaluation injective on V, and an irreducible curve Γ ⊂ X through them; restriction ρ: A → Q̄(Γ) is injective on V,
so (ρR, ρC, ρW) satisfies the hypotheses of Steps C–F (in the form 5.1) over Q̄(Γ) (dims kept, no proportional pairs since
det(ρr, ρr′) = ρ det(r, r′) ≠ 0), and the row r₀ found there pulls back to r₀ ∈ R with dim r₀·C = dim ρ(r₀·C) ≤ 3.
The curve: I1's sketch (not checked by anyone else). Take X projective of dim n ≥ 2 (closure); for d ≫ 0 the system of
degree-d hypersurfaces through the p_i maps X ∖ {p_i} to a variety of dim n ≥ 2, so by Jouanolou's Bertini theorem
(Théorèmes de Bertini, Th. 6.3) a general member H has (X ∖ {p_i}) ∩ H irreducible; every component of X ∩ H has dim
n − 1 ≥ 1, so X ∩ H is irreducible and contains the p_i. Induct on n. (GAP: citation not re-checked against the text.)

Independent second routes for the d ≥ 4 shapes:
- (5,5), any field K ⊃ Q̄ (S6; checked by S7, F4, I1): r ↦ A(r) ∈ Hom(C, W) is linear; {rank ≤ 3} has codimension 4
  in P²⁴, so a linear P⁴ meets it: some r ≠ 0 has rank A(r) ≤ 3, i.e. dim(C ∩ (Kr)^⊥) ≥ 2, against β_N ≤ 1. Also
  second proofs by X3 §0 (two points P, Q), S5 (A), S4 Cor. 1, S3 (bonus).
- (4,5) by intersection numbers on Z ⊂ P³ × P⁴ (S3; checked by S7 and V2: HOLDS, V2 without reading S2/S4): components where r_z has a zero
  give h_W² = 0, components where it has none force h₂ − h₁ nef; the totals (5, 10, 10) and Σ h_W² = 10 admit
  neither mixture (Hodge index on each component).
- (4,5) by further write-ups of the vanishing idea, each checked by F4: S5 (B) (Porteous on Sym²P¹ = P²: the
  degeneracy curve of R ⊗ O → 𝒪R^[2] has degree ≥ 2, so infinitely many length-2 schemes carry a vanishing row);
  S8 (a Plücker form Φ(t, t′) = c[t, t′]⁴ forces 𝒪R ≅ O(2)² and then a row with two zeros); S16 and S15 (the same
  two-point step); S1 (Theorem S1: any (4,5) configuration has curve degree D ≤ 7, by the adjugate on the
  row-syzygy scroll, so hulls of polar degree ≥ 8, families A and B included, are excluded by a different
  mechanism; D = 5 always carries a configuration; checked by F4: HOLDS).
- (4,6), (5,6), (6,6): REDUCTIONS §1.3 addendum (Chern count, any field K).
- For families A and B, the per-splitting-type exclusions of X1, X2, X3 (family A, all 10 (4,5) types, every a, b)
  and X4 (family B, k = 0, m = 3, all (4,5) and (5,5) types) confirm the Theorem on those hulls by a third,
  computational route (see §3; not needed for the proof).

### Where each hypothesis enters
- Configuration-freeness: only in Step B (and in Step A, to exclude rank 1).
- dim W = 5: in Step F.3 (dim W(−t − t″) = 3 < 4) and Step E (dim W(−t) = 4 < 5). This is sharp: with dim W = 6 the
  (4,5) data exist (V6, exact example over span(1, …, T⁵); I1's independent check `scratch/I1/v6sharp_check.gp`).
- K = Q̄(T): Steps C–F (Lüroth, splitting on P¹, zeros of δ). Steps A, B, S6, S10 and V4 E1 hold for every field
  K ⊃ Q̄; Step G removes the hypothesis for (4,5) too, modulo the curve-through-points reference.

## 3. Exact checks

The proof does not depend on computation; the checks below test mechanisms and side claims, exactly (gp over Q or
number fields, or exact F_p arithmetic). Rerun by I1 through `tools/compute.py --agent I1` between 17:17Z and 17:29Z, outputs in
`RUN/scratch/I1/rerun_*.out`:

| script | verifies | I1 rerun |
|---|---|---|
| `scratch/S2/s2check.gp` | elementary (3,7) mechanism on three non-free W with dim AW = 8 (dim V = 7, image in W(−t) of dim 4, dim V_t = 3, w₂ = μw₁, a 2×3 configuration appears); Step F.2 on random R: δ = (T − t)²·(quadratic), kernel at t″ of dim 1, r₀ vanishes at t and t″ | identical output |
| `scratch/S4/checks.gp` | one-point step on W = ⟨1,T,T²,T³,T⁵⟩, A = ⟨1,T,T²⟩ at t = 0..4 (dim C ∩ r^⊥ = 3); two-point step: deg δ = 2a − 2 for a = 2, 3, 4 | identical output |
| `scratch/S6/s55check.gp` | Porteous class 50 of {rank ≤ 3} on P⁴; degree 50 in P²⁴; codimension 4 by a Jacobian; the shape table of the general count | identical output (script ends without `quit`, so the wrapper timed out after printing everything) |
| `scratch/S7/s6check.gp` | S7's independent check of S6: Jacobian rank 4 at two rank-3 points; c₂² − c₁c₃ = 50 | identical output |
| `scratch/V4/v4check.gp` (V4) | T1, T2: the elementary (3,7) step on non-free W with dim AW = 8, in random bases, including W with Q̄(W) ≠ K (no birationality): dim V_t = 3, w₂ = μw₁, a 2×3 configuration, dim(C ∩ r^⊥) = 3; T3 (dim AW = 7), T4 (S10's sharp example, dim AW = 9: only a 2×2 configuration); T5: the 3×7 kernel module has rank 2 with free columns | identical output (17:22Z) |
| `scratch/V4/v4check2.gp` (V4) | T6: V4 E1 over K = Q(T, S) (transcendence degree 2), evaluation at two points: dim AW = 8 gives a 2×3 configuration | identical output |
| `scratch/S3/numerics.py` (S3) | enumeration of the component data of S3's intersection-number route ((4,5) and (5,5)); (3,7) classes | identical output |
| `scratch/V5/hn_test.py` (V5) | §1.1 run literally (HN then JH splits) on random M = XY over F_p(T), with ϑ by enumerating every subspace R₀ (Roy's definition): a failing stable piece always exists, rank-1 failing pieces have configuration shape, rank-2 ones have (d−2)(l−2) > 4, transposes fail; 0 violations (finite fields: a sanity check of field-free linear algebra only) | p = 3, seed 3, 200 trials: identical (24 failing, 0 violations) |
| `scratch/I1/v6sharp_check.gp` (I1, new) | V6's sharpness example: dim R = 4, dim C = 5, dim span(R·C) = 6; ker(Λ²R → K) is spanned by a vector with Plücker form 48 ≠ 0 (no pair in R); ker(Λ²C → K) has dim 3 and the five Plücker quadrics generate all 15 quartics on it (no pair in C) | run 17:27Z, as stated |
| `scratch/F4/th2stress.py` (F4) | S2 Th. 1 (d ≥ 3: l − β ≤ N − 1) and Th. 2 (d ≥ 4, x ≤ 1: l − β ≤ N − 2) on random R, C ⊂ F_p[T]² (p = 2, 3, 5), x_max, β_max over all F_p-points: 1569 admissible samples, 0 violations, Th. 2 attained with equality 48 times (sharp, test not vacuous) | I1 rerun with a new seed (p = 3, seed 99): 0 violations (108 classified samples) |
| `scratch/V1/v1check.gp` (V1) | S2's (3,7) step on W = h·(1,s,s²,s³,s⁵) with s of degree 2 (non-birational), dim AW = 8: image in W(−t), dim V_t = 3, a 2×3 configuration at each t | I1 rerun: identical |
| `scratch/V7/v7check.gp` (V7) | why the normalisation (Step C) is needed (W = ⟨1,T²,…,T⁸⟩: dim W(−t − (−t)) = 4); the Klein bound dim span det(r, r′) = 5 for random R, and 3 for a planted proportional pair | I1 rerun: identical |
| `scratch/V2/enum.py` (V2) | exhaustive enumeration of S3's component data: N = 5: 0 feasible lists; N = 6: 20; N = 7: 2494 (the contradiction is specific to dim W = 5); without Hodge or with c = 0 allowed, solutions appear (both hypotheses load-bearing) | I1 rerun: as stated (38 s) |
| `scratch/V6/search.gp` (V6) | exact search over 94 five-dimensional W (monomial, polynomial, hulls), every splitting box, closures of seeds; exact pair test (Plücker ideal): 0 violations of S45 (6133 tests), S55 (4154), (4,6) (4397) and the one-point bound for d = 3 (6788 tests, 387 with R pair-free); T1, T2 fully exact; 18 six-dim pair tests in T3/T4 undecided over Q (rank deficient mod 2⁶¹ − 1 only) and counted as 'pair', so not certificates. Evidence, not proof (V6) | stored output, not rerun (long) |
| `scratch/F4/char14.py` (F4) | REDUCTIONS §1.4 by brute force over F₂, F₃ (every subspace R₀): 0 violations in ≈ 1400 trials | not rerun (F4) |
| `scratch/F4/s6test.gp` (F4) | 4×4 minors of a random 5-dim space of 5×5 matrices: zero-dim scheme of degree 50; an explicit datum with rank A(r) = 3 | not rerun (77 s) |
| `scratch/F2/s6test.gp` (F2) | S6 on three rational samples: an explicit r with rank A(r) = 3 | not rerun |
| `scratch/X1/lemma.gp`, `scratch/X2/lin.gp`, `scratch/X4/famB.gp`, `famB2.gp` | family A per splitting type (X1 divisor lemma; X2 linear systems over Q[κ]: ranks 48 and 28 (×4), only gauge/trivial solutions, elementary divisors units, ranks unchanged at κ = 1, 100, 400, 7); family B inputs (X4) | I1 rerun 17:30Z: X1, X4 outputs identical to stored; X2 (no stored output) as described, matching F4's re-run |

## 4. Counterexample

None. F1 (three constructions excluded for (4,5)), F2 ((4,5) at D = 5, and a two-triple family at D = 6), F3
(Hankel/Weil-restriction ansatz excluded for every K; κ = 1 gluing gives shape (4,4) only) found none, as the
Theorem predicts.

## 5. What is open

1. **General fields K ⊃ Q̄.** Proved (Step G) modulo the curve-through-finitely-many-points fact (reference GAP;
   I1 sketch via Jouanolou). Without it, the any-field pieces close (5,5) (S6), (3,7) (S10; V4 E1), (4,6), (5,6),
   (6,6) (REDUCTIONS §1.3), and (4,5) whenever Q̄(W/g) has transcendence degree 1 (Step G 5.1; also S3's route for
   any curve, checked by V2 remark 1). So the only point not fully referenced is (4,5) over W with Q̄(W/g) of
   transcendence degree ≥ 2, which cannot occur in K = Q̄(T).
2. **Sharpness in dim W** is settled (V6, I1): dim W = 6 admits (4,5) data with x_N, β_N ≤ 1 (that W has
   configurations, so this is not a statement about RC2). Not studied: RC2-type questions for dim W ≥ 6.
3. **Dependence.** The proof inherits REDUCTIONS §1.1–§1.2 (pcR; V5 HOLDS, with four wording points W1–W4, none
   affecting a conclusion; F4 re-derived §1.2 for d ∈ {4,5}). No step of the proof of the Theorem is marked GAP.
   Caution for any later counterexample search (V5, W2): x_N ≤ 1 means dim(R ∩ N) ≤ 1 for Q̄-combinations of rows,
   not only for pairs of the given rows; testing given pairs only can report false failures.

### 5b. Side results (not needed for the Theorem; status as claimed by the authors, unchecked unless stated)
- Families, per splitting type (an independent, computational confirmation of the Theorem on these hulls):
  family A, (4,5): X1 types (3,3), (4,3), (4,4); X2 types (5,3), (5,4), (5,5), every κ ≠ 0; X3 types (6,3)–(6,6),
  every a, b (hand proof; gp check queued); S12 (III) all of family A, ab ≠ 0, by a polar-divisor route.
  Family B (k = 0, m = 3, reduced, any distinct zeros/poles in Q̄^×; includes {2,3,5} and {2+i, 3, −1/2+i/3}):
  X4, all 10 (4,5) and 6 (5,5) types. All claimed PROVED; F4 checked X1, X2, X4 (HOLDS) and X3 in part.
- Infinitely many 2×2 classes do occur on configuration-free hulls (S9 (4), exact examples with dim W² = 13 and
  identically singular pencil, and with dim W² = 12): so the finiteness hypothesis of REDUCTIONS §4 genuinely fails
  there, and Step E (or S10) is needed. S9 (1)–(3): the 2×2 classes are the rank-3/4 quadrics of I₂; a (3,7)
  failure forces a ≥ 2-dim family of them.
- Necessary conditions on a (4,5) configuration, for every K ⊃ Q̄ (vacuous given the Theorem and Step G, but proved
  without curves): it uses all 5 dimensions of W, and dim W² ≥ 11 (S11 (C), S12 (I) checked by F4; Cauchy–Binet: A·B ⊂ W² with
  dim A ≥ 5, dim B ≥ 7; improves the "≥ 4" of Roy 1995 Th. 3.4). Degree dictionary e + e′ + τ = 2D₀ (S11 (A)).
- Rows of a (4,5) failure (S16, Theorem R: after a gauge, R = {(P′, P) : deg P ≤ 3}; not checked) and vanishing
  sequences (S15 Lemmas 3–4; not checked): structure theorems for a configuration that the Theorem shows is empty over Q̄(T).
- Limits (S13, S14): a (4,5) failure passes to the monomial flat limit in_p(W) as a graded stable module, but the
  §1.4 open conditions do not pass; no 5-set Σ carries a graded rank-2 4×5 with the §1.4 conditions (S14 (b)).
  Net: the limit route excludes nothing beyond N3's (P)-criterion, which fails for family A at every κ (S13).
- Falsification constructions excluded: torus-graded data, Hankel matrices, the diagonalizable "eigen case" with
  dim U ≤ 4 (F1); (4,5) at polar degree D = 5 and a two-triple family at D = 6 (F2); Hankel and Weil-restriction
  ansatz for every K, (3,7) Hankel included (F3, Claim 2).

## 6. Attribution table

"Proof" = cited in §2 as a step or as its checker; "checks" = §3; "side" = §4/§5/§5b only.

| agent | used | where |
|---|---|---|
| S1 | yes (proof) | further route for (4,5): Theorem S1 (D ≤ 7), checked by F4; normal form used by F1, S15 |
| S2 | yes (proof) | Steps C, D, 1, E (Th. 1, Cor. 3), F (Th. 2); §3 script |
| S3 | yes (proof) | second route for (4,5) and (5,5) (intersection numbers on Z) |
| S4 | yes (proof) | Steps C, D, E (Cor. 2), F (step 3, Klein-quadric bound); sharpness remark (confirmed by V6); §3 script |
| S5 | yes (proof) | Step C, Step F (B: Porteous on Sym²P¹, same lemma); (5,5) second proof (A) |
| S6 | yes (proof) | (5,5) for every K ⊃ Q̄; §3 script |
| S7 | yes (proof) | checker: S6, S3, S2 CORRECT; §3 script |
| S8 | yes (proof) | fourth route for (4,5): Plücker form Φ(t, t′) forces 𝒪R ≅ O(2)² and a row with two zeros (checked by F4: HOLDS) |
| S9 | yes (side) | §5b: non-vacuity of infinitely many classes; cross-check of (3,7) |
| S10 | yes (proof) | Step E, third route for (3,7), every K ⊃ Q̄ |
| S11 | yes (side) | §5b: W₀ = W, dim W² ≥ 11, degree dictionary |
| S12 | yes (side) | §5b: W₀ = W; family A by polar divisor |
| S13 | yes (side) | §5b: limits |
| S14 | yes (side) | §5b: monomial limits |
| S15 | yes (proof) | (4,5) in matrix-space form, closed by the two-point step (checked by F4: HOLDS; Lemmas 3–4 unchecked) |
| S16 | yes (proof) | Step C (birational reduction, one of four write-ups); §5b Theorem R |
| X1 | yes (side) | §5b family A types (3,3), (4,3), (4,4) |
| X2 | yes (side) | §5b family A types (5,·) |
| X3 | yes (side) | §5b family A types (6,·); (5,5) second proof cited in §2 |
| X4 | yes (side) | §5b family B, all types |
| F1 | yes (side) | §4, §5b |
| F2 | yes (side) | §3 (S6 samples), §4, §5b |
| F3 | yes (side) | §4, §5b (Hankel claim) |
| F4 | yes (proof) | adversarial checker: REDUCTIONS §1.4, S2, S3, S4, S5, S6, S8, S10, S12 (I), S15, S16, V7 (incl. §5.2 modulo its reference GAP), X1, X2, X4 HOLD; X3 partly; §3 scripts (th2stress, char14, s6test) |
| V1 | yes (proof) | checker of S2 (Th. 1, Th. 2, Cor. 3, Step 6): HOLDS, wording defects only; Step F |
| V2 | yes (proof) | checker of S3 ((4,5) route, and its (3,7), (5,5) paragraphs): HOLDS |
| V3 | yes (proof) | checker of S4 (S45, Cor. 1, Cor. 2): HOLDS |
| V4 | yes (proof) | checker of the (3,7) arguments (S2 Th. 1, Cor. 3; S4 Cor. 2): HOLDS; E1 (every K ⊃ Q̄) in Step E, §1, §5 |
| V5 | yes (proof) | checker of REDUCTIONS §1.1–1.4 and §3 against Roy 1992 pp. 37–38: HOLDS; Steps A, B; §3 script |
| V6 | yes (checks) | sharpness of dim W = 5 (exact example), §1, §2, §5; exact search over 94 W, 0 violations (§3) |
| V7 | yes (proof) | shortest assembled proof (§1.1 + §1.2 + Lemmas A, B), the structure of §2; Lemma B in valuation form (Step F); every-field extension (Step G) |

Distinct agents used: **31 of 31**.
- In the proof, as a further route, or as its checkers (18): S1, S2, S3, S4, S5, S6, S7, S8, S10, S15, S16, F4, V1,
  V2, V3, V4, V5, V7.
- Exact checks only (1): V6.
- Side results, §4–§5b (12): S9, S11, S12, S13, S14, X1, X2, X3, X4, F1, F2, F3.
