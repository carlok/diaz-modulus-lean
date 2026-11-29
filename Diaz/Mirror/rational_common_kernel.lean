/-
Mirrored from Prove2Me: `DiazModulus.rational_common_kernel`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.rational_common_kernel__b2ae4ed8.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
Names and spellings that changed between the platform's Mathlib revision and the one
pinned here were updated to match, and proof steps that became no-ops there were
dropped; the mathematics is unchanged.
-/
module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.roy_rational_adapted_basis

public section

namespace Diaz

open Complex ComplexConjugate

/-! # A rational subspace is the common kernel of algebraic linear forms

Let `T ⊂ ℂᵈ` be spanned by its algebraic vectors and put `r = dim T`. The adapted-basis theorem for rational
subspaces gives a linear automorphism `g` of `ℂᵈ` that maps algebraic vectors to algebraic vectors and such that
`v ∈ T` exactly when the coordinates `(g v)ᵢ` vanish for every `i ≥ r`. Let `M` be the matrix of `g` in the
standard basis: its `j`-th column is `g(eⱼ)`, an algebraic vector, so every entry of `M` is algebraic, and
`(g v)ᵢ = Mᵢ · v` for every `v`. Take `ψᵢ = 0` for `i < r` and `ψᵢ = Mᵢ`, the `i`-th row of `M`, for `i ≥ r`.
These `d` forms have algebraic coefficients, `ψᵢ · v = 0` holds trivially for `i < r` and says `(g v)ᵢ = 0` for
`i ≥ r`, so `v ∈ T` exactly when every `ψᵢ` vanishes at `v`. -/

namespace RC10_RatKer
/-- The standard basis vector `eⱼ` has algebraic entries. -/
theorem rc10_ratker_single_alg {d : ℕ} (j : Fin d) :
    ∀ i, (Pi.single j (1 : ℂ) : Fin d → ℂ) i ∈ Qbar := by
  intro i
  rw [Pi.single_apply]
  split_ifs
  · exact Qbar.one_mem
  · exact Qbar.zero_mem

end RC10_RatKer

open RC10_RatKer in
theorem rational_common_kernel {d : ℕ} (T : Submodule ℂ (Fin d → ℂ))
    (hT : Submodule.span ℂ {v : Fin d → ℂ | v ∈ T ∧ ∀ i, v i ∈ Qbar} = T) :
    ∃ ψ : Fin d → Fin d → ℂ, (∀ i j, ψ i j ∈ Qbar) ∧
      ∀ v : Fin d → ℂ, v ∈ T ↔ ∀ i, ψ i ⬝ᵥ v = 0 := by
  obtain ⟨g, hgQ, -, hgT⟩ := roy_rational_adapted_basis T hT
  set r := Module.finrank ℂ ↥T
  have hMv : ∀ v : Fin d → ℂ, ∀ i, (fun j => g (Pi.single j 1) i) ⬝ᵥ v = g v i := by
    intro v i
    have := congrFun (LinearMap.toMatrix'_mulVec (g : (Fin d → ℂ) →ₗ[ℂ] (Fin d → ℂ)) v) i
    simpa [Matrix.mulVec] using this
  refine ⟨fun i => if r ≤ i.val then (fun j => g (Pi.single j 1) i) else 0, ?_, ?_⟩
  · intro i j
    dsimp only
    split_ifs
    · exact (hgQ _ (rc10_ratker_single_alg j)).1 i
    · exact Qbar.zero_mem
  · intro v
    rw [hgT v]
    refine forall_congr' fun i => ?_
    by_cases hi : r ≤ i.val
    · simp only [hi, ite_true, hMv, forall_const]
    · simp only [hi, ite_false, zero_dotProduct, IsEmpty.forall_iff]

end Diaz
