/-
Mirrored from Prove2Me: `DiazModulus.exists_subalgebra_of_one_mem_of_mul_le`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.exists_subalgebra_of_one_mem_of_mul_le__f1ba41ec.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- A subspace containing `1` and closed under products is a subalgebra (Steps 4, 5). -/
theorem exists_subalgebra_of_one_mem_of_mul_le {k : Type*} [Field k] {A : Type*} [CommRing A] [Algebra k A] (T : Submodule k A)
    (h1 : (1 : A) ∈ T) (hT : T * T ≤ T) :
    ∃ B : Subalgebra k A, Subalgebra.toSubmodule B = T := by
  refine ⟨{ carrier := T
            mul_mem' := fun ha hb => hT (Submodule.mul_mem_mul ha hb)
            one_mem' := h1
            add_mem' := fun ha hb => T.add_mem ha hb
            zero_mem' := T.zero_mem
            algebraMap_mem' := fun r => by
              rw [Algebra.algebraMap_eq_smul_one]
              exact T.smul_mem r h1 }, ?_⟩
  ext x
  rfl

end Diaz
