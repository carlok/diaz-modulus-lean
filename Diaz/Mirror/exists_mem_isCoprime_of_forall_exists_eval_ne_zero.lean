/-
Mirrored from Prove2Me: `DiazModulus.exists_mem_isCoprime_of_forall_exists_eval_ne_zero`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.exists_mem_isCoprime_of_forall_exists_eval_ne_zero__cd4dbc07.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- Step 3: a base-point-free `F` contains `f₀` prime to `w`. -/
theorem exists_mem_isCoprime_of_forall_exists_eval_ne_zero {k : Type*} [Field k] [IsAlgClosed k] (F : Submodule k k[X])
    (hb : ∀ x : k, ∃ f ∈ F, f.eval x ≠ 0) (w : k[X]) (hw : w ≠ 0) :
    ∃ f₀ ∈ F, IsCoprime f₀ w := by
  classical
  have : Infinite k := inferInstance
  by_contra hcon
  push Not at hcon
  -- the hyperplanes of `F` of polynomials vanishing at a root of `w`
  let ι := {r : k // r ∈ w.roots.toFinset}
  let p : ι → Submodule k F := fun r =>
    LinearMap.ker ((Polynomial.leval (R := k) r.1).comp F.subtype)
  have hcover : ⋃ i, (p i : Set F) = Set.univ := by
    apply Set.eq_univ_of_forall
    intro f
    have hnc := hcon f.1 f.2
    rw [Polynomial.isCoprime_iff_aeval_ne_zero_of_isAlgClosed k k] at hnc
    push Not at hnc
    obtain ⟨a, ha1, ha2⟩ := hnc
    simp only [Set.mem_iUnion]
    refine ⟨⟨a, ?_⟩, ?_⟩
    · rw [Multiset.mem_toFinset, Polynomial.mem_roots hw]
      simpa [Polynomial.aeval_def, Polynomial.IsRoot] using ha2
    · simp only [p, SetLike.mem_coe, LinearMap.mem_ker, LinearMap.comp_apply,
        Submodule.subtype_apply, Polynomial.leval_apply]
      simpa [Polynomial.aeval_def] using ha1
  obtain ⟨i, hi⟩ := Subspace.exists_eq_top_of_iUnion_eq_univ hcover
  obtain ⟨f, hfF, hf⟩ := hb i.1
  have : (⟨f, hfF⟩ : F) ∈ p i := by rw [hi]; trivial
  simp only [p, LinearMap.mem_ker, LinearMap.comp_apply, Submodule.subtype_apply,
    Polynomial.leval_apply] at this
  exact hf this

end Diaz
