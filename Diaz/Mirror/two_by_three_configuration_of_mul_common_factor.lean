/-
Mirrored from Prove2Me: `DiazModulus.two_by_three_configuration_of_mul_common_factor`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.two_by_three_configuration_of_mul_common_factor__cbb40679.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- A configuration in `F'` gives one in `g · F'` (`g ≠ 0`). -/
theorem two_by_three_configuration_of_mul_common_factor {k : Type*} [Field k] (g : k[X]) (hg : g ≠ 0) (F F' : Submodule k k[X])
    (hF : ∀ f : k[X], f ∈ F ↔ ∃ f' ∈ F', f = g * f')
    (hF' : ∃ (x : Fin 2 → k[X]) (y : Fin 3 → k[X]), LinearIndependent k x ∧ LinearIndependent k y ∧ ∀ i j, x i * y j ∈ F') :
    ∃ (x : Fin 2 → k[X]) (y : Fin 3 → k[X]), LinearIndependent k x ∧ LinearIndependent k y ∧ ∀ i j, x i * y j ∈ F := by
  obtain ⟨x, y, hx, hy, hxy⟩ := hF'
  have hinj : Function.Injective (LinearMap.mulLeft k g) := fun p q h => by
    simpa [LinearMap.mulLeft_apply, hg] using h
  refine ⟨fun i => g * x i, y, ?_, hy, ?_⟩
  · exact hx.map' (LinearMap.mulLeft k g) (LinearMap.ker_eq_bot.mpr hinj)
  · intro i j
    rw [hF]
    exact ⟨x i * y j, hxy i j, by ring⟩

end Diaz
