module

public import Diaz.ExpDynamicsMod

/-! # Solutions of `e_k(z) = g(z)` are generic, under Schanuel's conjecture

`e_0(z) = z`, `e_{j+1}(z) = exp (e_j z)`.

* `IterEq.iterate_eq_poly_algebraicIndependent`: let `g ∈ ℚ[X]` be not a monomial (`g ≠ c·Xⁿ` for all `c`, `n`),
  `k : ℕ`, and `a ≠ 0` with `e_k(a) = g(a)`. Then `a, e_1(a), …, e_{k-1}(a)` are algebraically independent over `ℚ`,
  i.e. the solution is generic in the sense of D'Aquino–Fornasiero–Terzo (Trans. AMS 2018): the transcendence degree
  of `ℚ(a, e_1(a), …, e_k(a))` is `k`.

Monomials have genuine exceptions (`e^a = 2a` gives `e_2(a) = 4a²`), and for `k = 1` the hypothesis `a ≠ 0` is needed
(`e^0 = 0 + 1`). Every theorem carries `hS : SchanuelConjecture` as a hypothesis. Written by Claude (Anthropic). -/

public section

open Complex Set Diaz Diaz.Consequences

namespace Diaz.Consequences.IterEq

/-- The scaling map `X j ↦ X j · T`. -/
private noncomputable def scal (σ : Type*) : MvPolynomial σ ℚ →ₐ[ℚ] Polynomial (MvPolynomial σ ℚ) :=
  MvPolynomial.aeval (fun j => Polynomial.C (MvPolynomial.X j) * Polynomial.X)

private theorem coeff_aeval_C_mul_X {R : Type*} [CommRing R] [Algebra ℚ R] (g : Polynomial ℚ) (a : R)
    (k : ℕ) : (Polynomial.aeval (Polynomial.C a * Polynomial.X) g).coeff k =
      algebraMap ℚ R (g.coeff k) * a ^ k := by
  induction g using Polynomial.induction_on with
  | C c =>
    rw [Polynomial.aeval_C, Polynomial.algebraMap_apply, Polynomial.coeff_C, Polynomial.coeff_C]
    split_ifs with hk <;> simp [hk]
  | add p q hp hq => simp [hp, hq, add_mul]
  | monomial n c h =>
    rw [map_mul, map_pow, Polynomial.aeval_C, Polynomial.aeval_X, Polynomial.algebraMap_apply,
      mul_pow, ← mul_assoc, ← Polynomial.C_pow, ← Polynomial.C_mul, Polynomial.coeff_C_mul_X_pow,
      Polynomial.coeff_C_mul_X_pow]
    split_ifs with hk <;> simp [hk]

private theorem natTrailingDegree_eq_natDegree_of_pow {R : Type*} [CommRing R] [IsDomain R]
    {f : Polynomial R} (hf : f ≠ 0) {c₁ c₂ : R} (hc₁ : c₁ ≠ 0) {d₁ d₂ N : ℕ} (hN : N ≠ 0)
    (h : Polynomial.C c₁ * Polynomial.X ^ d₁ * f ^ N = Polynomial.C c₂ * Polynomial.X ^ d₂) :
    f.natTrailingDegree = f.natDegree := by
  have hpow : ∀ n : ℕ, (f ^ n).natTrailingDegree = n * f.natTrailingDegree := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, Polynomial.natTrailingDegree_mul (pow_ne_zero _ hf) hf, ih]; ring
  have hc₂ : c₂ ≠ 0 := by
    rintro rfl
    simp only [map_zero, zero_mul, mul_eq_zero, Polynomial.C_eq_zero, hc₁, pow_eq_zero_iff', ne_eq,
      Polynomial.X_ne_zero, false_and, hf, or_self] at h
  have e1 := congrArg Polynomial.natDegree h
  rw [Polynomial.natDegree_mul (by simp [hc₁]) (pow_ne_zero _ hf), Polynomial.natDegree_C_mul_X_pow _ _ hc₁,
    Polynomial.natDegree_pow, Polynomial.natDegree_C_mul_X_pow _ _ hc₂] at e1
  have e2 := congrArg Polynomial.natTrailingDegree h
  rw [Polynomial.natTrailingDegree_mul (by simp [hc₁]) (pow_ne_zero _ hf), Polynomial.C_mul_X_pow_eq_monomial,
    Polynomial.C_mul_X_pow_eq_monomial, Polynomial.natTrailingDegree_monomial hc₁, hpow,
    Polynomial.natTrailingDegree_monomial hc₂] at e2
  have : N * f.natTrailingDegree = N * f.natDegree := by omega
  exact Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hN) this

