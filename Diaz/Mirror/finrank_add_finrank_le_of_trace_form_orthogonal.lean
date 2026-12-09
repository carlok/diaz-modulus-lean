/-
Mirrored from Prove2Me: `DiazModulus.finrank_add_finrank_le_of_trace_form_orthogonal`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.finrank_add_finrank_le_of_trace_form_orthogonal__0056a06e.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- If `ψ₀(IJ) = 0` for a nondegenerate `ψ₀`, then `dim I + dim J ≤ dim A` (Step 6). -/
theorem finrank_add_finrank_le_of_trace_form_orthogonal {k : Type*} [Field k] {A : Type*} [CommRing A] [Algebra k A] [FiniteDimensional k A] (ψ₀ : A →ₗ[k] k)
    (hψ₀ : ∀ x : A, (∀ y : A, ψ₀ (x * y) = 0) → x = 0) (I J : Submodule k A) (hIJ : ∀ x ∈ I, ∀ y ∈ J, ψ₀ (x * y) = 0) :
    Module.finrank k I + Module.finrank k J ≤ Module.finrank k A := by
  let Φ : A →ₗ[k] Module.Dual k A := (LinearMap.mul k A).compr₂ ψ₀
  have hΦ : ∀ x y, Φ x y = ψ₀ (x * y) := fun x y => rfl
  have hinj : Function.Injective Φ := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro x hx
    apply hψ₀ x
    intro y
    rw [← hΦ, LinearMap.mem_ker.mp hx, LinearMap.zero_apply]
  have hle : J.map Φ ≤ I.dualAnnihilator := by
    rintro _ ⟨y, hy, rfl⟩
    rw [Submodule.mem_dualAnnihilator]
    intro x hx
    rw [hΦ, mul_comm]
    exact hIJ x hx y hy
  have h1 : Module.finrank k J = Module.finrank k (J.map Φ) :=
    (Submodule.equivMapOfInjective Φ hinj J).finrank_eq
  have h2 := Submodule.finrank_mono hle
  have h3 := Subspace.finrank_add_finrank_dualAnnihilator_eq I
  omega

end Diaz
