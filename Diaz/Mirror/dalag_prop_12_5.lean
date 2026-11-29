/-
Mirrored from Prove2Me: `DiazModulus.dalag_prop_12_5`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.dalag_prop_12_5__4fe34abe.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.dalag_prop_12_5_card

public section

namespace Diaz

open Complex ComplexConjugate

/-! # DALAG Proposition 12.5

Let `T` be a space of linear maps `U → V` over an infinite field `k`, `U` finite-dimensional, let `θ ∈ T` have the
largest rank in `T`, and let `ξ ∈ T`. Then `ξ` maps the kernel of `θ` into the image of `θ`.

This is the case of the form of the proposition that asks only for more than `rank θ` elements in `k`: the rank of
`θ` is a natural number, and an infinite field has more elements than any natural number. -/

namespace RC11_P12_5
/-- An infinite type has more elements than any natural number. -/
theorem natCast_lt_mk (k : Type*) [Infinite k] (n : ℕ) : (n : Cardinal) < Cardinal.mk k :=
  Cardinal.natCast_lt_aleph0.trans_le (Cardinal.aleph0_le_mk k)

end RC11_P12_5

open RC11_P12_5 in
theorem dalag_prop_12_5 {k U V : Type*} [Field k] [Infinite k] [AddCommGroup U] [Module k U]
    [FiniteDimensional k U] [AddCommGroup V] [Module k V] (T : Submodule k (U →ₗ[k] V))
    (θ : U →ₗ[k] V) (hθ : θ ∈ T)
    (hmax : ∀ φ ∈ T, Module.finrank k (LinearMap.range φ) ≤ Module.finrank k (LinearMap.range θ))
    (ξ : U →ₗ[k] V) (hξ : ξ ∈ T) :
    (LinearMap.ker θ).map ξ ≤ LinearMap.range θ := by
  exact dalag_prop_12_5_card T θ hθ hmax (RC11_P12_5.natCast_lt_mk k _) ξ hξ

end Diaz
