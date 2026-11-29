/-
Mirrored from Prove2Me: `DiazModulus.generic_conj_pair_four_exp_barrier`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.generic_conj_pair_four_exp_barrier__faa2711e.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.generic_conj_pair_no_quadratic_relation
public import Diaz.Mirror.four_exp_barrier_of_no_quadratic_relation

public section

namespace Diaz

open Complex ComplexConjugate

/- The entries of `M` are rational linear forms in `u, ū, πi`, and these satisfy no rational
quadratic relation (`generic_conj_pair_no_quadratic_relation`), so
`four_exp_barrier_of_no_quadratic_relation` applies. -/
theorem generic_conj_pair_four_exp_barrier (u : ℂ) (hu : u ≠ 0)
    (hρ : IsAlgebraic ℚ (u * conj u))
    (hgen : AlgebraicIndependent (↥Qbar) ![u, ((Real.pi : ℝ) : ℂ) * Complex.I])
    (A : Fin 2 → Fin 2 → Fin 3 → ℚ) (M : Fin 2 → Fin 2 → ℂ)
    (hM : ∀ i j, M i j = ∑ k, (A i j k : ℂ) * ![u, conj u, ((Real.pi : ℝ) : ℂ) * Complex.I] k)
    (hdet : M 0 0 * M 1 1 = M 0 1 * M 1 0) :
    (∃ p q : ℚ, ¬(p = 0 ∧ q = 0) ∧ ∀ j, (p : ℂ) * M 0 j + (q : ℂ) * M 1 j = 0) ∨
      (∃ p q : ℚ, ¬(p = 0 ∧ q = 0) ∧ ∀ i, (p : ℂ) * M i 0 + (q : ℂ) * M i 1 = 0) := by
  exact four_exp_barrier_of_no_quadratic_relation _
    (fun F hF => generic_conj_pair_no_quadratic_relation u hu hρ hgen F hF) A M hM hdet

end Diaz
