/-
Mirrored from Prove2Me: `DiazModulus.two_by_three_configuration_of_degree_2n_sub_4_of_finrank_sq_le`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.two_by_three_configuration_of_degree_2n_sub_4_of_finrank_sq_le__216ab1f3.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Mirror.two_by_three_configuration_of_common_root_or_degree_lt
public import Diaz.Mirror.exists_fixed_scheme_of_not_two_by_three_configuration
public import Diaz.Mirror.finrank_reflect_comp_add_const_image_eq
public import Diaz.Mirror.finrank_sq_reflect_comp_add_const_image_eq
public import Diaz.Mirror.reflect_comp_add_const_image_base_point_free_of_natDegree
public import Diaz.Mirror.reflect_comp_add_const_image_fixed_scheme
public import Diaz.Mirror.two_by_three_configuration_of_reflect_comp_add_const_image
public import Diaz.Mirror.two_by_three_configuration_of_fixed_scheme_of_natDegree_eq

public section

namespace Diaz

open Polynomial

/-- **Theorem D.** `k` algebraically closed, `n ≥ 6`, `F ⊆ P_{2n−4}` of dimension `n` with
`dim F² ≤ 3n − 3`: `F` has a configuration. -/
theorem two_by_three_configuration_of_degree_2n_sub_4_of_finrank_sq_le {k : Type*} [Field k] [IsAlgClosed k] (n : ℕ) (hn : 6 ≤ n)
    (F : Submodule k k[X]) (hF : F ≤ degreeLT k (2 * n - 3)) (hdim : Module.finrank k F = n)
    (hsq : Module.finrank k ↥(F * F) ≤ 3 * n - 3) :
    ∃ (x : Fin 2 → k[X]) (y : Fin 3 → k[X]), LinearIndependent k x ∧ LinearIndependent k y ∧ ∀ i j, x i * y j ∈ F := by
  classical
  have : Infinite k := inferInstance
  by_cases hb : (∀ x : k, ∃ f ∈ F, f.eval x ≠ 0) ∧ ∃ f ∈ F, f.natDegree = (2 * n - 4)
  swap
  · exact two_by_three_configuration_of_common_root_or_degree_lt n hn F hF hdim hb
  by_contra hnc
  set m := 2 * n - 4 with hm
  have hm1 : m + 1 = 2 * n - 3 := by omega
  have hF1 : F ≤ degreeLT k (m + 1) := by rw [hm1]; exact hF
  obtain ⟨w, ρ, hQ⟩ := exists_fixed_scheme_of_not_two_by_three_configuration n m hn rfl F hF1 hdim hsq hnc
  -- a point where `w` does not vanish
  obtain ⟨t, ht⟩ := Infinite.exists_notMem_finset w.roots.toFinset
  have hwt : w.eval t ≠ 0 := by
    intro h
    apply ht
    rw [Multiset.mem_toFinset, Polynomial.mem_roots hQ.1]
    exact h
  let T : k[X] →ₗ[k] k[X] :=
    { toFun := fun f => Polynomial.reflect m (f.comp (X + C t))
      map_add' := fun f g => by simp [add_comp, reflect_add]
      map_smul' := fun c f => by
        simp only [RingHom.id_apply, smul_eq_C_mul, mul_comp, C_comp, reflect_C_mul] }
  set F' : Submodule k k[X] := F.map T with hF'def
  have hF' : ∀ g : k[X], g ∈ F' ↔ ∃ f ∈ F, g = Polynomial.reflect m (f.comp (X + C t)) := by
    intro g
    simp only [hF'def, Submodule.mem_map]
    constructor
    · rintro ⟨f, hf, rfl⟩; exact ⟨f, hf, rfl⟩
    · rintro ⟨f, hf, rfl⟩; exact ⟨f, hf, rfl⟩
  obtain ⟨hF'le, hdim'⟩ := finrank_reflect_comp_add_const_image_eq m t F F' hF1 hF'
  have hsq' := finrank_sq_reflect_comp_add_const_image_eq m t F F' hF1 hF'
  have hb' := reflect_comp_add_const_image_base_point_free_of_natDegree m t F F' hF1 hF' hb
  obtain ⟨hQ', hdeg'⟩ := reflect_comp_add_const_image_fixed_scheme m ρ t F F' w hF1 hF' hQ hwt
  have hc := two_by_three_configuration_of_fixed_scheme_of_natDegree_eq n m hn rfl F' hF'le (hdim'.trans hdim) hb' (hsq'.trans_le hsq)
    (Polynomial.reflect ρ (w.comp (X + C t))) ρ hQ' hdeg'
  exact hnc (two_by_three_configuration_of_reflect_comp_add_const_image m t F F' hF1 hF' hc)

end Diaz
