**Verdict: CORRECT WITH FIXABLE GAPS.** No mathematical error found in Theorem D or in Lemmas H, G, K and Corollary T4. Every step checks over k = Q̄. The gaps are small justifications that the packet leaves out. All 61 test spaces have a configuration: 50 extremal ones and 21 that test T4 (one of the 50 only over F₄₉, as Step 7 predicts).

Referee D2, 2026-12-09. Read only `PACKET_D.md` and `../RANKING_RUBRIC.md`. Scripts and outputs are in `scratch_D2/`.

## 1. Step-by-step check

| Item | Status | Comment |
|---|---|---|
| Definitions: c = n − 3, d ≥ n − 4 | OK | c = m + 1 − n = n − 3. From dim F² ≤ 3n − 3 we get d ≥ 4n − 7 − (3n − 3) = n − 4 ≥ 2, so Ψ ≠ 0. |
| [Syl], Hankel kernel | OK | The apolar ideal is generated in degrees ρ ≤ ρ′ with ρ + ρ′ = 2m + 2. So if ρ ≤ m, (Ann ψ)_m = w·P_{m−ρ} and ψ kills w·P_{2m−ρ}. Checked numerically (E1: 60 random Hankel forms over F₁₁ and F₇, 0 mismatches). When rank < deg w, the kernel is g·P_{m−rank} with g = gcd. The binary-form convention (roots at ∞) is consistent with the affine products used later. |
| Step 1 | OK | f ↦ ψ(f·) maps F into Θ, so dim(F ∩ ker B_ψ) ≥ n − c = 3. This gives ρ ≤ m − 2. The isotropy bound n − ⌊ρ/2⌋ is correct: the form induced on P_m/ker is nondegenerate. |
| Step 2 | OK | 2(n − ⌊ρ/2⌋) − (2n − 3 − ρ) = 3 + (ρ − 2⌊ρ/2⌋) ≥ 3. Nonproportional w₁, w₂ together with a 3-dimensional Z ⊂ K₁ ∩ K₂ give a configuration. |
| Step 3 | OK | Max rank is Zariski-open in Ψ. "ψ(wq) = 0" is a closed linear condition, so it holds on all of Ψ, and wP_{2m−ρ} ⊂ (Ψ)^⊥ = F². dim S ≥ ρ − c. The kernel of F² → A is F² ∩ wP_{2m−ρ} = wP_{2m−ρ}, so dim S² = ρ − d. ψ ↦ ψ₀ is injective, so Ψ₀ = (S²)^⊥ by dimension count (d = ρ − dim S²). Nondegeneracy of (u, v) ↦ ψ₀(uv) follows because f ↦ f/f₀ mod w identifies P_m/wP_{m−ρ} with A. f₀ exists because F has no base points (including ∞). |
| Step 4 | OK | p = d ≥ n − 4 ≥ 2, and T4 applies. |
| Step 5 | OK | The chain forces dim S = ρ − c and d = c − 1, so K_w = P_{m−ρ}. Since m = 2c + 2, m − ρ ≥ 3 ⇔ ρ ≤ 2c − 1. In that case span(1, T)·wP₂ ⊂ F. Otherwise ρ = 2c. If S³ = S², then S² is an algebra of codimension c − 1 ≥ 2. |
| Lemma K | OK | Checked line by line. The relation b(y, y′)μ₀(y″) = b(y′, y″)μ₀(y) gives rank b = 1. S₀ is a subalgebra, and ε is a character. Lying-over gives 𝔫, and I·a ⊂ 𝔫 ∩ S₀ = I. 1, a, a² are independent mod I. I + span(1, a, a²) = S + ka² = S² and a³ ∉ S², so deg μ ≥ 4. One sentence could be added: λ(ss′) = 0 because (ss′)·y₀ ∈ S. |
| Step 6 | OK | I·B ⊂ I ⊂ S², so B ⊂ I^⊥ for a nondegenerate ψ₀, and dim B ≤ 2c − (c − 2). With dim B = c − 2 + deg μ this forces deg μ = 4 and p = c − 2 = n − 5. T4 settles n ≥ 7. |
| Step 7 (n = 6) | OK, gap (i) | 𝔠 = ker χ is the conductor {x ∈ B : xA ⊂ B}. So it is an ideal of A, and B = k ⊕ π₀A with deg π₀ = 2. The packet states this without the conductor argument (one line to add). Checked: ιπ₀ = 0 (otherwise kι = ιA would be killed by ψ₀); dim Σ = 4; dim Q₀ ≤ 1; m_{π₀} = 0; m_g(Σ₀) ⊂ Q₀. The 2 × 2 determinant is a binary quadratic on P₂/kπ₀, so it has a zero because k is algebraically closed. Then rank m_g ≤ 2, dim Z ≥ 3, and F is the full preimage of S. Correct. |
| Lemma H | OK | U = H⁰(L𝒟), and N/U ↪ H⁰(L/L𝒟) ≅ H⁰(O_C/𝒟), which has length a(h). dim(F ∩ U) ≥ n − a(h), and F ∩ U → N/F has kernel F ∩ h⁻¹F. dim N = m + 1 − p needs P_m → A to be onto (ρ ≤ m + 1). |
| Lemma G | OK, gap (ii) | "h⁰(M) ≥ 2" does not follow from χ(M) = 1 alone. It needs h¹(M) = dim Hom(M, ω) ≥ 1, using O_C ⊂ O_C(ΣQ_i) = Hom(M, ω) (duality on the Cohen–Macaulay integral curve C). The rest is correct: s₁ is injective on a torsion-free sheaf, the quotient M/(O s₁ + O s₂) is torsion so χ(·) ≤ χ(M), and χ(O_C) = 1 − p. |
| Corollary T4 | OK | e = c − p, so τ ≥ n − (c − p) − p = n − c = 2n − m − 1, which is 3 in degree 2n − 4. The bound does not depend on p, as long as p ≥ 2 and ρ ≤ m + 1. |
| [Se] | OK | Glued curve C(w, B), with genus dim A/B. Standard (Serre, Ch. IV). |

