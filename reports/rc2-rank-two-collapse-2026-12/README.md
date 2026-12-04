# RC2: Roy's Corollary 1 at rank two over configuration-free five-dimensional spaces (December 2026)

This folder holds a result proved on paper, with exact checks. It is **not formalised**: there is no Lean proof
and no blueprint node. Claude agents wrote all of it. On 4 December 2026, 32 agents worked on it for one hour and
an integrator assembled the memo. Two independent blind referees, also Claude agents, then read the memo.

## Statement

Let K = Q̄(T), and let W ⊂ K be a Q̄-subspace of dimension 5. W is **configuration-free** when there are no
Q̄-linearly independent x₁, x₂ ∈ K and y₁, y₂, y₃ ∈ K with every x_i·y_j ∈ W.

A d × l matrix M with entries in W **fails Roy's Corollary 1** when (d − n)·θ(M) > n. Here n is the rank of M
over K, and θ(M) is Roy's ratio over sub-pairs (Roy 1992, pp. 37–38).

**Theorem (RC2).** If W is configuration-free, no matrix of rank ≤ 2 over W fails Roy's Corollary 1.

- **Scope.** This holds for every such W, not only for the hulls span(1, T, ρ/T, z, z^σ) of the Diaz programme,
  and the proof never uses the hull structure.
- **Other fields.** It also holds for W in any field K ⊇ Q̄ once one standard fact is cited: an irreducible variety
  contains an irreducible curve through any finite set of its points. Referee R2 supplies Stacks Project
  Lemma 0G4F (Jouanolou, *Théorèmes de Bertini*, Th. 6.3(4)) plus a short induction.
  - This case matters for hulls whose parameters (ρ, a, b) are transcendental, since such hulls are not in Q̄(T).
- **Sharpness.** At dimension 6 the key inequality fails. Over W = span(1, T, …, T⁵) there are R, C of dimensions
  4 and 5, each meeting every K-line in dimension ≤ 1, with dim span(R·C) = 6 (`scripts/I1/v6sharp_check.gp`).
- **Meaning.** At rank two, Roy's Corollary 1 excludes nothing over a 5-dimensional space beyond what a 2 × 3
  configuration already gives.
  - Rank three behaves differently: over span(u⁻⁴, u⁻¹, 1, u, u³) there is an exact 5 × 8 failure. See the
    companion note `tex/diaz-roy-rank-three.tex`.

## Proof outline (memo §2, Steps A–G)

1. **Reduction** (`REDUCTIONS.md` §1.1–1.2).
   - A failure yields a failing stable piece. A rank-1 piece is a configuration, so the piece has rank exactly 2:
     M = XY, with rows r_i ∈ K² spanning R (dim d) and columns c_j ∈ K² spanning C (dim l).
   - Here (d − 2)(l − 2) > 4, and we may take d ≤ l.
   - Configuration-freeness gives dim(R ∩ N) ≤ 1 for every K-line N, and dim(C ∩ N^⊥) ≤ 1 (≤ 2 if d = 3).
2. **Normalisation.** We may assume 1 ∈ W and Q̄(W) = K, so the map φ_W : P¹ → P⁴ is birational.
3. **What step 1 gives.** For every r ≠ 0 in R, dim r·C ≥ l − β, where β = 1 if d ≥ 4 and β = 2 if d = 3.
4. **One-point lemma (d = 3).**
   - Some row r ≠ 0 vanishes at any given point t, so r·C ⊂ W(−t), which has dimension 4.
   - Hence l ≤ 6. A failure of shape (3, l) needs l ≥ 7.
   - Equivalently, dim AW ≥ 9 for every 3-dimensional A ⊂ K. This form works over every K ⊇ Q̄, by the
     Nullstellensatz.
5. **Two-point lemma (d ≥ 4).**
   - Here l ≥ 5, so dim r·C ≥ 4 for every r ≠ 0.
   - The rows generate a rank-2 bundle 𝒪R ≅ O(a) ⊕ O(b) on P¹ of degree ≥ 4. At a general t, two rows r, r′
     vanish at t, and det(r, r′) has a zero t″.
   - Some combination r₀ then vanishes on t + t″, so r₀·C ⊂ W(−t − t″), which has dimension 3 because φ_W is
     birational. That is a contradiction.
   - This closes every shape with d ≥ 4 at once.

Both referees judged every step correct for K = Q̄(T). Their repairs are listed below; none of them is fatal.

## Status

| | R1 | R2 |
|---|---|---|
| Correct | yes, for K = Q̄(T); for other K, a cosmetic reference gap | yes; for every K ⊇ Q̄ with Stacks 0G4F |
| Scores: print, depth, reach, use | 2, 2, 3, 1 = **8** | 2, 2, 3, 1 = **8** |
| Deciding step | the two-point lemma: Grothendieck splitting, a pencil whose determinant vanishes, general position | the two-point lemma: linear series on P¹ (a Porteous count on Sym² P¹) |
| Verdict | **not found in the sources read; routine** | **not found in the sources read; routine** |

- **Nearest print:** Roy 1995 (Acta Math. 175), Th. 3.4 = Waldschmidt 2000, Lemma 12.16\*. It treats
  3-dimensional spaces, by a different proof.
- **"Not found":** both referees call it weakly robust. Each made one search: the local sources plus about five to
  ten web searches.

**Repairs the referees ask for:**
- Step C: use Q̄-combinations of rows, not pairs.
- Step D: require r ∈ R.
- Step G: bound h⁰(det) for d ≥ 5 through a 4-dimensional subspace, and replace the unverified Mumford citation
  with Jouanolou or Stacks 0G4F.
- §5b: drop the side claim that it "improves Roy 1995 Th. 3.4", which does not match the printed statement.
- A paper version would give one proof (Steps A–G), without the list of routes and the "checked by" labels.

**Chapter 14.** The result is not there: chapter 14 lists the blueprint's formalised results. On that chapter's
rubric its totals are 8 and 8, the same as Case I.

## Files

- `MEMO.md`: the integrator's memo, verbatim.
  - Sections: result, proof, exact checks, the counterexample search, open problems, attribution.
  - Agent ids (S1–S16, X1–X4, F1–F4, V1–V7, I1) name the agents of the run.
  - `RUN/scratch/<id>/` there means `scripts/<id>/` here; `S16/precheck/REDUCTIONS.md` means `REDUCTIONS.md`.
- `REDUCTIONS.md`: the checked base of the proof, verbatim, written before the run. It refers to earlier internal
  reports that are not included.
- `referees/R1.md`, `referees/R2.md`: the two blind referee reports, verbatim.
- `scripts/<id>/`: the exact checks the memo names, with their outputs where they exist.
  - **Running them:** `gp -q -f <script>` or `python3 <script>`.
  - `scripts/V6/search.gp` reads `lib.gp`, so run it from `scripts/V6/`. That path is the only change made to a
    script.
  - `scripts/F4/th2stress.py` takes its helpers from `char14.py`: run
    `python3 th2stress.py <p> <trials> <seed> char14.py` from `scripts/F4/`.
  - The `.out` files end with the run's compute-wrapper line.
  - Floating point is used nowhere: gp over Q or number fields, and exact F_p arithmetic.
