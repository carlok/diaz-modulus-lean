[← README](../README.md)

# After Schanuel

On 12 December 2026 OpenAI published a paper and a Lean proof of
[Schanuel's conjecture](https://github.com/openai/math/tree/main/preprints/Schanuels-conjecture-December-11-2026):
if z₁, …, zₙ are complex numbers linearly independent over ℚ, the field ℚ(z₁, …, zₙ, e^{z₁}, …, e^{zₙ}) has
transcendence degree at least n. The proof is theirs. This page records what we checked and what follows.

## What was checked, on 13 December 2026

- **Source.** Commit `0a7d702` of `openai/math`, Lean 4.34.1, Mathlib `d13f23b`. The 5,984 Lean files behind
  `OAI.NumberTheory.Transcendence.schanuel` (1.41 million lines) are byte for byte those of the commit (git blob hashes,
  0 differences). Mathlib and its dependencies are pinned to the same commits as OpenAI's `lake-manifest.json`.
- **Build.** `lake build OAI.NumberTheory.Transcendence.Schanuel` ends with return code 0: 0 errors, 0 `sorry`.
  - 5,922 modules were built on a laptop, in a container with no network access.
  - The last 62 were built on rented 32-vCPU servers.
  - One module, `Deep/Absolute/PPOmegaAction` (105 lines), needs about 177 GB of memory.
- **Join.** A short file of ours ([`after-schanuel-join.lean.txt`](after-schanuel-join.lean.txt)) imports their
  theorem and our proof `diaz_of_schanuel`, and states Diaz's conjecture in Mathlib's terms only:

  ```lean
  theorem diaz_conjecture (u : ℂ) (hu : u ≠ 0) (h : IsAlgebraic ℚ ((‖u‖ : ℝ) : ℂ)) :
      Transcendental ℚ (Complex.exp u)
  ```

  It compiles, and `#print axioms` gives exactly `[propext, Classical.choice, Quot.sound]` for both
  `OAI.NumberTheory.Transcendence.schanuel` and `diaz_conjecture`.
- **Hygiene.** None of the 5,984 files contains `axiom`, `sorryAx`, `native_decide`, `implemented_by`, `extern` or
  `debug.skipKernelTC`.
- **Their statement.** The theorem OpenAI proves is

  ```lean
  OAI.NumberTheory.Transcendence.schanuel : ∀ (n : ℕ) (z : Fin n → ℂ), LinearIndependent ℚ z →
    ↑n ≤ Algebra.trdeg ℚ ↥(IntermediateField.adjoin ℚ (Set.range z ∪ Set.range (Complex.exp ∘ z)))
  ```

  which is Schanuel's conjecture in Mathlib's terms, the same statement as our `Diaz.SchanuelConjecture`.

So, in Lean, **Diaz's conjecture is a theorem**: if u ≠ 0 and |u| is algebraic, then e^u is transcendental. Lean has
checked that it follows from Lean's standard axioms. That is not a review of OpenAI's paper. As of this writing we know
of no published review by mathematicians.

The scripts, full logs, memory curves and hashes are public in
[openai-schanuel-build-check](https://github.com/carlok/openai-schanuel-build-check). The build was run by Claude agents (Anthropic), through Claude Code, for Carlo Perassi.

## What follows

Every result below is in [`Diaz/SchanuelConsequences.lean`](../Diaz/SchanuelConsequences.lean) or
[`Diaz/ExpDynamics.lean`](../Diaz/ExpDynamics.lean), with Schanuel's conjecture as an explicit hypothesis. With
OpenAI's theorem that hypothesis is discharged, and since 16 December 2026 the discharge is itself a Lean file:
[`SchanuelUnconditional.lean`](https://github.com/carlok/openai-math-v436-four-exp/blob/main/OAIDiazBridge/SchanuelUnconditional.lean) states all 45 without the hypothesis and proves them from OpenAI's
`schanuel`, ported with the rest of their tree to Lean v4.36. Every one prints the three standard axioms. The full list, with the literature found for each item, is on
[If Schanuel's conjecture holds](schanuel-consequences.md). In the third column, "paper" and "Lean" say where
OpenAI states the result; a dash means we did not find it in their twelve papers or their Lean statements.

| Result | Here | OpenAI |
|---|---|---|
| Diaz's conjecture (2004): e^u is transcendental when u ≠ 0 has algebraic modulus | `Diaz.diaz_of_schanuel` | — |
| Gel'fond's conjecture on powers: log α, α^β, …, α^{β^{d−1}} are algebraically independent (deg β = d) | `gelfond_powers` | — |
| π and e^{π²} are algebraically independent | `pi_exp_pi_sq` | — |
| e and e^e are algebraically independent | `e_exp_e` | paper; Lean for e^e transcendental |
| e, log π, π, e^π, π^e are algebraically independent | `five_constants` | paper |
| e and π are algebraically independent; e + π and eπ are transcendental | `e_pi`, `e_add_pi`, `e_mul_pi` | Lean |
| ℚ-independent logarithms of algebraic numbers are algebraically independent | `logarithms` | Lean |
| the four exponentials conjecture and its strong form | `Diaz.diaz_of_sfe` uses the strong form | Lean |
| the tower e, e^e, e^{e^e}, … is algebraically independent | `e_tower` | — (in print: arXiv:0804.3550, Cor. 4) |
| finite unions of cycles of exp are algebraically independent | `Cycles.cycles_algebraicIndependent` | — |

## What doesn't follow

Schanuel's conjecture says nothing known about Euler's constant γ. Zilber's conjecture on the complex exponential field
needs a further property, exponential-algebraic closedness, besides Schanuel's.

## What this changes here

A *candidate* in this library is a counterexample to Diaz's conjecture. None exists now, so the theorems about
candidates remain true and are about an empty set. They still record which methods cannot work, and why. The
classical theorems (Baker, six exponentials, Roy's rank bound, Waldschmidt 1973) keep their own proofs, which do not
use Schanuel's conjecture.

## To Michel Waldschmidt

Much of this library is a reading of Michel Waldschmidt's work. The criterion and the zero count of 1971, the solution
of Schneider's eighth problem in 1973, found independently by W. Dale Brownawell, and *Diophantine Approximation on
Linear Algebraic Groups* (2000) gave us our statements, our proofs, and the map of what was still open. The conjectures
on this page reached us through those pages, stated carefully enough to be put into Lean word by word.

The questions were kept alive by people who proved what could be proved and said plainly what could not. We take leave
of this problem with their books open. Thank you.
