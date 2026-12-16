[← README](../README.md)

# After four exponentials

Diaz's conjecture now has two proofs in Lean, both resting on OpenAI's work in
[openai/math](https://github.com/openai/math) (commit `0a7d702`):

| | Route | This library's step | Built on |
|---|---|---|---|
| 13 December 2026 | Schanuel's conjecture | `Diaz.diaz_of_schanuel` | Lean v4.34.1, OpenAI's files unchanged ([After Schanuel](after-schanuel.md)) |
| 15 December 2026 | strong four exponentials | `Diaz.diaz_of_sfe` | Lean v4.36.0, a port of the 4,806 modules this route needs |

The second route is shorter: it uses about 4,800 of OpenAI's modules instead of about 6,000, and the statement it
needs, strong four exponentials, is a consequence of Schanuel's conjecture rather than all of it. Both end with the axioms `propext`,
`Classical.choice` and `Quot.sound`.

## What was checked, on 15 December 2026

- **Port.** The modules that OpenAI's `MixedTate.FourExponentials.assembled` imports were ported from Lean v4.34.1 to
  v4.36.0, this library's version. 441 files needed changes, each marked "Modified by Claude (Anthropic)". OpenAI's
  statement files at the top of the chain are unchanged. Lower down, some statements changed spelling only, because
  Mathlib made `End` and `Aut` structures (`f` → `f.asHom`) and renamed a few notions. The list is in
  [PATCHES.md](https://github.com/carlok/openai-math-v436-four-exp/blob/main/PATCHES.md).
- **Build.** All 4,806 modules build with return code 0. `Deep/Absolute/PPOmegaAction` needs about 167 GB of memory.
- **Join.** `OAIDiazBridge/Unconditional.lean` turns OpenAI's statement into this library's
  `Diaz.StrongFourExponentials` and applies `Diaz.diaz_of_sfe`:

  ```lean
  theorem OAIDiazBridge.diazModulusConjecture : Diaz.DiazModulusConjecture
  ```

  `#print axioms` gives `[propext, Classical.choice, Quot.sound]`.
- **Second kernels.** The whole environment (952,366 declarations: Mathlib, this library and OpenAI's modules) was
  exported with `lean4export` and replayed. con-leche `--verified`, the checker with a Lean proof that it does not
  accept `False`, accepts all of it, and so does con-ron. Two
  more checkers gave no verdict, for lack of resources rather than a rejection: lean4lean stops at its recursion limit
  on one large arithmetic proof of OpenAI's (`EngineScales.assemblyStep`), and Lean's `--paranoid` replay ran out of
  memory on a 256 GB machine.

  One proof line needed a change for the con-leche and con-ron binaries shipped with Lean v4.36.0: they type a
  `have` by its value, and reject a proof that Lean accepts
  ([leanprover/con-leche#25](https://github.com/leanprover/con-leche/issues/25)). con-leche master (`61dd3ab`) accepts
  it. Writing
  `(comm p _).trans rfl` instead of `comm p _` in `IsSlice.homeo` fixes it.

On 16 December the rest of OpenAI's tree, all 5,984 modules, followed on v4.36, and the 45 theorems of
[If Schanuel's conjecture holds](schanuel-consequences.md) lost their hypothesis; see [After Schanuel](after-schanuel.md).

As with Schanuel, this is a check of the Lean proof, not a review of OpenAI's mathematics.

The port, the join and the checks were run by Claude agents (Anthropic), through Claude Code, for Carlo Perassi. How
the work was organised is in [lab-output-engineering](https://github.com/carlok/lab-output-engineering).
