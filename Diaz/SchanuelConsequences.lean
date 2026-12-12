module

public import Mathlib
public import Diaz.Platform
public import Diaz.Mirror.diaz_of_schanuel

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

end Diaz.Consequences
