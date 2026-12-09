/-
Mirrored from Prove2Me: `DiazModulus.finrank_ker_mul_adjoinRoot_mk_le_natDegree`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.finrank_ker_mul_adjoinRoot_mk_le_natDegree__8108dc45.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Mirror.finrank_adjoinRoot_eq_natDegree

public section

namespace Diaz

open Polynomial

theorem finrank_ker_mul_adjoinRoot_mk_le_natDegree_aux_finrank_degreeLT {k : Type*} [Field k] (n : ℕ) :
    Module.finrank k (degreeLT k n) = n := by
  rw [(degreeLTEquiv k n).finrank_eq]; simp

/-- Elementary Lemma G, (L6): `dim Ann_A(δ mod w) ≤ deg δ` (it is `deg gcd(δ, w)`). -/
theorem finrank_ker_mul_adjoinRoot_mk_le_natDegree {k : Type*} [Field k] (w δ : k[X]) (hw : w ≠ 0) (hδ : δ ≠ 0) :
    Module.finrank k (LinearMap.ker (LinearMap.mulLeft k (AdjoinRoot.mk w δ))) ≤ δ.natDegree := by
  haveI : FiniteDimensional k (AdjoinRoot w) := (AdjoinRoot.powerBasis hw).finite
  have hA := finrank_adjoinRoot_eq_natDegree w hw
  set μ := LinearMap.mulLeft k (AdjoinRoot.mk w δ)
  have hrk := LinearMap.finrank_range_add_finrank_ker μ
  by_cases hd : w.natDegree ≤ δ.natDegree
  · have := Submodule.finrank_le (LinearMap.ker μ)
    omega
  push_neg at hd
  let j : degreeLT k (w.natDegree - δ.natDegree) →ₗ[k] AdjoinRoot w :=
    μ.comp ((AdjoinRoot.mkₐ w).toLinearMap.comp (degreeLT k _).subtype)
  have hj : ∀ h, j h = AdjoinRoot.mk w (δ * (h : k[X])) := by
    intro h; simp [j, μ]
  have hjinj : Function.Injective j := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro h hh
    rw [hj, AdjoinRoot.mk_eq_zero] at hh
    by_contra hne
    have h0 : (h : k[X]) ≠ 0 := fun e => hne (Subtype.ext e)
    have hdeg := h.2
    rw [mem_degreeLT, degree_eq_natDegree h0] at hdeg
    have hdeg' : (h : k[X]).natDegree < w.natDegree - δ.natDegree := by exact_mod_cast hdeg
    have hlt : (δ * (h : k[X])).degree < w.degree := by
      rw [degree_eq_natDegree (mul_ne_zero hδ h0), degree_eq_natDegree hw, natDegree_mul hδ h0]
      exact_mod_cast (by omega)
    exact mul_ne_zero hδ h0 (eq_zero_of_dvd_of_degree_lt hh hlt)
  have hle : LinearMap.range j ≤ LinearMap.range μ := by
    rintro _ ⟨h, rfl⟩
    exact ⟨_, rfl⟩
  have h1 := Submodule.finrank_mono hle
  rw [LinearMap.finrank_range_of_inj hjinj, finrank_ker_mul_adjoinRoot_mk_le_natDegree_aux_finrank_degreeLT] at h1
  omega

end Diaz
