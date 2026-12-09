# R_ABC1: blind referee report on PACKET_ABC (Proposition A, Theorems B and C)

**Verdict: CORRECT WITH FIXABLE GAPS.** (The gaps are in the exposition: quoted theorems need citations, and two one-line steps need writing out. No mathematical error was found.)

Read: `PACKET_ABC.md` in full and `../RANKING_RUBRIC.md`. Nothing else under `research/`.
Computations: `scratch_ABC1/caseAB.py`, `localF.py`, `propA.py`, with outputs in `*.out`. All use exact rational arithmetic in plain python3 (sympy is not installed).

## 1. Step table

| Step | Status | Comment |
|---|---|---|
| Lemma H (any integral C) | correct | U = H⁰(L𝒟) because L is invertible, so L ∩ h⁻¹L = L𝒟. N/U ↪ H⁰(L/L𝒟) ≅ H⁰(O/𝒟), and O/𝒟 ≅ (O+Oh)/O, of length a(h). The kernel count is right. |
| Lemma G (§1) | not assessed | Its proof is cut off in the packet ("h⁰(ω) = p and"). Nothing below uses it. Editorial fix: delete it or complete it. |
| Prop. A, g ≥ 5: E, s, I | correct | deg E = 4g−4−(2g+1) = 2g−5, and χ(E) = g−4 ≥ 1. A nonzero section of an invertible sheaf on an integral curve is injective, so I ≅ E⁻¹ is invertible and L ≅ ω²⊗I. |
| Prop. A: choice of I″ ⊇ I, colength g−3 | correct | O/I has length 2g−5 ≥ g−3, so a composition series gives I″. |
| Prop. A: linkage I′ = (I : I″) | correct, including non-reduced or singular zero schemes | Locally I = (f) with f a nonzerodivisor in a Gorenstein 1-dimensional local ring, so O/(f) is Artinian Gorenstein and length Ann(J) = length(O/(f)) − length(J). Here length(I″/I) = g−2 and length(I′/I) = g−3, so colength I′ = g−2, as stated. I′ need not be invertible. That does no harm: ω is invertible, so χ(ωI′) = χ(ω) − colength(I′). |
| Prop. A: χ(ωI′) = 1, χ(ωI″) = 2 | correct | (g−1)−(g−2) = 1 and (g−1)−(g−3) = 2. |
| Prop. A: h¹ ≥ 1 | correct | By duality on a CM curve, H¹(F)^∨ = Hom(F, ω). Hom(ωI′, ω) = Hom(I′, O) = (O : I′) ⊇ O ∋ 1. The same holds for I″. |
| Prop. A: XZ ⊂ H⁰(L) | correct | I′I″ ⊂ I by the definition of I′, so the product lands in H⁰(ω²I′I″) ⊂ H⁰(ω²I) = H⁰(L). |
| Prop. A, g = 4, hyperelliptic | correct, terse | A degree-2 morphism is finite and flat. If h is the pulled-back coordinate, O + Oh = s⁻¹O near the poles, so a(h) = 2. Lemma H then gives ≥ 4. |
| Prop. A, g = 4, canonical CI | gap (citation, plus one line) | Two theorems are quoted: the dichotomy "Gorenstein and not hyperelliptic ⇒ ω very ample", and Noether's theorem (projective normality) for integral Gorenstein curves. Both are in the literature (Rosenlicht; Hartshorne, J. Math. Kyoto Univ. 26 (1986)) and should be cited precisely. With projective normality: h⁰(I_C(2)) = 10−9 = 1 and h⁰(I_C(3)) = 20−15 = 5 > 4. Q is irreducible because C is nondegenerate. C = Q∩S because the CI is CM, has the same degree 6 and contains C. A line ℓ ⊂ Q is not in S, so length(ℓ∩C) = length(ℓ∩S) = 3. This also holds when Q is a cone with its vertex on C. The packet asserts "a(h) = 3" without the count. It should say: x₀⁻¹(Ox₀+Ox₁) = O+Oh, so a(h) = deg ω − colength = 6 − 3 = 3. Lemma H then gives 6 − 0 − 3 = 3. |
| Side claim dim N² = 3g+3 | unproved, unused | This is normal generation of degree-2g+1 sheaves on singular Gorenstein curves. It is not needed. Either drop it or cite a source. |
| (F1) | correct | Picking a z that generates Õω_x uses that k is infinite. (J:Õ) = ((J:J):Õ) = (J:JÕ) = 𝒞. Applying duality to J ⊂ Õ gives length(Õ/J) = length(O/𝒞), so length(J/O) = δ − (length(Õ/𝒞) − δ) = η. Then t = length(J/𝔪J) = (η+1) − length(𝔪J/𝔪). The consequences hold as stated. Checked on all 155 numerical semigroup rings of genus ≤ 8 (`localF.out`: 0 failures). These are standard almost-Gorenstein / Kunz facts (Barucci–Fröberg type); that attribution is from memory and was not checked this session. |
| (F2) | correct | (O:𝔪) = (𝔪:𝔪) at a singular point: otherwise 𝔪 would be invertible. (O:𝔪)/O ≅ Ext¹(k, O) has length t. Checked by computer, 0 failures. |
| (F3) | correct | ⊇ holds because B𝔪 = 𝔪. Duality with respect to ω gives colength length(B/O) = t = length(ω/𝔪ω). Checked by computer, 0 failures. |
| Thm B, Case A: χ(𝒞L) | correct | χ(𝒞L) = (g+2) − Σ length(O/𝒞) = g+2 − Σ(δ−η). 𝒞L is in fact invertible on C′, being an Õ-ideal times L, which is stronger than torsion-free. |
| Case A: h⁰ bounds | correct | deg_{C′} 𝒞L = 2g′+1+Ση and χ(𝒞L ⊗ M⁻¹) = 1+Ση ≥ 3. h⁰(M) ≥ 2 holds for deg M = g′+1. Exact test: ⟨4,5,6,7⟩ + cusp, and ⟨3,4,5⟩ at two points, both with g = 4 and seven random L. Each time dim(N ∩ h⁻¹N) = 3, exactly the bound. |
| Case B: dichotomy | correct | η_x ≥ 1 exactly at the non-Gorenstein points. So Ση = 1 means one point with η = 1, and F1 then gives t = 2 and 𝔪J = 𝔪. |
| Case B: g₁ = g − 2, 𝔪_xL is an O₁-module, χ = g+1 | correct | These follow from F2 and B𝔪 = 𝔪. |
| Case B: ω₁ = π^!ω = (ω:B) = 𝔪_xω = z𝔪 | correct | π^!ω = Hom_O(B, ω) = (ω:B), then F3, then 𝔪J = 𝔪. |
| Case B: 𝒩 invertible, 𝔪_xL = ω₁⊗𝒩 | correct | Hom_B(z𝔪, ℓ𝔪) = (ℓ/z)(𝔪:𝔪) = (ℓ/z)B. Away from x both sheaves are invertible because every other point is Gorenstein. |
| Case B: deg 𝒩 = 4 | correct | χ(F⊗𝒩) = χ(F) + deg 𝒩 for torsion-free F and invertible 𝒩 (standard). χ(ω₁) = g₁−1. So (g+1) − (g−3) = 4. |
| Case B: h⁰(ω₁(−D)) ≥ 2 | correct, one line implicit | h¹(ω₁(−D)) = h⁰(End(ω₁)(D)) = h⁰(O₁(D)) ≥ 1, using End(ω₁) = O₁ because C₁ is CM. This should be said. |
| Case B: g₁ = 2, D of degree 0 | correct | D = 0 gives X = H⁰(ω₁) of dimension 2, and h⁰(𝒩) ≥ 4+1−2 = 3. Exact test: ⟨3,4,5⟩ at 0 plus cusps at ±1 (g = 4, g₁ = 2). With h = T/(1+T²) from H⁰(ω₁), dim(N ∩ h⁻¹N) = 3 for four different L, and it is still 3 inside H⁰(𝔪_xL). A random degree-2 h gives 1. |
| Case B: g₁ = 3, D of degree 1 | correct | Exact test with g = 5 and three L: h⁰(ω₁(−D)) = 2 and dim(N ∩ h⁻¹N) = 3. |
| Thm C | correct | It combines Prop. A (Gorenstein) and Thm B (non-Gorenstein). |
| Prop. A, exact test | consistent | Four g = 5 curves, each with five cusps. The zero scheme is (t²) at a cusp plus 3 smooth points, so I′ = I″ = 𝔪 at the cusp, which is not invertible. h⁰(ωI′) = 2, h⁰(ωI″) = 3, dim N = 7 and dim(N ∩ h⁻¹N) = 3 every time. |

