/-
Mirrored from Prove2Me: `DiazModulus.recip_pi_exp_value_not_root_of_unity`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.recip_pi_exp_value_not_root_of_unity__3f32a319.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.pi_sq_transcendental

public section

namespace Diaz

open Complex ComplexConjugate

/-- Step toward `(S)` / `real_gamma`: the value of `exp (γ / (π * I))` at a
    nonzero algebraic `γ` is never a root of unity. A root-of-unity value
    would force `π ^ 2` algebraic (or `γ = 0`). Takes `π²`-transcendence as
    an explicit hypothesis — it is Proved on-platform
    (`pi_sq_transcendental`, `e40596e3`), whose local stub is `sorry`, so it
    is assumed, not imported, keeping this file `sorry`-free. No axis
    hypothesis is needed — the computation never uses reality of `γ`.
    Local only. -/
theorem XX_recip_pi_exp_value_not_root_of_unity (γ : ℂ)
    (hγ : IsAlgebraic ℚ γ) (hne : γ ≠ 0)
    (hpi : Transcendental ℚ ((Real.pi ^ 2 : ℝ) : ℂ)) :
    ¬ IsOfFinOrder (Complex.exp (γ / (((Real.pi : ℝ) : ℂ) * Complex.I))) := by
  set P : ℂ := ((Real.pi : ℝ) : ℂ) with hP
  set lam : ℂ := γ / (P * Complex.I) with hlam
  have hP0 : P ≠ 0 := by
    rw [hP]
    exact_mod_cast Real.pi_ne_zero
  have hPI : P * Complex.I ≠ 0 := mul_ne_zero hP0 Complex.I_ne_zero
  intro hfin
  obtain ⟨n, hn0, hnpow⟩ := isOfFinOrder_iff_pow_eq_one.mp hfin
  have hexp1 : Complex.exp ((n : ℂ) * lam) = 1 := by
    rw [Complex.exp_nat_mul]
    exact hnpow
  obtain ⟨k, hk⟩ := Complex.exp_eq_one_iff.mp hexp1
  rw [hlam, ← hP, ← mul_div_assoc] at hk
  -- hk : ↑n * γ / (P * I) = ↑k * (2 * P * I)
  have hcleared : (n : ℂ) * γ = (k : ℂ) * (2 * P * Complex.I) * (P * Complex.I) :=
    (div_eq_iff hPI).mp hk
  have key : (n : ℂ) * γ = -((2 * (k : ℂ)) * (P ^ 2)) := by
    linear_combination hcleared + (2 * (k : ℂ) * P ^ 2) * Complex.I_mul_I
  rcases eq_or_ne k 0 with rfl | hk0
  · have h0 : (n : ℂ) * γ = 0 := by
      rw [Int.cast_zero, mul_zero, zero_mul, neg_zero] at key
      exact key
    rcases mul_eq_zero.mp h0 with hc | hγ0
    · exact absurd (Nat.cast_eq_zero.mp hc) (ne_of_gt hn0)
    · exact hne hγ0
  · have hkC : (k : ℂ) ≠ 0 := Int.cast_ne_zero.mpr hk0
    have h2k : (2 : ℂ) * (k : ℂ) ≠ 0 := mul_ne_zero two_ne_zero hkC
    have hP2alg : IsAlgebraic ℚ (P ^ 2) := by
      have hmem : P ^ 2 = (-((n : ℂ) * γ)) / (2 * (k : ℂ)) := by
        rw [eq_div_iff h2k]
        linear_combination key
      rw [hmem, div_eq_mul_inv]
      exact IsAlgebraic.mul (IsAlgebraic.neg (IsAlgebraic.mul (isAlgebraic_natCast n) hγ))
        (IsAlgebraic.inv (IsAlgebraic.mul (isAlgebraic_natCast 2) (isAlgebraic_intCast k)))
    have hcast : ((Real.pi ^ 2 : ℝ) : ℂ) = P ^ 2 := by
      rw [hP, Complex.ofReal_pow]
    rw [← hcast] at hP2alg
    exact hpi hP2alg

theorem recip_pi_exp_value_not_root_of_unity :
    ∀ γ : ℂ, IsAlgebraic ℚ γ → γ ≠ 0 →
      ¬ IsOfFinOrder (Complex.exp (γ / (((Real.pi : ℝ) : ℂ) * Complex.I))) :=
  fun γ hγ hne =>
    XX_recip_pi_exp_value_not_root_of_unity γ hγ hne
      pi_sq_transcendental

end Diaz