**Gaps (all fixable in one or two lines):**
1. Step 7: say why 𝔠 is an ideal of A (it is the conductor of B in A).
2. Lemma G: justify h⁰(M) ≥ 2 by duality, as above.
3. Step 7 uses that k is algebraically closed (the zero of the binary quadratic). Over a non-closed field the configuration can exist only over a quadratic extension; see E2 below. This does not affect the theorem, which is stated over Q̄, but the role of algebraic closure should be made explicit.
4. [Syl] and [Se] are quoted from memory. The Sylvester form is correct; the reference should be checked (Iarrobino–Kanev Th. 1.44 is the usual citation for binary Gorenstein algebras / catalecticants).
5. The final remark ("for 8 random spaces of codimension 3 the gcd is 1") is unclear: those spaces do not satisfy the hypothesis. It does not bear on the proof.

## 2. Counterexample search (n = 6, 7; degree 8, 10)

All code is pure Python with exact arithmetic over F_p (`scratch_D2/lin.py`, `conf.py`, `experiments.py`, `search_f49.py`). A configuration is searched by brute force over every pencil X ⊂ P_r (r ≤ 3, all of PG over F_p), testing dim{z ∈ P_{m−r} : X z ⊂ F} ≥ 3.

- **E4, control** (`experiments.py 11 2 e4`): random F with n = 6, 7 has dim F² = 17 and 21 (the generic values) and **no** configuration of degree ≤ 3. So the search does not find configurations trivially.
- **E3, T4 stress test** (`out_e3_p11.txt`): F is a random n-dimensional subspace of N(w, B, f₀) for codimension-2 subalgebras B, with no condition on F². The curve types were two nodes, an ordinary triple point, the cusp k + t³k[[t]], node + cusp, and tacnode, for n = 6 and n = 7. In all 21 cases a configuration exists (degree 1 or 2), as Corollary T4 predicts. dim F² = 3n − 3 in each case.
- **E2, extremal family** (Step 5 setting: ρ = 2c = 6, F ⊇ wP₂, F the full preimage of S with dim S² ≤ 4; n = 6; `out_e2_p11.txt`, `out_e2_p7.txt`). Each space has random monic w of degree 6, random f₀, and S found by exhaustive search over s₂ for random s₁.
  - Over F₁₁: 25 spaces (12 with S³ = S², 13 with S³ ≠ S²), all with dim F² = 15 = 3n − 3. All have a configuration over F₁₁.
  - Over F₇: 25 spaces, all with S³ ≠ S². 24 have a configuration over F₇. **One** (`none_p7_seed6_hit20.json`) has none over F₇ in degree ≤ 3. For it: w = (T+1)(T+3)(T+5)(T³+T+6), dim Ψ = 2, and Ψ contains forms of rank 2, 4 and 6 (`analyze_none.gp`).
  - Over F₄₉ the exhaustive search of all 2452 pencils of degree ≤ 2 (`search_f49.py`, `out_f49_none_hit20.txt`) finds **exactly two** configurations. They are Galois-conjugate pencils of degree 2. This is exactly what Step 7 predicts: the two roots of the binary quadratic determinant, which is irreducible over F₇.
