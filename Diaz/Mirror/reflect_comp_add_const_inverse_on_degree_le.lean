/-
Mirrored from Prove2Me: `DiazModulus.reflect_comp_add_const_inverse_on_degree_le`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.reflect_comp_add_const_inverse_on_degree_le__07e75000.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

theorem reflect_comp_add_const_inverse_on_degree_le_aux_comp {k : Type*} [Field k] (t : k) (f : k[X]) :
    (f.comp (X + C t)).comp (X - C t) = f := by
  rw [comp_assoc]
  simp

theorem reflect_comp_add_const_inverse_on_degree_le_aux_comp' {k : Type*} [Field k] (t : k) (f : k[X]) :
    (f.comp (X - C t)).comp (X + C t) = f := by
  rw [comp_assoc]
  simp

/-- `T_a` and `S_a g = (reflect a g)(X − t)` are inverse bijections of `P_a`. -/
theorem reflect_comp_add_const_inverse_on_degree_le {k : Type*} [Field k] (t : k) (a : ℕ) :
    (∀ f : k[X], f.natDegree ≤ a →
      (Polynomial.reflect a (f.comp (X + C t))).natDegree ≤ a ∧
      (Polynomial.reflect a (Polynomial.reflect a (f.comp (X + C t)))).comp (X - C t) = f) ∧
    (∀ g : k[X], g.natDegree ≤ a →
      ((Polynomial.reflect a g).comp (X - C t)).natDegree ≤ a ∧
      Polynomial.reflect a (((Polynomial.reflect a g).comp (X - C t)).comp (X + C t)) = g) := by
  refine ⟨fun f hf => ⟨?_, ?_⟩, fun g hg => ⟨?_, ?_⟩⟩
  · have : (f.comp (X + C t)).natDegree ≤ a := by
      rw [natDegree_comp, natDegree_X_add_C, mul_one]; exact hf
    exact natDegree_reflect_le.trans (max_le le_rfl this)
  · rw [reflect_reflect, reflect_comp_add_const_inverse_on_degree_le_aux_comp]
  · rw [natDegree_comp, natDegree_X_sub_C, mul_one]
    exact natDegree_reflect_le.trans (max_le le_rfl hg)
  · rw [reflect_comp_add_const_inverse_on_degree_le_aux_comp', reflect_reflect]

end Diaz
