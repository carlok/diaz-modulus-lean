/-
Mirrored from Prove2Me: `Diaz.outer_multiplier_param`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/Diaz.outer_multiplier_param__c153d0e4.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
Names and spellings that changed between the platform's Mathlib revision and the one
pinned here were updated to match, and proof steps that became no-ops there were
dropped; the mathematics is unchanged.
-/
module

public import Mathlib

public section

namespace Diaz

open ComplexConjugate

theorem outer_multiplier_param {u : ℂ} (hu0 : u ≠ 0) (S : Set ℂ) :
    {x : ℂ | x * u ∈ S ∧ x * conj u ∈ S}
      = (fun a => a * conj u / (u * conj u)) ''
        {a : ℂ | a ∈ S ∧ a * (conj u) ^ 2 / (u * conj u) ∈ S} := by
  have hcu : conj u ≠ 0 := by simpa using hu0
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_image]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨x * u, ⟨h1, ?_⟩, ?_⟩
    · have he : x * u * (conj u) ^ 2 / (u * conj u) = x * conj u := by field_simp
      rw [he]; exact h2
    · field_simp
  · rintro ⟨a, ⟨ha1, ha2⟩, rfl⟩
    refine ⟨?_, ?_⟩
    · have he : a * conj u / (u * conj u) * u = a := by field_simp
      rw [he]; exact ha1
    · have he : a * conj u / (u * conj u) * conj u = a * (conj u) ^ 2 / (u * conj u) := by
        field_simp
      rw [he]; exact ha2

end Diaz
