module

public import Diaz.ExpDynamicsMod

/-! # Cycles of `sin` and `cos`, under Schanuel's conjecture

* `SinCos.cos_cycles_pi_algebraicIndependent`: a finite union of cycles of `cos` (pairwise distinct points `z i`,
  `cos (z i) = z (σ i)`, `σ` a permutation), together with `π`, is algebraically independent over `ℚ`. In particular
  the Dottie number and `π` are algebraically independent.
* `SinCos.sin_cycles_pi_algebraicIndependent`: for a finite union of cycles of `sin`, any subfamily in which no two
  points (equal or not) sum to `0` is, together with `π`, algebraically independent over `ℚ`. Since `sin` is odd,
  `z + (−z) = 0` is then the only relation among periodic points of `sin`.
* `SinCos.sin_cos_cycles_pi_algebraicIndependent`: the mixed case. A `±`-free subfamily of a finite union of cycles
  of `sin`, all points of a finite union of cycles of `cos`, and `π` are algebraically independent over `ℚ`.
* `SinCos.sin_cos_cycles_disjoint`: no periodic point of `cos` is `±` a nonzero periodic point of `sin`.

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

/-- **Monomial comparison, formal part**: if `∑ g j ([A j] + ε [−A j]) = 0` as a formal combination of exponents,
with the `±A j` pairwise distinct (up to the forced coincidence `A j = −A j` when `ε = 1`), then `g = 0`. -/
private theorem pm_comb {B κ : Type*} [Fintype κ] (A : κ → B → ℤ) (ε : ℚ) (h1 : ∀ j j', A j = A j' → j = j')
    (h2 : ∀ j j', A j = -A j' → j = j' ∧ ε = 1) (g : κ → ℚ)
    (hl0 : (∑ j, g j • (Finsupp.single (A j) (1 : ℚ) + ε • Finsupp.single (-A j) 1) : (B → ℤ) →₀ ℚ) = 0) :
    g = 0 := by
  classical
  funext j0
  have := congrArg (fun f => f (A j0)) hl0
  simp only [Finset.sum_apply', Finsupp.smul_apply, Finsupp.add_apply, Finsupp.single_apply,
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
  exact pm_comb A ε h1 h2 g (linearIndependent_iff.mp hU l hl)

/-- **Laurent monomials over `ℚ(i)`**: if `∑ (l₁ c + i l₂ c) U(c) = 0` with rational `l₁`, `l₂`, then
`l₁ = l₂ = 0`. With `P = ∑ l₁ c X^c`, `Q = ∑ l₂ c X^c` (shifted), `P(u)² + Q(u)² = 0` forces `P² + Q² = 0`, and a sum
of two squares vanishing at every rational point forces `P = Q = 0`. -/
private theorem laurent_gauss {B : Type*} [Fintype B] {u : B → ℂ} (hu : AlgebraicIndependent ℚ u)
    (l₁ l₂ : (B → ℤ) →₀ ℚ)
    (h : Finsupp.linearCombination ℚ (fun c : B → ℤ => ∏ j, u j ^ c j) l₁ +
      I * Finsupp.linearCombination ℚ (fun c : B → ℤ => ∏ j, u j ^ c j) l₂ = 0) : l₁ = 0 ∧ l₂ = 0 := by
  classical
  have hu0 : ∀ j, u j ≠ 0 := fun j => hu.ne_zero j
  set s := l₁.support ∪ l₂.support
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
  have hpoly : ∀ l : (B → ℤ) →₀ ℚ, l.support ⊆ s →
      MvPolynomial.aeval u (∑ c ∈ s, MvPolynomial.monomial (e c) (l c)) =
        Finsupp.linearCombination ℚ (fun c : B → ℤ => ∏ j, u j ^ c j) l * ∏ j, u j ^ M := by
    intro l hl
    rw [Finsupp.linearCombination_apply, Finsupp.sum_of_support_subset l hl (fun c a => a • ∏ j, u j ^ c j)
      (fun c _ => zero_smul _ _),
      Finset.sum_mul, map_sum]
    refine Finset.sum_congr rfl fun c hc => ?_
    rw [show MvPolynomial.monomial (e c) (l c) = MvPolynomial.C (l c) * MvPolynomial.monomial (e c) 1 by
      rw [MvPolynomial.C_mul_monomial, mul_one], map_mul, hmon c hc, MvPolynomial.aeval_C, Rat.smul_def,
      eq_ratCast]
    ring
  have hzero : ∀ l : (B → ℤ) →₀ ℚ, l.support ⊆ s →
      (∑ c ∈ s, MvPolynomial.monomial (e c) (l c)) = 0 → l = 0 := by
    intro l hl hP
    ext c0
    rw [Finsupp.coe_zero, Pi.zero_apply]
    by_cases hc0 : c0 ∈ s
    · have := congrArg (fun p : MvPolynomial B ℚ => p.coeff (e c0)) hP
      simp only [MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial, AddMonoidAlgebra.coeff_zero] at this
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
    · by_contra hne
      exact hc0 (hl (Finsupp.mem_support_iff.mpr hne))
  have hPQ : (∑ c ∈ s, MvPolynomial.monomial (e c) (l₁ c)) ^ 2 +
      (∑ c ∈ s, MvPolynomial.monomial (e c) (l₂ c)) ^ 2 = 0 := by
    apply (algebraicIndependent_iff_injective_aeval.mp hu)
    rw [map_zero, map_add, map_pow, map_pow, hpoly l₁ Finset.subset_union_left,
      hpoly l₂ Finset.subset_union_right, eq_neg_of_add_eq_zero_left h]
    linear_combination (Finsupp.linearCombination ℚ (fun c : B → ℤ => ∏ j, u j ^ c j) l₂ *
      ∏ j, u j ^ M) ^ 2 * I_sq
  have hev : ∀ x : B → ℚ, MvPolynomial.eval x (∑ c ∈ s, MvPolynomial.monomial (e c) (l₁ c)) = 0 ∧
      MvPolynomial.eval x (∑ c ∈ s, MvPolynomial.monomial (e c) (l₂ c)) = 0 := by
    intro x
    have := congrArg (MvPolynomial.eval x) hPQ
    simp only [map_add, map_pow, map_zero] at this
    constructor
    · exact pow_eq_zero_iff two_ne_zero |>.mp (by nlinarith [sq_nonneg (MvPolynomial.eval x
        (∑ c ∈ s, MvPolynomial.monomial (e c) (l₁ c))), sq_nonneg (MvPolynomial.eval x
        (∑ c ∈ s, MvPolynomial.monomial (e c) (l₂ c)))])
    · exact pow_eq_zero_iff two_ne_zero |>.mp (by nlinarith [sq_nonneg (MvPolynomial.eval x
        (∑ c ∈ s, MvPolynomial.monomial (e c) (l₁ c))), sq_nonneg (MvPolynomial.eval x
        (∑ c ∈ s, MvPolynomial.monomial (e c) (l₂ c)))])
  exact ⟨hzero l₁ Finset.subset_union_left (MvPolynomial.funext fun x => by rw [(hev x).1, map_zero]),
    hzero l₂ Finset.subset_union_right (MvPolynomial.funext fun x => by rw [(hev x).2, map_zero])⟩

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

private theorem two_I_sin (x : ℂ) : 2 * I * sin x = exp (I * x) - exp (-(I * x)) := by
  have h := two_sin x
  rw [show -x * I = -(I * x) by ring, mul_comm x I] at h
  linear_combination I * h + (exp (-(I * x)) - exp (I * x)) * I_sq

private theorem two_cos' (x : ℂ) : 2 * cos x = exp (I * x) + exp (-(I * x)) := by
  rw [two_cos]; ring_nf

/-- The mixed core: values of `sin` on a `±`-free family of points of a `sin`-invariant finite set, values of `cos`
on a `±`-free family of points of a `cos`-invariant finite set, and `π`, are `ℚ`-linearly independent. The `sin`
values give rational combinations of Laurent monomials, the `cos` values `i` times rational ones
(`laurent_gauss`), so the two parts separate. -/
private theorem mixed_li (hS : SchanuelConjecture) {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (z₁ : ι₁ → ℂ) (z₂ : ι₂ → ℂ)
    (hsurj₁ : ∀ k, ∃ i, z₁ k = sin (z₁ i)) (hmaps₁ : ∀ i, ∃ k, sin (z₁ i) = z₁ k)
    (hsurj₂ : ∀ k, ∃ i, z₂ k = cos (z₂ i)) (hmaps₂ : ∀ i, ∃ k, cos (z₂ i) = z₂ k)
    {κ₁ κ₂ : Type*} [Fintype κ₁] [Fintype κ₂] (q₁ : κ₁ → ι₁) (q₂ : κ₂ → ι₂)
    (hq₁ : ∀ j j', z₁ (q₁ j) = z₁ (q₁ j') → j = j') (hq₁' : ∀ j j', z₁ (q₁ j) ≠ -z₁ (q₁ j'))
    (hq₂ : ∀ j j', z₂ (q₂ j) = z₂ (q₂ j') → j = j') (hq₂' : ∀ j j', z₂ (q₂ j) = -z₂ (q₂ j') → j = j') :
    LinearIndependent ℚ (withPi (Sum.elim (fun j => sin (z₁ (q₁ j))) (fun j => cos (z₂ (q₂ j))))) := by
  classical
  obtain ⟨B, _, w, a, hwli, hza, hwspan⟩ := exists_int_basis (Sum.elim z₁ z₂)
  set u : B → ℂ := fun j => exp (I * w j) with hu_def
  set U : (B → ℤ) → ℂ := fun c => ∏ j, u j ^ c j with hU_def
  have hexpz : ∀ i, exp (I * Sum.elim z₁ z₂ i) = U (a i) := by
    intro i
    rw [hza i, Finset.mul_sum, exp_sum]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [← exp_int_mul]
    ring_nf
  have hneg : ∀ c, U (-c) = (U c)⁻¹ := by
    intro c
    simp only [U, Pi.neg_apply, zpow_neg, Finset.prod_inv_distrib]
  have hs1 : ∀ i, 2 * I * sin (z₁ i) = U (a (Sum.inl i)) - U (-a (Sum.inl i)) := by
    intro i
    rw [two_I_sin, exp_neg, hneg, ← hexpz]
    rfl
  have hc2 : ∀ i, 2 * cos (z₂ i) = U (a (Sum.inr i)) + U (-a (Sum.inr i)) := by
    intro i
    rw [two_cos', exp_neg, hneg, ← hexpz]
    rfl
  set A := Algebra.adjoin ℚ (range u)
  have hUalg : ∀ c, IsAlgebraic A (U c) := by
    intro c
    refine Finset.prod_induction _ (fun x => IsAlgebraic A x) (fun x y hx hy => hx.mul hy)
      isAlgebraic_one fun j _ => alg_zpow (Fork.alg_mem (s := range u) (y := u j) ⟨j, rfl⟩) _
  have h2alg : IsAlgebraic A (2 : ℂ) := by simpa using alg_ratCast (A := A) 2
  have hzalg : ∀ k, IsAlgebraic A (Sum.elim z₁ z₂ k) := by
    rintro (k | k)
    · obtain ⟨i, hi⟩ := hsurj₁ k
      have : z₁ k = (U (a (Sum.inl i)) - U (-a (Sum.inl i))) * (2 * I)⁻¹ := by
        rw [← hs1, hi]; field_simp
      show IsAlgebraic A (z₁ k)
      rw [this]
      exact ((hUalg _).sub (hUalg _)).mul (IsAlgebraic.inv (h2alg.mul (Fork.alg_ofQ algI)))
    · obtain ⟨i, hi⟩ := hsurj₂ k
      have : z₂ k = (U (a (Sum.inr i)) + U (-a (Sum.inr i))) * 2⁻¹ := by
        rw [← hc2, hi]; field_simp
      show IsAlgebraic A (z₂ k)
      rw [this]
      exact ((hUalg _).add (hUalg _)).mul (IsAlgebraic.inv h2alg)
  have hspanalg : ∀ x ∈ Submodule.span ℚ (range (Sum.elim z₁ z₂)), IsAlgebraic A x := by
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
  have hza_inj : ∀ i i', a i = a i' → Sum.elim z₁ z₂ i = Sum.elim z₁ z₂ i' := by
    intro i i' h; rw [hza i, hza i', h]
  have hza_neg : ∀ i i', a i = -a i' → Sum.elim z₁ z₂ i = -Sum.elim z₁ z₂ i' := by
    intro i i' h; rw [hza i, hza i', h, ← Finset.sum_neg_distrib]; simp
  have hyli : LinearIndependent ℚ (Sum.elim (fun j => sin (z₁ (q₁ j))) (fun j => cos (z₂ (q₂ j)))) := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    rw [Fintype.sum_sum_type] at hg
    simp only [Sum.elim_inl, Sum.elim_inr] at hg
    let A₁ : κ₁ → B → ℤ := fun j => a (Sum.inl (q₁ j))
    let A₂ : κ₂ → B → ℤ := fun j => a (Sum.inr (q₂ j))
    let l₁ : (B → ℤ) →₀ ℚ :=
      ∑ j, g (Sum.inl j) • (Finsupp.single (A₁ j) 1 + (-1 : ℚ) • Finsupp.single (-A₁ j) 1)
    let l₂ : (B → ℤ) →₀ ℚ :=
      ∑ j, g (Sum.inr j) • (Finsupp.single (A₂ j) 1 + (1 : ℚ) • Finsupp.single (-A₂ j) 1)
    have hl : Finsupp.linearCombination ℚ U l₁ + I * Finsupp.linearCombination ℚ U l₂ = 0 := by
      have := congrArg (fun x => 2 * I * x) hg
      simp only [mul_zero, mul_add, Finset.mul_sum] at this
      rw [← this]
      simp only [l₁, l₂, map_sum, map_smul, map_add, Finsupp.linearCombination_single, one_smul,
        Finset.mul_sum]
      congr 1 <;> refine Finset.sum_congr rfl fun j _ => ?_
      · simp only [Rat.smul_def, A₁]
        rw [← mul_assoc, mul_comm (2 * I), mul_assoc, hs1]
        push_cast; ring
      · simp only [Rat.smul_def, A₂]
        rw [show 2 * I * ((g (Sum.inr j) : ℂ) * cos (z₂ (q₂ j))) =
          I * ((g (Sum.inr j) : ℂ) * (2 * cos (z₂ (q₂ j)))) by ring, hc2]
    obtain ⟨h1, h2⟩ := laurent_gauss hu l₁ l₂ hl
    have g1 := pm_comb A₁ (-1) (fun j j' h => hq₁ j j' (hza_inj _ _ h))
      (fun j j' h => absurd (hza_neg _ _ h) (hq₁' j j')) (fun j => g (Sum.inl j)) h1
    have g2 := pm_comb A₂ 1 (fun j j' h => hq₂ j j' (hza_inj _ _ h))
      (fun j j' h => ⟨hq₂' j j' (hza_neg _ _ h), rfl⟩) (fun j => g (Sum.inr j)) h2
    rintro (j | j)
    · exact congrFun g1 j
    · exact congrFun g2 j
  have hZspan : ∀ k, Sum.elim z₁ z₂ k ∈ Submodule.span ℚ (range w) := by
    intro k
    rw [hza k]
    refine Submodule.sum_mem _ fun j _ => ?_
    have : (a k j : ℂ) * w j = ((a k j : ℚ)) • w j := by rw [Rat.smul_def]; push_cast; rfl
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
  have hpi : (Real.pi : ℂ) ∉ Submodule.span ℚ
      (range (Sum.elim (fun j => sin (z₁ (q₁ j))) (fun j => cos (z₂ (q₂ j))))) := by
    intro h
    apply pi_not_mem w hLI.injective
    refine (Submodule.span_le.mpr ?_) h
    rintro _ ⟨j | j, rfl⟩
    · obtain ⟨k, hk⟩ := hmaps₁ (q₁ j)
      show sin (z₁ (q₁ j)) ∈ _
      rw [hk]; exact hZspan (Sum.inl k)
    · obtain ⟨k, hk⟩ := hmaps₂ (q₂ j)
      show cos (z₂ (q₂ j)) ∈ _
      rw [hk]; exact hZspan (Sum.inr k)
  have := hyli.option hpi
  convert this using 1
  funext o
  cases o <;> rfl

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

/-- **Mixed cycles of `sin` and `cos`, with `π`.** For a finite union of cycles of `sin` avoiding `0` and a finite
union of cycles of `cos`, any `±`-free subfamily of the `sin` points together with all the `cos` points and `π` is
algebraically independent over `ℚ`. -/
theorem sin_cos_cycles_pi_algebraicIndependent (hS : SchanuelConjecture) {ι₁ ι₂ : Type*} [Fintype ι₁]
    [Fintype ι₂] (z₁ : ι₁ → ℂ) (hinj₁ : Function.Injective z₁) (σ₁ : ι₁ ≃ ι₁)
    (hcyc₁ : ∀ i, sin (z₁ i) = z₁ (σ₁ i)) (h0 : ∀ i, z₁ i ≠ 0)
    (z₂ : ι₂ → ℂ) (hinj₂ : Function.Injective z₂) (σ₂ : ι₂ ≃ ι₂) (hcyc₂ : ∀ i, cos (z₂ i) = z₂ (σ₂ i))
    {κ : Type*} (p : κ → ι₁) (hp : Function.Injective p) (hpm : ∀ j j', z₁ (p j) + z₁ (p j') ≠ 0) :
    AlgebraicIndependent ℚ (withPi (Sum.elim (z₁ ∘ p) z₂)) := by
  classical
  -- a maximal `±`-free set `P ⊇ range p`
  let good : Finset ι₁ → Prop := fun P => (∀ a ∈ P, ∀ b ∈ P, z₁ a + z₁ b ≠ 0) ∧ ∀ j, p j ∈ P
  let F := (Finset.univ : Finset (Finset ι₁)).filter good
  have hP0 : Finset.univ.filter (fun i => i ∈ range p) ∈ F := by
    simp only [F, good, Finset.mem_filter, Finset.mem_univ, true_and]
    refine ⟨?_, fun j => ⟨j, rfl⟩⟩
    rintro a ⟨j, rfl⟩ b ⟨j', rfl⟩
    exact hpm j j'
  obtain ⟨P, hPF, hPmax⟩ := Finset.exists_max_image F Finset.card ⟨_, hP0⟩
  obtain ⟨hPfree, hPp⟩ := (Finset.mem_filter.mp hPF).2
  have hmax : ∀ k, k ∉ P → z₁ k = 0 ∨ ∃ b ∈ P, z₁ k = -z₁ b := by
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
  have hli := mixed_li hS z₁ z₂
    (fun k => ⟨σ₁.symm k, by rw [hcyc₁, σ₁.apply_symm_apply]⟩) (fun i => ⟨σ₁ i, hcyc₁ i⟩)
    (fun k => ⟨σ₂.symm k, by rw [hcyc₂, σ₂.apply_symm_apply]⟩) (fun i => ⟨σ₂ i, hcyc₂ i⟩)
    (fun b : P => σ₁.symm b) σ₂.symm
    (fun b b' h => Subtype.ext (σ₁.symm.injective (hinj₁ h)))
    (fun b b' h => by
      have := congrArg sin h
      rw [sin_neg, hcyc₁, hcyc₁, σ₁.apply_symm_apply, σ₁.apply_symm_apply] at this
      exact hPfree b b.2 b' b'.2 (by rw [this]; ring))
    (fun j j' h => σ₂.symm.injective (hinj₂ h))
    (fun j j' h => by
      have := congrArg cos h
      rw [cos_neg, hcyc₂, hcyc₂, σ₂.apply_symm_apply, σ₂.apply_symm_apply] at this
      exact hinj₂ this)
  have e : Sum.elim (fun b : P => sin (z₁ (σ₁.symm b))) (fun j => cos (z₂ (σ₂.symm j))) =
      Sum.elim (fun b : P => z₁ b) z₂ := by
    funext t
    rcases t with b | j
    · simp only [Sum.elim_inl]; rw [hcyc₁, σ₁.apply_symm_apply]
    · simp only [Sum.elim_inr]; rw [hcyc₂, σ₂.apply_symm_apply]
  rw [e] at hli
  have halg := final_alg hS (Sum.elim (fun b : P => z₁ b) z₂) hli fun t => ?_
  · let f : Option (κ ⊕ ι₂) → Option (P ⊕ ι₂) := Option.map (Sum.map (fun j => ⟨p j, hPp j⟩) id)
    have hfinj : Function.Injective f :=
      Option.map_injective (Sum.map_injective.mpr
        ⟨fun j j' h => hp (congrArg Subtype.val h), Function.injective_id⟩)
    have := halg.comp f hfinj
    convert this using 1
    funext o
    rcases o with _ | (j | j) <;> rfl
  · set A := Algebra.adjoin ℚ (range (withPi (Sum.elim (fun b : P => z₁ b) z₂)))
    rcases t with b | j
    · show IsAlgebraic A (exp (I * z₁ b))
      set x := z₁ (σ₁ b)
      have hxmem : x ∈ A := by
        by_cases hb : σ₁ b ∈ P
        · exact Algebra.subset_adjoin ⟨some (Sum.inl ⟨σ₁ b, hb⟩), rfl⟩
        · rcases hmax _ hb with h0 | ⟨c, hc, hcx⟩
          · rw [show x = 0 from h0]; exact zero_mem _
          · rw [show x = -z₁ c from hcx]
            exact neg_mem (Algebra.subset_adjoin ⟨some (Sum.inl ⟨c, hc⟩), rfl⟩)
      have h2 := two_I_sin (z₁ b)
      rw [hcyc₁] at h2
      set e := exp (I * z₁ b)
      have he0 : e ≠ 0 := exp_ne_zero _
      have h3 : exp (-(I * z₁ b)) = e⁻¹ := exp_neg _
      rw [h3] at h2
      have h' : e ^ 2 - 1 = 2 * I * x * e := by
        rw [h2]; field_simp
      refine IsAlgebraic.of_pow two_pos (alg_quad (b := (x * x + x * x + x * x + x * x) - (1 + 1)) (c := 1)
        (sub_mem (add_mem (add_mem (add_mem (mul_mem hxmem hxmem) (mul_mem hxmem hxmem))
          (mul_mem hxmem hxmem)) (mul_mem hxmem hxmem)) (add_mem (one_mem _) (one_mem _)))
        (one_mem _) one_ne_zero ?_)
      linear_combination (e ^ 2 - 1 + 2 * I * x * e) * h' + 4 * x ^ 2 * e ^ 2 * I_sq
    · show IsAlgebraic A (exp (I * z₂ j))
      have hmem : z₂ (σ₂ j) ∈ A := Algebra.subset_adjoin ⟨some (Sum.inr (σ₂ j)), rfl⟩
      refine alg_quad (b := -(z₂ (σ₂ j) + z₂ (σ₂ j))) (c := 1) (neg_mem (add_mem hmem hmem)) (one_mem _)
        one_ne_zero ?_
      have h2 := two_cos (z₂ j)
      rw [hcyc₂] at h2
      have he0 : exp (I * z₂ j) ≠ 0 := exp_ne_zero _
      have h3 : exp (-z₂ j * I) = (exp (I * z₂ j))⁻¹ := by rw [← exp_neg]; ring_nf
      rw [h3, mul_comm (z₂ j) I] at h2
      rw [show -(z₂ (σ₂ j) + z₂ (σ₂ j)) = -(2 * z₂ (σ₂ j)) by ring, h2]
      field_simp
      ring

/-- **No point is periodic for both `sin` and `cos`** (more precisely, no periodic point of `cos` is `±` a nonzero
periodic point of `sin`). -/
theorem sin_cos_cycles_disjoint (hS : SchanuelConjecture) {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (z₁ : ι₁ → ℂ) (hinj₁ : Function.Injective z₁) (σ₁ : ι₁ ≃ ι₁) (hcyc₁ : ∀ i, sin (z₁ i) = z₁ (σ₁ i))
    (h0 : ∀ i, z₁ i ≠ 0)
    (z₂ : ι₂ → ℂ) (hinj₂ : Function.Injective z₂) (σ₂ : ι₂ ≃ ι₂) (hcyc₂ : ∀ i, cos (z₂ i) = z₂ (σ₂ i))
    (i : ι₁) (j : ι₂) : z₂ j ≠ z₁ i ∧ z₂ j ≠ -z₁ i := by
  classical
  have h := (sin_cos_cycles_pi_algebraicIndependent hS z₁ hinj₁ σ₁ hcyc₁ h0 z₂ hinj₂ σ₂ hcyc₂
    (fun _ : Unit => i) (fun _ _ _ => rfl) (fun _ _ h => h0 i (by linear_combination h / 2))).linearIndependent
  constructor
  · intro he
    have := h.injective (a₁ := some (Sum.inl ())) (a₂ := some (Sum.inr j)) he.symm
    simp at this
  · intro he
    have := linearIndependent_iff'.mp h {some (Sum.inl ()), some (Sum.inr j)} (fun _ => 1) (by
      rw [Finset.sum_pair (by simp)]
      simp only [one_smul]
      show z₁ i + z₂ j = 0
      rw [he]; ring) (some (Sum.inl ())) (by simp)
    exact one_ne_zero this

end Diaz.Consequences.SinCos
