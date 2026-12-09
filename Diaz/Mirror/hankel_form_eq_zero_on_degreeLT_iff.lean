/-
Mirrored from Prove2Me: `DiazModulus.hankel_form_eq_zero_on_degreeLT_iff`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.hankel_form_eq_zero_on_degreeLT_iff__726d91db.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

theorem hankel_form_eq_zero_on_degreeLT_iff_aux_mul_mem {k : Type*} [Field k] {a b : ℕ} {f g : k[X]}
    (hf : f ∈ degreeLT k (a + 1)) (hg : g ∈ degreeLT k (b + 1)) :
    f * g ∈ degreeLT k (a + b + 1) := by
  rw [degreeLT_succ_eq_degreeLE, mem_degreeLE] at *
  calc (f * g).degree ≤ f.degree + g.degree := degree_mul_le _ _
    _ ≤ (a : WithBot ℕ) + (b : WithBot ℕ) := add_le_add hf hg
    _ = ((a + b : ℕ) : WithBot ℕ) := by push_cast; rfl

theorem hankel_form_eq_zero_on_degreeLT_iff_aux_X_pow_mem {k : Type*} [Field k] {i n : ℕ} (h : i < n) :
    (X ^ i : k[X]) ∈ degreeLT k n :=
  mem_degreeLT.2 <| (degree_X_pow_le i).trans_lt <| WithBot.coe_lt_coe.2 h

/-- The Hankel form of `ψ` vanishes on `P_m × P_m` iff `ψ` vanishes on `P_{2m}`. -/
theorem hankel_form_eq_zero_on_degreeLT_iff {k : Type*} [Field k] (ψ : k[X] →ₗ[k] k) (m : ℕ) :
    (∀ f ∈ degreeLT k (m + 1), ∀ g ∈ degreeLT k (m + 1), ψ (f * g) = 0) ↔
      ∀ h ∈ degreeLT k (2 * m + 1), ψ h = 0 := by
  constructor
  · intro H h hh
    classical
    have hle : degreeLT k (2 * m + 1) ≤ LinearMap.ker ψ := by
      rw [degreeLT_eq_span_X_pow, Submodule.span_le, Finset.coe_image, Set.image_subset_iff]
      intro i hi
      simp only [Finset.coe_range, Set.mem_Iio] at hi
      simp only [Set.mem_preimage, SetLike.mem_coe, LinearMap.mem_ker]
      have : (X ^ i : k[X]) = X ^ (min i m) * X ^ (i - min i m) := by
        rw [← pow_add]; congr 1; omega
      rw [this]
      exact H _ (hankel_form_eq_zero_on_degreeLT_iff_aux_X_pow_mem (by omega))
        _ (hankel_form_eq_zero_on_degreeLT_iff_aux_X_pow_mem (by omega))
    exact hle hh
  · intro H f hf g hg
    apply H
    have := hankel_form_eq_zero_on_degreeLT_iff_aux_mul_mem hf hg
    rwa [show m + m = 2 * m by ring] at this

end Diaz
