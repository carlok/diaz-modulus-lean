/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib

/-!
# Pinned definitions: `Q̄`

Verbatim from `Diaz/Instantiation.lean`. One Challenge file per library file, because
`lake comparator` compares these definitions with the library's in full, values included, and Lean
names the auxiliary proofs inside a definition after the first definition of the same file that
needed them (a `Challenge.lean` with every definition in one file names one of them
`Diaz.LogAlgTilde._proof_1` where the library has `Diaz.StrongFourExponentials._proof_1`).
-/

@[expose] public section

open ComplexConjugate

namespace Diaz

/-- The algebraic numbers, as a subfield of `ℂ`. -/
noncomputable def Qbar : Subfield ℂ := (algebraicClosure ℚ ℂ).toSubfield

noncomputable instance QbarIsAlgebraic : Algebra.IsAlgebraic ℚ (↥Qbar) :=
  algebraicClosure.isAlgebraic ℚ ℂ

end Diaz
