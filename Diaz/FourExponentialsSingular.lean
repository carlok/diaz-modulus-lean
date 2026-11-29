/-
# Four exponentials in transcendence degree one, for every singular matrix

`Diaz.four_exponentials_trdeg_one` (Waldschmidt 1973, Brownawell 1974) assumes that the four
logarithms are non-zero. That hypothesis costs nothing: if λ₁₁λ₂₂ = λ₁₂λ₂₁ and one entry is zero,
then a whole row or a whole column of the matrix is zero, and the conclusion holds with the
coefficients (1, 0) or (0, 1). So the theorem holds for every 2 × 2 matrix of rank at most one whose
entries are logarithms of algebraic numbers generating a field of transcendence degree at most one.
-/
module

public import Mathlib
public import Diaz.Mirror.four_exponentials_trdeg_one

public section

namespace Diaz

/-- If `l₁₁ l₂₂ = l₁₂ l₂₁` and one entry is zero, the rows or the columns of the matrix are linearly
dependent over `ℚ`: a zero entry forces a zero row or a zero column. -/
theorem four_exponentials_degenerate (l₁₁ l₁₂ l₂₁ l₂₂ : ℂ) (hdet : l₁₁ * l₂₂ = l₁₂ * l₂₁)
    (hzero : l₁₁ = 0 ∨ l₁₂ = 0 ∨ l₂₁ = 0 ∨ l₂₂ = 0) :
    (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
        (a : ℂ) * l₁₁ + (b : ℂ) * l₂₁ = 0 ∧ (a : ℂ) * l₁₂ + (b : ℂ) * l₂₂ = 0)
    ∨ (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
        (a : ℂ) * l₁₁ + (b : ℂ) * l₁₂ = 0 ∧ (a : ℂ) * l₂₁ + (b : ℂ) * l₂₂ = 0) := by
  -- each case ends with a zero row (first disjunct) or a zero column (second disjunct)
  rcases hzero with h | h | h | h
  · -- l₁₁ = 0, so l₁₂ l₂₁ = 0
    rcases mul_eq_zero.1 (by rw [← hdet, h, zero_mul] : l₁₂ * l₂₁ = 0) with h' | h'
    · exact Or.inl ⟨1, 0, by norm_num, by simp [h], by simp [h']⟩
    · exact Or.inr ⟨1, 0, by norm_num, by simp [h], by simp [h']⟩
  · -- l₁₂ = 0, so l₁₁ l₂₂ = 0
    rcases mul_eq_zero.1 (by rw [hdet, h, zero_mul] : l₁₁ * l₂₂ = 0) with h' | h'
    · exact Or.inl ⟨1, 0, by norm_num, by simp [h'], by simp [h]⟩
    · exact Or.inr ⟨0, 1, by norm_num, by simp [h], by simp [h']⟩
  · -- l₂₁ = 0, so l₁₁ l₂₂ = 0
    rcases mul_eq_zero.1 (by rw [hdet, h, mul_zero] : l₁₁ * l₂₂ = 0) with h' | h'
    · exact Or.inr ⟨1, 0, by norm_num, by simp [h'], by simp [h]⟩
    · exact Or.inl ⟨0, 1, by norm_num, by simp [h], by simp [h']⟩
  · -- l₂₂ = 0, so l₁₂ l₂₁ = 0
    rcases mul_eq_zero.1 (by rw [← hdet, h, mul_zero] : l₁₂ * l₂₁ = 0) with h' | h'
    · exact Or.inr ⟨0, 1, by norm_num, by simp [h'], by simp [h]⟩
    · exact Or.inl ⟨0, 1, by norm_num, by simp [h'], by simp [h]⟩

/-- The four exponentials theorem in transcendence degree one without the hypotheses that the
logarithms are non-zero: `Diaz.four_exponentials_trdeg_one` when they are, and
`Diaz.four_exponentials_degenerate` when one of them is zero. -/
theorem four_exponentials_trdeg_one_of_singular :
    ∀ l₁₁ l₁₂ l₂₁ l₂₂ : ℂ,
      IsAlgebraic ℚ (Complex.exp l₁₁) → IsAlgebraic ℚ (Complex.exp l₁₂) →
      IsAlgebraic ℚ (Complex.exp l₂₁) → IsAlgebraic ℚ (Complex.exp l₂₂) →
      l₁₁ * l₂₂ = l₁₂ * l₂₁ →
      Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ ({l₁₁, l₁₂, l₂₁, l₂₂} : Set ℂ)) ≤ 1 →
      (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
          (a : ℂ) * l₁₁ + (b : ℂ) * l₂₁ = 0 ∧ (a : ℂ) * l₁₂ + (b : ℂ) * l₂₂ = 0)
      ∨ (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
          (a : ℂ) * l₁₁ + (b : ℂ) * l₁₂ = 0 ∧ (a : ℂ) * l₂₁ + (b : ℂ) * l₂₂ = 0) := by
  intro l₁₁ l₁₂ l₂₁ l₂₂ e₁₁ e₁₂ e₂₁ e₂₂ hdet htr
  by_cases hz : l₁₁ = 0 ∨ l₁₂ = 0 ∨ l₂₁ = 0 ∨ l₂₂ = 0
  · exact four_exponentials_degenerate l₁₁ l₁₂ l₂₁ l₂₂ hdet hz
  · simp only [not_or] at hz
    exact four_exponentials_trdeg_one l₁₁ l₁₂ l₂₁ l₂₂ e₁₁ e₁₂ e₂₁ e₂₂ hz.1 hz.2.1 hz.2.2.1 hz.2.2.2
      hdet htr

end Diaz
