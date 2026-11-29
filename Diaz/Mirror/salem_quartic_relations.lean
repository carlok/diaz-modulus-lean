/-
Mirrored from Prove2Me: `Diaz.salem_quartic_relations`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/Diaz.salem_quartic_relations__11a10a41.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
Names and spellings that changed between the platform's Mathlib revision and the one
pinned here were updated to match, and proof steps that became no-ops there were
dropped; the mathematics is unchanged.
-/
module

public import Mathlib
public import Diaz.Closure
public import Diaz.Instantiation

public section

namespace Diaz

open ComplexConjugate
open Diaz

theorem salem_quartic_relations {t s : ℂ} (ht : t ≠ 0) (hs : s ≠ 0)
    (htR : t.im = 0) (hsI : s.re = 0)
    (hGS : IsAlgebraic ℚ (s / t) → ∃ r : ℚ, s / t = (r : ℂ))
    {A B C : ℚ} (h : (A : ℂ) * t ^ 2 + (B : ℂ) * (t * s) + (C : ℂ) * s ^ 2 = 0) :
    A = 0 ∧ B = 0 ∧ C = 0 := by
  have htre : t.re ≠ 0 := fun hz => ht (by apply Complex.ext <;> simp [hz, htR])
  have hsim : s.im ≠ 0 := fun hz => hs (by apply Complex.ext <;> simp [hsI, hz])
  have hR := congrArg Complex.re h
  have hI := congrArg Complex.im h
  simp [pow_two, Complex.mul_re, Complex.mul_im, htR, hsI] at hR hI
  have hB : B = 0 := by tauto
  have h0 : (A : ℂ) * t ^ 2 + (C : ℂ) * s ^ 2 = 0 := by
    rw [hB] at h; push_cast at h; linear_combination h
  -- Gelfond–Schneider step: `C ≠ 0` makes `s / t` algebraic, hence rational, hence real.
  have aux : C ≠ 0 → False := by
    intro hC
    have hCne : ((C : ℂ)) ≠ 0 := by exact_mod_cast hC
    have halg : IsAlgebraic ℚ (s / t) := by
      refine ⟨Polynomial.C C * Polynomial.X ^ 2 + Polynomial.C A, ?_, ?_⟩
      · intro hz
        have := congrArg (fun p => AddMonoidAlgebra.coeff p 2) hz
        simp at this
        exact hC this
      · have hsq : ((s / t) ^ 2) * (C : ℂ) + (A : ℂ) = 0 := by
          field_simp
          linear_combination h0
        simpa [Polynomial.aeval_def] using by linear_combination hsq
    obtain ⟨r, hr⟩ := hGS halg
    have hst : s = (r : ℂ) * t := by field_simp at hr; linear_combination hr
    have hz : (r : ℝ) * t.re = 0 := by
      have := congrArg Complex.re hst
      simpa [Complex.mul_re, htR, hsI] using this.symm
    rcases mul_eq_zero.1 hz with hz' | hz'
    · exact hs (by rw [hst]; norm_cast; rw [show r = 0 by exact_mod_cast hz']; simp)
    · exact htre hz'
  refine ⟨?_, hB, ?_⟩ <;> by_contra hCz
  · refine aux (fun hC0 => hCz ?_)
    subst hC0
    push_cast at hR
    have hA0 : (A : ℝ) * (t.re * t.re) = 0 := by linarith
    have := (mul_eq_zero.1 hA0).resolve_right (mul_ne_zero htre htre)
    exact_mod_cast this
  · exact aux hCz

end Diaz
