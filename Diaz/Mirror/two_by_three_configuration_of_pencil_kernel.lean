/-
Mirrored from Prove2Me: `DiazModulus.two_by_three_configuration_of_pencil_kernel`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.two_by_three_configuration_of_pencil_kernel__b13090d2.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- A pencil `(a, b)` of linearly independent polynomials and a space `Z` of dimension `≥ 3` with
`aZ, bZ ⊆ F` give a configuration in `F`. -/
theorem two_by_three_configuration_of_pencil_kernel {k : Type*} [Field k] (F : Submodule k k[X]) (a b : k[X])
    (hab : LinearIndependent k ![a, b]) (Z : Submodule k k[X]) (hZ : 3 ≤ Module.finrank k Z)
    (hZF : ∀ z ∈ Z, a * z ∈ F ∧ b * z ∈ F) :
    ∃ (x : Fin 2 → k[X]) (y : Fin 3 → k[X]), LinearIndependent k x ∧ LinearIndependent k y ∧ ∀ i j, x i * y j ∈ F := by
  have : Module.Finite k Z := Module.finite_of_finrank_pos (by omega)
  let B := Module.finBasis k Z
  refine ⟨![a, b], fun j => ((B (Fin.castLE hZ j) : Z) : k[X]), hab, ?_, ?_⟩
  · have h1 : LinearIndependent k (fun j : Fin 3 => B (Fin.castLE hZ j)) :=
      B.linearIndependent.comp _ (Fin.castLE_injective hZ)
    exact h1.map' Z.subtype (Submodule.ker_subtype Z)
  · intro i j
    have hz := hZF _ (B (Fin.castLE hZ j)).2
    fin_cases i
    · simpa using hz.1
    · simpa using hz.2

end Diaz
