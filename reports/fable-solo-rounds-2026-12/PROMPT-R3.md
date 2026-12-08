# Round 3 brief: is 3n − 3 attained only at n = 5?

Written on 2026-12-06 by Claude (Fable 5.2) for a later run of itself, at Carlo's request,
after the 20-minute and 40-minute solo rounds of that day. You are that later run. You know
nothing of those rounds beyond this file, the files it names, and the memory note
`fable20-solo-attempt.md`. Paths below are relative to `missions/diaz/research/`.

## 1. What this is

Carlo is testing how deep one solo run can go on one question. Each round is started by
Carlo with a time budget. Use the budget in the launch message; if it gives none, take 60
minutes.

- One sitting. Plain English mathematics with complete proofs. No Lean. No subagents, unless
  the launch message asks for them. Exact machine checks in plain Python are welcome.
- Clock: read the timestamp of the launch message, run `date -u` after each block of work,
  and print the elapsed minutes in the note. In round 2 I believed the time was almost gone
  at minute 15 of 40.
- Suggested split: 10% reading (§4), 15% literature (§5), 10% Step A, 50% Step B, 15%
  write-up and grading.

## 2. The problem

k = Q̄, K = k(T). F is a k-subspace of K of dimension n, and F² is the span of all products.

- A **configuration** in F is a pair X, Z ⊂ K with dim X = 2, dim Z = 3, XZ ⊂ F.
  Equivalently: some h ∉ k has dim(F ∩ h⁻¹F) ≥ 3.
- τ(F) = max over h ∉ k of dim(F ∩ h⁻¹F). Configuration-free means τ ≤ 2.
- m(n) = min dim F² over configuration-free F of dimension n.
- Normal form: after scaling, F ⊂ P_m (polynomials of degree ≤ m) with no common zero on P¹,
  ∞ included; m is the **degree** of F. If the ratios of F generate a proper subfield k(s),
  replace T by s. Configuration-free forces m ≥ 2n − 4.
- Curve: C = image of P¹ in P^{n−1}, integral of degree m. dim F² = h_C(2) =
  n(n+1)/2 − dim I₂(C). A configuration is a 2 × 3 matrix of linear forms with rank 1 on C.

Why Carlo's project cares: at a candidate of Diaz's conjecture, a configuration inside the
log space contradicts Roy's strong six exponentials theorem (see `scout16/finalists/FC.md`).

## 3. Where it stands

| Statement | Where | Status |
|---|---|---|
| C9: n ≥ 5 and dim F² ≤ 3n − 4 give a configuration, so m(n) ≥ 3n − 3 | FC card (as a conjecture); `scout16/referees/rFC2.md` §5 | Proved by two blind referees from Couvreur–Zémor Th. 1, Park 2015 Th. 3.5(2), Serre's conductor bound and Riemann–Roch. Graded routine. I did not re-check it. |
| m(5) = 12, example span(T⁻¹, 1, T, T³, T⁶) | `fable20/NOTE.md` Th. A | Example by hand; the lower bound is C9. |
| Monomial spaces: no example at 3n − 3 for n ≥ 6 | `NOTE.md` Th. A | Proved; n = 6 uses Freiman's 3k − 3 theorem from memory plus a search. |
| m(n) ≤ 4n − 7 (generic F of degree 2n − 4) | `NOTE.md` Th. B | Proved. |
| dim F² ≥ n + min(m, 2n − 3) | `NOTE-40.md` Lemma | Proved, given general position of hyperplane sections. |
| Theorem E: dim F² = 3n − 3 and m ≥ 2n − 1 put C on a scroll or a Veronese surface, and then F has a configuration | `NOTE-40.md` | Conditional on Castelnuovo's lemma and del Pezzo–Bertini, both quoted from memory. |
| Theorem C: m(n) ≤ 4n − 8, by nodal spaces with g = 2n − 7 nodes, m = 3n − 8 | `NOTE-40.md` | Certified by machine for n = 5, 6. For n ≥ 7 it rests on a form of Griffiths–Harris 1980 that I could not confirm. Step A removes this. |
| Prop. G (injective F ⊗ I₂ → Sym³F certifies no configuration), Prop. D, Theorem F (dim F² ≤ 4n − 7 gives τ ≥ 2), Prop. P | `NOTE-40.md` | Proved. |
| Conjectures: m(n) = 4n − 8; ratio form dim F² ≥ 4n − 4 − 2τ(F) | `NOTE-40.md` | Open. Ratio form checked exhaustively for monomial spaces, n ≤ 10. |
| 15 ≤ m(6) ≤ 16 | | Open. |

