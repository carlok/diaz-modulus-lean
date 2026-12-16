# If Schanuel's conjecture holds

Every theorem on this page takes Schanuel's conjecture as an explicit hypothesis,
`hS : SchanuelConjecture` (stated in [`Diaz/Platform.lean`](../Diaz/Platform.lean)). None of them proves
it. On 16 December 2026 all 45 were restated without the hypothesis and proved from OpenAI's `schanuel`
(openai/math `0a7d702`, ported to Lean v4.36) in [`SchanuelUnconditional.lean`](https://github.com/carlok/openai-math-v436-four-exp/blob/main/OAIDiazBridge/SchanuelUnconditional.lean); see
[After Schanuel](after-schanuel.md). Each theorem depends only on the
axioms `propext`, `Classical.choice` and `Quot.sound`.

All of these are routine once Schanuel is granted. Anthropic's Claude agents, through Claude Code, wrote
the statements and the Lean proofs; Lean checks the proofs; whether a statement says what this page says is
not something Lean checks (see [Method](method.md)).

## Classical consequences

In [`Diaz/SchanuelConsequences.lean`](../Diaz/SchanuelConsequences.lean). In the last column, "stated" means the
source states the result as a consequence of Schanuel's conjecture; "case of" means it is an immediate case of a
stated result. Keys are listed under [Sources](#sources).

| Theorem | Statement (under Schanuel) | In the literature |
|---|---|---|
| `logarithms` | ℚ-independent logarithms of algebraic numbers are algebraically independent | stated: W04 Conj. 3.3 |
| `gelfond_powers` | l ≠ 0, e^l algebraic, 1, β, …, β^d ℚ-independent ⇒ l, e^{lβ}, …, e^{lβ^d} algebraically independent | stated: W04 Conj. 3.10 (Gel'fond–Schneider) |
| `transcendental_of_log` | l ≠ 0, e^l algebraic ⇒ l transcendental | case of `logarithms`; unconditional (Hermite–Lindemann) |
| `e_pi`, `e_add_pi`, `e_mul_pi` | e and π algebraically independent; e + π and eπ transcendental | stated: MS §1; W14 pp. 3–4 |
| `e_pi_exp_pi` | e, π, e^π algebraically independent | stated: W14 p. 4; W08 Ex. 5.2 |
| `e_exp_e` | e, e^e algebraically independent | stated: CDH Cor. 4; W14 p. 3 |
| `pi_exp_pi_sq` | π, e^{π²} algebraically independent | case of W14 p. 4 |
| `pi_log_pi` | π, log π algebraically independent | stated: CDH Cor. 3; W08 Ex. 5.2 |
| `e_log_pi_pi`, `five_constants` | e, log π, π, e^π, π^e algebraically independent | stated: Ribenboim, *My numbers, my friends*, p. 326, as quoted in MS §3; W08 Ex. 5.2; OAI Cor. 1.2 |
| `exp_one_div_pi`, `exp_I_div_pi` | e^{1/π} and e^{i/π} transcendental | case of D07 (Q3) and W05c Prop. 3.5(i) |
| `recip_pi` | for algebraic γ ≠ 0, π and e^{γ/(πi)} algebraically independent | transcendence of e^{γ/(πi)}: case of D07 (Q3); the independence from π: not found in the sources read |
| `sqrt_sq_add_pi_sq`, `sq_add_pi_sq`, `sqrt_log_two_sq_add_pi_sq` | for real t ≠ 0 with e^t algebraic, t² + π² and √(t² + π²) transcendental; t = log 2 | case of Diaz's conjecture at u = t + iπ: D07 (P3), W05c Conj. 5.2 |
| `exp_mul_logs` | l, m nonzero logarithms of algebraic numbers ⇒ e^{lm} transcendental | stated: W14 §3; D07 (P2); W05c Prop. 3.5(ii) |
| `two_pow_log_two` | 2^{log 2} = e^{(log 2)²} transcendental | stated: W14 p. 3 |
| `exp_pi_sq` | e^{π²} transcendental | stated: W14 §3; D07 p. 376 |
| `two_pow_pi` | 2^π transcendental | stated: W05c Rem. 2.2; W08 Ex. 5.2; OAI p. 2 |
| `log_pi_exp_pi_mul` | for real t ≠ 0 with e^t algebraic, t, π, e^{πt} algebraically independent | t = log 2 stated: W05c Rem. 2.2, OAI p. 2; general t: not found in the sources read |
| `pi_exp_I_pi_cube` | π, e^{iπ³} algebraically independent | not found in the sources read, nor the transcendence of e^{iπ³} alone (D07 p. 376 and W04 give only "e^{π²} or e^{iπ³}" unconditionally) |
| `exp_sq_div` | l, m algebraically independent with e^l, e^m algebraic ⇒ l, m, e^{l²/m} algebraically independent | transcendence of e^{l²/m}: case of D07 (PQ), W05a Cons. 1.9; the independence of the three: not found in the sources read |
| `diaz_numbers`, `exp_I_log_two_sq_div_pi` | for t as above, e^{it²/π}, e^{π²/t}, e^{(t²+π²)/(πi)} transcendental; e^{i(log 2)²/π} | case of D07 (PQ), W05a Cons. 1.9, W05c Conj. 3.4 |
| `two_by_two_determinant` | the 2 × 2 determinant conjecture, in the form used by `diaz_of_two_by_two_determinant_conjecture` | stated: W05b Conj. 1.6 and the remark after it |
| `strongFourExponentials` | the strong four exponentials conjecture | stated: W05c Conj. 3.2; W04 Conj. 3.4; D07 p. 375; OAI Cor. 1.3 |
| `logAlgTilde_affine` | a step: finitely many elements of ℒ̃ are ℚ̄-affine in algebraically independent logarithms | the same step appears in the proof of OAI Cor. 1.3 |

Diaz's conjecture itself: [`diaz_of_schanuel`](../Diaz/Mirror/diaz_of_schanuel.lean).

## Iterating the exponential

In [`Diaz/SchanuelConsequences.lean`](../Diaz/SchanuelConsequences.lean) and
[`Diaz/ExpDynamics.lean`](../Diaz/ExpDynamics.lean):

| Theorem | Statement (under Schanuel) | In the literature |
|---|---|---|
| `tower_algebraicIndependent`, `e_tower` | for algebraic x ≠ 0, the numbers e^x, e^{e^x}, e^{e^{e^x}}, … are algebraically independent; at x = 1, e, e^e, e^{e^e}, … | stated for every algebraic x ≠ 0: Gel'fond 1934, quoted as a consequence of Schanuel in W04 §3.1 (second (⋆)) and W08 Question 5.4; x = 1 also in CDH Cor. 4 and MS §3 |
| `orbit_trdeg`, `orbit_trdeg_infinite` | for any complex x whose orbit under exp has no ℚ-linear relation, the first n + 1 points have transcendence degree at least n, so the orbit has infinite transcendence degree | x = 1 is the tower above; the general form was not found in the sources read; D'Aquino–Fornasiero–Terzo, [arXiv:1602.02016](https://arxiv.org/abs/1602.02016), use the same orbit notation |
| `Fork.fork_algebraicIndependent` | the tree above an algebraic x ≠ 0 in which each node v has the two children e^v and e^{iv}: all nodes other than the root are algebraically independent | not found in the sources read. Gel'fond's 1934 statement (W04 §3.1) says there is "no nontrivial algebraic relation" between towers e^{β₁e^{β₂…}}; read literally that fails (e^{2v} = (e^v)²), and the tree results say which towers are independent |
| `Fork.forkG_algebraicIndependent` | the same with children e^{c_j v} for algebraic, ℚ-linearly independent c_1, …, c_k (the hypothesis cannot be weakened: c = (1, 2) fails) | not found in the sources read |
| `Cycles.cycles_algebraicIndependent` | the points of any finite union of cycles of exp are algebraically independent, with no hypothesis of linear independence | fixed points: Pellarin, [arXiv:1610.04048](https://arxiv.org/abs/1610.04048), p. 2, from Marker (J. Symbolic Logic 71, 2006); cycles of length ≥ 2: not found in the sources read; D'Aquino–Fornasiero–Terzo, Trans. AMS (2018), do not mention cycles, but their Th. 4.1 with p(x, y) = x − y, and their Cor. 4.8, give under Schanuel a point of period 2, and one of period 3, whose orbit is algebraically independent (our reading of their theorems) |
| `Cycles.fixedPoints_algebraicIndependent` | distinct fixed points of exp are algebraically independent | Pellarin, as above |
| `cycle_algebraicIndependent`, `fixed_point_transcendental` | earlier, weaker forms (with a linear-independence hypothesis) | |

The hypothesis of `orbit_trdeg` cannot be dropped: a solution x of e^x = 2x has the relation e^x − 2x = 0 between its first two points. Nor can "union
of cycles" be weakened to "closed under exp": for a fixed point z, the set {z, z + 2πi, z + 4πi} is
closed under exp and satisfies z − 2(z + 2πi) + (z + 4πi) = 0.

"Not found in the sources read" refers to two sweeps of papers, notes and slides on Schanuel's conjecture and on
exponential fields, the second on 16 December 2026; it is not a claim that nobody has stated these before. On the same day two blind referees, who did not see these
notes, searched again for every item marked "not found" and found none of them stated (reports kept with the
port's research notes). Books
we could not open (Lang 1966, Ribenboim, DALAG, Marker 2006) are among the likeliest places to look.

## Sources

- **W04**: M. Waldschmidt, "Open Diophantine problems", Moscow Math. J. 4 (2004), [arXiv:math/0312440](https://arxiv.org/abs/math/0312440), §3.1.
- **W05a**: M. Waldschmidt, "Variations on the six exponentials theorem", in *Algebra and Number Theory*, Hindustan Book Agency (2005), 337–355.
- **W05b**: M. Waldschmidt, "Further variations on the six exponentials theorem", Hardy-Ramanujan J. 28 (2005), 1–9.
- **W05c**: M. Waldschmidt, "The role of complex conjugation in transcendental number theory", DION 2005.
- **W08**: M. Waldschmidt, Arizona Winter School 2008, lecture notes, Lecture 5.
- **W14**: M. Waldschmidt, "Schanuel's Conjecture: algebraic independence of transcendental numbers", Colloquium De Giorgi (2014).
- **D07**: G. Diaz, "Produits et quotients de combinaisons linéaires de logarithmes de nombres algébriques : conjectures et résultats partiels", J. Théor. Nombres Bordeaux 19 (2007), 373–391.
- **CDH**: C. Cheng, B. Dietel, M. Herblot, J. Huang, H. Krieger, D. Marques, J. Mason, M. Mereb, S. R. Wilson, "Some consequences of Schanuel's conjecture", J. Number Theory 129 (2009), [arXiv:0804.3550](https://arxiv.org/abs/0804.3550).
- **MS**: D. Marques, J. Sondow, [arXiv:1010.6216](https://arxiv.org/abs/1010.6216).
- **OAI**: OpenAI, "Schanuel's conjecture", [openai/math](https://github.com/openai/math/tree/main/preprints/Schanuels-conjecture-December-11-2026), §1.