private theorem eq_C_mul_X_pow_of {g : Polynomial ℚ} (h : g.natTrailingDegree = g.natDegree) :
    g = Polynomial.C (g.coeff g.natDegree) * Polynomial.X ^ g.natDegree := by
  ext n
  rw [Polynomial.coeff_C_mul_X_pow]
  obtain hn | rfl | hn := lt_trichotomy n g.natDegree
  · rw [ite_eq_right hn.ne, Polynomial.coeff_eq_zero_of_lt_natTrailingDegree (h ▸ hn)]
  · simp
  · rw [ite_eq_right hn.ne', Polynomial.coeff_eq_zero_of_natDegree_lt hn]

private theorem scal_lin {σ : Type*} [Fintype σ] (q : σ → ℚ) :
    scal σ (∑ j, MvPolynomial.C (q j) * MvPolynomial.X j) =
      Polynomial.C (∑ j, MvPolynomial.C (q j) * MvPolynomial.X j) * Polynomial.X := by
  simp [scal, Finset.sum_mul, map_sum, mul_assoc, Polynomial.algebraMap_apply]

private theorem pow_eq_pow_lin {σ : Type*} {ℓ₁ ℓ₂ : MvPolynomial σ ℚ}
    (h1 : scal σ ℓ₁ = Polynomial.C ℓ₁ * Polynomial.X) (h2 : scal σ ℓ₂ = Polynomial.C ℓ₂ * Polynomial.X)
    (h10 : ℓ₁ ≠ 0) (h20 : ℓ₂ ≠ 0) {a b : ℕ} (h : ℓ₁ ^ a = ℓ₂ ^ b) : a = b := by
  have := congrArg (fun p => (scal σ p).natDegree) h
  simp only [map_pow, h1, h2, mul_pow] at this
  rw [← Polynomial.C_pow, ← Polynomial.C_pow] at this
  rwa [Polynomial.natDegree_C_mul_X_pow _ _ (pow_ne_zero _ h10),
    Polynomial.natDegree_C_mul_X_pow _ _ (pow_ne_zero _ h20)] at this

/-- **The homogeneity obstruction.** A product of linear forms times `g(L₀)^N`, `N ≥ 1`, is never a product of
linear forms when `g` is not a monomial. -/
private theorem no_rel {σ ι : Type*} [Fintype ι] (ℓ : ι → MvPolynomial σ ℚ)
    (hℓ : ∀ i, scal σ (ℓ i) = Polynomial.C (ℓ i) * Polynomial.X) (hℓ0 : ∀ i, ℓ i ≠ 0)
    {L₀ : MvPolynomial σ ℚ} (hL₀ : scal σ L₀ = Polynomial.C L₀ * Polynomial.X) (hL00 : L₀ ≠ 0)
    {g : Polynomial ℚ} (hg : ∀ (c : ℚ) (n : ℕ), g ≠ Polynomial.C c * Polynomial.X ^ n)
    (A B : ι → ℕ) {N : ℕ} (hN : N ≠ 0) :
    (∏ i, ℓ i ^ A i) * (Polynomial.aeval L₀ g) ^ N ≠ ∏ i, ℓ i ^ B i := by
  intro h
  have hprod : ∀ E : ι → ℕ, scal σ (∏ i, ℓ i ^ E i) =
      Polynomial.C (∏ i, ℓ i ^ E i) * Polynomial.X ^ (∑ i, E i) := by
    intro E
    rw [map_prod]
    simp_rw [map_pow, hℓ, mul_pow]
    rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, map_prod]
    simp_rw [Polynomial.C_pow]
  set f := Polynomial.aeval (Polynomial.C L₀ * Polynomial.X) g with hf_def
  have hf : scal σ (Polynomial.aeval L₀ g) = f := by rw [← Polynomial.aeval_algHom_apply, hL₀]
  have hg0 : g ≠ 0 := fun h0 => hg 0 0 (by simp [h0])
  have hcoeff : ∀ k, f.coeff k = 0 ↔ g.coeff k = 0 := by
    intro k; rw [hf_def, coeff_aeval_C_mul_X]; simp [hL00]
  have hsupp : f.support = g.support := by
    ext k; simp only [Polynomial.mem_support_iff, ne_eq, hcoeff]
  have hf0 : f ≠ 0 := by
    intro h0; apply hg0; rw [← Polynomial.support_eq_empty, ← hsupp, h0, Polynomial.support_zero]
  have hnd : f.natDegree = g.natDegree := by simp only [Polynomial.natDegree, Polynomial.degree, hsupp]
  have hntd : f.natTrailingDegree = g.natTrailingDegree := by
    simp only [Polynomial.natTrailingDegree, Polynomial.trailingDegree, hsupp]
  have h2 := congrArg (scal σ) h
  rw [map_mul, map_pow, hprod, hprod, hf] at h2
  have := natTrailingDegree_eq_natDegree_of_pow hf0
    (Finset.prod_ne_zero_iff.mpr fun i _ => pow_ne_zero _ (hℓ0 i)) hN h2
  exact hg _ _ (eq_C_mul_X_pow_of (by rw [← hnd, ← hntd]; exact this))

