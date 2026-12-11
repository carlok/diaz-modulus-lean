/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import Challenge.Multipliers

/-!
# Pinned definitions: Diaz's conjecture and strong four exponentials

Verbatim from `Diaz/SFE.lean` (see `Challenge/Qbar.lean` for why the files mirror the library's).
-/

@[expose] public section

open Complex ComplexConjugate

namespace Diaz

/-- Diaz's modulus conjecture. -/
def DiazModulusConjecture : Prop :=
  ∀ u : ℂ, u ≠ 0 → IsAlgebraic ℚ ((‖u‖ : ℝ) : ℂ) → Transcendental ℚ (Complex.exp u)

/-- The strong four exponentials conjecture (Roy 1992; Waldschmidt 2000, Conjecture 11.17). -/
def StrongFourExponentials : Prop :=
  ∀ x₁ x₂ y₁ y₂ : ℂ,
    LinearIndependent (↥Qbar) ![x₁, x₂] → LinearIndependent (↥Qbar) ![y₁, y₂] →
    ¬ (x₁ * y₁ ∈ LogAlgTilde ∧ x₁ * y₂ ∈ LogAlgTilde ∧
       x₂ * y₁ ∈ LogAlgTilde ∧ x₂ * y₂ ∈ LogAlgTilde)

end Diaz
