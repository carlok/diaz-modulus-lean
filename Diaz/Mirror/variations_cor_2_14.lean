/-
Mirrored from Prove2Me: `DiazModulus.variations_cor_2_14`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.variations_cor_2_14__ac975405.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.baker_linear_forms_in_logarithms
public import Diaz.Mirror.baker_columns_qbar_independent
public import Diaz.Mirror.variations_theorem_2_11

public section

namespace Diaz

open Complex ComplexConjugate

/-! # Waldschmidt's Corollary 2.14 of *Variations*

Let `M = (λ_{ij})` be an `m × ℓ` matrix with entries in `ℒ` and `ℚ`-free columns, let `λ₁, …, λ_m ∈ ℒ` be
`ℚ`-free, and let `ℓ > m²`. Baker's theorem in column form says that the `m + ℓ` columns of `(I_m, M)` are
`Q̄`-free. Baker's theorem itself says that `1, λ₁, …, λ_m` are `Q̄`-free: a relation
`b₀ + Σ bᵢλᵢ = 0` with algebraic coefficients not all zero is exactly what it excludes. Since `ℒ ⊆ ℒ̃`
(`ℒ` is among the generators of `ℒ̃`), the theorem on products of `ℒ̃`-matrices by `ℒ̃`-vectors
(*Variations* Th. 2.11) applies with `Λᵢ = λᵢ` and gives a column `j` with `Σᵢ λᵢλ_{ij} ∉ ℒ̃`. -/

namespace RC2_C214
theorem logAlg_subset_tilde {u : ℂ} (hu : u ∈ LogAlg) : u ∈ LogAlgTilde :=
  Submodule.subset_span (Set.mem_insert_of_mem _ hu)

/-- Baker: `1, l₁, …, l_m` are `Q̄`-free when the `lᵢ ∈ ℒ` are `ℚ`-free. -/
theorem cons_one_qbar_independent {m : ℕ} (l : Fin m → ℂ) (hl : ∀ i, l i ∈ LogAlg)
    (hlind : LinearIndependent ℚ l) :
    LinearIndependent (↥Qbar) (Fin.cons 1 l : Fin (m + 1) → ℂ) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  by_contra hne
  push Not at hne
  obtain ⟨k, hk⟩ := hne
  apply Transcendence.baker_linear_forms_in_logarithms m l hlind hl (g 0 : ℂ) (fun i => (g (Fin.succ i) : ℂ))
    (mem_Qbar_iff.mp (g 0).2) (fun i => mem_Qbar_iff.mp (g (Fin.succ i)).2)
  · refine Fin.cases (fun h0 => Or.inl ?_) (fun i hi => Or.inr ⟨i, ?_⟩) k hk
    · exact_mod_cast h0
    · exact_mod_cast hi
  · rw [Fin.sum_univ_succ] at hg
    simpa [Subfield.smul_def] using hg

end RC2_C214

open RC2_C214 in
theorem variations_cor_2_14 {m ℓ : ℕ} (M : Matrix (Fin m) (Fin ℓ) ℂ) (hM : ∀ i j, M i j ∈ LogAlg)
    (hcol : LinearIndependent ℚ M.col) (l : Fin m → ℂ) (hl : ∀ i, l i ∈ LogAlg)
    (hlind : LinearIndependent ℚ l) (hℓ : m ^ 2 < ℓ) :
    ∃ j : Fin ℓ, ∑ i, l i * M i j ∉ LogAlgTilde := by
  exact variations_theorem_2_11 M (fun i j => logAlg_subset_tilde (hM i j))
    (baker_columns_qbar_independent M hM hcol) l (fun i => logAlg_subset_tilde (hl i))
    (cons_one_qbar_independent l hl hlind) hℓ

end Diaz
