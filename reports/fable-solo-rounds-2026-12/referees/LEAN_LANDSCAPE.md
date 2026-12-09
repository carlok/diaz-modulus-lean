# Lean landscape for Theorem D and Theorems A–C (2026-12-09)

Status: complete (2026-12-09). Sources: local Mathlib checkout (commit of 2026-08-21, v4.33.1, in
`envs/prove2me_workspace`), `gh pr list/view` on leanprover-community/mathlib4 (state as of today),
`gh search`, web.

## Mathlib (local 2026-08-21) and open PRs, first pass

### 1. Products of subspaces
- In Mathlib: `Submodule.mul`, `Submodule.pow` with `Submodule.mul_le`, `Submodule.span_mul_span`,
  `Submodule.pow_eq_span_pow_set`, `Submodule.one_le` (Algebra/Algebra/Operations.lean).
  `Subalgebra.toSubmodule`, `Algebra.adjoin`. Enough to state S², S³, "S² = S ⇒ subalgebra".
- No lemma bounding `finrank (M * N)` (no Kneser/Freiman/Hou–Leung–Xiang/Bachoc–Serra–Zémor for
  vector spaces). Only `IntermediateField.finrank_sup_le` (compositum of fields, different thing).
- Additive combinatorics for groups: `Finset.cauchy_davenport_*`, `ZMod.cauchy_davenport`
  (Combinatorics/Additive/CauchyDavenport.lean); Hamidoune's Freiman–Kneser for nonabelian groups
  (Combinatorics/Additive/VerySmallDoubling.lean, PRs #26660, #28296 merged). Kneser's addition
  theorem PR #18000 closed unmerged. Nothing linear (subspaces of a field extension).
- Polynomials of bounded degree: `Polynomial.degreeLT`, `Polynomial.degreeLE`, `degreeLT.basis`,
  `degreeLT.addLinearEquiv` (RingTheory/Polynomial/DegreeLT.lean). P_j = `degreeLE k j`.

### 2. Hankel / apolarity / Sylvester
- Absent from Mathlib: no `Hankel`, `catalecticant`, `apolar` anywhere. Two Hankel-determinant
  PRs (#38433, #38485, Schröder polynomials) closed unmerged, unrelated to kernels.
- Bilinear forms: `LinearMap.BilinForm.Nondegenerate`, `finrank_add_finrank_orthogonal`,
  `Submodule.dualAnnihilator`, `Module.Dual` — enough for "isotropic ⇒ dim ≤ ρ/2".

### 3. Finite-dimensional commutative algebras
- `AdjoinRoot`, `Polynomial.quotient` bases (`AdjoinRoot.powerBasis`), Artinian rings
  (RingTheory/Artinian/*), `conductor` of `R<x>` (RingTheory/Conductor.lean, only for
  R[x] ⊂ S, the Kummer–Dedekind use), `Ideal.colon`/`Submodule.colon`.
- Frobenius algebras: open PR #42067 (`FrobeniusAlgebra`, dual with nondegenerate
  `(LinearMap.mul R A).compr₂ dual`; themathqueen; opened 2026-07-24, updated 10-20, not draft).
- Gorenstein local rings: open PR chain by Thmoas-Guan: #31884 definition (awaiting-author,
  updated 12-04), #32035 localisation, #33377 polynomial, #33379/#33380 CM / type one,
  #36527, #41102 completion. Cohen–Macaulay itself is still open (#26218, #29533). None merged.

### 4. Curves
- Merged: schemes, `Scheme.functionField`, `AlgebraicGeometry.Scheme.ord` (order of vanishing,
  OrderOfVanishing.lean), Weil divisors (#43255, merged 2026-09-15, AlgebraicCycle/Basic.lean),
  sheaf cohomology on sites (CategoryTheory/Sites/SheafCohomology/*, #34742, #36218 exact
  sequences), sheaves of modules on schemes (AlgebraicGeometry/Modules/*), `Proj`
  (ProjectiveSpectrum/*), normalisation of schemes (AlgebraicGeometry/Normalization.lean),
  Picard group of a ring (RingTheory/PicardGroup.lean).
- Open: #38472 Weil divisor of a function (not draft, updated 12-04); #38953 sheaf O(D) (draft);
  #41621 "Conditional Riemann–Roch" (draft, Raph-DG, sorry-free, χ(O(D)) = deg D + χ(O) for
  integral locally noetherian dim ≤ 1 schemes locally finite over a field, *assuming* finite-
  dimensional, eventually vanishing cohomology of O_X; last update 2026-08-14).
- Absent: arithmetic genus, dualizing sheaf/module, canonical module, Serre duality, finiteness
  of coherent cohomology on projective schemes, Max Noether, Riemann–Roch unconditional.

## Outside repositories (read-only: READMEs, file lists, docstrings)

- **vaca22/riemann-roch-function-fields** (Apache-2.0, Lean v4.31.0, pushed 2026-07-14, author in
  headers Guanghao Li; ~526 KB Lean, 37 files, README says no sorry, axiom audit). Riemann–Roch
  for function fields of one variable, Stichtenoth style (adeles, Weil differentials):
  `FunctionField.Chart.riemann_roch` for `[FunctionField k K] [Algebra.IsSeparable k(X) K]
  [IsFullConstantField k K]`, plus `RRspace` (= L(D)), `ell`, `genus`, `indexOfSpecialty`,
  `clifford`, `riemann_ineq`. **Also `RiemannRoch/LinearKneser.lean`: `FunctionField.mul_finrank`,
  dim A + dim B ≤ dim AB + 1 for k-subspaces of K with full constant field** (Hou–Leung–Xiang via
  Dyson e-transform; vendored copies in LeanPool/lean-pool `MarkoffModP/RiemannRoch/`,
  CBirkbeck/AINTLIB, yuma-mizuno/markoff-modp). Upstreaming in progress: Mathlib PRs #41729
  (divisor group of a Dedekind domain, open), #41728 (open), #41732, #41696 (merged).
  Smooth curves only (places = DVRs); no singular curves, no O_B.
- **AxiomMath/Stacks** (Apache-2.0, Lean v4.37.0-rc1, pushed 2026-12-05; ~49.8k Lean files; README:
  every formalizable Stacks tag, no sorry; `StacksFrontier` is AI-written, unreviewed). Has, for a
  proper k-scheme X of dimension ≤ 1: genus `AlgebraicGeometry.genus` (Tag 0BY7, = h¹(O), i.e.
  the arithmetic genus, singular curves allowed), Riemann–Roch
  `eulerCharacteristic_eq_invertibleCurveDegree_add_genus` (χ(L) = deg L + 1 − g, Tags 0AYQ/0BY7),
  dualizing module ω_X = H^{−1}(f^× O) (Tag 0BS2) and Serre duality
  `finrank_cohomologyOverField_zero_eq_one_tensorPowerModuleNegOneTensorDualizing` (Tag 0BS4,
  CM curves), g = h⁰(ω) (Tag 0BY8), Gorenstein schemes (`Duality/GorensteinSchemes`), glueing and
  squishing (Tags 0C1H–0C20: `Curves/GlueingSquishing/*`, e.g. χ across one elementary step, the
  classification of 2-dimensional k-algebras), normalisation, Riemann–Hurwitz, genus 0/1, linear
  systems. Path: `StacksFrontier/AlgebraicGeometry/Curves/` (220 files) and `.../Duality/` (335).
  Not seen: Max Noether, canonical embedding of non-hyperelliptic Gorenstein curves, torsion-free
  rank-one sheaves as such, the Rosenlicht/Serre "curve with modulus" construction from (w, B).
- **SteveWmoc/riemann-roch** (MIT, v4.34.1, pushed 11-01): O(n) on P¹ and Čech complex; RR for P¹
  not yet done.
- **Raph-DG, Mathlib PR #41621** (draft): conditional RR (see above).
- **grothendiecklabs/grothendieck-riemann-roch** (Apache-2.0, v4.35.0): GRR/HRR for smooth
  projective-over-base morphisms; irrelevant to singular curves.
- **theominimalist/repartitions**: TeX notes for RR via repartitions; Lean part only planned.
- Hankel matrices: **facebookresearch/atlas-lean** `MathlibExt/LinearAlgebra/Matrix/Hankel.lean`
  (licence NOASSERTION, v4.36.0): only `Matrix.hankel`, `hankelFin` and `_apply` lemmas; no rank,
  no kernel. Others (google-deepmind/formal-papers `PairedHankel`, `StieltjesHankel`;
  LeanPool `BooleanMultiplication/N4/Hankel.lean`; cslib-frontier weighted automata Hankel) are
  determinant / automata uses, not Sylvester's kernel theorem.
- Catalecticants: SamuelSchlesinger/complexitylib-v1 (`.../Polynomial/Catalecticant*.lean`,
  complexity lower bounds), cslib-frontier `MvPolynomial/Catalecticant.lean`,
  google-deepmind/formal-papers-2023 `arxiv_2309_11878/CatalecticantMatrix.lean`; apolarity in
  AxiomMath/TernaryPoly (`PeriodPolynomial/Apolar/*`, Apache-2.0, v4.35.0-rc3). None proves
  Sylvester's structure theorem for binary forms (apolar ideal = (w, w′), deg w + deg w′ = 2m + 2)
  as far as file names and headers show.
- Linear Cauchy–Davenport / Bachoc–Serra–Zémor: **google-deepmind/formal-papers-2024**
  `arxiv/2406.19026/Papers/arxiv_2406_19026/{SubspaceProduct,BachocSerraZemor,...}.lean`
  (Apache-2.0): `subspaceMul`, linear e-transform, dim U₁ + dim U₂ − 1 ≤ dim U₁U₂ in a prime-
  degree *finite-field* extension, and `bachocSerraZemor_criticalPair_part1` (critical pairs are
  geometric progressions, Santonastaso's Th. 2.5 part 1). Finite fields only.
- Hankel rank: LionSR/TNLean `TNLean/Algebra/FiniteHankelRank.lean` (Apache-2.0, v4.36.0-rc1):
  a nonzero linear recurrence bounds the rank of a rectangular Hankel matrix
  (`rank_weightHankel_le_of_contraction`) — one direction of Kronecker, no kernel structure.
  agalatan/arithmetic-jets `HankelRigidity.lean` (no licence): mod-p Hankel minors, unrelated.
- Zulip: "Is there code for X? › Riemann-Roch" (Dec 2025): R. D. Giles's PhD work (= PR #41621),
  A. Yang's sorried statement. cguth7 "roch-riemann" project: Riemann inequality only. Nothing
  found on Zulip for Hankel kernels, apolarity, or Kneser for vector spaces.
- Conductor / nodes: TauCetiProject/TauCeti (Apache-2.0, v4.37.0-rc1) `RingTheory/Conductor.lean`,
  `RingTheory/Node/Normalization.lean`, `AlgebraicGeometry/IdealSheaf/Conductor/Basic.lean`, and
  arithmetic genus of nodal curves via dual graphs (`AlgebraicGeometry/Curves/DualGraph/*`).

## Per-ingredient verdict

| ingredient | Mathlib | open PR | outside | verdict |
|---|---|---|---|---|
| S·T, S^i for subspaces of an algebra | `Submodule.mul/pow`, `mul_le`, `span_mul_span` | – | – | present |
| dim S² lower bounds (linear Kneser / Cauchy–Davenport) | absent | – | vaca22 `FunctionField.mul_finrank` (full constant field); DeepMind 2406.19026 (finite fields, prime degree) | outside only; not needed for D |
| Hankel/catalecticant forms, Sylvester kernel w·P_{m−ρ}, apolar ideal (w, w′) | absent | – (#38433/#38485 closed, determinants) | `Matrix.hankel` defs (atlas-lean); one-sided rank bound (TNLean) | **absent** |
| Kronecker's Hankel rank theorem | absent | – | half (TNLean) | absent |
| k[T]/(w), subalgebras, ψ(uv) forms | `AdjoinRoot`, `Subalgebra`, `BilinForm.Nondegenerate`, `finrank_add_finrank_orthogonal` | Frobenius algebras #42067 | – | present (basics) |
| residue/trace duality on k[T]/(w) (A is Frobenius with ψ = coeff of T^{ρ−1}) | absent | #42067 gives the class only | – | absent, small |
| conductor of B ⊂ A | `conductor` (only R⟨x⟩ ⊂ S) | – | TauCeti `RingTheory/Conductor` | partial |
| Gorenstein local rings / canonical module | absent | #31884 etc. (Thmoas-Guan chain, none merged) | AxiomMath/Stacks `RingTheory/Dualizing/*`, `Duality/GorensteinSchemes` | outside only |
| Artinian Gorenstein: ℓ(Ann J) = ℓ(R) − ℓ(J) | absent | – | probably inside Stacks dualizing files (not checked) | absent in Mathlib |
| arithmetic genus, χ, RR on singular proper curves | absent | #41621 conditional RR (draft) | Stacks `genus`, `eulerCharacteristic_eq_invertibleCurveDegree_add_genus` | outside only |
| dualizing sheaf, Serre duality on curves | absent | – | Stacks Tags 0BS2, 0BS4, 0BY8 | outside only |
| normalisation, glueing/squishing (C(w,B)-type curves) | scheme normalisation | – | Stacks `Curves/GlueingSquishing/*` (Tags 0C1H–0C20) | outside, partial |
| torsion-free rank-one sheaves, Max Noether, canonical model of genus 4 | absent | – | not found anywhere | **absent** |
| L(D) for function fields | absent | #41729 (divisor group, open) | vaca22 `RRspace`, `riemann_roch` (smooth/function-field) | outside only |

## Sizing

Node = one platform statement of the size used in the Diaz rounds (a lemma with its own proof).
Agent-hours from the Diaz record (13 nodes in one evening with research + formalisation agents;
harder linear-algebra nodes 2–4 h each).

### (a) Theorem D, elementary route — **about 50–75 nodes, 80–160 agent-hours**

Everything can be stated with `Polynomial.degreeLE`, `Submodule.mul`, `AdjoinRoot w` and
bilinear forms over `AlgebraicClosure ℚ` (or any algebraically closed field of char 0); no
geometry is needed if Lemmas H and G are restated for N(w, B, f₀) = {f ∈ P_m : f/f₀ mod w ∈ B}.
- Setup, degree normalisation, projective change of T (homogenise; this is fiddly in Lean,
  ~6–8 nodes). Better: state everything for binary forms and avoid ∞ altogether.
- **Sylvester's theorem** (kernel of B_ψ is w·P_{m−ρ}, ψ vanishes on w·P_{2m−ρ}): absent
  everywhere; proof via the linear recurrence / apolar ideal of a binary form, ~8–12 nodes, the
  main reusable piece.
- Steps 1–3 (kernel count, two kernels, max rank is generic, so one w; needs "rank ≥ r is a
  Zariski-open nonempty condition on a subspace over an infinite field", available via
  `MvPolynomial.funext`/determinants): ~8–10 nodes.
- Step 3 bookkeeping (S, S², Ψ₀ = (S²)^⊥, isotropy ⇒ dim ≤ ρ/2): ~5 nodes.
- Lemma K (rank-one b, S₀ subalgebra, character, ideal I): ~6–8 nodes; pure algebra, no
  graded-ring API needed if done with filtrations by hand.
- Steps 4–7 (n = 6 case with the quadratic determinant over k̄): ~8–10 nodes.
- Lemma H for N(w, B, f₀) with a(h) defined elementarily: ~3–4 nodes, routine.
- **Lemma G, elementary replacement** (a(h) ≤ p for B ⊂ k[T]/(w) of codimension p ≥ 2):
  ~10–15 nodes, the main risk. It looks possible: by residue duality the regular differentials
  are g·dT/w with g ∈ P_{ρ−2} and (g mod w) ∈ B^⊥ for the form (u, v) ↦ coeff_{T^{ρ−1}}(uv mod w),
  so H⁰(ω) ≅ B^⊥ (dimension p) is linear algebra. Take g₁, g₂ ∈ B^⊥ vanishing at p − 2 chosen
  points away from the roots of w and h = g₂/g₁; the inequality a(h) ≤ p becomes a length count in
  the semilocal ring of k[T] at the roots of w. Easy when g₁ is a unit mod w (possible unless
  some socle element of A at a root lies in B); the other case needs the module structure of
  B^⊥ over B and is where an agent would spend its time. No library has this.
- Corollary T4 and assembly: ~3 nodes.

### (b) Theorems A–C

**General integral projective curves: 250–500 nodes, 500–1500 agent-hours, high risk.** Mathlib
has none of the curve theory. AxiomMath/Stacks (Apache-2.0, sorry-free, but AI-written
`StacksFrontier`, Lean v4.37.0-rc1, ~50k files) has genus, RR for invertible sheaves on singular
proper curves, ω_X and Serre duality, Gorenstein schemes and glueing/squishing; depending on it is
possible licence-wise but means pinning to its toolchain and an unreviewed 50k-file tree. Still
missing even there: torsion-free rank-one modules with χ and Hom into ω (Case B's
𝒩 = Hom(ω₁, 𝔪L) invertible), partial normalisation at chosen points with its genus and
conductor bookkeeping (Case A), ideal sheaves of given colength and (I : I″) on Gorenstein
curves (Prop. A, g ≥ 5), local facts F1–F3 (type, η, almost-Gorenstein), and for g = 4 Max
Noether + the canonical model as a (2,3) complete intersection in P³ + the hyperelliptic
dichotomy — the g = 4 case alone is a project; I would drop it from any first scope.

**Restricted to rational curves C(w, B): about 70–120 nodes, 150–350 agent-hours.** Everything
becomes linear algebra in A = k[T]/(w): invertible sheaves ↔ (f₀ unit mod w, degree m),
H⁰ ↔ N(w, B, f₀), ω ↔ B^⊥ under residue duality, Gorenstein ↔ B^⊥ a free (principal) B-module,
conductor ↔ largest A-ideal in B, partial normalisation ↔ intermediate algebras B ⊂ B′ ⊂ A,
RR ↔ dim N = m + 1 − p. Prop. A (g ≥ 5) and Th. B Cases A, B then translate into statements
about B-submodules of A and polynomials; the Artinian Gorenstein duality ℓ(Ann J) = ℓ − ℓ(J)
must be proved (absent in Mathlib, ~4–6 nodes). Risk: g = 4 in Prop. A still needs a(h) ≤ 3 on a
rational Gorenstein genus-4 curve, and the elementary Lemma G only gives ≤ 4; no elementary
substitute for Max Noether is known to me, so g = 4 would stay open or need its own argument.
Theorem D's infrastructure (Lemma G replacement, residue duality) is shared: doing (a) first
cuts (b)-restricted by roughly 20 nodes.

## What would be a reusable contribution

1. **Sylvester's theorem for binary forms / Hankel kernels** (and Kronecker's Hankel rank
   theorem): absent from Mathlib and from every outside repo found; useful for apolarity,
   Waring rank, Prony, moment problems, linear recurrences. Best single piece.
2. **Residue (trace) duality for k[T]/(w)**: `AdjoinRoot w` with ψ = coefficient of T^{deg w − 1}
   is a Frobenius algebra; would be a natural first instance for PR #42067 (`FrobeniusAlgebra`).
   Small (3–5 nodes).
3. Artinian Gorenstein length duality and the "rational curve with modulus" C(w, B) dictionary
   (genus p = codim B, h⁰ = m + 1 − p, H⁰(ω) ≅ B^⊥): a small, self-contained algebraic model of
   singular rational curves that neither Mathlib nor the outside repos have in this form.
4. Linear Kneser over full constant fields already exists (vaca22, Apache-2.0) and is being
   upstreamed by its author; not ours to contribute.
Per the standing rule, any Mathlib-bound piece would be a draft for Carlo to post himself.

## Caveats

Outside repos judged from READMEs, file lists and module docstrings only, not built. Stacks
statements may carry hypotheses (e.g. Cohen–Macaulay, H⁰(O) = k) beyond what the notes use.
The Krisman and Karatarakis repos were not opened. Mathlib local checkout is from 2026-08-21;
merged PRs after that were checked by `gh` (Weil divisors #43255 merged 09-15).

Sources: leanprover-community/mathlib4 PRs listed above; github.com/vaca22/riemann-roch-function-fields;
github.com/AxiomMath/Stacks; github.com/google-deepmind/formal-papers-2024; github.com/LionSR/TNLean;
github.com/facebookresearch/atlas-lean; github.com/SteveWmoc/riemann-roch;
https://leanprover-community.github.io/archive/stream/217875-Is-there-code-for-X%3F/topic/Riemann-Roch.html;
https://cguth7.github.io/projects/roch-riemann/
