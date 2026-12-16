module

public import Diaz.ExpDynamicsMod

/-! # Cycles of `sin` and `cos`, under Schanuel's conjecture

* `SinCos.cos_cycles_pi_algebraicIndependent`: a finite union of cycles of `cos` (pairwise distinct points `z i`,
  `cos (z i) = z (σ i)`, `σ` a permutation), together with `π`, is algebraically independent over `ℚ`. In particular
  the Dottie number and `π` are algebraically independent.
* `SinCos.sin_cycles_pi_algebraicIndependent`: for a finite union of cycles of `sin`, any subfamily in which no two
  points (equal or not) sum to `0` is, together with `π`, algebraically independent over `ℚ`. Since `sin` is odd,
  `z + (−z) = 0` is then the only relation among periodic points of `sin`.

Every theorem carries `hS : SchanuelConjecture` as a hypothesis. Written by Claude (Anthropic). -/

public section

open Complex Set Diaz Diaz.Consequences Diaz.Consequences.ModTwoPiI

namespace Diaz.Consequences.SinCos

/-- A finite family of complex numbers lies in the `ℤ`-span of a `ℚ`-linearly independent family `w`, itself in
the `ℚ`-span of the original family. -/
private theorem exists_int_basis {ι : Type*} [Finite ι] (z : ι → ℂ) :
    ∃ (B : Type) (_ : Fintype B) (w : B → ℂ) (a : ι → B → ℤ), LinearIndependent ℚ w ∧
      (∀ i, z i = ∑ j, (a i j : ℂ) * w j) ∧ ∀ j, w j ∈ Submodule.span ℚ (range z) := by
  classical
  let M := Submodule.span ℤ (range z)
  have : Module.Finite ℤ M := Module.Finite.span_of_finite ℤ (finite_range z)
  let b := Module.Free.chooseBasis ℤ M
  refine ⟨_, inferInstance, fun j => (b j : ℂ), fun i => b.repr ⟨z i, Submodule.subset_span ⟨i, rfl⟩⟩, ?_, ?_, ?_⟩
  · have h : LinearIndependent ℤ (fun j => (b j : ℂ)) :=
      b.linearIndependent.map' M.subtype (Submodule.ker_subtype M)
    exact (LinearIndependent.iff_fractionRing ℤ ℚ).mp h
  · intro i
    have := congrArg Subtype.val (b.sum_repr ⟨z i, Submodule.subset_span ⟨i, rfl⟩⟩)
    simp only [Submodule.coe_sum, Submodule.coe_smul, zsmul_eq_mul] at this
    exact this.symm
  · intro j
    exact Submodule.span_le_restrictScalars ℤ ℚ _ (b j).2

