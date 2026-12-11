/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import Challenge.SFE

/-!
# The pinned statements

The statements of the library's headline results, written out against Mathlib alone, with every
library definition they mention. `lake comparator` (CI job `comparator`, configuration
`comparator.json`) checks that the theorem of the same name in the compiled library has exactly
this statement, that every definition mentioned here is identical to the library's, that the
proof uses `propext`, `Classical.choice` and `Quot.sound` only, and that the kernel accepts it.

So this file and the three definition files it imports (`Challenge/Qbar.lean`,
`Challenge/Multipliers.lean`, `Challenge/SFE.lean`), not the library, are what has to be read to know
what is proved. They are pinned by `challenge.sha256`: a change to any of them must change the
checksum in the same commit, for review.

Which results: Theorem D of the solo rounds (blueprint chapter 14, the one result ranked "not
routine" in chapter 15), the theorems of `docs/classical-theorems.md` (all but
`Diaz.roy_theorem_five`, `Diaz.roy_theorem_five_dmin` and
`Transcendence.singular_matrix_subspace_annihilating_pair`, not pinned yet), and two statements on
Diaz's conjecture: its reformulation by candidates and the strong four exponentials reduction. The
other results of chapter 15 (Theorems B, E, F, Case I) are not pinned yet either; they need the
configuration and hull definitions.

The definitions are copied verbatim from `Diaz/Instantiation.lean`, `Diaz/Multipliers.lean` and
`Diaz/SFE.lean`, one Challenge file for each; the statements below from the files that prove them.
-/

@[expose] public section

open Complex ComplexConjugate
open Filter Topology
open Polynomial

namespace Diaz

/-! ## Theorem D of the solo rounds (blueprint chapter 14) -/

theorem two_by_three_configuration_of_degree_2n_sub_4_of_finrank_sq_le {k : Type*} [Field k]
    [IsAlgClosed k] (n : ℕ) (hn : 6 ≤ n)
    (F : Submodule k k[X]) (hF : F ≤ degreeLT k (2 * n - 3)) (hdim : Module.finrank k F = n)
    (hsq : Module.finrank k ↥(F * F) ≤ 3 * n - 3) :
    ∃ (x : Fin 2 → k[X]) (y : Fin 3 → k[X]), LinearIndependent k x ∧ LinearIndependent k y ∧
      ∀ i j, x i * y j ∈ F := by
  sorry

/-- Sylvester's theorem on Hankel forms, the first step of Theorem D. -/
theorem sylvester_hankel_kernel {k : Type*} [Field k] (ψ : k[X] →ₗ[k] k) (m ρ : ℕ)
    (K : Submodule k k[X])
    (hK : ∀ f : k[X], f ∈ K ↔
      f ∈ degreeLT k (m + 1) ∧ ∀ g ∈ degreeLT k (m + 1), ψ (f * g) = 0)
    (hne : K ≠ ⊥) (hρ : ρ + Module.finrank k K = m + 1) :
    ∃ w : k[X], w ≠ 0 ∧ w.natDegree ≤ ρ ∧
      (∀ f : k[X], f ∈ K ↔ ∃ z ∈ degreeLT k (m + 1 - ρ), f = w * z) ∧
      ∀ z ∈ degreeLT k (2 * m + 1 - ρ), ψ (w * z) = 0 := by
  sorry

/-! ## Classical theorems -/

/-- Hermite–Lindemann, in the contrapositive form the library uses. -/
theorem hermite_lindemann {u : ℂ} (hu : u ≠ 0)
    (hexp : IsAlgebraic ℚ (Complex.exp u)) : Transcendental ℚ u := by
  sorry

/-- The six exponentials theorem (Lang 1966, Ramachandra 1968). -/
theorem six_exponentials (x : Fin 2 → ℂ) (y : Fin 3 → ℂ)
    (hx : LinearIndependent ℚ x) (hy : LinearIndependent ℚ y) :
    ∃ i j, Transcendental ℚ (Complex.exp (x i * y j)) := by
  sorry

