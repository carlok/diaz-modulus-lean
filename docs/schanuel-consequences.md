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

In [`Diaz/SchanuelConsequences.lean`](../Diaz/SchanuelConsequences.lean):

- Gel'fond's conjecture on powers (`gelfond_powers`), logarithms of algebraic numbers (`logarithms`).
- e and π, e^π, π^e, e^e, log π and more: `e_pi`, `e_add_pi`, `e_mul_pi`, `e_exp_e`, `pi_exp_pi_sq`,
  `pi_log_pi`, `e_log_pi_pi`, `five_constants`.
- Statements this library had left open or conditional, now closed under Schanuel: `recip_pi`,
  `sqrt_sq_add_pi_sq`, `sqrt_log_two_sq_add_pi_sq`, `exp_mul_logs`, `two_pow_log_two`, `exp_pi_sq`,
  `pi_exp_I_pi_cube`, `log_pi_exp_pi_mul`, `two_pow_pi`, `diaz_numbers`, `exp_I_log_two_sq_div_pi`.
- The 2 × 2 determinant conjecture in the form used by `diaz_of_two_by_two_determinant_conjecture`
  (`two_by_two_determinant`), and the strong four exponentials conjecture (`strongFourExponentials`).
- Diaz's conjecture itself: [`diaz_of_schanuel`](../Diaz/Mirror/diaz_of_schanuel.lean).

## Iterating the exponential

In [`Diaz/SchanuelConsequences.lean`](../Diaz/SchanuelConsequences.lean) and
[`Diaz/ExpDynamics.lean`](../Diaz/ExpDynamics.lean):

| Theorem | Statement (under Schanuel) | In the literature |
|---|---|---|
| `tower_algebraicIndependent`, `e_tower` | for algebraic x ≠ 0, the numbers e^x, e^{e^x}, e^{e^{e^x}}, … are algebraically independent; at x = 1, e, e^e, e^{e^e}, … | x = 1: Cheng, Dietel, Herblot, Huang, Krieger, Marques, Mason, Mereb and Wilson, [arXiv:0804.3550](https://arxiv.org/abs/0804.3550), Cor. 4; Marques–Sondow, [arXiv:1010.6216](https://arxiv.org/abs/1010.6216) |
| `orbit_trdeg`, `orbit_trdeg_infinite` | for any complex x whose orbit under exp has no ℚ-linear relation, the first n + 1 points have transcendence degree at least n, so the orbit has infinite transcendence degree | the general form was not found in the sources read; D'Aquino–Fornasiero–Terzo, [arXiv:1602.02016](https://arxiv.org/abs/1602.02016), use the same orbit notation |
| `Fork.fork_algebraicIndependent` | the tree above an algebraic x ≠ 0 in which each node v has the two children e^v and e^{iv}: all nodes other than the root are algebraically independent | not seen in the sources read (not searched for separately) |
| `Fork.forkG_algebraicIndependent` | the same with children e^{c_j v} for algebraic, ℚ-linearly independent c_1, …, c_k (the hypothesis cannot be weakened: c = (1, 2) fails) | not seen in the sources read (not searched for separately) |
| `Cycles.cycles_algebraicIndependent` | the points of any finite union of cycles of exp are algebraically independent, with no hypothesis of linear independence | fixed points: Pellarin, [arXiv:1610.04048](https://arxiv.org/abs/1610.04048), p. 2, from Marker (J. Symbolic Logic 71, 2006), Th. 1.6; cycles of length ≥ 2: not found in the sources read |
| `Cycles.fixedPoints_algebraicIndependent` | distinct fixed points of exp are algebraically independent | Pellarin, as above |
| `cycle_algebraicIndependent`, `fixed_point_transcendental` | earlier, weaker forms (with a linear-independence hypothesis) | |

The hypothesis of `orbit_trdeg` cannot be dropped: a solution x of e^x = 2x has the relation e^x − 2x = 0 between its first two points. Nor can "union
of cycles" be weakened to "closed under exp": for a fixed point z, the set {z, z + 2πi, z + 4πi} is
closed under exp and satisfies z − 2(z + 2πi) + (z + 4πi) = 0.

"Not found in the sources read" refers to a sweep of 25 papers, notes and slides on Schanuel's
conjecture and on exponential fields; it is not a claim that nobody has stated these before.