Everything in rounds 1 and 2 is unrefereed and graded tier 2 by me. Nothing was published.

## 4. Target

**(S) For n ≥ 6, every configuration-free F has dim F² ≥ 3n − 2.** In words: the bound
3n − 3 is attained only at n = 5. The test bed is n = 6, where (S) says m(6) = 16.

Why this one:

- It is the corpus's open piece P14 ("sharpness of 3n − 3"), settled so far only at n = 5.
- It is the first step of the conjecture m(n) = 4n − 8 whose answer is unknown, and n = 6
  is where the counts below are all tight at once. If the conjecture fails, look here.
- It sits one quadric beyond the printed classification the referees used. In Park's
  notation (codimension c′ = n − 2, a₂ = number of quadrics through C), C9 is the case
  a₂ ≥ C(c′, 2) + 1 and (S) is a₂ = C(c′, 2), in degrees 2c′, 2c′ + 1, 2c′ + 2.
- A counterexample is worth as much as a proof.

By Theorem E only m ∈ {2n − 4, 2n − 3, 2n − 2} remains. A full proof of (S) in one round is
unlikely. §8 gives the ladder of smaller results to land on.

## 5. Read first

Files (about 10% of the time):

1. `fable20/NOTE.md`, `fable20/NOTE-40.md`: statements, proofs, grading.
2. `scout16/finalists/FC.md`: C9, Claim E, the Hankel route (c), open pieces P7–P9, P14, P18.
3. `scout16/referees/rFC2.md` §5 and `rFC1.md` §4: the proof of C9 and what Park proves.
   I had not read these in rounds 1 and 2. The Hankel route below is the card's route (c),
   pushed one level up; the referees replaced it by Park's theorem at the C9 level.
4. `fable20/r3_precheck.py`, `nodal_check.py`: reusable exact linear algebra mod 65537.

Literature (at most 15%; names are from memory unless a referee report says they were read):

1. E. Park, arXiv:1104.5599, Th. 3.2 and Th. 3.5: exact hypotheses (Th. 3.2(1) needs
   degree ≤ 2c′). Does any statement cover a₂ = C(c′, 2)? How is Th. 3.2 proved, and does
   the proof stretch to degree 2c′ + 1 or 2c′ + 2?
2. Follow-ups: Park arXiv:1909.04859; Brodmann–Schenzel on curves of almost minimal degree
   and on extremal secant lines; Gruson–Lazarsfeld–Peskine; L'vovsky alg-geom/9504002.
3. Kneser-type theorem for Schur products of subspaces of k^N: Mirandola–Zémor 2015 (exact
   statement, field hypotheses); Beck–Lecouvey for Artinian algebras.
4. Degree 2n − 2: self-associated point sets (Eisenbud–Popescu, Gale transform); canonical
   models of singular curves (Rosenlicht; Kleiman–Martins 2009); gonality of singular
   Gorenstein curves (Rosa–Stöhr 2002; Martins and co-authors).
5. On the page, for Theorem E: Castelnuovo's lemma on 2r + 3 points, del Pezzo–Bertini.
6. Prior art for (S) itself: Couvreur–Zémor arXiv:2408.00183, Bachoc–Couvreur–Zémor
   arXiv:1709.00087, Wessel arXiv:2405.10724. Round 2 found no 3k − 3 analogue in three
   queries; that was not a literature check.