- **No counterexample was found.** The one apparent failure is a field-of-definition effect, and it confirms the quadratic mechanism of Step 7.
- n = 7: a random search for the extremal S (dim S = 4, dim S² = 5 in an 8-dimensional A) is overdetermined and found nothing in reasonable time. The n = 7 case reduces to T4 (Step 6, p = 2), which E3 tests directly for n = 7.

## 3. Prior art (five web searches and one page fetch)

- **Couvreur–Zémor, "Freiman's 3k − 4 theorem for function fields"** (arXiv:2408.00183). If dim S² = 2 dim S − 1 + γ with γ ≤ dim S − 3 (that is, dim S² ≤ 3 dim S − 4), then S lies in a Riemann–Roch space L(D) with dim L(D) − dim S ≤ γ − g. Theorem D sits at dim F² ≤ 3n − 3, one step beyond this range (the analogue of Freiman's "3k − 3" regime), and its conclusion is different: a configuration XZ ⊂ F, which is a two-progression structure, instead of containment in L(D). Earlier work: Bachoc–Couvreur–Zémor (arXiv:1709.00087), which treats γ = 0, 1. Linear Vosper/Kneser analogues: Bachoc–Serra–Zémor.
- **Tanısalı–Wessel, "High dimensional Riemann–Roch spaces in linear spaces with small squares"** (arXiv:2609.06822, 6 Sep 2026; abstract read). This is the closest in method. It works with the annihilator of S² and assigns a "weight" to linear forms, in the range dim S² ≤ 3 dim S − 4. Steps 1–3 of Theorem D (the Hankel rank of ψ ∈ (F²)^⊥ and its kernel scheme w) are of the same kind. The 3n − 3 bound and the configuration conclusion were not found in the sources read. Only the abstract was read, not the body.
- **Park, arXiv:1909.04859** ("On hyperquadrics containing projective varieties"). Park classifies varieties lying on at least C(c+1, 2) − 3 quadrics. Here the curve (of degree 2n − 4 in P^{n−1}) lies on at least C(n−1, 2) − (n − 2) quadrics, a different range. The geometric reading of the theorem ("the curve lies on a 2 × 3 determinantal scroll") is in the spirit of Castelnuovo theory (curves of degree about 2r lie on scrolls), but no statement of this form was found in the sources read.
- Hankel/apolarity: the Sylvester–Gundelfinger kernel structure is classical. Its use to pin down a common scheme w (Step 2) was not found in the sources read.

## 4. Scores (rubric, 1–3 each)

| Criterion | Score | Reason |
|---|---|---|
| Distance from print | 2 | One step beyond the printed function-field 3k − 4 theorem (Couvreur–Zémor), with a different conclusion; the same annihilator method appears in Tanısalı–Wessel 2026. |
| Depth | 3 | Several independent ideas: the Hankel kernels with the common scheme forced by the two-kernel count, glued-curve bounds (Lemmas H and G), the structure Lemma K, and the separate n = 6 determinant argument. |
| Reach | 2 | Settles a whole class of spaces (degree 2n − 4 with dim F² ≤ 3n − 3, every n ≥ 6) for the configuration method, but not a complete classification. |
| Fertility | 1 | No uses in the library are visible from the packet. It is a local result, unrefereed until now. |
| **Total** | **8/12** | |

Caveat (not scored): "not found" rests on one quick check of five searches; Tanısalı–Wessel's body was not read and may contain the 3k − 3 case for genus 0.

## 5. Tier

**Tier 1, borderline.** The reduction in Steps 2–3 is a structural argument a specialist would not call routine: from (F²)^⊥ to a single fixed scheme w, then to a subspace S of A = k[T]/(w) with dim S² ≤ dim S + 1. So is the classification in Lemma K and Step 6 (S = I ⊕ span(1, a), deg μ = 4). It is not a substitution into a printed theorem. Each tool on its own (catalecticants, glued curves, Clifford-type bounds) is standard, and the closest 2026 work uses the same annihilator approach. If the gate counts "a standard method pushed one step further" as routine, it would be tier 2.