/-- Pairwise non-proportional irreducible linear forms satisfy no multiplicative relation (adapted from
`ModTwoPiI.int_rel'`). -/
private theorem int_rel_aux {κ ι : Type*} [Fintype ι] {w : κ → ℂ} {v : ι → ℂ}
    {L : ι → MvPolynomial κ ℚ} (hw : AlgebraicIndependent ℚ w)
    (hL : ∀ i, MvPolynomial.aeval w (L i) = v i) (hirr : ∀ i, Irreducible (L i)) (hz : ∀ i, v i ≠ 0)
    (hnp : ∀ k l : ι, k ≠ l → ∀ d : ℚ, v l ≠ d * v k) (n : ι → ℤ) (h1 : ∏ i, v i ^ n i = 1) :
    n = 0 := by
  classical
  have poly_eq : ∀ {P Q : MvPolynomial κ ℚ}, MvPolynomial.aeval w P = MvPolynomial.aeval w Q → P = Q :=
    fun h => (algebraicIndependent_iff_injective_aeval.mp hw) h
  have prod_id : ∀ n : ι → ℤ, ∏ i, v i ^ n i = 1 →
      ∏ i, L i ^ (n i).toNat = ∏ i, L i ^ (-n i).toNat := by
    intro n h1
    apply poly_eq
    simp only [map_prod, map_pow, hL]
    have hf : ∀ i, v i ^ (n i).toNat = v i ^ n i * v i ^ (-n i).toNat := by
      intro i
      rw [← zpow_natCast, ← zpow_natCast, ← zpow_add₀ (hz _)]
      congr 1; omega
    simp only [hf, Finset.prod_mul_distrib, h1, one_mul]
  have key : ∀ n : ι → ℤ, ∏ i, v i ^ n i = 1 → ∀ i0, ¬ 0 < n i0 := by
    intro n hn i0 hpos
    have hP := prod_id n hn
    have hpr : Prime (L i0) := UniqueFactorizationMonoid.irreducible_iff_prime.mp (hirr _)
    have h1 : L i0 ∣ ∏ i, L i ^ (n i).toNat :=
      (dvd_pow_self _ (by omega : (n i0).toNat ≠ 0)).trans
        (Finset.dvd_prod_of_mem (fun i => L i ^ (n i).toNat) (Finset.mem_univ i0))
    rw [hP] at h1
    obtain ⟨j, -, hj⟩ := (hpr.dvd_finsetProd_iff _).mp h1
    have hnj : (-n j).toNat ≠ 0 := by
      intro h0; rw [h0, pow_zero] at hj; exact hpr.not_isUnit (isUnit_of_dvd_one hj)
    have hji : j ≠ i0 := by rintro rfl; omega
    obtain ⟨u, hu⟩ := (hirr _).associated_of_dvd (hirr _) (hpr.dvd_of_dvd_pow hj)
    obtain ⟨c, -, hc⟩ := (MvPolynomial.isUnit_iff_eq_C_of_isReduced).mp u.isUnit
    have h2 := congrArg (MvPolynomial.aeval w) hu
    rw [map_mul, hc, MvPolynomial.aeval_C, hL, hL] at h2
    exact hnp i0 j hji.symm c (by rw [← h2]; simp [mul_comm])
  funext i
  by_contra h
  rcases lt_or_gt_of_ne h with hlt | hgt
  · refine key (-n) ?_ i (by simp at hlt ⊢; omega)
    have : ∏ i, v i ^ (-n) i = (∏ i, v i ^ n i)⁻¹ := by
      simp [zpow_neg, Finset.prod_inv_distrib]
    rw [this, h1, inv_one]
  · exact key n h1 i hgt