/-- The five exponentials theorem (Waldschmidt 1988). -/
theorem five_exponentials :
    ∀ x y : Fin 2 → ℂ, ∀ η : ℂ, LinearIndependent ℚ x → LinearIndependent ℚ y →
      IsAlgebraic ℚ η → η ≠ 0 →
      ¬ ((∀ i j, IsAlgebraic ℚ (Complex.exp (x i * y j))) ∧
          IsAlgebraic ℚ (Complex.exp (η * x 1 / x 0))) := by
  sorry

/-- The four exponentials theorem in transcendence degree one (Waldschmidt 1973, Brownawell
1974). -/
theorem four_exponentials_trdeg_one :
    ∀ l₁₁ l₁₂ l₂₁ l₂₂ : ℂ,
      IsAlgebraic ℚ (Complex.exp l₁₁) → IsAlgebraic ℚ (Complex.exp l₁₂) →
      IsAlgebraic ℚ (Complex.exp l₂₁) → IsAlgebraic ℚ (Complex.exp l₂₂) →
      l₁₁ ≠ 0 → l₁₂ ≠ 0 → l₂₁ ≠ 0 → l₂₂ ≠ 0 →
      l₁₁ * l₂₂ = l₁₂ * l₂₁ →
      Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ ({l₁₁, l₁₂, l₂₁, l₂₂} : Set ℂ)) ≤ 1 →
      (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
          (a : ℂ) * l₁₁ + (b : ℂ) * l₂₁ = 0 ∧ (a : ℂ) * l₁₂ + (b : ℂ) * l₂₂ = 0)
      ∨ (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
          (a : ℂ) * l₁₁ + (b : ℂ) * l₁₂ = 0 ∧ (a : ℂ) * l₂₁ + (b : ℂ) * l₂₂ = 0) := by
  sorry

/-- Two algebraically independent numbers among `xᵢ, yⱼ, exp(xᵢ yⱼ)` when one column of
exponentials is algebraic. -/
theorem two_algebraically_independent_of_exp_column :
    ∀ x₁ x₂ y₁ y₂ : ℂ, LinearIndependent ℚ ![x₁, x₂] → LinearIndependent ℚ ![y₁, y₂] →
      IsAlgebraic ℚ (Complex.exp (x₁ * y₂)) → IsAlgebraic ℚ (Complex.exp (x₂ * y₂)) →
      ∃ a ∈ ({x₁, x₂, y₁, y₂, Complex.exp (x₁ * y₁), Complex.exp (x₁ * y₂),
          Complex.exp (x₂ * y₁), Complex.exp (x₂ * y₂)} : Set ℂ),
        ∃ b ∈ ({x₁, x₂, y₁, y₂, Complex.exp (x₁ * y₁), Complex.exp (x₁ * y₂),
            Complex.exp (x₂ * y₁), Complex.exp (x₂ * y₂)} : Set ℂ),
          AlgebraicIndependent ℚ ![a, b] := by
  sorry

/-- Gel'fond's transcendence criterion. -/
theorem transcendence_criterion
    (α : ℂ) (ε : ℝ) (hε : 0 < ε)
    (σ₁ σ₂ : ℝ → ℝ) (hσ₁ : StrictMono σ₁) (hσ₂ : StrictMono σ₂)
    (hσ₁t : Tendsto σ₁ atTop atTop) (hσ₂t : Tendsto σ₂ atTop atTop)
    (a₁ a₂ : ℝ) (ha₁ : 1 ≤ a₁) (ha₂ : 1 ≤ a₂)
    (h₂₁ : ∀ x : ℝ, 0 < x → σ₂ x ≤ σ₁ x)
    (hgrowth₁ : ∀ x : ℝ, 0 < x → σ₁ (x + 1) ≤ a₁ * σ₁ x)
    (hgrowth₂ : ∀ x : ℝ, 0 < x → σ₂ (x + 1) ≤ a₂ * σ₂ x)
    (N₀ : ℕ) (P : ℕ → Polynomial ℤ)
    (hP_ne : ∀ N : ℕ, N₀ < N → P N ≠ 0)
    (hP_height : ∀ N : ℕ, N₀ < N → ∀ i : ℕ, |((P N).coeff i : ℝ)| ≤ Real.exp (σ₁ N))
    (hP_deg : ∀ N : ℕ, N₀ < N → ((P N).natDegree : ℝ) ≤ σ₂ N)
    (hP_small : ∀ N : ℕ, N₀ < N →
      ‖Polynomial.aeval α (P N)‖ <
        Real.exp (-(max (10 + ε) ((4 + ε) * (a₁ * a₂)) * σ₁ N * σ₂ N))) :
    IsAlgebraic ℚ α := by
  sorry

