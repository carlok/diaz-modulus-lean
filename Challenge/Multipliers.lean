/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import Challenge.Qbar

/-!
# Pinned definitions: `ℒ`, `ℒ̃`, candidates, strong six exponentials

Verbatim from `Diaz/Multipliers.lean`, in the library's order (see `Challenge/Qbar.lean` for why
the files mirror the library's).
-/

@[expose] public section

open Complex ComplexConjugate

namespace Diaz

/-- `ℒ`, the logarithms of algebraic numbers. -/
def LogAlg : Set ℂ := {u : ℂ | IsAlgebraic ℚ (Complex.exp u)}

/-- `ℒ̃`, the `Q̄`-subspace of `ℂ` spanned by `1` together with `ℒ`. -/
noncomputable def LogAlgTilde : Submodule Qbar ℂ :=
  Submodule.span Qbar (insert 1 LogAlg)

/-- A candidate: a hypothetical counterexample to Diaz's modulus conjecture. -/
def IsCandidate (u : ℂ) : Prop :=
  u ≠ 0 ∧ IsAlgebraic ℚ ((‖u‖ : ℝ) : ℂ) ∧ IsAlgebraic ℚ (Complex.exp u)

/-- Roy's strong six exponentials theorem, as a proposition. -/
def StrongSixExponentials : Prop :=
  ∀ (x : Fin 2 → ℂ) (y : Fin 3 → ℂ),
    LinearIndependent (↥Qbar) x → LinearIndependent (↥Qbar) y →
    ¬ (∀ i j, x i * y j ∈ LogAlgTilde)

end Diaz