/-- **Every nonzero solution of `e_k(z) = g(z)` is generic**, `g ∈ ℚ[X]` not a monomial. -/
theorem iterate_eq_poly_algebraicIndependent (hS : SchanuelConjecture) {g : Polynomial ℚ}
    (hg : ∀ (c : ℚ) (n : ℕ), g ≠ Polynomial.C c * Polynomial.X ^ n) {k : ℕ} {a : ℂ} (ha : a ≠ 0)
    (h : exp^[k] a = Polynomial.aeval a g) :
    AlgebraicIndependent ℚ (fun i : Fin k => exp^[i] a) := by
  classical
  cases k with
  | zero => exact algebraicIndependent_empty_type
  | succ m =>
  set s : Fin (m + 1) → ℂ := fun i => exp^[i] a with hs_def
  have hexpS : ∀ i : Fin (m + 1), exp (s i) = exp^[(i : ℕ) + 1] a := fun i =>
    (Function.iterate_succ_apply' exp _ a).symm
  have hsN : ∀ (n : ℕ) (hn : n < m + 1), exp^[n] a = s ⟨n, hn⟩ := fun _ _ => rfl
  have hne : ∀ i, s i ≠ 0 := by
    intro i
    rcases i with ⟨_ | n, hn⟩
    · exact ha
    · show exp^[n + 1] a ≠ 0
      rw [Function.iterate_succ_apply']; exact exp_ne_zero _
  have hGmem : ∀ S : Subalgebra ℚ ℂ, s 0 ∈ S → Polynomial.aeval a g ∈ S := fun S hS0 =>
    Algebra.adjoin_le (Set.singleton_subset_iff.mpr hS0) (Polynomial.aeval_mem_adjoin_singleton ℚ a)
  have hexpmem : ∀ S : Subalgebra ℚ ℂ, (∀ i, s i ∈ S) → ∀ i, exp (s i) ∈ S := by
    intro S hS i
    rw [hexpS]
    by_cases hi : (i : ℕ) + 1 < m + 1
    · rw [hsN _ hi]; exact hS _
    · have : (i : ℕ) + 1 = m + 1 := by omega
      rw [this, h]; exact hGmem S (hS 0)
  -- a basis of the span
  obtain ⟨B, hBsub, hBspan, hBli⟩ := exists_linearIndependent ℚ (range s)
  have : Finite B := (finite_range s).subset hBsub
  have := Fintype.ofFinite B
  let w : B → ℂ := Subtype.val
  have hrw : range w = B := Subtype.range_coe
  have hmem : ∀ i, s i ∈ Submodule.span ℚ (range w) := fun i => by
    rw [hrw, hBspan]; exact Submodule.subset_span ⟨i, rfl⟩
  have hw : AlgebraicIndependent ℚ w := by
    refine schanuel_fintype hS w w hBli
      (fun j => Cycles.alg_of_mem_adjoin (Algebra.subset_adjoin ⟨j, rfl⟩)) (fun j => ?_)
    obtain ⟨i, hi⟩ := hBsub j.2
    have : w j = s i := hi.symm
    rw [this]
    exact Cycles.alg_of_mem_adjoin
      (hexpmem _ (fun i => Algebra.span_le_adjoin ℚ _ (hmem i)) i)
  have poly_eq : ∀ {P Q : MvPolynomial B ℚ}, MvPolynomial.aeval w P = MvPolynomial.aeval w Q → P = Q :=
    fun h => (algebraicIndependent_iff_injective_aeval.mp hw) h
  choose q hq using fun i => (Submodule.mem_span_range_iff_exists_fun ℚ).mp (hmem i)
  let L : Fin (m + 1) → MvPolynomial B ℚ := fun i => ∑ j, MvPolynomial.C (q i j) * MvPolynomial.X j
  have hL : ∀ i, MvPolynomial.aeval w (L i) = s i := by
    intro i; rw [← hq i]; simp [L, Rat.smul_def]
  have hL0 : ∀ i, L i ≠ 0 := fun i h0 => hne i (by rw [← hL i, h0, map_zero])
  have hLs : ∀ i, scal B (L i) = Polynomial.C (L i) * Polynomial.X := fun i => scal_lin _
  have hirr : ∀ i, Irreducible (L i) := by
    intro i
    refine MvPolynomial.irreducible_of_totalDegree_eq_one ?_ ?_
    · apply le_antisymm
      · refine MvPolynomial.totalDegree_finsetSum_le fun j _ => ?_
        refine (MvPolynomial.totalDegree_mul _ _).trans ?_
        simp [MvPolynomial.totalDegree_C, MvPolynomial.totalDegree_X]
      · by_contra h0
        have h0' : (L i).totalDegree = 0 := by omega
        rw [MvPolynomial.totalDegree_eq_zero_iff_eq_C] at h0'
        have hc0 : (L i).coeff 0 = 0 := by
          simp [L, MvPolynomial.coeff_C_mul, MvPolynomial.coeff_zero_X]
        exact hL0 i (by rw [h0', hc0, MvPolynomial.C_0])
    · intro x hx
      obtain ⟨m, hm⟩ : ∃ m, (L i).coeff m ≠ 0 := by
        by_contra! h; exact hL0 i (MvPolynomial.ext _ _ (by simpa using h))
      exact isUnit_iff_ne_zero.mpr (fun h0 => hm (by rw [h0] at hx; exact zero_dvd_iff.mp (hx m)))
  set P : MvPolynomial B ℚ := Polynomial.aeval (L 0) g with hP_def
  have hP : MvPolynomial.aeval w P = exp^[m + 1] a := by
    rw [hP_def, ← Polynomial.aeval_algHom_apply, hL, h]; rfl
  -- the obstruction, one linear form at a time
  have hobs : ∀ (i : Fin (m + 1)) (x y N : ℕ), N ≠ 0 → L i ^ x * P ^ N ≠ L i ^ y := by
    intro i x y N hN
    have := no_rel (fun _ : Fin 1 => L i) (fun _ => hLs i) (fun _ => hL0 i) (hLs 0) (hL0 0) hg
      (fun _ => x) (fun _ => y) hN
    simpa using this
  -- `s` is injective
  have hinj : Function.Injective s := by
    have key : ∀ i j : Fin (m + 1), (i : ℕ) < j → s i ≠ s j := by
      intro i j hij hs
      have e : exp^[m + 1 - j + i] a = exp^[m + 1] a := by
        have := congrArg (exp^[m + 1 - (j : ℕ)]) hs
        simp only [s] at this
        rw [← Function.iterate_add_apply, ← Function.iterate_add_apply,
          Nat.sub_add_cancel (by omega : (j : ℕ) ≤ m + 1)] at this
        exact this
      apply hobs ⟨m + 1 - j + i, by omega⟩ 0 1 1 one_ne_zero
      apply poly_eq
      simp only [pow_zero, one_mul, pow_one, hP, hL]
      exact e.symm
    intro i j hij
    rcases lt_trichotomy (i : ℕ) j with hlt | heq | hgt
    · exact absurd hij (key i j hlt)
    · exact Fin.ext heq
    · exact absurd hij.symm (key j i hgt)
  -- the points `s 1, …, s m` are pairwise non-proportional
  let t : Fin m → ℂ := fun j => s j.succ
  have hexpt : ∀ j : Fin m, exp (t j) = exp^[(j : ℕ) + 2] a := fun j => hexpS j.succ
  have hnp' : ∀ k l : Fin m, (k : ℕ) < l → ∀ d : ℚ, t l ≠ d * t k := by
    intro k l hkl d hd
    have hd0 : d ≠ 0 := by rintro rfl; simp at hd; exact hne _ hd
    have hd1 : d ≠ 1 := by
      rintro rfl; simp only [Rat.cast_one, one_mul] at hd
      have := congrArg Fin.val (Fin.succ_injective _ (hinj hd)); omega
    have hb : (d.den : ℂ) * t l = (d.num : ℂ) * t k := by
      rw [hd, ← mul_assoc]; congr 1
      rw [show (d : ℂ) = (d.num : ℂ) / (d.den : ℂ) by exact_mod_cast (Rat.num_div_den d).symm]
      field_simp
    have he : exp (t l) ^ d.den = exp (t k) ^ d.num := by
      rw [← exp_nat_mul, ← exp_int_mul, hb]
    have ha0 : d.num ≠ 0 := Rat.num_ne_zero.mpr hd0
    have hab : d.num ≠ (d.den : ℤ) := by
      intro h; apply hd1
      rw [← Rat.num_div_den d, h]; simp [Rat.den_ne_zero]
    have hden : d.den ≠ 0 := d.den_ne_zero
    have e_neg : d.num < 0 → exp (t l) ^ d.den * exp (t k) ^ (-d.num).toNat = 1 := by
      intro hneg
      have : ((-d.num).toNat : ℤ) = -d.num := Int.toNat_of_nonneg (by omega)
      rw [he, ← zpow_natCast (exp (t k)), this, zpow_neg, mul_inv_cancel₀ (zpow_ne_zero _ (exp_ne_zero _))]
    have e_pos : 0 < d.num → exp (t l) ^ d.den = exp (t k) ^ d.num.toNat := by
      intro hpos
      rw [he, ← zpow_natCast, Int.toNat_of_nonneg hpos.le]
    have hk2 : (k : ℕ) + 2 < m + 1 := by omega
    have hEk : exp (t k) = MvPolynomial.aeval w (L ⟨k + 2, hk2⟩) := by rw [hexpt, hL]
    by_cases hl2 : (l : ℕ) + 2 < m + 1
    · have hEl : exp (t l) = MvPolynomial.aeval w (L ⟨l + 2, hl2⟩) := by rw [hexpt, hL]
      rcases lt_or_gt_of_ne ha0 with hneg | hpos
      · have e3 : L ⟨l + 2, hl2⟩ ^ d.den * L ⟨k + 2, hk2⟩ ^ (-d.num).toNat = 1 :=
          poly_eq (by rw [map_mul, map_pow, map_pow, map_one, ← hEk, ← hEl]; exact e_neg hneg)
        exact (hirr _).not_isUnit ((isUnit_pow_iff hden).mp (isUnit_iff_exists_inv.mpr ⟨_, e3⟩))
      · have e3 : L ⟨l + 2, hl2⟩ ^ d.den = L ⟨k + 2, hk2⟩ ^ d.num.toNat :=
          poly_eq (by rw [map_pow, map_pow, ← hEk, ← hEl]; exact e_pos hpos)
        have := pow_eq_pow_lin (hLs _) (hLs _) (hL0 _) (hL0 _) e3
        apply hab; rw [this, Int.toNat_of_nonneg hpos.le]
    · have hEl : exp (t l) = MvPolynomial.aeval w P := by
        have : (l : ℕ) + 2 = m + 1 := by omega
        rw [hexpt, hP, this]
      rcases lt_or_gt_of_ne ha0 with hneg | hpos
      · have e3 : P ^ d.den * L ⟨k + 2, hk2⟩ ^ (-d.num).toNat = 1 :=
          poly_eq (by rw [map_mul, map_pow, map_pow, map_one, ← hEk, ← hEl]; exact e_neg hneg)
        exact hobs ⟨k + 2, hk2⟩ (-d.num).toNat 0 d.den hden (by rw [mul_comm, pow_zero]; exact e3)
      · have e3 : P ^ d.den = L ⟨k + 2, hk2⟩ ^ d.num.toNat :=
          poly_eq (by rw [map_pow, map_pow, ← hEk, ← hEl]; exact e_pos hpos)
        exact hobs ⟨k + 2, hk2⟩ 0 d.num.toNat d.den hden (by rw [pow_zero, one_mul]; exact e3)
  have hnp : ∀ k l : Fin m, k ≠ l → ∀ d : ℚ, t l ≠ d * t k := by
    intro k l hkl d hd
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hkl) with hlt | hgt
    · exact hnp' k l hlt d hd
    · have hd0 : d ≠ 0 := by rintro rfl; simp at hd; exact hne _ hd
      apply hnp' l k hgt d⁻¹
      rw [hd, ← mul_assoc, Rat.cast_inv, inv_mul_cancel₀ (by exact_mod_cast hd0), one_mul]
  -- `s` is `ℤ`-linearly independent
  have hsucc : ∀ j : Fin m, exp (s j.castSucc) = t j := fun j => hexpS j.castSucc
  have hE : exp (s (Fin.last m)) = MvPolynomial.aeval w P := by rw [hexpS, hP]; rfl
  have hli : LinearIndependent ℤ s := by
    rw [Fintype.linearIndependent_iff]
    intro n hn
    have hprod : (∏ j : Fin m, t j ^ n j.castSucc) * exp (s (Fin.last m)) ^ n (Fin.last m) = 1 := by
      have := congrArg exp hn
      rw [exp_sum, exp_zero, Fin.prod_univ_castSucc] at this
      simpa [zsmul_eq_mul, exp_int_mul, hsucc] using this
    have hf : ∀ z : ℂ, z ≠ 0 → ∀ x : ℤ, z ^ x.toNat = z ^ x * z ^ (-x).toNat := by
      intro z hz x
      rw [← zpow_natCast, ← zpow_natCast, ← zpow_add₀ hz]
      congr 1; omega
    have hlast0 : n (Fin.last m) = 0 := by
      by_contra hn0
      have hsplit : (∏ j : Fin m, t j ^ (n j.castSucc).toNat) *
          exp (s (Fin.last m)) ^ (n (Fin.last m)).toNat =
          (∏ j : Fin m, t j ^ (-n j.castSucc).toNat) * exp (s (Fin.last m)) ^ (-n (Fin.last m)).toNat := by
        have e1 : ∏ j : Fin m, t j ^ (n j.castSucc).toNat =
            (∏ j : Fin m, t j ^ n j.castSucc) * ∏ j : Fin m, t j ^ (-n j.castSucc).toNat := by
          rw [← Finset.prod_mul_distrib]
          exact Finset.prod_congr rfl fun j _ => hf _ (hne _) _
        rw [e1, hf _ (exp_ne_zero _) (n (Fin.last m)), mul_mul_mul_comm, hprod, one_mul]
      have e3 : (∏ j : Fin m, L j.succ ^ (n j.castSucc).toNat) * P ^ (n (Fin.last m)).toNat =
          (∏ j : Fin m, L j.succ ^ (-n j.castSucc).toNat) * P ^ (-n (Fin.last m)).toNat :=
        poly_eq (by simp only [map_mul, map_prod, map_pow, hL, ← hE]; exact hsplit)
      rcases lt_or_gt_of_ne hn0 with hneg | hpos
      · have h0 : (n (Fin.last m)).toNat = 0 := by omega
        rw [h0, pow_zero, mul_one] at e3
        have hN : (-n (Fin.last m)).toNat ≠ 0 := by omega
        have hnr := no_rel (fun j : Fin m => L j.succ) (fun j => hLs _) (fun j => hL0 _) (hLs 0) (hL0 0) hg
          (fun j => (-n j.castSucc).toNat) (fun j => (n j.castSucc).toNat) hN
        exact hnr e3.symm
      · have h0 : (-n (Fin.last m)).toNat = 0 := by omega
        rw [h0, pow_zero, mul_one] at e3
        have hN : (n (Fin.last m)).toNat ≠ 0 := by omega
        have hnr := no_rel (fun j : Fin m => L j.succ) (fun j => hLs _) (fun j => hL0 _) (hLs 0) (hL0 0) hg
          (fun j => (n j.castSucc).toNat) (fun j => (-n j.castSucc).toNat) hN
        exact hnr e3
    have hrest := int_rel_aux (v := t) (L := fun j => L j.succ) hw (fun j => hL _) (fun j => hirr _)
      (fun j => hne _) hnp (fun j => n j.castSucc) (by simpa [hlast0] using hprod)
    intro i
    induction i using Fin.lastCases with
    | last => exact hlast0
    | cast j => exact congrFun hrest j
  have hliQ := (LinearIndependent.iff_fractionRing ℤ ℚ).mp hli
  exact schanuel_fintype hS s s hliQ (fun i => Cycles.alg_of_mem_adjoin (Algebra.subset_adjoin ⟨i, rfl⟩))
    (fun i => Cycles.alg_of_mem_adjoin
      (hexpmem (Algebra.adjoin ℚ (range s)) (fun i => Algebra.subset_adjoin ⟨i, rfl⟩) i))

end Diaz.Consequences.IterEq
