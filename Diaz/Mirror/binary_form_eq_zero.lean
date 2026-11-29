/-
Mirrored from Prove2Me: `Diaz.binary_form_eq_zero`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/Diaz.binary_form_eq_zero__9cd387c4.lean.txt`. Statement and proof are the platform's; only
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

theorem binary_form_eq_zero_aux_powers_indep {K : Subfield ℂ} {u : ℂ} (hT : Transcendental K u) (n : ℕ)
    (k : ℕ → ℂ) (hk : ∀ i, k i ∈ K)
    (h : ∑ i ∈ Finset.range n, k i * u ^ i = 0) :
    ∀ i ∈ Finset.range n, k i = 0 := by
  classical
  set P : Polynomial K :=
    ∑ i ∈ Finset.range n, Polynomial.C (⟨k i, hk i⟩ : K) * Polynomial.X ^ i with hPdef
  have hev : Polynomial.aeval u P = 0 := by
    rw [hPdef]
    simp only [map_sum, map_mul, Polynomial.aeval_C, Polynomial.aeval_X_pow]
    rw [← h]
    rfl
  have hP : P = 0 := by
    by_contra hne
    exact hT ⟨P, hne, hev⟩
  intro i hi
  have hc : P.coeff i = 0 := by rw [hP]; simp
  rw [hPdef] at hc
  simp only [Polynomial.finsetSum_coeff, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
    mul_ite, mul_one, mul_zero] at hc
  rw [Finset.sum_ite_eq, ite_eq_left hi] at hc
  simpa using congrArg (fun z : K => (z : ℂ)) hc

theorem binary_form_eq_zero {K : Subfield ℂ} {x y : ℂ} (hy : y ≠ 0)
    (hxy : Transcendental K (x / y)) (d : ℕ) (c : ℕ → ℂ) (hc : ∀ i, c i ∈ K)
    (h : ∑ i ∈ Finset.range (d + 1), c i * x ^ i * y ^ (d - i) = 0) :
    ∀ i ∈ Finset.range (d + 1), c i = 0 := by
  refine binary_form_eq_zero_aux_powers_indep hxy (d + 1) c hc ?_
  have hyd : (y : ℂ) ^ d ≠ 0 := pow_ne_zero _ hy
  apply mul_left_cancel₀ hyd
  rw [mul_zero, Finset.mul_sum, ← h]
  refine Finset.sum_congr rfl ?_
  intro i hi
  have hle : i ≤ d := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  rw [div_pow, pow_sub₀ y hy hle]
  field_simp

end Diaz