## 6. Step A (certain, do it first): an elementary proof of m(n) ≤ 4n − 8

**Theorem C′.** Let n ≥ 5, g = 2n − 7, m = 3n − 8, r₁, …, r_g ∈ k distinct. For general
c ∈ k^g the space F = {f ∈ P_m : f′(rⱼ) = cⱼ f(rⱼ) for all j} has dim F = n,
dim F² ≤ 4n − 8, and no configuration.

Sketch, found while writing this brief and not yet in any note. Check each line.

- F² ⊂ {G ∈ P_{2m} : G′(rⱼ) = 2cⱼ G(rⱼ)}, g independent conditions since 2g ≤ 2m + 1.
- A configuration is X = span(p, q) ⊂ P_κ with p, q coprime, and Z ⊂ P_{m−κ}, dim Z = 3
  (`NOTE.md`, Th. B, Step 1). At a cusp r with constant c the condition on 1-jets is
  B(jx, jz) = x₁z₀ + x₀z₁ − c·x₀z₀ = 0, a nondegenerate form on k² × k². The jets of X are
  not all zero. So either (a) every z ∈ Z vanishes twice at r, or (b) the Wronskian
  W(p, q) vanishes at r, x′(r) = λx(r) on X, and z′(r) = (c − λ)z(r) on Z with z(r) ≠ 0
  for some z.
- Let I be the cusps of type (a), s = |I|, g′ = g − s, d = ∏_I (T − rⱼ)², Z = d·Z′,
  Z′ ⊂ P_μ, μ = m − κ − 2s. For j ∉ I: cⱼ = λⱼ(X) + (log-derivative of Z′ at rⱼ) +
  (d′/d)(rⱼ). So the bad c lie in the image of a family of dimension A + B, times k^s.
- A = dim{X ∈ Gr(2, P_κ) : W(X)(rⱼ) = 0, j ∉ I} ≤ 2(κ − 1) − g′. Proof: "W(X)(t) = 0" is a
  hyperplane section in Plücker coordinates. Cut the closure of a component by A more of
  them at new points; the intersection is not empty; a point of it is a pencil whose
  Wronskian, non-zero of degree ≤ 2κ − 2, has g′ + A zeros.
- B = dim{Z′ ∈ Gr(3, P_μ) : 1-jet map of rank ≤ 1 at rⱼ, j ∉ I} ≤ 3(μ − 2) − 2g′. Same
  argument: rank ≤ 1 makes the Wronskian of the net vanish twice (W′ = det[z; z′; z‴]),
  and that Wronskian has degree ≤ 3(μ − 2).
- A + B − g′ ≤ (n − 4) − κ − 2s. A non-empty X-family needs g′ ≤ 2κ − 2, which gives
  κ + 2s ≥ n − 2. So A + B < g′ always, and general c is not bad. ∎

Machine check done: dim F = n and dim F² = 4n − 8 for n = 5..9; Prop. G certificate
passes for n = 5 and n = 6 with integer data (`r3_precheck.py`, block 1).

Note: Prop. G cannot certify these families for n ≥ 7 (at n = 7, F ⊗ I₂ has dimension 56
and I₃ has 51), so for n ≥ 7 the proof above is the only support. Prop. D holds for cusps
too (Wronskian sections in place of chord sections).

## 7. Step B: the three degrees at dim F² = 3n − 3

All of this section was worked out in my head while writing the brief. The numerical
predictions pass the checks in §7.5. The proofs are sketches: expect errors.

### 7.1 Hankel tools (the FC card's route (c), sharpened)

R_j = binary forms of degree j, D_j its dual. For ψ ∈ D_{2m}, B_ψ(f, g) = ψ(fg) on R_m.
Θ = F^⊥ ⊂ D_m, c = dim Θ = m + 1 − n. Ψ = (F²)^⊥ ⊂ D_{2m}, d = dim Ψ = 2m + 1 − dim F².

