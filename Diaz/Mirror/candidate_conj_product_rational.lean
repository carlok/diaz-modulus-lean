/-
Mirrored from Prove2Me: `DiazModulus.candidate_conj_product_rational`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.candidate_conj_product_rational__f181d390.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.gelfond_schneider

@[expose] public section

namespace Diaz

open Complex ComplexConjugate

namespace ConjProdRat

/-- Complex conjugation as a `ℚ`-algebra map, used to transport algebraicity. -/
noncomputable def candidate_conj_product_rational_cjQ : ℂ →ₐ[ℚ] ℂ :=
  (Complex.conjAe : ℂ ≃ₐ[ℝ] ℂ).toAlgHom.restrictScalars ℚ

theorem candidate_conj_product_rational_alg_conj {z : ℂ} (h : IsAlgebraic ℚ z) : IsAlgebraic ℚ (conj z) := by
  obtain ⟨p, hp0, hp⟩ := h
  refine ⟨p, hp0, ?_⟩
  have : Polynomial.aeval (candidate_conj_product_rational_cjQ z) p = candidate_conj_product_rational_cjQ (Polynomial.aeval z p) :=
    Polynomial.aeval_algHom_apply candidate_conj_product_rational_cjQ z p
  rw [show (conj z : ℂ) = candidate_conj_product_rational_cjQ z from rfl, this, hp, map_zero]

theorem alg_I : IsAlgebraic ℚ Complex.I := by
  refine IsAlgebraic.of_pow (n := 2) two_pos ?_
  rw [Complex.I_sq]
  exact (isAlgebraic_one (R := ℚ) (A := ℂ)).neg

end ConjProdRat

open ConjProdRat in
/-- `Re(pq)` algebraic forces `pq` algebraic (its imaginary part is then algebraic too, since
`|pq|` is), so `b = q / p̄ = pq / |p|²` is algebraic. Gelfond–Schneider at `b` and `l = p̄`
(`e^{p̄}` algebraic) forbids `b ∉ ℚ`, as `e^{b p̄} = e^q` is algebraic. -/
theorem candidate_conj_product_rational (p q : ℂ) (hp : IsCandidate p) (hq : IsCandidate q)
    (hre : IsAlgebraic ℚ (((p * q).re : ℝ) : ℂ)) :
    ∃ r : ℚ, q = (r : ℂ) * conj p := by
  obtain ⟨hp0, hpn, hpe⟩ := hp
  obtain ⟨hq0, hqn, hqe⟩ := hq
  have hcp : conj p ≠ 0 := (map_ne_zero _).2 hp0
  -- `X² + Y² = |p|²|q|²`, so `Y` is algebraic
  have hsq : (p * q).re ^ 2 + (p * q).im ^ 2 = ‖p‖ ^ 2 * ‖q‖ ^ 2 := by
    rw [← mul_pow, ← Complex.norm_mul, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    ring
  have hsqC : (((p * q).im : ℝ) : ℂ) ^ 2
      = ((‖p‖ : ℝ) : ℂ) ^ 2 * ((‖q‖ : ℝ) : ℂ) ^ 2 - (((p * q).re : ℝ) : ℂ) ^ 2 := by
    have h : ((((p * q).re ^ 2 + (p * q).im ^ 2 : ℝ)) : ℂ)
        = (((‖p‖ ^ 2 * ‖q‖ ^ 2 : ℝ)) : ℂ) := by
      rw [hsq]
    push_cast at h
    linear_combination h
  have hY : IsAlgebraic ℚ (((p * q).im : ℝ) : ℂ) := by
    refine IsAlgebraic.of_pow (n := 2) two_pos ?_
    rw [hsqC]
    exact ((hpn.pow 2).mul (hqn.pow 2)).sub (hre.pow 2)
  -- `pq = X + iY` is algebraic
  have hpq : IsAlgebraic ℚ (p * q) := by
    rw [← Complex.re_add_im (p * q)]
    exact hre.add (hY.mul alg_I)
  -- `p p̄ = |p|²` is algebraic
  have hρ : p * conj p = ((‖p‖ : ℝ) : ℂ) ^ 2 := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; ring
  have hρalg : IsAlgebraic ℚ (p * conj p) := by rw [hρ]; exact hpn.pow 2
  -- `b = q / p̄ = pq / (p p̄)` is algebraic
  have hb : q / conj p = p * q / (p * conj p) := (mul_div_mul_left q (conj p) hp0).symm
  have hbalg : IsAlgebraic ℚ (q / conj p) := by
    rw [hb, div_eq_mul_inv]
    exact hpq.mul hρalg.inv
  by_contra hne
  have hbq : ∀ r : ℚ, q / conj p ≠ (r : ℂ) := by
    intro r hr
    apply hne
    refine ⟨r, ?_⟩
    rw [← hr, div_mul_cancel₀ q hcp]
  have hgs := GelfondSchneider.gelfond_schneider (q / conj p) (conj p) hbalg hbq
    (by rw [Complex.exp_conj]; exact candidate_conj_product_rational_alg_conj hpe) hcp
  rw [div_mul_cancel₀ q hcp] at hgs
  exact hgs hqe

end Diaz
