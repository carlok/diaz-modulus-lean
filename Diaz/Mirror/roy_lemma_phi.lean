/-
Mirrored from Prove2Me: `DiazModulus.roy_lemma_phi`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.roy_lemma_phi__bf7c605b.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
Names and spellings that changed between the platform's Mathlib revision and the one
pinned here were updated to match, and proof steps that became no-ops there were
dropped; the mathematics is unchanged.
-/
module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.roy_phi_closed_form_superadd

@[expose] public section

namespace Diaz

open Complex ComplexConjugate

/-! # Roy's Lemma (Roy 1992, p. 40)

For `0 < n < d`, a decomposition of `(n, d)` is a list of pairs `(nᵢ, dᵢ)` with `0 < nᵢ < dᵢ`, `Σnᵢ = n`,
`Σdᵢ = d`, and its value is `Σ nᵢdᵢ/(dᵢ − nᵢ)`. Let `F(n, d)` be `nd/(d − n)` if `n = 1` or `d − n = 1`, and
`(d − n)/(d − n − 1) + (n − 1)n` otherwise. The largest value is `F(n, d)`.
Upper bound: by induction on a non-empty decomposition, its sums satisfy `0 < Σnᵢ < Σdᵢ` and its value is at most
`F(Σnᵢ, Σdᵢ)`. A single part has value at most `F` of that part; for a part `(a, x)` followed by a non-empty tail
with sums `(n', d')`, the value is at most `F(a, x) + F(n', d') ≤ F(a + n', x + d')`, since the closed form is
superadditive. Attained: if `n = 1` or `d − n = 1` the one-part decomposition `[(n, d)]` has value `nd/(d − n)`;
otherwise `[(1, d − n), (n − 1, n)]` is a decomposition with value `(d − n)/(d − n − 1) + (n − 1)n`. -/

namespace RC4_R1
/-- The closed form of Roy's maximum (same formula as the statement). -/
def roy_lemma_phi_Fq (n d : ℕ) : ℚ :=
  if n = 1 ∨ d - n = 1 then ((n : ℚ) * d) / ((d : ℚ) - n)
  else ((d : ℚ) - n) / ((d : ℚ) - n - 1) + ((n : ℚ) - 1) * n

theorem closed_form :
    (∀ a x : ℕ, 0 < a → a < x → ((a : ℚ) * x) / ((x : ℚ) - a) ≤ roy_lemma_phi_Fq a x) ∧
    ∀ a x b y : ℕ, 0 < a → a < x → 0 < b → b < y → roy_lemma_phi_Fq a x + roy_lemma_phi_Fq b y ≤ roy_lemma_phi_Fq (a + b) (x + y) :=
  roy_phi_closed_form_superadd

/-- A non-empty decomposition: its sums satisfy `0 < Σ fst < Σ snd`, and its value is at most `roy_lemma_phi_Fq`. -/
theorem bound (D : List (ℕ × ℕ)) (hD : ∀ p ∈ D, 0 < p.1 ∧ p.1 < p.2) (hne : D ≠ []) :
    0 < (D.map Prod.fst).sum ∧ (D.map Prod.fst).sum < (D.map Prod.snd).sum ∧
    (D.map fun p : ℕ × ℕ => ((p.1 : ℚ) * p.2) / ((p.2 : ℚ) - p.1)).sum ≤
      roy_lemma_phi_Fq (D.map Prod.fst).sum (D.map Prod.snd).sum := by
  induction D with
  | nil => exact absurd rfl hne
  | cons p D ih =>
    have hp := hD p List.mem_cons_self
    simp only [List.map_cons, List.sum_cons]
    by_cases hD' : D = []
    · subst hD'
      simp only [List.map_nil, List.sum_nil, add_zero]
      exact ⟨hp.1, hp.2, closed_form.1 _ _ hp.1 hp.2⟩
    · obtain ⟨h1, h2, h3⟩ := ih (fun q hq => hD q (List.mem_cons_of_mem _ hq)) hD'
      refine ⟨by omega, by omega, ?_⟩
      have := closed_form.1 _ _ hp.1 hp.2
      have := closed_form.2 _ _ _ _ hp.1 hp.2 h1 h2
      linarith

/-- The closed form is the value of an explicit decomposition. -/
theorem attained {n d : ℕ} (hn : 0 < n) (hnd : n < d) :
    ∃ D : List (ℕ × ℕ), (∀ p ∈ D, 0 < p.1 ∧ p.1 < p.2) ∧
      (D.map Prod.fst).sum = n ∧ (D.map Prod.snd).sum = d ∧
      roy_lemma_phi_Fq n d = (D.map fun p : ℕ × ℕ => ((p.1 : ℚ) * p.2) / ((p.2 : ℚ) - p.1)).sum := by
  by_cases h : n = 1 ∨ d - n = 1
  · refine ⟨[(n, d)], ?_, by simp, by simp, ?_⟩
    · intro p hp
      rw [List.mem_singleton] at hp
      subst hp
      exact ⟨hn, hnd⟩
    · simp only [roy_lemma_phi_Fq, ite_eq_left h, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  · refine ⟨[(1, d - n), (n - 1, n)], ?_, ?_, ?_, ?_⟩
    · intro p hp
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl
      · exact ⟨one_pos, by omega⟩
      · exact ⟨by omega, by omega⟩
    · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; omega
    · simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; omega
    · simp only [roy_lemma_phi_Fq, ite_eq_right h, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
      rw [Nat.cast_sub hnd.le, Nat.cast_sub hn]
      push_cast
      rw [show (n : ℚ) - (n - 1) = 1 by ring, div_one]
      ring

end RC4_R1

open RC4_R1 in
theorem roy_lemma_phi {n d : ℕ} (hn : 0 < n) (hnd : n < d) :
    IsGreatest
      {x : ℚ | ∃ D : List (ℕ × ℕ), (∀ p ∈ D, 0 < p.1 ∧ p.1 < p.2) ∧
        (D.map Prod.fst).sum = n ∧ (D.map Prod.snd).sum = d ∧
        x = (D.map fun p : ℕ × ℕ => ((p.1 : ℚ) * p.2) / ((p.2 : ℚ) - p.1)).sum}
      (if n = 1 ∨ d - n = 1 then ((n : ℚ) * d) / ((d : ℚ) - n)
        else ((d : ℚ) - n) / ((d : ℚ) - n - 1) + ((n : ℚ) - 1) * n) := by
  show IsGreatest _ (roy_lemma_phi_Fq n d)
  constructor
  · exact attained hn hnd
  · rintro x ⟨D, hD, h1, h2, rfl⟩
    have hne : D ≠ [] := by
      rintro rfl
      simp only [List.map_nil, List.sum_nil] at h1
      omega
    have := (bound D hD hne).2.2
    rwa [h1, h2] at this

end Diaz