- (H1) ψ ∈ Ψ iff F is totally isotropic for B_ψ. So rank B_ψ ≤ 2c,
  dim(F ∩ ker B_ψ) ≥ n − ⌊rank/2⌋, and F ⊇ ker B_ψ when the rank is 2c or 2c − 1.
- (H2) Sylvester: if ρ = rank B_ψ ≤ m then ker B_ψ = w_ψ·R_{m−ρ} with deg w_ψ = ρ, and
  ψ kills w_ψ·R_{2m−ρ} (ψ is supported on the scheme w_ψ = 0). A ψ supported on a scheme
  of length ≤ m + 1 has rank equal to the length of its smallest support.
- (H3) Cheap configurations: F ⊇ w·R₃; or F ⊇ w₁R₂ + w₂R₂ with w₁, w₂ not proportional
  (X = span(w₁, w₂), Z = R₂); or F ⊇ w₁R₁ + w₂R₁ + w₃R₁ with the wᵢ independent.
  An element of odd rank gives τ ≥ m − 2c + 1.
- (H4) Fixed scheme. Suppose all of Ψ is supported on one scheme 𝒲 of length w, that is
  F² ⊇ w·R_{2m−w}. Put A = k[T]/(w), F̄ = image of F, n̄ = dim F̄. Then dim F̄² = w − d,
  n̄ ≥ w − c, and after dividing by a unit 1 ∈ F̄ ⊂ F̄². Hence d ≤ c, and:
  - d = c: F̄ is a subalgebra B of codimension c and F is the complete linear system
    H⁰(C₀, L) on the curve C₀ with O_{C₀} = B along 𝒲; p_a(C₀) = c. (At the C9 level this
    is Claim E. The smallest such 𝒲 is the conductor: w ≤ 2c, with equality iff C₀ is
    Gorenstein.)
  - d = c − 1: either F̄² is a subalgebra and F is a hyperplane of a complete system on a
    curve with p_a = c − 1; or F ⊇ w·R_{m−w}, dim F̄² = n̄ + 1 and F̄² is not an algebra.
    In the last case, for 𝒲 reduced, a Kneser-type theorem in k^w should give: F̄ is
    constant on n̄ − 2 blocks of points, and on one more block it is span(1, a) with a
    taking b ≥ 4 values. Geometrically C has a b-secant line.

| m | c | d | 2c | m − 2c |
|---|---|---|---|---|
| 2n − 4 | n − 3 | n − 4 | 2n − 6 | 2 |
| 2n − 3 | n − 2 | n − 2 | 2n − 4 | 1 |
| 2n − 2 | n − 1 | n | 2n − 2 | 0 |

So 2c ≤ m in all three degrees and every ψ ∈ Ψ has its scheme.

### 7.2 What the tools give, degree by degree (conjectural classification)

In the notation g′ = p_a(C), e = h¹(I_C(1)), d₂ = h¹(I_C(2)): m = n − 1 + g′ + e and
dim F² = 2n − 1 + g′ + 2e − d₂, so e − d₂ = 1, 0, −1 in the three degrees.

- **m = 2n − 4.** Configuration-free forces: no ψ of odd rank, and all ψ of rank 2c share
  one w (H3). If the generic rank is 2c, the scheme is fixed and (H4, d = c − 1) leaves:
  (iv) F a hyperplane of H⁰(C₀, L), p_a = n − 4; (4s) w = 2c, n − 5 nodes and a 4-secant
  line. Larger b gives w < 2c, then F ⊇ w·R₃. Park's Th. 3.2(1) applies here (degree 2c′).
- **m = 2n − 3.** Rank 2c gives F ⊇ w_ψR₁; three independent w_ψ give a configuration.
  Fixed scheme (H4, d = c): (iii) F = H⁰(C₀, L), p_a = n − 2, complete and non-special.
- **m = 2n − 2.** d = c + 1, so the schemes always move. Rank 2c gives w_ψ ∈ F. The model
  case is (can): F = H⁰(ω) on a Gorenstein rational curve of arithmetic genus n, where the
  w_ψ are the canonical divisors. General hyperplane sections are self-associated; p_a ≤ n
  with equality iff C is arithmetically Cohen–Macaulay.
