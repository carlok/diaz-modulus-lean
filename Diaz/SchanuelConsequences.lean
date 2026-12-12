module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.diaz_of_schanuel
public import Diaz.Mirror.pi_transcendental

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

end Diaz.Consequences