/-- Zeros of an exponential polynomial in a disc (Tijdeman's counting). -/
theorem expPoly_zero_count
    {l : ℕ} (q : Fin l → ℕ) (ω : Fin l → ℂ) (hω : Function.Injective ω)
    (b : (j : Fin l) → Fin (q j) → ℂ) (hb : ∃ j i, b j i ≠ 0)
    (z₀ : ℂ) (ρ : ℝ) (hρ : 0 ≤ ρ) (lam : ℝ) (hlam : 0 < lam)
    (S : Finset ℂ) (hS : ∀ z ∈ S, ‖z - z₀‖ ≤ ρ) :
    (∑ z ∈ S, (analyticOrderNatAt
        (fun w : ℂ => ∑ j, ∑ i : Fin (q j), b j i * w ^ (i : ℕ) * Complex.exp (ω j * w)) z : ℝ))
      < ((∑ j, q j : ℕ) : ℝ) / lam
        + 2 * (1 + ((∑ j, q j : ℕ) : ℝ) ^ lam) / (lam * Real.log ((∑ j, q j : ℕ) : ℝ))
          * (1 + ρ * ⨆ j, ‖ω j‖) := by
  sorry

/-- `e ^ π` is transcendental (Gel'fond 1934). -/
theorem e_pi_transcendence :
    Transcendental ℚ (Real.exp Real.pi) := by
  sorry

/-- Roy's strong six exponentials theorem (Roy 1992), with no hypothesis. -/
theorem strongSixExponentials : StrongSixExponentials := by
  sorry

/-- Roy's rank bound for matrices with entries in `ℒ̃`. -/
theorem roy_rank_bound {d l : ℕ} (M : Matrix (Fin d) (Fin l) ℂ) (hM : ∀ i j, M i j ∈ LogAlgTilde)
    (hd : 0 < d) :
    ∃ (d' l' : ℕ) (P : Matrix (Fin d) (Fin d) ℂ) (Q : Matrix (Fin l) (Fin l) ℂ),
      0 < d' ∧ d' ≤ d ∧ l' ≤ l ∧ IsUnit P.det ∧ IsUnit Q.det ∧
      (∀ i j, P i j ∈ Qbar) ∧ (∀ i j, Q i j ∈ Qbar) ∧
      (∀ (i : Fin d) (j : Fin l), i.val < d' → l' ≤ j.val → (P * M * Q) i j = 0) ∧
      d * l' ≤ M.rank * (d' + l') := by
  sorry

/-! ## Diaz's conjecture -/

/-- The conjecture says exactly that there is no candidate. -/
theorem diaz_iff_no_candidate : DiazModulusConjecture ↔ ¬ ∃ u : ℂ, IsCandidate u := by
  sorry

/-- The strong four exponentials conjecture implies Diaz's conjecture. -/
theorem diaz_of_sfe (hS : StrongFourExponentials) : DiazModulusConjecture := by
  sorry

end Diaz

namespace GelfondSchneider

/-- The Gel'fond–Schneider theorem (1934). -/
theorem gelfond_schneider (b l : ℂ) (hb : IsAlgebraic ℚ b) (hbq : ∀ q : ℚ, b ≠ (q : ℂ))
    (hl : IsAlgebraic ℚ (Complex.exp l)) (hl0 : l ≠ 0) :
    Transcendental ℚ (Complex.exp (b * l)) := by
  sorry

end GelfondSchneider

namespace Transcendence

/-- Baker's theorem on linear forms in logarithms, qualitative, with a constant term. -/
theorem baker_linear_forms_in_logarithms (n : ℕ) (l : Fin n → ℂ)
    (hl : LinearIndependent ℚ l) (hlalg : ∀ i, IsAlgebraic ℚ (Complex.exp (l i)))
    (b₀ : ℂ) (b : Fin n → ℂ) (hb₀ : IsAlgebraic ℚ b₀) (hb : ∀ i, IsAlgebraic ℚ (b i))
    (hne : b₀ ≠ 0 ∨ ∃ i, b i ≠ 0) :
    b₀ + ∑ i, b i * l i ≠ 0 := by
  sorry

/-- One of `e ^ e` and `e ^ (e ^ 2)` is transcendental. -/
theorem exp_e_or_exp_e_sq_transcendental :
    Transcendental ℚ (Complex.exp (Complex.exp 1)) ∨
      Transcendental ℚ (Complex.exp (Complex.exp 1 ^ 2)) := by
  sorry

/-- A Schwarz lemma for Cartesian products. -/
theorem cartesian_schwarz {n : ℕ} (hn : 0 < n) (f : (Fin n → ℂ) → ℂ)
    (hf : AnalyticOnNhd ℂ f Set.univ)
    (E : Fin n → Finset ℂ) {S₀ S₁ : ℕ} (hE : ∀ i, (E i).card = S₁)
    {r R M : ℝ} (hr : 0 < r) (hEr : ∀ i, ∀ ζ ∈ E i, ‖ζ‖ ≤ r) (hR : 5 * r ≤ R)
    (hM : ∀ z ∈ Metric.closedBall (0 : Fin n → ℂ) R, ‖f z‖ ≤ M)
    (hvan : ∀ ξ : Fin n → ℂ, (∀ i, ξ i ∈ E i) → ∀ k < n * S₀, iteratedFDeriv ℂ k f ξ = 0) :
    ∀ z ∈ Metric.closedBall (0 : Fin n → ℂ) r,
      ‖f z‖ ≤ n * (2 * 3 ^ n * r / R) ^ (S₀ * S₁) * M := by
  sorry

/-- The Schneider–Lang theorem for Cartesian products, in the form the library uses. -/
theorem schneider_lang_cartesian {ι : Type*} [Fintype ι] [DecidableEq ι] {d₁ : ℕ}
    (x : Fin d₁ → ι → ℂ) (hxalg : ∀ i ν, IsAlgebraic ℚ (x i ν)) (hxind : LinearIndependent ℚ x)
    (y : ι → ι → ℂ) (hy : LinearIndependent ℂ y)
    (ι₀ : Option ι) (hdim : Fintype.card ι < ι₀.elim 0 (fun _ => 1) + d₁)
    (hy₀ : ∀ k, ι₀ = some k → ∀ j, IsAlgebraic ℚ (y j k))
    (hexp : ∀ i j, IsAlgebraic ℚ (Complex.exp (∑ ν, x i ν * y j ν))) : False := by
  sorry

end Transcendence

/-- The Lindemann–Weierstrass theorem, linear form. -/
theorem linearIndependent_exp {ι : Type*} (u : ι → integralClosure ℚ ℂ) (u_inj : u.Injective) :
    LinearIndependent (integralClosure ℚ ℂ) fun i ↦ Complex.exp (u i) := by
  sorry

/-- The Lindemann–Weierstrass theorem, algebraic independence form. -/
theorem algebraicIndependent_exp {ι : Type*} (u : ι → integralClosure ℚ ℂ)
    (hu : LinearIndependent ℕ u) :
    AlgebraicIndependent (integralClosure ℚ ℂ) fun i ↦ Complex.exp (u i) := by
  sorry