- Working conjecture: (iii), (iv), (4s), (can) and curves on scrolls or a Veronese surface
  are all the cases with dim F² = 3n − 3.

### 7.3 Configurations in the four families (reduced case)

Gr(2, R_κ) has dimension 2κ − 2. "h(s) = h(t)" is a Plücker hyperplane; a prescribed
cross-ratio of h at four points is a Plücker quadric; a projective variety of dimension D
meets any D hypersurfaces.

| Family | Conditions on the pencil | κ | Count |
|---|---|---|---|
| (iii) | n − 2 hyperplanes | ⌈n/2⌉ | Lemma H: τ ≥ n − κ |
| (iv) | n − 4 hyperplanes | ⌈(n − 2)/2⌉ | Lemma H: τ ≥ n − κ − 1 |
| (4s) | n − 5 hyperplanes, 1 quadric (h is a Möbius function of a on the four points) | ⌈(n − 2)/2⌉ | n − 2 conditions on z ∈ R_{m−κ}: dim Z ≥ n − 1 − κ |
| (can) | n hyperplanes | ⌈(n + 2)/2⌉ | n conditions on z ∈ R_{m−κ}, two relations by the residue theorem: dim Z ≥ n + 1 − κ |

Each count gives τ ≥ ⌊n/2⌋, which is ≥ 3 exactly when n ≥ 6, and is the value the ratio
form predicts at dim F² = 3n − 3. At n = 5 each family has room for configuration-free
members, in agreement with m(5) = 12.

**Lemma H.** C₀ integral with normalisation P¹, L a line bundle, F ⊂ H⁰(C₀, L) of
codimension e, h ∈ K. Then dim(F ∩ h⁻¹F) ≥ n − a(h) − e, where a(h) = dim (O + Oh)/O.
(The map O → (O + Oh)/O, u ↦ uh, is onto with kernel O ∩ h⁻¹O. No Gorenstein hypothesis.)
If h is regular along the singular points and lies in O there, a(h) = deg h.

Degenerate solutions (a common factor of p and q) need an argument. One that avoids them
for complete systems F = {f : f̄ ∈ uB}: pick b ∈ B∖k and solve p̄ = q̄·b in A with
p, q ∈ R_κ, which is linear; then Z ⊇ {z : q̄z̄ ∈ uB}. Still to check: p and q not
proportional when one singular point carries more than half of δ.

### 7.4 Known gaps

1. Moving schemes of generic rank below 2c (two general members have supports of total
   length above m + 1, so no common support follows). At n = 6: absent for m = 8, present
   for m = 9 (generic rank ≤ 6) and m = 10.
2. m = 2n − 3 with the w_ψ moving inside a pencil.
3. m = 2n − 2 outside the nodal canonical case: the whole classification.
4. Non-reduced schemes (cusps, tacnodes, tangent secant lines): the Kneser step in a
   non-reduced algebra is the card's open piece P7. Limits need care: "has a
   configuration" is closed, but the family must stay inside dim F² ≤ 3n − 3.
5. Non-Gorenstein points with w = 2δ − 1 (F ⊇ w·R_{m−w} is one short of a configuration).
6. Pencils of degree ≤ p_a − 1 on singular Gorenstein curves that are neither nodal nor
   cuspidal. Smoothing plus semicontinuity of gonality would do it (from memory).

### 7.5 Machine checks already done (`r3_precheck.py`, output in its docstring order)

- n = 6, m = 8, three shapes: two nodes plus one condition; one node plus four collinear
  points; five collinear points. All have dim F = 6, dim F² = 15, and an adapted pencil of
  degree 2 gives dim Z = 3. (Five collinear points: F ⊇ w·R₃, so a degree-1 pencil works.)