On the four questions asked:
- The Artinian Gorenstein linkage step is right for non-reduced or singular zero schemes; only local Gorensteinness of O/(f) is used.
- h¹(ωI′) ≥ 1 is justified by duality and the inclusion O ⊂ (O : I′).
- χ(𝒞L) is right.
- D of degree g₁ − 2 is enough when g₁ = 2: then D = 0.

## 2. Prior art (8 web searches; abstracts and search summaries only, no full papers read)

- **Saint-Donat 1972** (as quoted in the abstract of Park, arXiv:2202.00857, and in Mancini's summary): for d ≥ 2g+2 the ideal is generated by quadrics of rank ≤ 4. The method writes L = L₁⊗L₂ with h⁰(Lᵢ) ≥ 2. Prop. A's smooth mechanism, L = ω(−D′)⊗ω(−D″) with h⁰ = 2 and 3, is the same kind of decomposition argument. A 2×3 factorisation is exactly a configuration.
- **Eisenbud–Koh–Stillman** ("Determinantal equations for curves of high degree"): for integral curves, L is determinantally presented when deg L ≥ 4g+2; Ein–Niu–Park and a 2025 paper (arXiv:2510.01895) take this further. These concern large degree and ideal generation, not the existence of one 2×3 block in degree 2g+1.
- **Serrano**, PAMS 102 (1988), on quadrics through smooth curves of degree 2g+1: title and abstract only.
- **Hartshorne 1986**, Kleiman–Martins (canonical model, arXiv:0803.3337), Abrantes–Contiero–Martins (arXiv:1403.4167), Gagliardi–Martins (arXiv:2202.09349): Noether's theorem and the hyperelliptic dichotomy for Gorenstein and integral curves. These supply the citations Prop. A (g = 4) needs.
- **Park 2019, arXiv:1909.04859:** two searches did not identify this paper; it was not read. Park's related papers 2202.00857 and 2208.12481 (rank-3 quadrics) were seen at abstract level.
- **Non-Gorenstein reduction:** I did not find (𝔪:𝔪), π^!ω = 𝔪ω and the η-split used to produce a 2×3 block in H⁰(L) in the sources read. The ingredients (almost Gorenstein / Kunz points, partial normalisations) are standard in the Martins school.

Conclusion: the statement "every complete system of degree 2g+1 on an integral curve of genus ≥ 4 contains a 2×3 configuration" was not found in the sources read. For smooth curves it is an immediate Riemann–Roch observation, and every divisor of degree ≥ g being effective is the whole proof. The Gorenstein extension (linkage) and the non-Gorenstein one (partial normalisation) are careful but use standard tools.

## 3. Scores (rubric, 1–3 each)

1. **Distance from print: 2.** This generalises the printed smooth decomposition technique (Saint-Donat type) to singular, including non-Gorenstein, curves; no statement of exactly this kind was found in the sources read.
2. **Depth: 2.** There is one idea beyond computation: pass to the partial normalisation at the non-Gorenstein points and track the invariant η, with B = (𝔪:𝔪) when η = 1. The Gorenstein part is linkage plus Riemann–Roch.
3. **Reach: 2.** It covers a whole class (all complete systems of degree 2g+1 on all integral curves of genus ≥ 4) and closes one case of (S), but it is not a classification or a barrier.
4. **Fertility: 1.** The packet shows no later use in the library; it closes the complete case only.

**Total: 7/12.** Caveat: one blind check, abstract level only. The nearest printed material is the Saint-Donat / Eisenbud–Koh–Stillman decomposition method, and Park 2019 was not identified.

## 4. Tier

**Tier 2 (routine).** Each step is a standard tool applied with care (Riemann–Roch and duality on CM curves, Gorenstein linkage, Noether's theorem, conductor and type identities). A specialist in singular curves would call the non-Gorenstein reduction routine, though not trivial.