/-- **Laurent monomials** in algebraically independent numbers are linearly independent over `ℚ`. -/
private theorem laurent_li {B : Type*} [Fintype B] {u : B → ℂ} (hu : AlgebraicIndependent ℚ u) :
    LinearIndependent ℚ (fun c : B → ℤ => ∏ j, u j ^ c j) := by
  classical
  have hu0 : ∀ j, u j ≠ 0 := fun j => hu.ne_zero j
  rw [linearIndependent_iff']
  intro s g hg c0 hc0
  set M : ℕ := ∑ c ∈ s, ∑ j, (c j).natAbs
  have hM : ∀ c ∈ s, ∀ j, 0 ≤ c j + M := by
    intro c hc j
    have h1 : (c j).natAbs ≤ M :=
      (Finset.single_le_sum (f := fun j => (c j).natAbs) (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)).trans
        (Finset.single_le_sum (f := fun c => ∑ j, (c j).natAbs) (fun _ _ => Nat.zero_le _) hc)
    omega
  let e : (B → ℤ) → (B →₀ ℕ) := fun c => Finsupp.equivFunOnFinite.symm (fun j => (c j + M).toNat)
  have he : ∀ c ∈ s, ∀ j, ((e c j : ℕ) : ℤ) = c j + M := by
    intro c hc j
    show (((c j + M).toNat : ℕ) : ℤ) = _
    exact Int.toNat_of_nonneg (hM c hc j)
  have hmon : ∀ c ∈ s, MvPolynomial.aeval u (MvPolynomial.monomial (e c) (1 : ℚ)) =
      (∏ j, u j ^ c j) * ∏ j, u j ^ M := by
    intro c hc
    rw [MvPolynomial.aeval_monomial, map_one, one_mul, Finsupp.prod_fintype _ _ (by simp),
      ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [← zpow_natCast, ← zpow_natCast, ← zpow_add₀ (hu0 j), he c hc j]
  have hP : (∑ c ∈ s, MvPolynomial.monomial (e c) (g c)) = 0 := by
    apply (algebraicIndependent_iff_injective_aeval.mp hu)
    rw [map_zero, map_sum]
    have : ∑ c ∈ s, MvPolynomial.aeval u (MvPolynomial.monomial (e c) (g c)) =
        (∑ c ∈ s, g c • ∏ j, u j ^ c j) * ∏ j, u j ^ M := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun c hc => ?_
      rw [show MvPolynomial.monomial (e c) (g c) = MvPolynomial.C (g c) * MvPolynomial.monomial (e c) 1 by
        rw [MvPolynomial.C_mul_monomial, mul_one], map_mul, hmon c hc, MvPolynomial.aeval_C, Rat.smul_def,
        eq_ratCast]
      ring
    rw [this, hg, zero_mul]
  have := congrArg (fun p : MvPolynomial B ℚ => p.coeff (e c0)) hP
  simp only [MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial] at this
  rw [Finset.sum_eq_single c0] at this
  · simpa using this
  · intro c hc hne
    rw [ite_eq_right]
    intro h
    apply hne
    funext j
    have := congrArg (fun f => ((f j : ℕ) : ℤ)) h
    rw [he c hc, he c0 hc0] at this
    omega
  · intro h; exact absurd hc0 h

/-- **Monomial comparison**: if `∑ g j (U (A j) + ε U (−A j)) = 0` with the `±A j` pairwise distinct (up to the
forced coincidence `A j = −A j` when `ε = 1`), then `g = 0`. -/
private theorem pm_li {B κ : Type*} [Fintype κ] {U : (B → ℤ) → ℂ} (hU : LinearIndependent ℚ U)
    (A : κ → B → ℤ) (ε : ℚ) (h1 : ∀ j j', A j = A j' → j = j')
    (h2 : ∀ j j', A j = -A j' → j = j' ∧ ε = 1)
    (g : κ → ℚ) (h : ∑ j, (g j : ℂ) * (U (A j) + ε * U (-A j)) = 0) : g = 0 := by
  classical
  let l : (B → ℤ) →₀ ℚ := ∑ j, g j • (Finsupp.single (A j) 1 + ε • Finsupp.single (-A j) 1)
  have hl : Finsupp.linearCombination ℚ U l = 0 := by
    simp only [l, map_sum, map_smul, map_add, Finsupp.linearCombination_single, one_smul]
    rw [← h]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp [Rat.smul_def, mul_add]
  have hl0 := linearIndependent_iff.mp hU l hl
  funext j0
  have := congrArg (fun f => f (A j0)) hl0
  simp only [l, Finset.sum_apply', Finsupp.smul_apply, Finsupp.add_apply, Finsupp.single_apply,
    Finsupp.coe_zero, Pi.zero_apply] at this
  rw [Finset.sum_eq_single j0] at this
  · by_cases hz : -A j0 = A j0
    · obtain ⟨-, hε⟩ := h2 j0 j0 hz.symm
      rw [ite_eq_left rfl, ite_eq_left hz, hε] at this
      simp only [smul_eq_mul, mul_one] at this
      simp only [Pi.zero_apply]
      linarith
    · rw [ite_eq_left rfl, ite_eq_right hz] at this
      simpa using this
  · intro j _ hj
    rw [ite_eq_right (fun e => hj (h1 _ _ e)), ite_eq_right (fun e => hj (h2 j0 j e.symm).1.symm)]
    simp
  · simp

/-- `π` is not in the `ℚ`-span of `w` when the Laurent monomials in `exp (I * w j)` are distinct. -/
private theorem pi_not_mem {B : Type*} [Fintype B] (w : B → ℂ)
    (hinj : Function.Injective (fun c : B → ℤ => ∏ j, exp (I * w j) ^ c j)) :
    (Real.pi : ℂ) ∉ Submodule.span ℚ (range w) := by
  classical
  intro h
  obtain ⟨r, hr⟩ := (Submodule.mem_span_range_iff_exists_fun ℚ).mp h
  let N : ℤ := ∏ j, ((r j).den : ℤ)
  let m : B → ℤ := fun j => (∏ k ∈ Finset.univ.erase j, ((r k).den : ℤ)) * (r j).num
  have hm : ∀ j, (m j : ℚ) = N * r j := by
    intro j
    simp only [m, N]
    rw [← Finset.prod_erase_mul _ _ (Finset.mem_univ j)]
    push_cast
    rw [mul_assoc, Rat.den_mul_eq_num]
  have hN0 : N ≠ 0 := Finset.prod_ne_zero_iff.mpr fun j _ => by exact_mod_cast (r j).den_ne_zero
  have hsum : ∑ j, ((2 * m j : ℤ) : ℂ) * (I * w j) = (N : ℂ) * (2 * Real.pi * I) := by
    have : ∀ j, ((2 * m j : ℤ) : ℂ) * (I * w j) = 2 * I * N * ((r j : ℂ) * w j) := by
      intro j
      have := congrArg (fun q : ℚ => (q : ℂ)) (hm j)
      push_cast at this
      push_cast
      rw [this]
      ring
    rw [Finset.sum_congr rfl fun j _ => this j, ← Finset.mul_sum,
      show ∑ j, (r j : ℂ) * w j = Real.pi by rw [← hr]; simp [Rat.smul_def]]
    ring
  have key : (fun c : B → ℤ => ∏ j, exp (I * w j) ^ c j) (fun j => 2 * m j) =
      (fun c : B → ℤ => ∏ j, exp (I * w j) ^ c j) 0 := by
    simp only [Pi.zero_apply, zpow_zero, Finset.prod_const_one]
    simp_rw [← exp_int_mul]
    rw [← exp_sum, hsum, exp_int_mul_two_pi_mul_I]
  have h2m := hinj key
  have hr0 : ∀ j, r j = 0 := by
    intro j
    have h3 := congrFun h2m j
    simp only [Pi.zero_apply] at h3
    have hmj : m j = 0 := by omega
    have := hm j
    rw [hmj] at this
    have hN0' : (N : ℚ) ≠ 0 := by exact_mod_cast hN0
    exact (mul_eq_zero.mp this.symm).resolve_left hN0'
  apply Real.pi_ne_zero
  have : (Real.pi : ℂ) = 0 := by rw [← hr]; simp [hr0]
  exact_mod_cast this

private theorem alg_zpow {A : Subalgebra ℚ ℂ} {x : ℂ} (hx : IsAlgebraic A x) (n : ℤ) :
    IsAlgebraic A (x ^ n) := by
  rcases n with n | n
  · rw [Int.ofNat_eq_natCast, zpow_natCast]; exact hx.pow n
  · rw [zpow_negSucc]; exact (hx.pow _).inv

private theorem alg_ratCast {A : Subalgebra ℚ ℂ} (q : ℚ) : IsAlgebraic A (q : ℂ) := by
  have : IsAlgebraic ℚ (q : ℂ) := by simpa using isAlgebraic_algebraMap (R := ℚ) (A := ℂ) q
  exact this.extendScalars (algebraMap ℚ A).injective

/-- A root of `X² + bX + c` with `b`, `c ∈ A`, `c ≠ 0`, is algebraic over `A`. -/
private theorem alg_quad {A : Subalgebra ℚ ℂ} {e b c : ℂ} (hb : b ∈ A) (hc : c ∈ A) (hc0 : c ≠ 0)
    (h : e ^ 2 + b * e + c = 0) : IsAlgebraic A e := by
  refine ⟨Polynomial.X ^ 2 + Polynomial.C (⟨b, hb⟩ : A) * Polynomial.X + Polynomial.C (⟨c, hc⟩ : A), ?_, ?_⟩
  · intro hp
    have := congrArg (fun p : Polynomial A => p.coeff 0) hp
    simp at this
    exact hc0 (by simpa using congrArg Subtype.val this)
  · simpa using h

/-- The core: for `f` with `2κ f(x) = e^{ix} + ε e^{−ix}` mapping the finite set `range z` onto itself, the values
`f (z (q j))` together with `π` are `ℚ`-linearly independent when the `±z (q j)` are distinct. -/
private theorem core_li (hS : SchanuelConjecture) {ι : Type*} [Fintype ι] (z : ι → ℂ) (f : ℂ → ℂ) (κ : ℂ)
    (hκ0 : κ ≠ 0) (hκ : IsAlgebraic ℚ κ) (ε : ℚ)
    (hf : ∀ x, 2 * κ * f x = exp (I * x) + ε * exp (-(I * x)))
    (hsurj : ∀ k, ∃ i, z k = f (z i)) (hmaps : ∀ i, ∃ k, f (z i) = z k)
    {κ' : Type*} [Fintype κ'] (q : κ' → ι)
    (hq1 : ∀ j j', z (q j) = z (q j') → j = j') (hq2 : ∀ j j', z (q j) = -z (q j') → j = j' ∧ ε = 1) :
    LinearIndependent ℚ (withPi (fun j => f (z (q j)))) := by
  classical
  obtain ⟨B, _, w, a, hwli, hza, hwspan⟩ := exists_int_basis z
  set u : B → ℂ := fun j => exp (I * w j) with hu_def
  set U : (B → ℤ) → ℂ := fun c => ∏ j, u j ^ c j with hU_def
  have hexpz : ∀ i, exp (I * z i) = U (a i) := by
    intro i
    rw [hza i, Finset.mul_sum, exp_sum]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [← exp_int_mul]
    ring_nf
  have hneg : ∀ c, U (-c) = (U c)⁻¹ := by
    intro c
    simp only [U, Pi.neg_apply, zpow_neg, Finset.prod_inv_distrib]
  have hfz : ∀ i, 2 * κ * f (z i) = U (a i) + ε * U (-a i) := by
    intro i
    rw [hf, exp_neg, hexpz, hneg]
  set A := Algebra.adjoin ℚ (range u)
  have hUalg : ∀ c, IsAlgebraic A (U c) := by
    intro c
    refine Finset.prod_induction _ (fun x => IsAlgebraic A x) (fun x y hx hy => hx.mul hy)
      isAlgebraic_one fun j _ => alg_zpow (Fork.alg_mem (s := range u) (y := u j) ⟨j, rfl⟩) _
  have hzalg : ∀ k, IsAlgebraic A (z k) := by
    intro k
    obtain ⟨i, hi⟩ := hsurj k
    have : z k = (U (a i) + ε * U (-a i)) * (2 * κ)⁻¹ := by
      rw [← hfz, hi]
      field_simp
    rw [this]
    refine ((hUalg _).add ((alg_ratCast ε).mul (hUalg _))).mul (IsAlgebraic.inv ?_)
    exact (alg_ratCast 2).mul (by simpa using Fork.alg_ofQ (s := range u) hκ)
  have hspanalg : ∀ x ∈ Submodule.span ℚ (range z), IsAlgebraic A x := by
    intro x hx
    induction hx using Submodule.span_induction with
    | mem x hx => obtain ⟨k, rfl⟩ := hx; exact hzalg k
    | zero => exact isAlgebraic_zero
    | add x y _ _ hx hy => exact hx.add hy
    | smul q x _ hx => rw [Rat.smul_def]; exact (alg_ratCast q).mul hx
  have hu : AlgebraicIndependent ℚ u := by
    refine schanuel_fintype hS (fun j => I * w j) u ?_
      (fun j => (Fork.alg_ofQ algI).mul (hspanalg _ (hwspan j))) (fun j => Fork.alg_mem ⟨j, rfl⟩)
    exact hwli.map' (LinearMap.mulLeft ℚ I) (LinearMap.ker_eq_bot.mpr (mul_right_injective₀ I_ne_zero))
  have hLI : LinearIndependent ℚ U := laurent_li hu
  have hza_inj : ∀ i i', a i = a i' → z i = z i' := by
    intro i i' h; rw [hza i, hza i', h]
  have hza_neg : ∀ i i', a i = -a i' → z i = -z i' := by
    intro i i' h; rw [hza i, hza i', h, ← Finset.sum_neg_distrib]; simp
  have hyli : LinearIndependent ℚ (fun j => f (z (q j))) := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    have h0 := pm_li hLI (fun j => a (q j)) ε (fun j j' h => hq1 j j' (hza_inj _ _ h))
      (fun j j' h => hq2 j j' (hza_neg _ _ h)) g ?_
    · exact fun j => congrFun h0 j
    · have := congrArg (fun x => 2 * κ * x) hg
      simp only [mul_zero, Finset.mul_sum] at this
      rw [← this]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Rat.smul_def, ← hfz]
      ring
  have hpi : (Real.pi : ℂ) ∉ Submodule.span ℚ (range (fun j => f (z (q j)))) := by
    intro h
    apply pi_not_mem w hLI.injective
    refine (Submodule.span_le.mpr ?_) h
    rintro _ ⟨j, rfl⟩
    obtain ⟨k, hk⟩ := hmaps (q j)
    show f (z (q j)) ∈ _
    rw [hk, hza k]
    refine Submodule.sum_mem _ fun j _ => ?_
    have : (a k j : ℂ) * w j = ((a k j : ℚ)) • w j := by rw [Rat.smul_def]; push_cast; rfl
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
  have := hyli.option hpi
  convert this using 1
  funext o
  cases o <;> rfl

/-- Schanuel once more: `π` and a family `y` with `e^{i y}` algebraic over `ℚ[π, y]`. -/
private theorem final_alg (hS : SchanuelConjecture) {κ : Type*} [Fintype κ] (y : κ → ℂ)
    (hli : LinearIndependent ℚ (withPi y))
    (hexp : ∀ j, IsAlgebraic (Algebra.adjoin ℚ (range (withPi y))) (exp (I * y j))) :
    AlgebraicIndependent ℚ (withPi y) := by
  refine schanuel_fintype hS (fun o => I * withPi y o) (withPi y) ?_ ?_ ?_
  · exact hli.map' (LinearMap.mulLeft ℚ I) (LinearMap.ker_eq_bot.mpr (mul_right_injective₀ I_ne_zero))
  · intro o; exact (Fork.alg_ofQ algI).mul (Fork.alg_mem ⟨o, rfl⟩)
  · rintro (_ | j)
    · show IsAlgebraic _ (exp (I * Real.pi))
      rw [mul_comm, exp_pi_mul_I]
      exact isAlgebraic_one.neg
    · exact hexp j

/-- **Cycles of `cos`, with `π`.** -/
theorem cos_cycles_pi_algebraicIndependent (hS : SchanuelConjecture) {ι : Type*} [Fintype ι] (z : ι → ℂ)
    (hinj : Function.Injective z) (σ : ι ≃ ι) (hcyc : ∀ i, cos (z i) = z (σ i)) :
    AlgebraicIndependent ℚ (withPi z) := by
  classical
  have hf : ∀ x, 2 * (1 : ℂ) * cos x = exp (I * x) + ((1 : ℚ) : ℂ) * exp (-(I * x)) := by
    intro x
    rw [mul_one, two_cos]
    push_cast
    ring_nf
  have hli := core_li hS z cos 1 one_ne_zero isAlgebraic_one 1 hf
    (fun k => ⟨σ.symm k, by rw [hcyc, σ.apply_symm_apply]⟩) (fun i => ⟨σ i, hcyc i⟩) σ.symm
    (fun j j' h => σ.symm.injective (hinj h))
    (fun j j' h => by
      refine ⟨?_, rfl⟩
      have := congrArg cos h
      rw [cos_neg, hcyc, hcyc, σ.apply_symm_apply, σ.apply_symm_apply] at this
      exact hinj this)
  have e : (fun j => cos (z (σ.symm j))) = z := funext fun j => by rw [hcyc, σ.apply_symm_apply]
  rw [e] at hli
  refine final_alg hS z hli fun i => ?_
  have hmem : z (σ i) ∈ Algebra.adjoin ℚ (range (withPi z)) := Algebra.subset_adjoin ⟨some (σ i), rfl⟩
  refine alg_quad (b := -(z (σ i) + z (σ i))) (c := 1) (neg_mem (add_mem hmem hmem)) (one_mem _)
    one_ne_zero ?_
  have h2 := two_cos (z i)
  rw [hcyc] at h2
  have he0 : exp (I * z i) ≠ 0 := exp_ne_zero _
  have h3 : exp (-z i * I) = (exp (I * z i))⁻¹ := by rw [← exp_neg]; ring_nf
  rw [h3, mul_comm (z i) I] at h2
  rw [show -(z (σ i) + z (σ i)) = -(2 * z (σ i)) by ring, h2]
  field_simp
  ring

/-- **Cycles of `sin`, with `π`**: any subfamily without `±`-pairs. -/
theorem sin_cycles_pi_algebraicIndependent (hS : SchanuelConjecture) {ι : Type*} [Fintype ι] (z : ι → ℂ)
    (hinj : Function.Injective z) (σ : ι ≃ ι) (hcyc : ∀ i, sin (z i) = z (σ i))
    {κ : Type*} (p : κ → ι) (hp : Function.Injective p) (hpm : ∀ j j', z (p j) + z (p j') ≠ 0) :
    AlgebraicIndependent ℚ (withPi (z ∘ p)) := by
  classical
  -- a maximal `±`-free set `P ⊇ range p`
  let good : Finset ι → Prop := fun P => (∀ a ∈ P, ∀ b ∈ P, z a + z b ≠ 0) ∧ ∀ j, p j ∈ P
  let F := (Finset.univ : Finset (Finset ι)).filter good
  have hP0 : Finset.univ.filter (fun i => i ∈ range p) ∈ F := by
    simp only [F, good, Finset.mem_filter, Finset.mem_univ, true_and]
    refine ⟨?_, fun j => ⟨j, rfl⟩⟩
    rintro a ⟨j, rfl⟩ b ⟨j', rfl⟩
    exact hpm j j'
  obtain ⟨P, hPF, hPmax⟩ := Finset.exists_max_image F Finset.card ⟨_, hP0⟩
  obtain ⟨hPfree, hPp⟩ := (Finset.mem_filter.mp hPF).2
  have hmax : ∀ k, k ∉ P → z k = 0 ∨ ∃ b ∈ P, z k = -z b := by
    intro k hk
    by_contra hne
    push Not at hne
    have hins : insert k P ∈ F := by
      simp only [F, good, Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨?_, fun j => Finset.mem_insert_of_mem (hPp j)⟩
      intro a ha b hb
      rcases Finset.mem_insert.mp ha with ha' | ha' <;> rcases Finset.mem_insert.mp hb with hb' | hb'
      · subst ha' hb'; intro h; exact hne.1 (by linear_combination h / 2)
      · subst ha'; intro h; exact hne.2 b hb' (by linear_combination h)
      · subst hb'; intro h; exact hne.2 a ha' (by linear_combination h)
      · exact hPfree a ha' b hb'
    have := hPmax _ hins
    rw [Finset.card_insert_of_notMem hk] at this
    omega
  have hfs : ∀ x, 2 * I * sin x = exp (I * x) + ((-1 : ℚ) : ℂ) * exp (-(I * x)) := by
    intro x
    have h := two_sin x
    rw [show -x * I = -(I * x) by ring, mul_comm x I] at h
    push_cast
    linear_combination I * h + (exp (-(I * x)) - exp (I * x)) * I_sq
  have hli := core_li hS z sin I I_ne_zero algI (-1) hfs
    (fun k => ⟨σ.symm k, by rw [hcyc, σ.apply_symm_apply]⟩) (fun i => ⟨σ i, hcyc i⟩)
    (fun b : P => σ.symm b)
    (fun b b' h => Subtype.ext (σ.symm.injective (hinj h)))
    (fun b b' h => by
      exfalso
      have := congrArg sin h
      rw [sin_neg, hcyc, hcyc, σ.apply_symm_apply, σ.apply_symm_apply] at this
      exact hPfree b b.2 b' b'.2 (by rw [this]; ring))
  have e : (fun b : P => sin (z (σ.symm b))) = fun b : P => z b :=
    funext fun b => by rw [hcyc, σ.apply_symm_apply]
  rw [e] at hli
  have halg := final_alg hS (fun b : P => z b) hli fun b => ?_
  · let f : Option κ → Option P := Option.map (fun j => ⟨p j, hPp j⟩)
    have hfinj : Function.Injective f :=
      Option.map_injective (fun j j' h => hp (congrArg Subtype.val h))
    have := halg.comp f hfinj
    convert this using 1
    funext o
    cases o <;> rfl
  · set A := Algebra.adjoin ℚ (range (withPi (fun b : P => z b)))
    set x := z (σ b)
    have hxmem : x ∈ A := by
      by_cases hb : σ b ∈ P
      · exact Algebra.subset_adjoin ⟨some ⟨σ b, hb⟩, rfl⟩
      · rcases hmax _ hb with h0 | ⟨c, hc, hcx⟩
        · rw [show x = 0 from h0]; exact zero_mem _
        · rw [show x = -z c from hcx]
          exact neg_mem (Algebra.subset_adjoin ⟨some ⟨c, hc⟩, rfl⟩)
    have h2 := hfs (z b)
    rw [hcyc] at h2
    set e := exp (I * z b)
    have he0 : e ≠ 0 := exp_ne_zero _
    have h3 : exp (-(I * z b)) = e⁻¹ := exp_neg _
    rw [h3] at h2
    have h' : e ^ 2 - 1 = 2 * I * x * e := by
      rw [h2]; push_cast; field_simp; ring
    refine IsAlgebraic.of_pow two_pos (alg_quad (b := (x * x + x * x + x * x + x * x) - (1 + 1)) (c := 1)
      (sub_mem (add_mem (add_mem (add_mem (mul_mem hxmem hxmem) (mul_mem hxmem hxmem))
        (mul_mem hxmem hxmem)) (mul_mem hxmem hxmem)) (add_mem (one_mem _) (one_mem _)))
      (one_mem _) one_ne_zero ?_)
    linear_combination (e ^ 2 - 1 + 2 * I * x * e) * h' + 4 * x ^ 2 * e ^ 2 * I_sq

end Diaz.Consequences.SinCos