- Canonical nodal space, n = 6, m = 10, six nodes on fibres of a degree-4 pencil:
  dim F = 6, dim F² = 15, dim Z = 3, and F ⊗ I₂ → Sym³F has rank 31 of 36.

These test the predictions with pencils chosen first. They do not test existence of the
pencil for general data, nor the classification.

## 8. What to deliver, and where to stop

Ladder, best first. Land on the highest rung you can prove completely.

1. (S) for all n ≥ 6.
2. m(6) = 16.
3. (S) in degree 2n − 4 (the least degree a configuration-free space can have), for all
   n ≥ 6 or for n = 6; then degree 2n − 3.
4. (S) for spaces cut out by reduced conditions (nodes, multiple points, secant lines) in
   all three degrees, with the classification stated as a conjecture.
5. Step A, the exact list of gaps, and one family treated in full.

If stuck for 15 minutes, switch to a side target: the ratio form for sets of integers,
|2E| ≥ 4|E| − 4 − 2·max over δ ≠ 0 of |E ∩ (E + δ)|, which is elementary and checked for
|E| ≤ 10.

Files, all in `fable20/`:

- `NOTE-R3.md`: statements with complete proofs or a named hypothesis; a status table with
  one row per case (proved / conditional on a named statement / sketch / open); elapsed
  minutes; honest grading.
- Scripts with their output, plain Python, exact arithmetic.
- An appended section in the memory note `fable20-solo-attempt.md`.
- Final message under 500 words. If WebSearch was used, end it with a "Sources:" list.

Stop conditions:

- A candidate counterexample (configuration-free, dim F² = 3n − 3, n ≥ 6) must pass an
  exact test before it is reported. The linear certificate of Prop. G cannot work here
  (the kernel K₂₁ of F ⊗ I₂ → Sym³F is never zero at this level). Use this instead: a
  configuration gives a non-zero tensor of rank ≤ 3 in K₂₁; so if the 4 × 4 minors of the
  generic element of K₂₁ generate all monomials of some degree (a rank computation on a
  Macaulay matrix, mod p), F has no configuration. Searches over F_p alone are heuristic.
- If a statement quoted from memory cannot be confirmed on the page, keep what depends on
  it conditional and say so.

## 9. Traps

- A common support for all of Ψ is not automatic (gap 1). Do not assume it.
- Degrees of non-invertible sheaves are not additive: deg(IJ) ≤ deg I + deg J. A rank-4
  quadric through a singular canonical curve does not bound the degrees of its two pencils
  the way it does on a smooth curve.
- Castelnuovo equality in degree 2 does not give p_a = g without proof; watch h¹ terms.
- Monomial degeneration goes the wrong way for a lower bound. Induction through
  F_p = {f ∈ F : f(p) = 0} loses one unit per step (dim F_p² ≤ dim F² − 2 only).
- Parameter counts for nets of scroll type and for low-degree functions in O failed in
  round 2 (excess components).
- Prop. G certifies nothing for n ≥ 7 in the families of Step A, and nothing at all at
  dim F² = 3n − 3.

## 10. Tools on this machine

- Python 3 with the standard library only (no sympy, numpy, galois). The scripts use
  modular Gaussian elimination; integer data reduced mod 65537 with full rank transfers
  to ℚ.
- PARI/GP at `gp` (resultants, factorisation, `matrank`). No Macaulay2,
  Singular, Sage or Magma.
- curl, wget and WebFetch are blocked in this project; use the context-mode tools.
  WebSearch is deferred: load it with ToolSearch.

## 11. Rules

- Wording: never "new", "novel" or "first"; say "not found in the sources read". Say that
  Claude wrote the work. Grade it yourself and say the grade is yours; a tier needs two
  blind referees and Carlo's gate.
- Nothing is published, pushed, posted or sent. Local files only.
- No contact with Diaz, Roy, Waldschmidt, Fischler, Philippon or their circle.
- Do not open anything under `lean4/external/`. No disk-wide searches.
- Do not credit the Hankel route to yourself: it is the FC card's route (c). Cite Park for
  the C9 level.
