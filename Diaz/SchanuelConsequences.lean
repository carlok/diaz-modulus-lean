module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.diaz_of_schanuel
public import Diaz.Mirror.pi_transcendental
public import Diaz.Mirror.logAlg_exists_rat_basis

/-! # Consequences of Schanuel's conjecture

Each theorem carries Schanuel's conjecture as the hypothesis `hS : SchanuelConjecture`. Nothing here proves it. -/

public section

namespace Diaz.Consequences

open Complex Set
open IntermediateField.algebraAdjoinAdjoin

set_option synthInstance.maxHeartbeats 800000 in
set_option maxHeartbeats 2000000 in
/-- If `n` numbers `z i` are `ℚ`-linearly independent and every `z i` and `exp (z i)` is algebraic over
`ℚ[t]`, `t` a family of `n` numbers, then Schanuel's conjecture makes `t` algebraically independent. -/
theorem algebraicIndependent_of_schanuel (hS : SchanuelConjecture) {n : ℕ} (z t : Fin n → ℂ)
    (hz : LinearIndependent ℚ z)
    (h1 : ∀ i, IsAlgebraic (Algebra.adjoin ℚ (range t)) (z i))
    (h2 : ∀ i, IsAlgebraic (Algebra.adjoin ℚ (range t)) (exp (z i))) :
    AlgebraicIndependent ℚ t := by
  set R := Algebra.adjoin ℚ (range t) with hR
  have : FaithfulSMul ℚ R := (faithfulSMul_iff_algebraMap_injective ℚ R).mpr (algebraMap ℚ R).injective
  set M : Subalgebra ℚ ℂ := (Subalgebra.algebraicClosure R ℂ).restrictScalars ℚ with hM
  set S' : Set ℂ := range z ∪ range (fun i => exp (z i)) with hS'
  have : FaithfulSMul ℚ (Algebra.adjoin ℚ S') :=
    (faithfulSMul_iff_algebraMap_injective ℚ _).mpr (algebraMap ℚ _).injective
  have hle : Algebra.adjoin ℚ S' ≤ M := by
    refine Algebra.adjoin_le ?_
    rintro x (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · exact h1 i
    · exact h2 i
  have e1 : Algebra.trdeg ℚ (IntermediateField.adjoin ℚ S') = Algebra.trdeg ℚ (Algebra.adjoin ℚ S') := by
    have h : Algebra.trdeg ℚ (Algebra.adjoin ℚ S') +
        Algebra.trdeg (Algebra.adjoin ℚ S') (IntermediateField.adjoin ℚ S') =
        Algebra.trdeg ℚ (IntermediateField.adjoin ℚ S') := trdeg_add_eq ℚ _
    have h0 : Algebra.trdeg (Algebra.adjoin ℚ S') (IntermediateField.adjoin ℚ S') = 0 := trdeg_eq_zero
    rw [← h, h0, add_zero]
  have e2 : Algebra.trdeg ℚ (Algebra.adjoin ℚ S') ≤ Algebra.trdeg ℚ M :=
    trdeg_le_of_injective (Subalgebra.inclusion hle) (Subalgebra.inclusion_injective hle)
  have e3 : Algebra.trdeg ℚ M = Algebra.trdeg ℚ R := by
    have h : Algebra.trdeg ℚ R + Algebra.trdeg R (Subalgebra.algebraicClosure R ℂ) =
        Algebra.trdeg ℚ (Subalgebra.algebraicClosure R ℂ) := trdeg_add_eq ℚ _
    have h0 : Algebra.trdeg R (Subalgebra.algebraicClosure R ℂ) = 0 := trdeg_eq_zero
    rw [h0, add_zero] at h
    exact h.symm
  have hn : (n : Cardinal) ≤ Algebra.trdeg ℚ R := (hS n z hz).trans (e1 ▸ e2.trans e3.le)
  let t' : Fin n → R := fun i => ⟨t i, Algebra.subset_adjoin (mem_range_self i)⟩
  have htop : Algebra.adjoin ℚ (range t') = ⊤ := by
    have : range t' = ((↑) : R → ℂ) ⁻¹' range t := by
      ext x
      constructor
      · rintro ⟨i, rfl⟩; exact ⟨i, rfl⟩
      · rintro ⟨i, hi⟩; exact ⟨i, Subtype.ext hi⟩
    rw [this]; exact Algebra.adjoin_adjoin_coe_preimage
  have : Algebra.IsAlgebraic (Algebra.adjoin ℚ (range t')) R :=
    ⟨fun x => isAlgebraic_algebraMap (⟨x, htop ▸ Algebra.mem_top⟩ : Algebra.adjoin ℚ (range t'))⟩
  have hb := Algebra.IsAlgebraic.isTranscendenceBasis_of_le_trdeg_of_finite ℚ t' (by simpa using hn)
  exact hb.1.map' (f := R.val) Subtype.val_injective

section tools
variable {n : ℕ} {t : Fin n → ℂ}

theorem alg_gen (i : Fin n) : IsAlgebraic (Algebra.adjoin ℚ (range t)) (t i) :=
  isAlgebraic_algebraMap (⟨t i, Algebra.subset_adjoin (mem_range_self i)⟩ : Algebra.adjoin ℚ (range t))

theorem alg_of {x : ℂ} (h : IsAlgebraic ℚ x) : IsAlgebraic (Algebra.adjoin ℚ (range t)) x :=
  h.extendScalars (algebraMap ℚ (Algebra.adjoin ℚ (range t))).injective

theorem algI : IsAlgebraic ℚ I := ⟨Polynomial.X ^ 2 + 1, by
  intro h; simpa using congrArg (Polynomial.eval 0) h, by simp⟩
end tools

/-- Logarithms of algebraic numbers that are linearly independent over `ℚ` are algebraically independent. -/
theorem logarithms (hS : SchanuelConjecture) {n : ℕ} (l : Fin n → ℂ) (hl : LinearIndependent ℚ l)
    (h : ∀ i, IsAlgebraic ℚ (exp (l i))) : AlgebraicIndependent ℚ l :=
  algebraicIndependent_of_schanuel hS l l hl alg_gen fun i => alg_of (h i)

/-- `e`, `π` and `e^π` are algebraically independent. -/
theorem e_pi_exp_pi (hS : SchanuelConjecture) :
    AlgebraicIndependent ℚ ![exp 1, (Real.pi : ℂ), exp Real.pi] := by
  refine algebraicIndependent_of_schanuel hS ![1, (Real.pi : ℂ), Real.pi * I] _ ?_ ?_ ?_
  · rw [Fintype.linearIndependent_iff]
    intro g hg
    simp only [Fin.sum_univ_three, Matrix.cons_val, Rat.smul_def] at hg
    have hi := congrArg Complex.im hg
    have hr := congrArg Complex.re hg
    simp [Real.pi_ne_zero] at hi hr
    have h1 : g 1 = 0 := by
      by_contra h
      refine irrational_pi ⟨-g 0 / g 1, ?_⟩
      have : (g 1 : ℝ) ≠ 0 := by exact_mod_cast h
      push_cast; field_simp; linarith
    have h0 : g 0 = 0 := by simpa [h1] using hr
    intro i; fin_cases i <;> simp [h0, h1, hi]
  · intro i; fin_cases i
    · exact alg_of isAlgebraic_one
    · exact alg_gen (t := ![exp 1, (Real.pi : ℂ), exp Real.pi]) 1
    · exact (alg_gen (t := ![exp 1, (Real.pi : ℂ), exp Real.pi]) 1).mul (alg_of algI)
  · intro i; fin_cases i
    · exact alg_gen (t := ![exp 1, (Real.pi : ℂ), exp Real.pi]) 0
    · exact alg_gen (t := ![exp 1, (Real.pi : ℂ), exp Real.pi]) 2
    · simpa using alg_of (isAlgebraic_one.neg)


theorem li_of_re_im {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) : LinearIndependent ℚ ![(a : ℂ), b * I] := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  simp only [Fin.sum_univ_two, Matrix.cons_val, Rat.smul_def] at hg
  have hi := congrArg Complex.im hg
  have hr := congrArg Complex.re hg
  simp [ha, hb] at hi hr
  intro i; fin_cases i <;> simp [hr, hi]

theorem li_of_irrational {x : ℝ} (hx : Irrational x) : LinearIndependent ℚ ![(1 : ℂ), x] := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  simp only [Fin.sum_univ_two, Matrix.cons_val, Rat.smul_def] at hg
  have hr := congrArg Complex.re hg
  simp at hr
  have h1 : g 1 = 0 := by
    by_contra h
    refine hx ⟨-g 0 / g 1, ?_⟩
    have : (g 1 : ℝ) ≠ 0 := by exact_mod_cast h
    push_cast; field_simp; linarith
  have h0 : g 0 = 0 := by simpa [h1] using hr
  intro i; fin_cases i <;> simp [h0, h1]

theorem irrational_of_transcendental {x : ℝ} (h : Transcendental ℚ (x : ℂ)) : Irrational x := by
  rintro ⟨q, rfl⟩
  exact h (by simpa using isAlgebraic_algebraMap (R := ℚ) (A := ℂ) q)

/-- `e` and `π` are algebraically independent. -/
theorem e_pi (hS : SchanuelConjecture) : AlgebraicIndependent ℚ ![exp 1, (Real.pi : ℂ)] := by
  have h := (e_pi_exp_pi hS).comp ![0, 1] (by decide)
  convert h using 1
  ext i; fin_cases i <;> rfl

/-- `e + π` is transcendental. -/
theorem e_add_pi (hS : SchanuelConjecture) : Transcendental ℚ (exp 1 + Real.pi) := by
  let t : Fin 2 → ℂ := ![exp 1 + Real.pi, (Real.pi : ℂ)]
  have hp := alg_gen (t := t) 1
  refine (algebraicIndependent_of_schanuel hS ![((1 : ℝ) : ℂ), Real.pi * I] t
    (li_of_re_im one_ne_zero Real.pi_ne_zero) ?_ ?_).transcendental 0
  · intro i; fin_cases i
    · simpa using alg_of (t := t) isAlgebraic_one
    · exact hp.mul (alg_of algI)
  · intro i; fin_cases i
    · simpa [t] using (alg_gen (t := t) 0).sub hp
    · simpa using alg_of (t := t) (isAlgebraic_one.neg)

/-- `e π` is transcendental. -/
theorem e_mul_pi (hS : SchanuelConjecture) : Transcendental ℚ (exp 1 * Real.pi) := by
  let t : Fin 2 → ℂ := ![exp 1 * Real.pi, (Real.pi : ℂ)]
  have hp := alg_gen (t := t) 1
  have h0 : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  refine (algebraicIndependent_of_schanuel hS ![((1 : ℝ) : ℂ), Real.pi * I] t
    (li_of_re_im one_ne_zero Real.pi_ne_zero) ?_ ?_).transcendental 0
  · intro i; fin_cases i
    · simpa using alg_of (t := t) isAlgebraic_one
    · exact hp.mul (alg_of algI)
  · intro i; fin_cases i
    · simpa [t, h0] using (alg_gen (t := t) 0).mul hp.inv
    · simpa using alg_of (t := t) (isAlgebraic_one.neg)

/-- `e` and `e^e` are algebraically independent; so `e^e` is transcendental. -/
theorem e_exp_e (hS : SchanuelConjecture) : AlgebraicIndependent ℚ ![exp 1, exp (exp 1)] := by
  let t : Fin 2 → ℂ := ![exp 1, exp (exp 1)]
  have he : Irrational (Real.exp 1) :=
    irrational_of_transcendental (by simpa using (e_pi hS).transcendental 0)
  refine algebraicIndependent_of_schanuel hS ![1, ((Real.exp 1 : ℝ) : ℂ)] t (li_of_irrational he) ?_ ?_
  · intro i; fin_cases i
    · exact alg_of isAlgebraic_one
    · simpa [t] using alg_gen (t := t) 0
  · intro i; fin_cases i
    · exact alg_gen (t := t) 0
    · simpa [t] using alg_gen (t := t) 1

/-- `π` and `e^(π²)` are algebraically independent. -/
theorem pi_exp_pi_sq (hS : SchanuelConjecture) :
    AlgebraicIndependent ℚ ![(Real.pi : ℂ), exp ((Real.pi : ℂ) ^ 2)] := by
  let t : Fin 2 → ℂ := ![(Real.pi : ℂ), exp ((Real.pi : ℂ) ^ 2)]
  refine algebraicIndependent_of_schanuel hS ![((Real.pi ^ 2 : ℝ) : ℂ), Real.pi * I] t
    (li_of_re_im (pow_ne_zero 2 Real.pi_ne_zero) Real.pi_ne_zero) ?_ ?_
  · intro i; fin_cases i
    · simpa [t] using (alg_gen (t := t) 0).pow 2
    · exact (alg_gen (t := t) 0).mul (alg_of algI)
  · intro i; fin_cases i
    · simpa [t] using alg_gen (t := t) 1
    · simpa using alg_of (t := t) (isAlgebraic_one.neg)

/-- `π` and `log π` are algebraically independent. -/
theorem pi_log_pi (hS : SchanuelConjecture) :
    AlgebraicIndependent ℚ ![(Real.pi : ℂ), (Real.log Real.pi : ℂ)] := by
  let t : Fin 2 → ℂ := ![(Real.pi : ℂ), (Real.log Real.pi : ℂ)]
  have hl : Real.log Real.pi ≠ 0 := (Real.log_pos (by linarith [Real.pi_gt_three])).ne'
  refine algebraicIndependent_of_schanuel hS ![((Real.log Real.pi : ℝ) : ℂ), Real.pi * I] t
    (li_of_re_im hl Real.pi_ne_zero) ?_ ?_
  · intro i; fin_cases i
    · exact alg_gen (t := t) 1
    · exact (alg_gen (t := t) 0).mul (alg_of algI)
  · intro i; fin_cases i
    · have : exp ((Real.log Real.pi : ℝ) : ℂ) = Real.pi := by
        rw [← Complex.ofReal_exp, Real.exp_log Real.pi_pos]
      simpa [this, t] using alg_gen (t := t) 0
    · simpa using alg_of (t := t) (isAlgebraic_one.neg)

/-- `e`, `log π` and `π` are algebraically independent. -/
theorem e_log_pi_pi (hS : SchanuelConjecture) :
    AlgebraicIndependent ℚ ![exp 1, (Real.log Real.pi : ℂ), (Real.pi : ℂ)] := by
  let t : Fin 3 → ℂ := ![exp 1, (Real.log Real.pi : ℂ), Real.pi]
  have hl : Irrational (Real.log Real.pi) :=
    irrational_of_transcendental (by simpa using (pi_log_pi hS).transcendental 1)
  have h : AlgebraicIndependent ℚ t := by
    refine algebraicIndependent_of_schanuel hS ![1, (Real.log Real.pi : ℂ), Real.pi * I] t ?_ ?_ ?_
    · rw [Fintype.linearIndependent_iff]
      intro g hg
      simp only [Fin.sum_univ_three, Matrix.cons_val, Rat.smul_def] at hg
      have hi := congrArg Complex.im hg
      simp [Real.pi_ne_zero] at hi
      have h2 := Fintype.linearIndependent_iff.mp (li_of_irrational hl) ![g 0, g 1]
        (by simpa [Fin.sum_univ_two, Rat.smul_def, hi] using hg)
      intro i; fin_cases i
      · simpa using h2 0
      · simpa using h2 1
      · simpa using hi
    · intro i; fin_cases i
      · exact alg_of isAlgebraic_one
      · exact alg_gen (t := t) 1
      · exact (alg_gen (t := t) 2).mul (alg_of algI)
    · intro i; fin_cases i
      · exact alg_gen (t := t) 0
      · have : exp ((Real.log Real.pi : ℝ) : ℂ) = Real.pi := by
          rw [← Complex.ofReal_exp, Real.exp_log Real.pi_pos]
        simpa [this, t] using alg_gen (t := t) 2
      · simpa using alg_of (t := t) (isAlgebraic_one.neg)
  exact h

/-- `e`, `log π`, `π`, `e^π` and `π^e` are algebraically independent; so `π^e` is transcendental. -/
theorem five_constants (hS : SchanuelConjecture) :
    AlgebraicIndependent ℚ ![exp 1, (Real.log Real.pi : ℂ), (Real.pi : ℂ), exp Real.pi,
      ((Real.pi ^ Real.exp 1 : ℝ) : ℂ)] := by
  set t : Fin 5 → ℂ := ![exp 1, (Real.log Real.pi : ℂ), (Real.pi : ℂ), exp Real.pi,
    ((Real.pi ^ Real.exp 1 : ℝ) : ℂ)] with ht
  refine algebraicIndependent_of_schanuel hS
    ![1, (Real.log Real.pi : ℂ), exp 1 * (Real.log Real.pi : ℂ), Real.pi, Real.pi * I] t ?_ ?_ ?_
  · rw [Fintype.linearIndependent_iff]
    intro g hg
    simp only [Fin.sum_univ_five, Matrix.cons_val, Rat.smul_def] at hg
    have he : exp 1 = ((Real.exp 1 : ℝ) : ℂ) := by simp
    have hi := congrArg Complex.im hg
    rw [he] at hi
    simp [Real.pi_ne_zero, -Complex.ofReal_exp] at hi
    let q : MvPolynomial (Fin 3) ℚ := MvPolynomial.C (g 0) + MvPolynomial.C (g 1) * MvPolynomial.X 1 +
      MvPolynomial.C (g 2) * (MvPolynomial.X 0 * MvPolynomial.X 1) + MvPolynomial.C (g 3) * MvPolynomial.X 2
    have hq : q = 0 := by
      refine (algebraicIndependent_iff.mp (e_log_pi_pi hS)) q ?_
      simp only [q, map_add, map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X, Matrix.cons_val]
      simpa [hi] using hg
    have a0 := congrArg (MvPolynomial.eval ![0, 0, 0]) hq
    have a1 := congrArg (MvPolynomial.eval ![0, 1, 0]) hq
    have a2 := congrArg (MvPolynomial.eval ![1, 1, 0]) hq
    have a3 := congrArg (MvPolynomial.eval ![0, 0, 1]) hq
    simp [q] at a0 a1 a2 a3
    have b1 : g 1 = 0 := by linarith
    have b2 : g 2 = 0 := by linarith
    have b3 : g 3 = 0 := by linarith
    intro i; fin_cases i <;> simp [a0, b1, b2, b3, hi]
  · intro i; fin_cases i
    · exact alg_of isAlgebraic_one
    · exact alg_gen (t := t) 1
    · exact (alg_gen (t := t) 0).mul (alg_gen (t := t) 1)
    · exact alg_gen (t := t) 2
    · exact (alg_gen (t := t) 2).mul (alg_of algI)
  · intro i; fin_cases i
    · exact alg_gen (t := t) 0
    · have : exp ((Real.log Real.pi : ℝ) : ℂ) = Real.pi := by
        rw [← Complex.ofReal_exp, Real.exp_log Real.pi_pos]
      simpa [this, t] using alg_gen (t := t) 2
    · have : exp (exp 1 * ((Real.log Real.pi : ℝ) : ℂ)) = ((Real.pi ^ Real.exp 1 : ℝ) : ℂ) := by
        rw [Real.rpow_def_of_pos Real.pi_pos]; push_cast; rw [mul_comm]
      have h3 := alg_gen (t := t) 4
      change IsAlgebraic _ (exp (exp 1 * ((Real.log Real.pi : ℝ) : ℂ)))
      rw [this]; exact h3
    · exact alg_gen (t := t) 3
    · simpa using alg_of (t := t) (isAlgebraic_one.neg)

/-- Gel'fond's conjecture on powers: if `l ≠ 0`, `exp l` is algebraic and `β` is algebraic with
`1, β, …, β^d` linearly independent over `ℚ`, then `l, exp (l β), …, exp (l β^d)` are algebraically
independent. With `l = log α`, these are `log α, α^β, …, α^(β^d)`. -/
theorem gelfond_powers (hS : SchanuelConjecture) {d : ℕ} {l β : ℂ} (hl : l ≠ 0)
    (hα : IsAlgebraic ℚ (exp l)) (hβ : IsAlgebraic ℚ β)
    (hd : LinearIndependent ℚ fun i : Fin (d + 1) => β ^ (i : ℕ)) :
    AlgebraicIndependent ℚ (Fin.cons l fun i : Fin d => exp (l * β ^ ((i : ℕ) + 1)) : Fin (d + 1) → ℂ) := by
  set t : Fin (d + 1) → ℂ := Fin.cons l fun i : Fin d => exp (l * β ^ ((i : ℕ) + 1)) with ht
  refine algebraicIndependent_of_schanuel hS (fun i => l * β ^ (i : ℕ)) t ?_ ?_ ?_
  · have := hd.map' (LinearMap.mulLeft ℚ l) (LinearMap.ker_eq_bot.mpr (mul_right_injective₀ hl))
    simpa [Function.comp_def] using this
  · intro i
    exact (by simpa [ht] using alg_gen (t := t) 0 : IsAlgebraic _ l).mul (alg_of (hβ.pow _))
  · intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · simpa using alg_of (t := t) hα
    · simpa [ht] using alg_gen (t := t) j.succ


/-! ### Statements left open in this library, settled by Schanuel's conjecture -/

theorem transcendental_of_log (hS : SchanuelConjecture) {l : ℂ} (hl : l ≠ 0)
    (he : IsAlgebraic ℚ (exp l)) : Transcendental ℚ l := by
  have h := logarithms hS ![l] (by rw [linearIndependent_unique_iff]; simpa using hl)
    (fun i => by fin_cases i; simpa using he)
  simpa using h.transcendental 0

theorem ratAlg (q : ℚ) : IsAlgebraic ℚ (q : ℂ) := by
  simpa using isAlgebraic_algebraMap (R := ℚ) (A := ℂ) q

theorem twoAlg : IsAlgebraic ℚ (2 : ℂ) := by simpa using ratAlg 2

/-- **(S).** For algebraic `γ ≠ 0`, `e^{γ/(πi)}` is transcendental, and algebraically independent of `π`.
At `γ = i` and `γ = -1` this is `e^{1/π}` and `e^{i/π}`. -/
theorem recip_pi (hS : SchanuelConjecture) {γ : ℂ} (hγ : IsAlgebraic ℚ γ) (h0 : γ ≠ 0) :
    AlgebraicIndependent ℚ ![(Real.pi : ℂ), exp (γ / (Real.pi * I))] := by
  let t : Fin 2 → ℂ := ![(Real.pi : ℂ), exp (γ / (Real.pi * I))]
  have hp : (Real.pi : ℂ) * I ≠ 0 := mul_ne_zero (by exact_mod_cast Real.pi_ne_zero) I_ne_zero
  have hpi := (alg_gen (t := t) 0).mul (alg_of (t := t) algI)
  refine algebraicIndependent_of_schanuel hS ![(Real.pi : ℂ) * I, γ / (Real.pi * I)] t ?_ ?_ ?_
  · rw [Fintype.linearIndependent_iff]
    intro g hg
    simp only [Fin.sum_univ_two, Matrix.cons_val, Rat.smul_def] at hg
    have hg' : (g 0 : ℂ) * ((Real.pi : ℂ) * I) ^ 2 + g 1 * γ = 0 := by
      field_simp at hg; linear_combination hg
    have h1 : g 0 = 0 := by
      by_contra h
      apply Diaz.pi_transcendental
      have hsq : ((Real.pi : ℂ) * I) ^ 2 = -(Real.pi : ℂ) ^ 2 := by ring_nf; simp
      have : ((Real.pi : ℝ) : ℂ) ^ 2 = (g 1 : ℂ) * γ / (g 0 : ℂ) := by
        have : (g 0 : ℂ) ≠ 0 := by exact_mod_cast h
        field_simp; linear_combination (-1 : ℂ) * hg' + (g 0 : ℂ) * hsq
      refine IsAlgebraic.of_pow (n := 2) two_pos ?_
      rw [this, div_eq_mul_inv]
      exact ((ratAlg (g 1)).mul hγ).mul (ratAlg (g 0)).inv
    have h2 : g 1 = 0 := by
      simp [h1] at hg'
      rcases hg' with h | h
      · exact h
      · exact absurd h h0
    intro i; fin_cases i <;> simp [h1, h2]
  · intro i; fin_cases i
    · exact hpi
    · rw [div_eq_mul_inv]; exact (alg_of (t := t) hγ).mul hpi.inv
  · intro i; fin_cases i
    · simpa using alg_of (t := t) (isAlgebraic_one.neg)
    · exact alg_gen (t := t) 1

theorem exp_one_div_pi (hS : SchanuelConjecture) : Transcendental ℚ (exp (1 / (Real.pi : ℂ))) := by
  have hp : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have h := (recip_pi hS (γ := I) algI I_ne_zero).transcendental 1
  have e : I / ((Real.pi : ℂ) * I) = 1 / (Real.pi : ℂ) := by field_simp
  simpa [e] using h

theorem exp_I_div_pi (hS : SchanuelConjecture) : Transcendental ℚ (exp (I / (Real.pi : ℂ))) := by
  have hp : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have h := (recip_pi hS (γ := -1) isAlgebraic_one.neg (by norm_num)).transcendental 1
  have e : -1 / ((Real.pi : ℂ) * I) = I / (Real.pi : ℂ) := by
    field_simp; rw [show I ^ 2 = -1 from I_sq]
  simpa [e] using h

/-- **e^{iπ³}** is transcendental, and algebraically independent of `π`. -/
theorem pi_exp_I_pi_cube (hS : SchanuelConjecture) :
    AlgebraicIndependent ℚ ![(Real.pi : ℂ), exp (I * (Real.pi : ℂ) ^ 3)] := by
  let t : Fin 2 → ℂ := ![(Real.pi : ℂ), exp (I * (Real.pi : ℂ) ^ 3)]
  have hp := alg_gen (t := t) 0
  refine algebraicIndependent_of_schanuel hS ![(Real.pi : ℂ) * I, I * (Real.pi : ℂ) ^ 3] t ?_ ?_ ?_
  · rw [Fintype.linearIndependent_iff]
    intro g hg
    simp only [Fin.sum_univ_two, Matrix.cons_val, Rat.smul_def] at hg
    rw [show I * (Real.pi : ℂ) ^ 3 = ((Real.pi ^ 3 : ℝ) : ℂ) * I by push_cast; ring] at hg
    have hi := congrArg Complex.im hg
    simp at hi
    rw [show ((Real.pi : ℂ) ^ 3).re = Real.pi ^ 3 by rw [← Complex.ofReal_pow, Complex.ofReal_re]] at hi
    have hπ : Real.pi * ((g 0 : ℝ) + (g 1 : ℝ) * Real.pi ^ 2) = 0 := by linear_combination hi
    rcases mul_eq_zero.mp hπ with h | h
    · exact absurd h Real.pi_ne_zero
    have h2 : g 1 = 0 := by
      by_contra hn
      apply Diaz.pi_transcendental
      refine IsAlgebraic.of_pow (n := 2) two_pos ?_
      have : ((Real.pi : ℝ) : ℂ) ^ 2 = ((-(g 0) / g 1 : ℚ) : ℂ) := by
        have : (g 1 : ℝ) ≠ 0 := by exact_mod_cast hn
        have h' : (Real.pi : ℝ) ^ 2 = ((-(g 0) / g 1 : ℚ) : ℝ) := by push_cast; field_simp; linarith
        exact_mod_cast h'
      rw [this]; exact ratAlg _
    have h1 : g 0 = 0 := by simpa [h2] using h
    intro i; fin_cases i <;> simp [h1, h2]
  · intro i; fin_cases i
    · exact hp.mul (alg_of algI)
    · exact (alg_of (t := t) algI).mul (hp.pow 3)
  · intro i; fin_cases i
    · simpa using alg_of (t := t) (isAlgebraic_one.neg)
    · exact alg_gen (t := t) 1

/-- **Item (1) of the companion note.** For real `t ≠ 0` with `e^t` algebraic, `√(t² + π²)` is transcendental
(and `t² + π²` too: `sq_add_pi_sq`). At `t = log 2`: `√((log 2)² + π²)` is transcendental. -/
theorem sqrt_sq_add_pi_sq (hS : SchanuelConjecture) {t : ℝ} (ht : t ≠ 0)
    (he : IsAlgebraic ℚ (exp (t : ℂ))) : Transcendental ℚ ((Real.sqrt (t ^ 2 + Real.pi ^ 2) : ℝ) : ℂ) := by
  set r := Real.sqrt (t ^ 2 + Real.pi ^ 2) with hr
  have hr2 : r ^ 2 = t ^ 2 + Real.pi ^ 2 := Real.sq_sqrt (by positivity)
  let f : Fin 2 → ℂ := ![(t : ℂ), (r : ℂ)]
  have h0 := alg_gen (t := f) 0
  have h1 := alg_gen (t := f) 1
  have hpi : IsAlgebraic (Algebra.adjoin ℚ (range f)) ((Real.pi : ℂ) * I) := by
    refine IsAlgebraic.of_pow (n := 2) two_pos ?_
    have : ((Real.pi : ℂ) * I) ^ 2 = (t : ℂ) ^ 2 - (r : ℂ) ^ 2 := by
      have : ((r ^ 2 : ℝ) : ℂ) = ((t ^ 2 + Real.pi ^ 2 : ℝ) : ℂ) := by rw [hr2]
      push_cast at this; rw [this]; ring_nf; simp
    rw [this]; exact (h0.pow 2).sub (h1.pow 2)
  have h := algebraicIndependent_of_schanuel hS ![(t : ℂ), Real.pi * I] f
    (li_of_re_im ht Real.pi_ne_zero) (fun i => by fin_cases i; exacts [h0, hpi])
    (fun i => by fin_cases i; exacts [alg_of he, by simpa using alg_of (t := f) (isAlgebraic_one.neg)])
  simpa [f] using h.transcendental 1

theorem sqrt_log_two_sq_add_pi_sq (hS : SchanuelConjecture) :
    Transcendental ℚ ((Real.sqrt (Real.log 2 ^ 2 + Real.pi ^ 2) : ℝ) : ℂ) := by
  refine sqrt_sq_add_pi_sq hS (Real.log_pos one_lt_two).ne' ?_
  have : exp ((Real.log 2 : ℝ) : ℂ) = 2 := by
    rw [← Complex.ofReal_exp, Real.exp_log two_pos]; norm_num
  rw [this]; exact twoAlg

/-- **Products of logarithms.** For non-zero logarithms `l, m` of algebraic numbers, `e^{lm}` is transcendental.
So `2^{log 2}`, `2^{log 3}` and `e^{π²}` are. -/
theorem exp_mul_logs (hS : SchanuelConjecture) {l m : ℂ} (hl : l ≠ 0) (hm : m ≠ 0)
    (el : IsAlgebraic ℚ (exp l)) (em : IsAlgebraic ℚ (exp m)) : Transcendental ℚ (exp (l * m)) := by
  by_cases hind : LinearIndependent ℚ ![l, m]
  · have hlm := logarithms hS ![l, m] hind (fun i => by fin_cases i <;> simpa)
    let f : Fin 3 → ℂ := ![l, m, exp (l * m)]
    have h := algebraicIndependent_of_schanuel hS ![l, m, l * m] f ?_ ?_ ?_
    · simpa [f] using h.transcendental 2
    · rw [Fintype.linearIndependent_iff]
      intro g hg
      simp only [Fin.sum_univ_three, Matrix.cons_val, Rat.smul_def] at hg
      let q : MvPolynomial (Fin 2) ℚ := MvPolynomial.C (g 0) * MvPolynomial.X 0 +
        MvPolynomial.C (g 1) * MvPolynomial.X 1 + MvPolynomial.C (g 2) * (MvPolynomial.X 0 * MvPolynomial.X 1)
      have hq : q = 0 := (algebraicIndependent_iff.mp hlm) q (by simpa [q] using hg)
      have a0 := congrArg (MvPolynomial.eval ![1, 0]) hq
      have a1 := congrArg (MvPolynomial.eval ![0, 1]) hq
      have a2 := congrArg (MvPolynomial.eval ![1, 1]) hq
      simp [q] at a0 a1 a2
      intro i; fin_cases i <;> simp <;> linarith
    · intro i; fin_cases i
      · exact alg_gen (t := f) 0
      · exact alg_gen (t := f) 1
      · exact (alg_gen (t := f) 0).mul (alg_gen (t := f) 1)
    · intro i; fin_cases i
      · exact alg_of el
      · exact alg_of em
      · exact alg_gen (t := f) 2
  · rw [LinearIndependent.pair_iff] at hind
    push Not at hind
    obtain ⟨a, b, hab, hnz⟩ := hind
    simp only [Rat.smul_def] at hab
    have hb : b ≠ 0 := by
      rintro rfl; simp at hab; rcases hab with h | h
      · exact hnz (by exact_mod_cast h) rfl
      · exact hl h
    have hmq : m = (-(a / b) : ℚ) * l := by
      have : (b : ℂ) ≠ 0 := by exact_mod_cast hb
      push_cast; field_simp; linear_combination hab
    set q : ℚ := -(a / b)
    have hq : q ≠ 0 := by rintro hq0; rw [hq0] at hmq; simp at hmq; exact hm hmq
    have hlt := transcendental_of_log hS hl el
    let f : Fin 2 → ℂ := ![l, exp (l * m)]
    have h := algebraicIndependent_of_schanuel hS ![l, (q : ℂ) * l ^ 2] f ?_ ?_ ?_
    · simpa [f] using h.transcendental 1
    · rw [Fintype.linearIndependent_iff]
      intro g hg
      simp only [Fin.sum_univ_two, Matrix.cons_val, Rat.smul_def] at hg
      have hg' : l * ((g 0 : ℂ) + (g 1 * q : ℚ) * l) = 0 := by push_cast; linear_combination hg
      rcases mul_eq_zero.mp hg' with h | h
      · exact absurd h hl
      have h1 : g 1 * q = 0 := by
        by_contra hn
        apply hlt
        have : l = (-(g 0) / (g 1 * q) : ℚ) := by
          have : ((g 1 * q : ℚ) : ℂ) ≠ 0 := by exact_mod_cast hn
          push_cast at this h ⊢; rw [eq_div_iff this]; linear_combination h
        rw [this]; exact ratAlg _
      have h1' : g 1 = 0 := by simpa [hq] using h1
      have h0 : g 0 = 0 := by simpa [h1'] using h
      intro i; fin_cases i <;> simp [h0, h1']
    · intro i; fin_cases i
      · exact alg_gen (t := f) 0
      · exact (alg_of (isAlgebraic_algebraMap q)).mul ((alg_gen (t := f) 0).pow 2)
    · intro i; fin_cases i
      · exact alg_of el
      · have : (q : ℂ) * l ^ 2 = l * m := by rw [hmq]; ring
        simpa [this, f] using alg_gen (t := f) 1

theorem two_pow_log_two (hS : SchanuelConjecture) :
    Transcendental ℚ (exp (((Real.log 2 : ℝ) : ℂ) * ((Real.log 2 : ℝ) : ℂ))) := by
  have e : exp ((Real.log 2 : ℝ) : ℂ) = 2 := by rw [← Complex.ofReal_exp, Real.exp_log two_pos]; norm_num
  have h0 : ((Real.log 2 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.log_pos one_lt_two).ne'
  have ha : IsAlgebraic ℚ (exp ((Real.log 2 : ℝ) : ℂ)) := by rw [e]; exact twoAlg
  exact exp_mul_logs hS h0 h0 ha ha

theorem exp_pi_sq (hS : SchanuelConjecture) : Transcendental ℚ (exp ((Real.pi : ℂ) ^ 2)) := by
  simpa using (pi_exp_pi_sq hS).transcendental 1


theorem sq_add_pi_sq (hS : SchanuelConjecture) {t : ℝ} (ht : t ≠ 0)
    (he : IsAlgebraic ℚ (exp (t : ℂ))) : Transcendental ℚ ((t ^ 2 + Real.pi ^ 2 : ℝ) : ℂ) := by
  intro h
  apply sqrt_sq_add_pi_sq hS ht he
  refine IsAlgebraic.of_pow (n := 2) two_pos ?_
  rw [← Complex.ofReal_pow, Real.sq_sqrt (by positivity)]
  exact h

/-- **a^π.** For real `t ≠ 0` with `e^t` algebraic, `t`, `π` and `e^{πt}` are algebraically independent;
at `t = log 2`, `2^π` is transcendental. -/
theorem log_pi_exp_pi_mul (hS : SchanuelConjecture) {t : ℝ} (ht : t ≠ 0)
    (he : IsAlgebraic ℚ (exp (t : ℂ))) :
    AlgebraicIndependent ℚ ![(t : ℂ), (Real.pi : ℂ), exp ((Real.pi : ℂ) * t)] := by
  let f : Fin 3 → ℂ := ![(t : ℂ), (Real.pi : ℂ), exp ((Real.pi : ℂ) * t)]
  refine algebraicIndependent_of_schanuel hS ![(t : ℂ), (Real.pi : ℂ) * I, (Real.pi : ℂ) * t] f ?_ ?_ ?_
  · rw [Fintype.linearIndependent_iff]
    intro g hg
    simp only [Fin.sum_univ_three, Matrix.cons_val, Rat.smul_def] at hg
    rw [show (Real.pi : ℂ) * t = ((Real.pi * t : ℝ) : ℂ) by push_cast; ring] at hg
    have hi := congrArg Complex.im hg
    have hr := congrArg Complex.re hg
    simp [Real.pi_ne_zero] at hi hr
    have hr' : t * ((g 0 : ℝ) + g 2 * Real.pi) = 0 := by linear_combination hr
    rcases mul_eq_zero.mp hr' with h | h
    · exact absurd h ht
    have h2 : g 2 = 0 := by
      by_contra hn
      refine irrational_pi ⟨-g 0 / g 2, ?_⟩
      have : (g 2 : ℝ) ≠ 0 := by exact_mod_cast hn
      push_cast; field_simp; linarith
    have h0 : g 0 = 0 := by simpa [h2] using h
    intro i; fin_cases i <;> simp [h0, h2, hi]
  · intro i; fin_cases i
    · exact alg_gen (t := f) 0
    · exact (alg_gen (t := f) 1).mul (alg_of algI)
    · exact (alg_gen (t := f) 1).mul (alg_gen (t := f) 0)
  · intro i; fin_cases i
    · exact alg_of he
    · simpa using alg_of (t := f) (isAlgebraic_one.neg)
    · exact alg_gen (t := f) 2

theorem two_pow_pi (hS : SchanuelConjecture) :
    Transcendental ℚ (exp ((Real.pi : ℂ) * ((Real.log 2 : ℝ) : ℂ))) := by
  have e : exp ((Real.log 2 : ℝ) : ℂ) = 2 := by rw [← Complex.ofReal_exp, Real.exp_log two_pos]; norm_num
  have h := (log_pi_exp_pi_mul hS (Real.log_pos one_lt_two).ne' (by rw [e]; exact twoAlg)).transcendental 2
  simpa using h


/-! ### Quotients of products of logarithms -/

/-- For algebraically independent logarithms `l, m` of algebraic numbers, `l`, `m` and `e^{l²/m}` are
algebraically independent. -/
theorem exp_sq_div (hS : SchanuelConjecture) {l m : ℂ} (hlm : AlgebraicIndependent ℚ ![l, m])
    (el : IsAlgebraic ℚ (exp l)) (em : IsAlgebraic ℚ (exp m)) :
    AlgebraicIndependent ℚ ![l, m, exp (l ^ 2 / m)] := by
  have hm : m ≠ 0 := by
    intro h0
    have := hlm.transcendental 1
    simp [h0] at this
    exact this isAlgebraic_zero
  let f : Fin 3 → ℂ := ![l, m, exp (l ^ 2 / m)]
  refine algebraicIndependent_of_schanuel hS ![l, m, l ^ 2 / m] f ?_ ?_ ?_
  · rw [Fintype.linearIndependent_iff]
    intro g hg
    simp only [Fin.sum_univ_three, Matrix.cons_val, Rat.smul_def] at hg
    have hg' : (g 0 : ℂ) * (l * m) + g 1 * m ^ 2 + g 2 * l ^ 2 = 0 := by
      field_simp at hg; linear_combination hg
    let q : MvPolynomial (Fin 2) ℚ := MvPolynomial.C (g 0) * (MvPolynomial.X 0 * MvPolynomial.X 1) +
      MvPolynomial.C (g 1) * MvPolynomial.X 1 ^ 2 + MvPolynomial.C (g 2) * MvPolynomial.X 0 ^ 2
    have hq : q = 0 := (algebraicIndependent_iff.mp hlm) q (by simpa [q] using hg')
    have a0 := congrArg (MvPolynomial.eval ![1, 1]) hq
    have a1 := congrArg (MvPolynomial.eval ![0, 1]) hq
    have a2 := congrArg (MvPolynomial.eval ![1, 0]) hq
    simp [q] at a0 a1 a2
    intro i; fin_cases i <;> simp <;> linarith
  · intro i; fin_cases i
    · exact alg_gen (t := f) 0
    · exact alg_gen (t := f) 1
    · rw [div_eq_mul_inv]; exact ((alg_gen (t := f) 0).pow 2).mul (alg_gen (t := f) 1).inv
  · intro i; fin_cases i
    · exact alg_of el
    · exact alg_of em
    · exact alg_gen (t := f) 2

theorem transcendental_exp_neg {x : ℂ} (h : Transcendental ℚ (exp x)) : Transcendental ℚ (exp (-x)) := by
  intro h'; apply h; rw [Complex.exp_neg] at h'; simpa using h'.inv

theorem li_im_re {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) : LinearIndependent ℚ ![(a : ℂ) * I, (b : ℂ)] := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  simp only [Fin.sum_univ_two, Matrix.cons_val, Rat.smul_def] at hg
  have hi := congrArg Complex.im hg
  have hr := congrArg Complex.re hg
  simp [ha, hb] at hi hr
  intro i; fin_cases i <;> simp [hr, hi]

/-- **The three numbers of `diaz_number_forces_transcendence`**, with no hypothesis on `t² + π²`:
for real `t ≠ 0` with `e^t` algebraic, `e^{it²/π}`, `e^{π²/t}` and `e^{(t²+π²)/(πi)}` are transcendental. -/
theorem diaz_numbers (hS : SchanuelConjecture) {t : ℝ} (ht : t ≠ 0) (he : IsAlgebraic ℚ (exp (t : ℂ))) :
    Transcendental ℚ (exp (I * (t : ℂ) ^ 2 / (Real.pi : ℂ))) ∧
      Transcendental ℚ (exp ((Real.pi : ℂ) ^ 2 / (t : ℂ))) ∧
      Transcendental ℚ (exp (((t ^ 2 + Real.pi ^ 2 : ℝ) : ℂ) / ((Real.pi : ℂ) * I))) := by
  have hp : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hpi : IsAlgebraic ℚ (exp ((Real.pi : ℂ) * I)) := by
    rw [Complex.exp_pi_mul_I]; exact isAlgebraic_one.neg
  have h1 := (exp_sq_div hS (logarithms hS ![(t : ℂ), Real.pi * I] (li_of_re_im ht Real.pi_ne_zero)
    (fun i => by fin_cases i; exacts [he, hpi])) he hpi).transcendental 2
  have h2 := (exp_sq_div hS (logarithms hS ![Real.pi * I, (t : ℂ)] (li_im_re Real.pi_ne_zero ht)
    (fun i => by fin_cases i; exacts [hpi, he])) hpi he).transcendental 2
  simp only [Matrix.cons_val] at h1 h2
  refine ⟨?_, ?_, ?_⟩
  · have e : I * (t : ℂ) ^ 2 / (Real.pi : ℂ) = -((t : ℂ) ^ 2 / ((Real.pi : ℂ) * I)) := by
      field_simp; rw [show I ^ 2 = -1 from I_sq]; ring
    rw [e]; exact transcendental_exp_neg h1
  · have e : (Real.pi : ℂ) ^ 2 / (t : ℂ) = -(((Real.pi : ℂ) * I) ^ 2 / (t : ℂ)) := by
      rw [mul_pow, I_sq]; ring
    rw [e]; exact transcendental_exp_neg h2
  · have e : exp (((t ^ 2 + Real.pi ^ 2 : ℝ) : ℂ) / ((Real.pi : ℂ) * I)) =
        -exp ((t : ℂ) ^ 2 / ((Real.pi : ℂ) * I)) := by
      have : ((t ^ 2 + Real.pi ^ 2 : ℝ) : ℂ) / ((Real.pi : ℂ) * I) =
          (t : ℂ) ^ 2 / ((Real.pi : ℂ) * I) + (-((Real.pi : ℂ) * I)) := by
        push_cast; field_simp; rw [show I ^ 2 = -1 from I_sq]; ring
      rw [this, Complex.exp_add, Complex.exp_neg, Complex.exp_pi_mul_I]; ring
    rw [e]; intro h; exact h1 (by simpa using h.neg)

/-- **e^{i (log 2)²/π}** is transcendental: with `sqrt_log_two_sq_add_pi_sq`, both halves of
`log_two_diaz_or_transcendental`. -/
theorem exp_I_log_two_sq_div_pi (hS : SchanuelConjecture) :
    Transcendental ℚ (exp (I * ((Real.log 2 : ℝ) : ℂ) ^ 2 / (Real.pi : ℂ))) := by
  have e : exp ((Real.log 2 : ℝ) : ℂ) = 2 := by rw [← Complex.ofReal_exp, Real.exp_log two_pos]; norm_num
  exact (diaz_numbers hS (Real.log_pos one_lt_two).ne' (by rw [e]; exact twoAlg)).1

end Diaz.Consequences

namespace Diaz.Det2

/-! A 2×2 matrix of linear forms whose determinant vanishes identically has dependent rows or columns. -/

open Matrix

lemma ext_dot {K : Type*} [Field K] {s : ℕ} {v w : Fin s → K}
    (h : ∀ x : Fin s → K, v ⬝ᵥ x = w ⬝ᵥ x) : v = w := by
  funext t
  have := h (Pi.single t 1)
  simpa [dotProduct_single] using this

lemma prod_zero {K : Type*} [Field K] {s : ℕ} {P : (Fin s → K) → Prop}
    (hP : ∀ x y, P x → P y → P (x + y))
    (f g : Fin s → K) (h : ∀ x, P x → (f ⬝ᵥ x) * (g ⬝ᵥ x) = 0) :
    (∀ x, P x → f ⬝ᵥ x = 0) ∨ (∀ x, P x → g ⬝ᵥ x = 0) := by
  by_contra hc
  push Not at hc
  obtain ⟨⟨y, hy, hfy⟩, ⟨z, hz, hgz⟩⟩ := hc
  have hgy : g ⬝ᵥ y = 0 := by
    rcases mul_eq_zero.mp (h y hy) with h1 | h1
    · exact absurd h1 hfy
    · exact h1
  have hfz : f ⬝ᵥ z = 0 := by
    rcases mul_eq_zero.mp (h z hz) with h1 | h1
    · exact h1
    · exact absurd h1 hgz
  have := h (y + z) (hP y z hy hz)
  rw [dotProduct_add, dotProduct_add, hgy, hfz, zero_add, add_zero] at this
  exact mul_ne_zero hfy hgz this

lemma prop_of_ker {K : Type*} [Field K] {s : ℕ} {α β : Fin s → K} {t₀ : Fin s}
    (ha : α t₀ ≠ 0) (hb : ∀ x, α ⬝ᵥ x = 0 → β ⬝ᵥ x = 0) :
    ∀ x, β ⬝ᵥ x = (β t₀ / α t₀) * (α ⬝ᵥ x) := by
  intro x
  have hay : α ⬝ᵥ (x - (α ⬝ᵥ x / α t₀) • (Pi.single t₀ (1 : K) : Fin s → K)) = 0 := by
    rw [dotProduct_sub, dotProduct_smul, dotProduct_single, smul_eq_mul, mul_one,
      div_mul_cancel₀ _ ha, sub_self]
  have := hb _ hay
  rw [dotProduct_sub, dotProduct_smul, dotProduct_single, smul_eq_mul] at this
  linear_combination this

theorem rows_or_cols_of_det_zero {K : Type*} [Field K] {s : ℕ} (α β γ δ : Fin s → K)
    (h : ∀ x : Fin s → K,
      (∑ t, α t * x t) * (∑ t, δ t * x t) = (∑ t, β t * x t) * (∑ t, γ t * x t)) :
    (∃ p q : K, (p ≠ 0 ∨ q ≠ 0) ∧ p • α + q • γ = 0 ∧ p • β + q • δ = 0) ∨
    (∃ p q : K, (p ≠ 0 ∨ q ≠ 0) ∧ p • α + q • β = 0 ∧ p • γ + q • δ = 0) := by
  have h' : ∀ x : Fin s → K, (α ⬝ᵥ x) * (δ ⬝ᵥ x) = (β ⬝ᵥ x) * (γ ⬝ᵥ x) := h
  have hT : ∀ x y : Fin s → K, True → True → True := fun _ _ _ _ => trivial
  by_cases hα : α = 0
  · subst hα
    have h0 : ∀ x : Fin s → K, True → (β ⬝ᵥ x) * (γ ⬝ᵥ x) = 0 := by
      intro x _
      have := h' x
      rw [zero_dotProduct, zero_mul] at this
      exact this.symm
    rcases prod_zero hT β γ h0 with hb | hg
    · left
      have : β = 0 := ext_dot (fun x => by rw [hb x trivial, zero_dotProduct])
      exact ⟨1, 0, Or.inl one_ne_zero, by simp, by simp [this]⟩
    · right
      have : γ = 0 := ext_dot (fun x => by rw [hg x trivial, zero_dotProduct])
      exact ⟨1, 0, Or.inl one_ne_zero, by simp, by simp [this]⟩
  · obtain ⟨t₀, ht₀⟩ : ∃ t, α t ≠ 0 := by
      by_contra hc
      push Not at hc
      exact hα (funext hc)
    have hker : ∀ x, α ⬝ᵥ x = 0 → (β ⬝ᵥ x) * (γ ⬝ᵥ x) = 0 := by
      intro x hx
      have := h' x
      rw [hx, zero_mul] at this
      exact this.symm
    have hPadd : ∀ x y : Fin s → K, α ⬝ᵥ x = 0 → α ⬝ᵥ y = 0 → α ⬝ᵥ (x + y) = 0 := by
      intro x y hx hy
      rw [dotProduct_add, hx, hy, add_zero]
    have hα0 : ¬ ∀ x : Fin s → K, True → α ⬝ᵥ x = 0 := by
      intro hc
      apply ht₀
      have := hc (Pi.single t₀ 1) trivial
      simpa [dotProduct_single] using this
    rcases prod_zero hPadd β γ hker with hb | hg
    · have hβ := prop_of_ker ht₀ hb
      have h2 : ∀ x : Fin s → K, True →
          (α ⬝ᵥ x) * ((δ - (β t₀ / α t₀) • γ) ⬝ᵥ x) = 0 := by
        intro x _
        rw [sub_dotProduct, smul_dotProduct, smul_eq_mul]
        have := h' x
        rw [hβ x] at this
        linear_combination this
      rcases prod_zero hT α (δ - (β t₀ / α t₀) • γ) h2 with ha | hd
      · exact absurd ha hα0
      · right
        have e1 : β = (β t₀ / α t₀) • α :=
          ext_dot (fun x => by rw [smul_dotProduct, smul_eq_mul, hβ x])
        have e2 : δ - (β t₀ / α t₀) • γ = 0 :=
          ext_dot (fun x => by rw [hd x trivial, zero_dotProduct])
        rw [sub_eq_zero] at e2
        refine ⟨-(β t₀ / α t₀), 1, Or.inr one_ne_zero, ?_, ?_⟩
        · rw [one_smul, neg_smul, neg_add_eq_zero]; exact e1.symm
        · rw [one_smul, neg_smul, neg_add_eq_zero]; exact e2.symm
    · have hγ := prop_of_ker ht₀ hg
      have h2 : ∀ x : Fin s → K, True →
          (α ⬝ᵥ x) * ((δ - (γ t₀ / α t₀) • β) ⬝ᵥ x) = 0 := by
        intro x _
        rw [sub_dotProduct, smul_dotProduct, smul_eq_mul]
        have := h' x
        rw [hγ x] at this
        linear_combination this
      rcases prod_zero hT α (δ - (γ t₀ / α t₀) • β) h2 with ha | hd
      · exact absurd ha hα0
      · left
        have e1 : γ = (γ t₀ / α t₀) • α :=
          ext_dot (fun x => by rw [smul_dotProduct, smul_eq_mul, hγ x])
        have e2 : δ - (γ t₀ / α t₀) • β = 0 :=
          ext_dot (fun x => by rw [hd x trivial, zero_dotProduct])
        rw [sub_eq_zero] at e2
        refine ⟨-(γ t₀ / α t₀), 1, Or.inr one_ne_zero, ?_, ?_⟩
        · rw [one_smul, neg_smul, neg_add_eq_zero]; exact e1.symm
        · rw [one_smul, neg_smul, neg_add_eq_zero]; exact e2.symm

end Diaz.Det2

namespace Diaz.Consequences
open Complex Set

/-! ### `ℒ̃` under Schanuel's conjecture -/

theorem qbar_smul (c : Qbar) (x : ℂ) : c • x = (c : ℂ) * x := rfl

/-- Under Schanuel's conjecture, finitely many elements of `ℒ̃` are affine, with coefficients in `Q̄`, in
a family of logarithms that is algebraically independent over `Q̄`. -/
theorem logAlgTilde_affine (hS : SchanuelConjecture) {r : ℕ} (z : Fin r → ℂ)
    (hz : ∀ k, z k ∈ LogAlgTilde) :
    ∃ (s : ℕ) (μ : Fin s → ℂ) (b₀ : Fin r → Qbar) (b : Fin r → Fin s → Qbar),
      AlgebraicIndependent Qbar μ ∧ ∀ k, z k = b₀ k + ∑ t, (b k t : ℂ) * μ t := by
  classical
  have hsplit : ∀ k, ∃ c : Qbar, z k - c ∈ Submodule.span Qbar LogAlg := by
    intro k
    have h := hz k
    rw [LogAlgTilde, Submodule.span_insert, Submodule.mem_sup] at h
    obtain ⟨y, hy, w, hw, hyw⟩ := h
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hy
    refine ⟨c, ?_⟩
    rw [← hyw, qbar_smul, mul_one, add_sub_cancel_left]; exact hw
  choose c hc using hsplit
  have hfin : ∀ k, ∃ T : Finset ℂ, ↑T ⊆ LogAlg ∧ z k - c k ∈ Submodule.span Qbar (T : Set ℂ) :=
    fun k => Submodule.mem_span_finite_of_mem_span (hc k)
  choose T hTL hTz using hfin
  let F : Finset ℂ := Finset.univ.biUnion T
  let lam : Fin F.card → ℂ := fun i => (F.equivFin.symm i : ℂ)
  have hlam : ∀ i, lam i ∈ LogAlg := by
    intro i
    have := (F.equivFin.symm i).2
    obtain ⟨k, -, hk⟩ := Finset.mem_biUnion.mp this
    exact hTL k hk
  obtain ⟨s, μ, cc, hμ, hμL, hrep⟩ := logAlg_exists_rat_basis lam hlam
  have hind : AlgebraicIndependent Qbar μ := (logarithms hS μ hμ hμL).extendScalars Qbar
  have hle : Submodule.span Qbar (F : Set ℂ) ≤ Submodule.span Qbar (Set.range μ) := by
    refine Submodule.span_le.mpr fun x hx => ?_
    let i := F.equivFin ⟨x, hx⟩
    have hx' : x = lam i := by simp [lam, i]
    rw [hx', hrep i]
    refine Submodule.sum_mem _ fun t _ => ?_
    have : ((cc i t : ℚ) : ℂ) * μ t = ((cc i t : ℚ) : Qbar) • μ t := by
      rw [qbar_smul]; simp
    rw [this]; exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨t, rfl⟩)
  have hmem : ∀ k, z k - c k ∈ Submodule.span Qbar (Set.range μ) := by
    intro k
    refine hle (Submodule.span_mono ?_ (hTz k))
    intro x hx
    exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_univ _, hx⟩
  have hcoef : ∀ k, ∃ b : Fin s → Qbar, ∑ t, b t • μ t = z k - c k :=
    fun k => Submodule.mem_span_range_iff_exists_fun Qbar |>.mp (hmem k)
  choose b hb using hcoef
  refine ⟨s, μ, c, b, hind, fun k => ?_⟩
  have := hb k
  simp only [qbar_smul] at this
  rw [this]; ring

/-- **Waldschmidt's 2×2 determinant conjecture**, in the form of the hypothesis `hW` of
`diaz_of_two_by_two_determinant_conjecture`, from Schanuel's conjecture. -/
theorem two_by_two_determinant (hS : SchanuelConjecture) : ∀ a b c d : ℂ, a ∈ LogAlgTilde →
    b ∈ LogAlgTilde → c ∈ LogAlgTilde → d ∈ LogAlgTilde →
    (∀ s t : ℂ, s ∈ Qbar → t ∈ Qbar → s * a + t * c ∈ Qbar → s * b + t * d ∈ Qbar →
      s = 0 ∧ t = 0) →
    (∀ s t : ℂ, s ∈ Qbar → t ∈ Qbar → s * a + t * b ∈ Qbar → s * c + t * d ∈ Qbar →
      s = 0 ∧ t = 0) →
    a * d - b * c ∉ LogAlgTilde := by
  classical
  intro a b c d ha hb hc hd H1 H2 he
  set z : Fin 5 → ℂ := ![a, b, c, d, a * d - b * c] with hz
  obtain ⟨s, μ, b₀, B, hind, hrep⟩ := logAlgTilde_affine hS z
    (fun k => by fin_cases k <;> simpa [z])
  let Aff : Fin 5 → MvPolynomial (Fin s) Qbar := fun k =>
    MvPolynomial.C (b₀ k) + ∑ t, MvPolynomial.C (B k t) * MvPolynomial.X t
  have hAff : ∀ k, MvPolynomial.aeval μ (Aff k) = z k := by
    intro k; rw [hrep k]; simp [Aff, map_add, map_sum]; rfl
  let P := Aff 0 * Aff 3 - Aff 1 * Aff 2 - Aff 4
  have hP : P = 0 := by
    apply (algebraicIndependent_iff.mp hind) P
    simp only [P, map_sub, map_mul, hAff]; simp [z]
  have hev : ∀ (x : Fin s → Qbar) k, MvPolynomial.eval x (Aff k) = b₀ k + ∑ t, B k t * x t := by
    intro x k; simp [Aff]
  have hdet : ∀ x : Fin s → Qbar, (∑ t, B 0 t * x t) * (∑ t, B 3 t * x t) =
      (∑ t, B 1 t * x t) * (∑ t, B 2 t * x t) := by
    intro x
    have hsc : ∀ (l : Qbar) k, ∑ t, B k t * (l • x) t = l * ∑ t, B k t * x t := by
      intro l k
      simp only [Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun t _ => by ring
    have e : ∀ l : Qbar, (b₀ 0 + l * ∑ t, B 0 t * x t) * (b₀ 3 + l * ∑ t, B 3 t * x t) -
        (b₀ 1 + l * ∑ t, B 1 t * x t) * (b₀ 2 + l * ∑ t, B 2 t * x t) -
        (b₀ 4 + l * ∑ t, B 4 t * x t) = 0 := by
      intro l
      have := congrArg (MvPolynomial.eval (l • x)) hP
      simp only [P, map_sub, map_mul, hev, hsc, map_zero] at this
      exact this
    linear_combination (e 1 + e (-1) - 2 * e 0) / 2
  have hlin : ∀ (p q : Qbar) (k₁ k₂ : Fin 5), p • B k₁ + q • B k₂ = 0 →
      (p : ℂ) * z k₁ + q * z k₂ ∈ Qbar := by
    intro p q k₁ k₂ h
    have h0 : ∀ t, (p : ℂ) * B k₁ t + q * B k₂ t = 0 := fun t => by
      have := congrFun h t
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at this
      exact_mod_cast this
    have hs : ∑ t, ((p : ℂ) * B k₁ t + q * B k₂ t) * μ t = 0 := by simp [h0]
    have e : (p : ℂ) * z k₁ + q * z k₂ = ((p * b₀ k₁ + q * b₀ k₂ : Qbar) : ℂ) := by
      rw [hrep k₁, hrep k₂]
      have : ∑ t, ((p : ℂ) * B k₁ t + q * B k₂ t) * μ t =
          p * ∑ t, (B k₁ t : ℂ) * μ t + q * ∑ t, (B k₂ t : ℂ) * μ t := by
        simp only [add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]
      push_cast
      linear_combination hs - this
    rw [e]; exact SetLike.coe_mem _
  have hne : ∀ p q : Qbar, (p ≠ 0 ∨ q ≠ 0) → (p : ℂ) = 0 ∧ (q : ℂ) = 0 → False := by
    rintro p q hpq ⟨hp, hq⟩
    rcases hpq with h | h
    · exact h (by exact_mod_cast hp)
    · exact h (by exact_mod_cast hq)
  rcases Det2.rows_or_cols_of_det_zero (B 0) (B 1) (B 2) (B 3) hdet with
    ⟨p, q, hpq, h1, h2⟩ | ⟨p, q, hpq, h1, h2⟩
  · exact hne p q hpq (H1 p q p.2 q.2 (by simpa [z] using hlin p q 0 2 h1) (by simpa [z] using hlin p q 1 3 h2))
  · exact hne p q hpq (H2 p q p.2 q.2 (by simpa [z] using hlin p q 0 1 h1) (by simpa [z] using hlin p q 2 3 h2))

theorem mul_eq_zero_of_qbar {y₁ y₂ : ℂ} (hy : ∀ s t : Qbar, s • y₁ + t • y₂ = 0 → s = 0 ∧ t = 0)
    (hy1 : y₁ ≠ 0) {w : ℂ} (h1 : w * y₁ ∈ Qbar) (h2 : w * y₂ ∈ Qbar) : w = 0 := by
  by_contra hw
  obtain ⟨-, e2⟩ := hy ⟨w * y₂, h2⟩ (-⟨w * y₁, h1⟩) (by simp only [qbar_smul]; push_cast; ring)
  have : w * y₁ = 0 := by simpa using congrArg Subtype.val e2
  rcases mul_eq_zero.mp this with h | h
  exacts [hw h, hy1 h]

/-- **The strong four exponentials conjecture** (`Diaz.StrongFourExponentials`) from Schanuel's conjecture. -/
theorem strongFourExponentials (hS : SchanuelConjecture) : StrongFourExponentials := by
  intro x₁ x₂ y₁ y₂ hx hy ⟨h11, h12, h21, h22⟩
  have hx' := LinearIndependent.pair_iff.mp hx
  have hy' := LinearIndependent.pair_iff.mp hy
  have hx1 : x₁ ≠ 0 := by simpa using hx.ne_zero 0
  have hy1 : y₁ ≠ 0 := by simpa using hy.ne_zero 0
  refine two_by_two_determinant hS (x₁ * y₁) (x₁ * y₂) (x₂ * y₁) (x₂ * y₂) h11 h12 h21 h22 ?_ ?_ ?_
  · intro s t hs ht e1 e2
    have hw : s * x₁ + t * x₂ = 0 := mul_eq_zero_of_qbar hy' hy1
      (by rw [show (s * x₁ + t * x₂) * y₁ = s * (x₁ * y₁) + t * (x₂ * y₁) by ring]; exact e1)
      (by rw [show (s * x₁ + t * x₂) * y₂ = s * (x₁ * y₂) + t * (x₂ * y₂) by ring]; exact e2)
    obtain ⟨h0, h1⟩ := hx' ⟨s, hs⟩ ⟨t, ht⟩ (by simp only [qbar_smul]; exact hw)
    exact ⟨by simpa using congrArg Subtype.val h0, by simpa using congrArg Subtype.val h1⟩
  · intro s t hs ht e1 e2
    have hw : s * y₁ + t * y₂ = 0 := mul_eq_zero_of_qbar hx' hx1
      (by rw [show (s * y₁ + t * y₂) * x₁ = s * (x₁ * y₁) + t * (x₁ * y₂) by ring]; exact e1)
      (by rw [show (s * y₁ + t * y₂) * x₂ = s * (x₂ * y₁) + t * (x₂ * y₂) by ring]; exact e2)
    obtain ⟨h0, h1⟩ := hy' ⟨s, hs⟩ ⟨t, ht⟩ (by simp only [qbar_smul]; exact hw)
    exact ⟨by simpa using congrArg Subtype.val h0, by simpa using congrArg Subtype.val h1⟩
  · rw [show x₁ * y₁ * (x₂ * y₂) - x₁ * y₂ * (x₂ * y₁) = 0 by ring]
    exact LogAlgTilde.zero_mem


/-! ### Exponential towers -/

/-- The exponential tower from `x`: `tower x 0 = x`, `tower x (n + 1) = e^{tower x n}`. -/
@[expose] noncomputable def tower (x : ℂ) : ℕ → ℂ
  | 0 => x
  | n + 1 => exp (tower x n)

theorem tower_succ (x : ℂ) (n : ℕ) : tower x (n + 1) = exp (tower x n) := rfl

/-- The first `n` floors above an algebraic `x ≠ 0` are algebraically independent. -/
theorem tower_fin (hS : SchanuelConjecture) {x : ℂ} (hx : IsAlgebraic ℚ x) (hx0 : x ≠ 0) :
    ∀ n : ℕ, AlgebraicIndependent ℚ (fun i : Fin n => tower x (i + 1)) := by
  intro n
  induction n with
  | zero => exact algebraicIndependent_empty_type
  | succ n ih =>
    let t : Fin (n + 1) → ℂ := fun i => tower x (i + 1)
    refine algebraicIndependent_of_schanuel hS (fun i : Fin (n + 1) => tower x i) t ?_ ?_ ?_
    · rw [Fintype.linearIndependent_iff]
      intro g hg
      rw [Fin.sum_univ_succ] at hg
      simp only [Fin.val_zero, Fin.val_succ, Rat.smul_def] at hg
      have hQ := ih.extendScalars Qbar
      let xb : Qbar := ⟨x, mem_Qbar_iff.mpr hx⟩
      let Q : MvPolynomial (Fin n) Qbar := MvPolynomial.C ((g 0 : Qbar) * xb) +
        ∑ j, MvPolynomial.C ((g j.succ : ℚ) : Qbar) * MvPolynomial.X j
      have hQ0 : Q = 0 := by
        apply (algebraicIndependent_iff.mp hQ) Q
        simp only [Q, map_add, map_sum, map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X]
        simp only [tower] at hg ⊢
        have : ∀ q : ℚ, algebraMap Qbar ℂ (q : Qbar) = (q : ℂ) := fun q => by simp
        simp only [this]
        exact hg
      have e0 := congrArg (MvPolynomial.eval 0) hQ0
      simp [Q] at e0
      have g0 : g 0 = 0 := by
        rcases e0 with h | h
        · exact_mod_cast h
        · exact absurd (congrArg Subtype.val h) (by simpa [xb] using hx0)
      have gs : ∀ j : Fin n, g j.succ = 0 := by
        intro j
        have e := congrArg (MvPolynomial.eval (Pi.single j 1)) hQ0
        simp [Q, g0, Pi.single_apply] at e
        exact_mod_cast e
      intro i
      refine Fin.cases g0 (fun j => gs j) i
    · intro i
      refine Fin.cases ?_ (fun j => ?_) i
      · simpa [tower] using alg_of (t := t) hx
      · have : tower x ((j.succ : Fin (n + 1)) : ℕ) = t j.castSucc := by simp [t]
        rw [this]; exact alg_gen _
    · intro i
      show IsAlgebraic _ (tower x (i + 1))
      exact alg_gen (t := t) i

/-- **The tower above an algebraic `x ≠ 0`**: `e^x, e^{e^x}, e^{e^{e^x}}, …` are algebraically independent,
all of them at once. At `x = 1`: `e, e^e, e^{e^e}, …`. -/
theorem tower_algebraicIndependent (hS : SchanuelConjecture) {x : ℂ} (hx : IsAlgebraic ℚ x)
    (hx0 : x ≠ 0) : AlgebraicIndependent ℚ (fun n : ℕ => tower x (n + 1)) := by
  refine algebraicIndependent_of_finite_type fun s hs => ?_
  obtain ⟨M, hM⟩ := hs.bddAbove
  let f : s → Fin (M + 1) := fun i => ⟨i, Nat.lt_succ_of_le (hM i.2)⟩
  have hf : Function.Injective f := fun a b h => Subtype.ext (by simpa [f] using congrArg Fin.val h)
  exact (tower_fin hS hx hx0 (M + 1)).comp f hf

theorem e_tower (hS : SchanuelConjecture) : AlgebraicIndependent ℚ (fun n : ℕ => tower 1 (n + 1)) :=
  tower_algebraicIndependent hS isAlgebraic_one one_ne_zero

/-! ### Orbits and periodic cycles of `exp` -/

/-- **Periodic cycles of `exp`.** If `z 0, …, z (n-1)` is a cycle of the exponential map
(`e^{z i} = z (i + 1)`, indices mod `n`) and its points are `ℚ`-linearly independent, Schanuel's
conjecture makes them algebraically independent. -/
theorem cycle_algebraicIndependent (hS : SchanuelConjecture) {n : ℕ} (z : Fin n → ℂ)
    (hz : LinearIndependent ℚ z) (hcyc : ∀ i, exp (z i) = z (finRotate n i)) :
    AlgebraicIndependent ℚ z :=
  algebraicIndependent_of_schanuel hS z z hz (fun i => alg_gen i)
    (fun i => by rw [hcyc]; exact alg_gen _)

/-- A fixed point `z ≠ 0` of `exp` is transcendental (the case `n = 1`). -/
theorem fixed_point_transcendental (hS : SchanuelConjecture) {z : ℂ} (hz0 : z ≠ 0)
    (hfix : exp z = z) : Transcendental ℚ z := by
  have h := cycle_algebraicIndependent hS (n := 1) (fun _ => z)
    (LinearIndependent.of_subsingleton (0 : Fin 1) hz0) (fun _ => by simpa using hfix)
  exact h.transcendental 0

/-- **Orbits of `exp`.** For any complex `x`, if the first `n` points of its orbit are `ℚ`-linearly
independent, the first `n + 1` points have transcendence degree at least `n`. The hypothesis cannot be
dropped: a solution of `e^x = 2x` has `tower x 1 = 2 * tower x 0`. -/
theorem orbit_trdeg (hS : SchanuelConjecture) (x : ℂ) (n : ℕ)
    (hli : LinearIndependent ℚ (fun i : Fin n => tower x i)) :
    (n : Cardinal) ≤ Algebra.trdeg ℚ
      (IntermediateField.adjoin ℚ (range fun i : Fin (n + 1) => tower x i)) := by
  cases n with
  | zero => simp
  | succ m =>
  have h := hS (m + 1) (fun i : Fin (m + 1) => tower x i) hli
  have hset : (range fun i : Fin (m + 1) => tower x i) ∪ (range fun i : Fin (m + 1) => exp (tower x i)) =
      range fun i : Fin (m + 1 + 1) => tower x i := by
    ext y
    simp only [mem_union, mem_range]
    constructor
    · rintro (⟨i, rfl⟩ | ⟨i, rfl⟩)
      · exact ⟨i.castSucc, rfl⟩
      · exact ⟨i.succ, rfl⟩
    · rintro ⟨i, rfl⟩
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · exact Or.inl ⟨j, rfl⟩
      · exact Or.inr ⟨Fin.last m, by simp [tower]⟩
  have key : ∀ s t : Set ℂ, s = t → ((m + 1 : ℕ) : Cardinal) ≤ Algebra.trdeg ℚ (IntermediateField.adjoin ℚ s) →
      ((m + 1 : ℕ) : Cardinal) ≤ Algebra.trdeg ℚ (IntermediateField.adjoin ℚ t) := by
    rintro s t rfl h; exact h
  exact key _ _ hset h

/-- **An orbit with no `ℚ`-linear relation has infinite transcendence degree.** -/
theorem orbit_trdeg_infinite (hS : SchanuelConjecture) (x : ℂ)
    (hli : LinearIndependent ℚ (tower x)) :
    Cardinal.aleph0 ≤ Algebra.trdeg ℚ (IntermediateField.adjoin ℚ (range (tower x))) := by
  rw [Cardinal.aleph0_le]
  intro n
  have hn := orbit_trdeg hS x n (hli.comp (fun i : Fin n => (i : ℕ)) Fin.val_injective)
  have hle : IntermediateField.adjoin ℚ (range fun i : Fin (n + 1) => tower x i) ≤
      IntermediateField.adjoin ℚ (range (tower x)) :=
    IntermediateField.adjoin.mono _ _ _ (by rintro _ ⟨i, rfl⟩; exact ⟨i, rfl⟩)
  exact hn.trans (trdeg_le_of_injective (IntermediateField.inclusion hle)
    (IntermediateField.inclusion hle).injective)

end Diaz.Consequences
