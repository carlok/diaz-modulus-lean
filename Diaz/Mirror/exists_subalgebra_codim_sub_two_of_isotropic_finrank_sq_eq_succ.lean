/-
Mirrored from Prove2Me: `DiazModulus.exists_subalgebra_codim_sub_two_of_isotropic_finrank_sq_eq_succ`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.exists_subalgebra_codim_sub_two_of_isotropic_finrank_sq_eq_succ__b4a45bba.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Mirror.exists_codim_two_ideal_of_finrank_sq_eq_succ
public import Diaz.Mirror.finrank_add_finrank_le_of_trace_form_orthogonal

public section

namespace Diaz

open Polynomial

/-- Step 6 (algebra): `ρ = 2c`, `dim S = c`, `dim S² = c + 1`, `S³ ≠ S²` force `B = k[S]` of
codimension `c − 2`, and Lemma K's `I` (dim `c − 2`) with `IB ⊆ I`. -/
theorem exists_subalgebra_codim_sub_two_of_isotropic_finrank_sq_eq_succ {k : Type*} [Field k] {A : Type*} [CommRing A] [Algebra k A] [FiniteDimensional k A] (c : ℕ) (ψ₀ : A →ₗ[k] k) (hψ₀ : ∀ x : A, (∀ y : A, ψ₀ (x * y) = 0) → x = 0)
    (S : Submodule k A) (h1 : (1 : A) ∈ S) (hψS : ∀ s ∈ S * S, ψ₀ s = 0)
    (hA : Module.finrank k A = 2 * c) (hS : Module.finrank k S = c)
    (h2 : Module.finrank k ↥(S * S) = c + 1) (h3 : S * S * S ≠ S * S) :
    ∃ B : Subalgebra k A, S ≤ Subalgebra.toSubmodule B ∧
      Module.finrank k A = Module.finrank k B + (c - 2) ∧
      ∃ I : Submodule k A, I ≤ S ∧ Module.finrank k I + 2 = c ∧
        ∀ x ∈ I, ∀ y ∈ B, x * y ∈ I := by
  obtain ⟨I, hIS, hId, hIB, hBd⟩ := exists_codim_two_ideal_of_finrank_sq_eq_succ S h1 (by omega) h3
  set B := Algebra.adjoin k (S : Set A)
  have horth := finrank_add_finrank_le_of_trace_form_orthogonal ψ₀ hψ₀ I (Subalgebra.toSubmodule B) (fun x hx y hy => by
    apply hψS
    have hxy : x * y ∈ S := hIS (hIB x hx y hy)
    simpa using Submodule.mul_mem_mul hxy h1)
  have hBs : Module.finrank k (Subalgebra.toSubmodule B) = Module.finrank k B := rfl
  refine ⟨B, fun x hx => Algebra.subset_adjoin hx, by omega, I, hIS, by omega, hIB⟩

end Diaz
