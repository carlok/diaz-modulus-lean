/-
Mirrored from Prove2Me: `Diaz.log_circles_alignment`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/Diaz.log_circles_alignment__8238c9a5.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Closure
public import Diaz.Instantiation

public section

namespace Diaz

open ComplexConjugate
open Diaz

theorem log_circles_alignment {μ₁ μ₂ : ℂ} (h1 : μ₁ ≠ 0) {m c : ℚ}
    (hm : Complex.normSq μ₂ = (m : ℝ) * Complex.normSq μ₁)
    (halign : μ₂ = (c : ℂ) * μ₁ ∨ μ₂ = (c : ℂ) * conj μ₁) :
    m = c ^ 2 ∧ (m = 1 → μ₂ = μ₁ ∨ μ₂ = -μ₁ ∨ μ₂ = conj μ₁ ∨ μ₂ = -conj μ₁) := by
  have hn1 : Complex.normSq μ₁ ≠ 0 := by
    simpa using h1
  have hmc : m = c ^ 2 := by
    have hcn : Complex.normSq ((c : ℂ)) = (c : ℝ) ^ 2 := by
      simp [Complex.normSq_apply]; ring
    have hstep : ((m : ℝ)) * Complex.normSq μ₁ = ((c : ℝ)) ^ 2 * Complex.normSq μ₁ := by
      rw [← hm]
      rcases halign with hA | hA <;> rw [hA, Complex.normSq_mul, hcn]
      rw [Complex.normSq_conj]
    have hmr : (m : ℝ) = (c : ℝ) ^ 2 := mul_right_cancel₀ hn1 hstep
    exact_mod_cast hmr
  refine ⟨hmc, ?_⟩
  intro hm1
  have hc2 : (c - 1) * (c + 1) = 0 := by
    have hcc : c ^ 2 = 1 := by rw [← hmc, hm1]
    linear_combination hcc
  rcases mul_eq_zero.1 hc2 with h | h <;>
    [ (have hcv : c = 1 := by linarith); (have hcv : c = -1 := by linarith) ] <;>
    subst hcv <;> rcases halign with hA | hA <;> rw [hA] <;> push_cast <;> simp

end Diaz
