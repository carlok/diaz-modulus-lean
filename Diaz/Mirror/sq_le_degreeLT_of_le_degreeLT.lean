/-
Mirrored from Prove2Me: `DiazModulus.sq_le_degreeLT_of_le_degreeLT`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.sq_le_degreeLT_of_le_degreeLT__04e69cb3.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- `F ⊆ P_m ⇒ F² ⊆ P_{2m}`. -/
theorem sq_le_degreeLT_of_le_degreeLT {k : Type*} [Field k] (m : ℕ) (F : Submodule k k[X]) (hF : F ≤ degreeLT k (m + 1)) :
    F * F ≤ degreeLT k (2 * m + 1) := by
  rw [Submodule.mul_le]
  intro p hp q hq
  have hp' := mem_degreeLT.mp (hF hp)
  have hq' := mem_degreeLT.mp (hF hq)
  rw [mem_degreeLT]
  by_cases h0 : p = 0
  · rw [h0, zero_mul, degree_zero]; exact WithBot.bot_lt_coe _
  by_cases h1 : q = 0
  · rw [h1, mul_zero, degree_zero]; exact WithBot.bot_lt_coe _
  rw [degree_eq_natDegree h0] at hp'
  rw [degree_eq_natDegree h1] at hq'
  have := natDegree_mul_le (p := p) (q := q)
  have hp2 : p.natDegree ≤ m := by exact_mod_cast Nat.lt_succ_iff.mp (by exact_mod_cast hp')
  have hq2 : q.natDegree ≤ m := by exact_mod_cast Nat.lt_succ_iff.mp (by exact_mod_cast hq')
  calc (p * q).degree ≤ ((p * q).natDegree : WithBot ℕ) := degree_le_natDegree
    _ < ((2 * m + 1 : ℕ) : WithBot ℕ) := by exact_mod_cast (by omega)

end Diaz
