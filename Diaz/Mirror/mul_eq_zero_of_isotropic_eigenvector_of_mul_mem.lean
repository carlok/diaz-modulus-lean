/-
Mirrored from Prove2Me: `DiazModulus.mul_eq_zero_of_isotropic_eigenvector_of_mul_mem`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.mul_eq_zero_of_isotropic_eigenvector_of_mul_mem__45d049d6.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- Step 7, first fact: `ιπ₀ = 0`. -/
theorem mul_eq_zero_of_isotropic_eigenvector_of_mul_mem {k : Type*} [Field k] {A : Type*} [CommRing A] [Algebra k A] [FiniteDimensional k A] (ψ₀ : A →ₗ[k] k) (hψ₀ : ∀ x : A, (∀ y : A, ψ₀ (x * y) = 0) → x = 0)
    (B : Subalgebra k A) (ι π : A) (hι0 : ψ₀ ι = 0) (hιB : ∀ y ∈ B, ∃ c : k, ι * y = c • ι)
    (hπ : ∀ y : A, π * y ∈ B) :
    ι * π = 0 := by
  apply hψ₀
  intro y
  obtain ⟨c, hc⟩ := hιB (π * y) (hπ y)
  rw [mul_assoc, hc, map_smul, hι0, smul_zero]

end Diaz
