/-
Mirrored from Prove2Me: `DiazModulus.exp_I_transcendental`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.exp_I_transcendental__d191bb3f.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
Names and spellings that changed between the platform's Mathlib revision and the one
pinned here were updated to match, and proof steps that became no-ops there were
dropped; the mathematics is unchanged.
-/
module

public import Mathlib
public import Diaz.HermiteLindemann

public section

namespace Diaz

open Complex ComplexConjugate

private theorem I_alg : IsAlgebraic ℚ Complex.I := by
  refine ⟨Polynomial.X ^ 2 + 1, ?_, ?_⟩
  · intro h
    have := congrArg (AddMonoidAlgebra.coeff · 0) h
    simp at this
  · simp [Polynomial.aeval_def, Complex.I_sq]

theorem exp_I_transcendental : Transcendental ℚ (Complex.exp Complex.I) :=
  hermite_lindemann_holds Complex.I Complex.I_ne_zero I_alg

end Diaz
