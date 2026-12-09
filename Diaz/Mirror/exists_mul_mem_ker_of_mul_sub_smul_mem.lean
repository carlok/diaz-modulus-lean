/-
Mirrored from Prove2Me: `DiazModulus.exists_mul_mem_ker_of_mul_sub_smul_mem`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.exists_mul_mem_ker_of_mul_sub_smul_mem__6c220df3.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
Names and spellings that changed between the platform's Mathlib revision and the one
pinned here were updated to match, and proof steps that became no-ops there were
dropped; the mathematics is unchanged.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- Lemma K: `I = ker ε` satisfies `I·a ⊆ I` (lying over a maximal ideal of `A`). -/
theorem exists_mul_mem_ker_of_mul_sub_smul_mem {k : Type*} [Field k] {A : Type*} [CommRing A] [Algebra k A] [FiniteDimensional k A] (M : Subalgebra k A) (ε : M →ₐ[k] k) (a : A)
    (hε : ∀ x : M, (x : A) * a - ε x • a ∈ M) :
    ∀ x : M, ε x = 0 → ∃ y : M, (y : A) = x * a ∧ ε y = 0 := by
  intro x hx
  have hy : (x : A) * a ∈ M := by
    have := hε x
    rwa [hx, zero_smul, sub_zero] at this
  refine ⟨⟨_, hy⟩, rfl, ?_⟩
  haveI : Module.Finite M A := Module.Finite.of_restrictScalars_finite k M A
  haveI : Algebra.IsIntegral M A := Algebra.IsIntegral.of_finite M A
  let P : Ideal M := RingHom.ker (ε : M →+* k)
  have hsurj : Function.Surjective (ε : M →+* k) := fun c =>
    ⟨algebraMap k M c, by simp⟩
  haveI hP : P.IsMaximal := RingHom.ker_isMaximal_of_surjective _ hsurj
  have hker : RingHom.ker (algebraMap M A) ≤ P := by
    intro z hz
    rw [RingHom.mem_ker] at hz
    have : z = 0 := Subtype.ext hz
    rw [this]; exact P.zero_mem
  obtain ⟨Q, -, hQ⟩ := Ideal.exists_ideal_over_maximal_of_isIntegral P hker
  have hxQ : (x : A) ∈ Q := by
    have : x ∈ Q.under M := by
      rw [hQ]; exact (RingHom.mem_ker).2 hx
    exact this
  have hxaQ : (x : A) * a ∈ Q := Q.mul_mem_right a hxQ
  have : (⟨_, hy⟩ : M) ∈ Q.under M := hxaQ
  rw [hQ] at this
  exact (RingHom.mem_ker).1 this

end Diaz
