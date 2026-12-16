# Transcendence theory in Lean 4

> **13 December 2026: Diaz's conjecture is now a theorem in Lean, through OpenAI's proof of Schanuel's conjecture.**
> OpenAI published a Lean proof of [Schanuel's conjecture](https://github.com/openai/math/tree/main/preprints/Schanuels-conjecture-December-11-2026)
> on 12 December. We compiled all 5,984 of its files from their commit, and with our `diaz_of_schanuel` Lean derives
> Diaz's conjecture from it using only the three standard axioms. Mathematicians have not yet reviewed it, as far as
> we know. See [After Schanuel](docs/after-schanuel.md), and the build logs in
> [openai-schanuel-build-check](https://github.com/carlok/openai-schanuel-build-check).
>
> **15 December 2026: a second proof, without Schanuel.** OpenAI's proof also contains the strong four exponentials
> theorem. Ported to Lean v4.36, its 4,806 modules plug into our `diaz_of_sfe`, and Diaz's conjecture follows with the
> same three axioms. See [After four exponentials](docs/after-four-exponentials.md) and
> [openai-math-v436-four-exp](https://github.com/carlok/openai-math-v436-four-exp).
>
> **16 December 2026: the Schanuel consequences, without the hypothesis.** The rest of OpenAI's tree, all 5,984
> modules, now builds on v4.36 too. The 45 theorems here that assumed Schanuel's conjecture (e and π algebraically
> independent, e + π transcendental, and the rest) are proved from OpenAI's `schanuel` in
> [`SchanuelUnconditional.lean`](https://github.com/carlok/openai-math-v436-four-exp/blob/main/OAIDiazBridge/SchanuelUnconditional.lean), with the same three axioms.

This library proves classical theorems of transcendental number theory in Lean 4 with Mathlib, and
applies them to one problem, open until December 2026: Diaz's conjecture that a non-zero logarithm of an
algebraic number never has algebraic modulus.

It began as a study of that conjecture. Most of it is now the theory itself: the auxiliary-function
method of Gel'fond and Schneider, Siegel's lemma and Liouville's inequality, a Schwarz lemma for Cartesian products, zero counts for
exponential polynomials, and the theorems they prove. All 790 results build in CI and depend only on Lean's three
standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

The proofs are engineered as well as checked: cut into small results that later proofs import, with
shared tools stated for general use, and with the size of every proof kept down. See [Proof engineering](docs/proof-engineering.md).

No new transcendence theorem is claimed. The library does have results of its own:
[chapter 15 of the blueprint](https://carlok.github.io/diaz-modulus-lean/chap-15-not-found-in-the-sources.html)
lists those not found in the sources read. All but one are routine; the exception is Theorem D of
the December solo rounds (blueprint chapter 14, proved in Lean on 9 December 2026), on spaces of
polynomials whose square is small, equivalently on rational curves that lie on many quadrics
(chapter 14 places it in Castelnuovo theory). Not found is not a claim that they are new. The classical results are attributed below, and so are the Lean proofs written by others. The results about Diaz's conjecture are mostly negative: they show which methods
cannot settle it.

## Contents

The documentation is in [`docs/`](docs/); it was split from this README on 18 November 2026, unchanged.

- [The classical theorems](docs/classical-theorems.md): the table of classical results, with their sources and Lean names.
- [Proof engineering](docs/proof-engineering.md): the size rule, imports, shared tools, and the size waves.
- [Diaz's conjecture](docs/diaz-conjecture.md): the conjecture and the observation this library started from.
- [Dependency graph](docs/dependency-graph.md): generated from the sources.
- [What is proved](docs/what-is-proved.md), [what is assumed](docs/what-is-assumed.md) and [what is *not* proved](docs/what-is-not-proved.md).
- Results, round by round:
  - [classical developments](docs/results-classical.md): four exponentials in transcendence degree one, Waldschmidt 1973, Baker, Roy's theorem, five exponentials;
  - [Roy's rank bounds and DALAG §11–12](docs/results-roy-rank.md): *Variations*, *Further variations*, the linear algebra of DALAG §12.1, Fischler 2001;
  - [results on Diaz's conjecture](docs/results-diaz.md): configurations, hulls, barriers and dichotomies, and Theorem D of the solo rounds on spaces of polynomials with a small square.
- [After Schanuel](docs/after-schanuel.md): what we checked of OpenAI's proof, and what it settles here.
- [After four exponentials](docs/after-four-exponentials.md): the second proof of Diaz's conjecture, through OpenAI's four exponentials theorem ported to v4.36.
- [If Schanuel's conjecture holds](docs/schanuel-consequences.md): short Lean proofs, each with the conjecture as an explicit hypothesis, that Gel'fond's conjecture on powers holds (log α, α^β, α^(β²), …), that π and e^(π²) are algebraically independent, that e, π, log π, e^π, π^e are too, that e, e^e, e^(e^e), … are, that every finite union of cycles of the exponential map is, and more. Diaz's conjecture itself is [`diaz_of_schanuel`](Diaz/Mirror/diaz_of_schanuel.lean). OpenAI published a [proof of Schanuel's conjecture](https://github.com/openai/math/tree/main/preprints/Schanuels-conjecture-December-11-2026) on 12 December 2026; we are compiling its Lean version and don't rely on it here.
- [The companion note](docs/companion-note.md) and [the backup of the Prove2Me nodes](docs/prove2me-backup.md).
- [Design notes](docs/design-notes.md): why this model, and how it is realised in `ℂ`.
- [Method](docs/method.md): who wrote what, and what Lean does and does not check.

## Build

```bash
lake exe cache get && lake build Diaz
```

Lean 4.36.0, Mathlib v4.36.0.

## Where everything is

- `docs/` — the documentation, linked from "Contents" above.
- `Diaz/` — the Lean library. Everything here builds in CI.
- `archive/prove2me/` — every accepted Prove2Me proof for this mission, verbatim, not built, stored as `.lean.txt`.
- `archive/local/` — proofs written for the mission and never published on the platform, not built, stored as `.lean.txt`.
- `MIRROR_CHECKLIST.md` — which Prove2Me results are already in `Diaz/`. The goal is all of them, and it is met: the count is at the top of this README. It includes the four `Schanuel.*` results
  proved for the mission (six exponentials, Hermite–Lindemann, Lindemann–Weierstrass,
  Gelfond–Schneider) and `e_pi_transcendence`, another contributor's node closed with
  Gelfond–Schneider.
- `scripts/refresh_prove2me_archive.py` — refreshes the archive and regenerates the checklist.
- `tex/` — the companion notes. The note selects from the library; the library does not select.

## Palomar

The [Palomar registry](https://palomar-registry.org/) requires every `.lean`
file of a submitted repository to use the Lean module system. This library is
a module library: every `.lean` file starts with `module`, and the verbatim
platform submissions under `archive/` are stored as `.lean.txt`.
`scripts/check-lean-sources.py` checks the rule in CI.

The three registered entries stay in their extract repositories:

- **The six exponentials theorem** (Lang 1966, Ramachandra 1968):
  [carlok/six-exponentials-lean](https://github.com/carlok/six-exponentials-lean),
  the import closure of `Diaz.six_exponentials` (eleven modules), ported to the
  module system with no proof changes. Registered on 22 November 2026 as
  [PALOMAR-2026-11-22-000020](https://palomar-registry.org/entry?id=PALOMAR-2026-11-22-000020&version=1)
  (version 1, at commit `b42d65b`).
- **The four exponentials theorem in transcendence degree one** (Waldschmidt
  1973, Brownawell 1974):
  [carlok/four-exponentials-trdeg-one-lean](https://github.com/carlok/four-exponentials-trdeg-one-lean),
  the import closure of `Diaz.four_exponentials_trdeg_one` (55 modules), ported
  to the module system with no proof changes. Registered on 28 November 2026 as
  [PALOMAR-2026-11-28-000054](https://palomar-registry.org/entry?id=PALOMAR-2026-11-28-000054&version=1)
  (version 1, at commit `0c87279`).
- **Baker's theorem on linear forms in logarithms** (Baker 1966–67), qualitative,
  with a constant term:
  [carlok/baker-linear-forms-lean](https://github.com/carlok/baker-linear-forms-lean),
  the import closure of `Transcendence.baker_linear_forms_in_logarithms` at
  commit `ab0da60` (35 modules), copied with renamed import paths and namespaces
  and no proof changes. Registered on 4 December 2026 as
  [PALOMAR-2026-12-04-000041](https://palomar-registry.org/entry?id=PALOMAR-2026-12-04-000041&version=1)
  (version 1, at commit `8b89043`).

An earlier submission surface in this repository (`Challenge.lean`,
`Solution.lean`, `comparator.json`, `formalization.yaml`) predated the
module-system rule and was never submitted; it was removed with the module
conversion and remains in the git history. The `Challenge.lean`, `Challenge/`,
`Solution.lean` and `comparator.json` now at the root are not a submission: they
pin the statements of the headline theorems, and CI judges the library against
them with the toolchain's `lake comparator`.

Submissions to Palomar go to <https://submit.palomar-registry.org/> and are made
by a responsible author or maintainer.
