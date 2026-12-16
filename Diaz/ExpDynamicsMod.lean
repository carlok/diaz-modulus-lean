module

public import Diaz.ExpDynamics

/-! # Invariant sets of `exp` modulo `2πiℤ`, under Schanuel's conjecture

* `ModTwoPiI.invariant_algebraicIndependent`: let `z i` be finitely many complex numbers, pairwise incongruent
  modulo `2πiℤ`, with `exp (z i) ≡ z (τ i)` modulo `2πiℤ` for some map `τ` (any map, not necessarily a
  permutation). Then the `z i` together with `π` are algebraically independent. This covers preperiodic points of
  `exp` and finite unions of cycles, and adds `π`.
* `ModTwoPiI.periodicPoints_pi_algebraicIndependent`: all periodic points of `exp`, together with `π`, are
  algebraically independent.
* `ModTwoPiI.fixedPoint_im_div_pi_transcendental`, `ModTwoPiI.fixedPoint_re_mul_pi_transcendental`: for every fixed
  point `z` of `exp`, `Im z / π` and `Re z · π` are transcendental (from `z`, `z̄`, `π` algebraically independent);
  this answers Bickford's Questions 1–2 (arXiv:2606.01668, §14) under Schanuel's conjecture.

Every theorem carries `hS : SchanuelConjecture` as a hypothesis. Written by Claude (Anthropic). -/

public section

open Complex Set Diaz Diaz.Consequences

namespace Diaz.Consequences.ModTwoPiI

/-- `π` followed by the family `z`. -/
@[expose] noncomputable def withPi {ι : Type*} (z : ι → ℂ) : Option ι → ℂ :=
  fun o => o.elim (Real.pi : ℂ) z

section abstract

variable {κ ι : Type*} [Fintype ι] {w : κ → ℂ} {v : ι → ℂ} {L : ι → MvPolynomial κ ℚ}

omit [Fintype ι] in
/-- No two distinct points `v k`, `v l` are rationally proportional, when `exp (v i) = v (τ i)`, `τ` any map. -/
private theorem no_prop' (hw : AlgebraicIndependent ℚ w)
    (hL : ∀ i, MvPolynomial.aeval w (L i) = v i) (hirr : ∀ i, Irreducible (L i)) (hz : ∀ i, v i ≠ 0)
    (hinj : Function.Injective v) (τ : ι → ι) (hexp : ∀ i, exp (v i) = v (τ i)) {k l : ι}
    (hkl : k ≠ l) (d : ℚ) : v l ≠ d * v k := by
  have poly_eq : ∀ {P Q : MvPolynomial κ ℚ}, MvPolynomial.aeval w P = MvPolynomial.aeval w Q → P = Q :=
    fun h => (algebraicIndependent_iff_injective_aeval.mp hw) h
  intro hd
  have hd0 : d ≠ 0 := by rintro rfl; simp at hd; exact hz l hd
  have hd1 : d ≠ 1 := by rintro rfl; simp at hd; exact hkl (hinj hd).symm
  have hb : (d.den : ℂ) * v l = (d.num : ℂ) * v k := by
    rw [hd, ← mul_assoc]; congr 1
    rw [show (d : ℂ) = (d.num : ℂ) / (d.den : ℂ) by exact_mod_cast (Rat.num_div_den d).symm]
    field_simp
  have he : v (τ l) ^ d.den = v (τ k) ^ d.num := by
    rw [← hexp, ← hexp, ← exp_nat_mul, ← exp_int_mul, hb]
  have ha0 : d.num ≠ 0 := Rat.num_ne_zero.mpr hd0
  have hab : d.num ≠ (d.den : ℤ) := by
    intro h; apply hd1
    rw [← Rat.num_div_den d, h]; simp [Rat.den_ne_zero]
  have hden : d.den ≠ 0 := d.den_ne_zero
  set p := L (τ l)
  have hp0 : p ≠ 0 := (hirr _).ne_zero
  have hpu : ¬ IsUnit p := (hirr _).not_isUnit
  rcases lt_or_gt_of_ne ha0 with hneg | hpos
  · have e2 : v (τ l) ^ d.den * v (τ k) ^ (-d.num).toNat = 1 := by
      have : ((-d.num).toNat : ℤ) = -d.num := Int.toNat_of_nonneg (by omega)
      rw [he, ← zpow_natCast (v (τ k)), this, zpow_neg, mul_inv_cancel₀ (zpow_ne_zero _ (hz _))]
    have e3 : p ^ d.den * L (τ k) ^ (-d.num).toNat = 1 :=
      poly_eq (by simpa [map_mul, map_pow, hL, p] using e2)
    exact hpu ((isUnit_pow_iff hden).mp (isUnit_iff_exists_inv.mpr ⟨_, e3⟩))
  · set m := d.num.toNat
    have hm : (m : ℤ) = d.num := Int.toNat_of_nonneg hpos.le
    have e2 : v (τ l) ^ d.den = v (τ k) ^ m := by rw [he, ← hm, zpow_natCast]
    have e3 : p ^ d.den = L (τ k) ^ m := poly_eq (by simpa [map_pow, hL, p] using e2)
    have hdvd : p ∣ L (τ k) := by
      have hpr : Prime p := UniqueFactorizationMonoid.irreducible_iff_prime.mp (hirr _)
      exact hpr.dvd_of_dvd_pow (e3 ▸ dvd_pow_self p hden)
    obtain ⟨u, hu⟩ := (hirr _).associated_of_dvd (hirr _) hdvd
    rw [← hu, mul_pow] at e3
    have := Cycles.pow_eq_pow_mul_unit hp0 hpu (u ^ m).isUnit e3
    apply hab; rw [← hm, this]

/-- Pairwise non-proportional irreducible linear forms satisfy no multiplicative relation. -/
private theorem int_rel' (hw : AlgebraicIndependent ℚ w)
    (hL : ∀ i, MvPolynomial.aeval w (L i) = v i) (hirr : ∀ i, Irreducible (L i)) (hz : ∀ i, v i ≠ 0)
    (hnp : ∀ k l : ι, k ≠ l → ∀ d : ℚ, v l ≠ d * v k) (n : ι → ℤ) (h1 : ∏ i, v i ^ n i = 1) :
    n = 0 := by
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

end abstract

/-- **Finite `exp`-invariant sets modulo `2πiℤ`.** -/
theorem invariant_algebraicIndependent (hS : SchanuelConjecture) {ι : Type*} [Fintype ι] (z : ι → ℂ)
    (hinc : ∀ i j, (∃ k : ℤ, z i - z j = k * (2 * Real.pi * I)) → i = j)
    (τ : ι → ι) (hτ : ∀ i, ∃ k : ℤ, exp (z i) = z (τ i) + k * (2 * Real.pi * I)) :
    AlgebraicIndependent ℚ (withPi z) := by
  classical
  set c : ℂ := 2 * Real.pi * I with hc_def
  have hc0 : c ≠ 0 := two_pi_I_ne_zero
  have hexpc : ∀ k : ℤ, exp (k * c) = 1 := fun k => exp_int_mul_two_pi_mul_I k
  have hexpc1 : exp c = 1 := by simpa using hexpc 1
  let v : ι → ℂ := fun i => exp (z i)
  have hv0 : ∀ i, v i ≠ 0 := fun i => exp_ne_zero _
  have hinjv : Function.Injective v := by
    intro i j h
    obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp h
    exact hinc i j ⟨n, by rw [hn]; ring⟩
  have hexp : ∀ i, exp (v i) = v (τ i) := by
    intro i
    obtain ⟨k, hk⟩ := hτ i
    show exp (exp (z i)) = exp (z (τ i))
    rw [hk, exp_add, hexpc, mul_one]
  -- a `ℚ`-basis of `span (range z ∪ {c})` inside that set
  obtain ⟨B, hBsub, hBspan, hBli⟩ := exists_linearIndependent ℚ (insert c (range z))
  have : Finite B := ((finite_range z).insert c).subset hBsub
  have := Fintype.ofFinite B
  let w : B → ℂ := Subtype.val
  have hrw : range w = B := Subtype.range_coe
  have hcmem : c ∈ Submodule.span ℚ (range w) := by
    rw [hrw, hBspan]; exact Submodule.subset_span (mem_insert _ _)
  have hzmem : ∀ i, z i ∈ Submodule.span ℚ (range w) := fun i => by
    rw [hrw, hBspan]; exact Submodule.subset_span (mem_insert_of_mem _ ⟨i, rfl⟩)
  have hmem : ∀ i, v i ∈ Submodule.span ℚ (range w) := by
    intro i
    obtain ⟨k, hk⟩ := hτ i
    show exp (z i) ∈ _
    rw [hk]
    refine Submodule.add_mem _ (hzmem _) ?_
    have : (k : ℂ) * c = (k : ℚ) • c := by rw [Rat.smul_def]; push_cast; rfl
    rw [this]; exact Submodule.smul_mem _ _ hcmem
  have hw : AlgebraicIndependent ℚ w := by
    refine schanuel_fintype hS w w hBli
      (fun j => Cycles.alg_of_mem_adjoin (Algebra.subset_adjoin ⟨j, rfl⟩)) (fun j => ?_)
    rcases hBsub j.2 with h | ⟨i, hi⟩
    · have : exp (w j) = 1 := by
        show exp (j : ℂ) = 1
        rw [h]; exact hexpc1
      rw [this]; exact isAlgebraic_one
    · have : exp (w j) = v i := by
        show exp (j : ℂ) = exp (z i); rw [hi]
      rw [this]; exact Cycles.alg_of_mem_adjoin (Algebra.span_le_adjoin ℚ _ (hmem i))
  choose q hq using fun i => (Submodule.mem_span_range_iff_exists_fun ℚ).mp (hmem i)
  let L : ι → MvPolynomial B ℚ := fun i => ∑ j, MvPolynomial.C (q i j) * MvPolynomial.X j
  have hL : ∀ i, MvPolynomial.aeval w (L i) = v i := by
    intro i; rw [← hq i]; simp [L, Rat.smul_def]
  have hirr : ∀ i, Irreducible (L i) := by
    intro i
    have hL0 : L i ≠ 0 := by intro h; apply hv0 i; rw [← hL i, h, map_zero]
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
        exact hL0 (by rw [h0', hc0, MvPolynomial.C_0])
    · intro x hx
      obtain ⟨m, hm⟩ : ∃ m, (L i).coeff m ≠ 0 := by
        by_contra! h; exact hL0 (MvPolynomial.ext _ _ (by simpa using h))
      exact isUnit_iff_ne_zero.mpr (fun h0 => hm (by rw [h0] at hx; exact zero_dvd_iff.mp (hx m)))
  have hnp : ∀ k l : ι, k ≠ l → ∀ d : ℚ, v l ≠ d * v k :=
    fun k l hkl d => no_prop' hw hL hirr hv0 hinjv τ hexp hkl d
  -- `c` together with the `z i` is `ℤ`-linearly independent
  let zc : Option ι → ℂ := fun o => o.elim c z
  have hli : LinearIndependent ℤ zc := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    rw [Fintype.sum_option] at hg
    have hprod : ∏ i, v i ^ g (some i) = 1 := by
      have := congrArg exp hg
      rw [exp_add, exp_sum, exp_zero] at this
      simpa [zc, zsmul_eq_mul, hexpc, exp_int_mul, v] using this
    have hg0 := int_rel' hw hL hirr hv0 hnp (fun i => g (some i)) hprod
    have hgs : ∀ i, g (some i) = 0 := fun i => congrFun hg0 i
    have hgn : g none = 0 := by
      simp only [hgs, zero_smul, Finset.sum_const_zero, add_zero] at hg
      exact (smul_eq_zero.mp hg).resolve_right hc0
    rintro (_ | i)
    · exact hgn
    · exact hgs i
  have hliQ := (LinearIndependent.iff_fractionRing ℤ ℚ).mp hli
  have hcalg : IsAlgebraic (Algebra.adjoin ℚ (range (withPi z))) c := by
    refine IsAlgebraic.mul (IsAlgebraic.mul (Fork.alg_ofQ ?_) ?_) (Fork.alg_ofQ algI)
    · exact_mod_cast isAlgebraic_natCast (R := ℚ) (A := ℂ) 2
    · exact Fork.alg_mem ⟨none, rfl⟩
  refine schanuel_fintype hS zc (withPi z) hliQ ?_ ?_
  · rintro (_ | i)
    · exact hcalg
    · exact Fork.alg_mem ⟨some i, rfl⟩
  · rintro (_ | i)
    · show IsAlgebraic _ (exp c)
      rw [hexpc1]; exact isAlgebraic_one
    · obtain ⟨k, hk⟩ := hτ i
      show IsAlgebraic _ (exp (z i))
      rw [hk]
      exact IsAlgebraic.add (Fork.alg_mem ⟨some (τ i), rfl⟩)
        (IsAlgebraic.mul (Fork.alg_ofQ (isAlgebraic_intCast k)) hcalg)

/-- Two periodic points of `exp` with the same image coincide. -/
private theorem periodic_inj {x y : ℂ} (hx : ∃ n, 0 < n ∧ exp^[n] x = x)
    (hy : ∃ n, 0 < n ∧ exp^[n] y = y) (h : exp x = exp y) : x = y := by
  obtain ⟨n, hn, hnx⟩ := hx
  obtain ⟨m, hm, hmy⟩ := hy
  have hx' : Function.IsPeriodicPt exp (n * m) x :=
    (show Function.IsPeriodicPt exp n x from hnx).mul_const m
  have hy' : Function.IsPeriodicPt exp (n * m) y :=
    (show Function.IsPeriodicPt exp m y from hmy).const_mul n
  obtain ⟨k, hk⟩ : ∃ k, n * m = k + 1 := ⟨n * m - 1, by have := Nat.mul_pos hn hm; omega⟩
  rw [hk] at hx' hy'
  calc x = exp^[k + 1] x := hx'.eq.symm
    _ = exp^[k] (exp x) := Function.iterate_succ_apply _ _ _
    _ = exp^[k] (exp y) := by rw [h]
    _ = exp^[k + 1] y := (Function.iterate_succ_apply _ _ _).symm
    _ = y := hy'.eq

/-- **All periodic points of `exp`, with `π`.** -/
theorem periodicPoints_pi_algebraicIndependent (hS : SchanuelConjecture) :
    AlgebraicIndependent ℚ (withPi (fun z : {z : ℂ // ∃ n, 0 < n ∧ exp^[n] z = z} => (z : ℂ))) := by
  classical
  set P := {z : ℂ // ∃ n, 0 < n ∧ exp^[n] z = z}
  have hPexp : ∀ p : P, ∃ n, 0 < n ∧ exp^[n] (exp p.1) = exp p.1 := fun p => by
    obtain ⟨n, hn, h⟩ := p.2
    exact ⟨n, hn, (show Function.IsPeriodicPt exp n p.1 from h).apply⟩
  let e : P → P := fun p => ⟨exp p.1, hPexp p⟩
  refine algebraicIndependent_of_finite_type fun s hs => ?_
  let Q : Set P := {q | some q ∈ s}
  have hQ : Q.Finite := hs.preimage (Option.some_injective _).injOn
  let U : Set P := {p | ∃ q ∈ Q, ∃ m, p.1 = exp^[m] q.1}
  have hU : U.Finite := by
    choose N hN hNq using fun q : P => q.2
    refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
    refine (hQ.biUnion fun q _ => (Set.finite_Iio (N q)).image fun m => exp^[m] q.1).subset ?_
    rintro _ ⟨p, ⟨q, hq, m, hm⟩, rfl⟩
    refine Set.mem_biUnion hq ⟨m % N q, Nat.mod_lt _ (hN q), ?_⟩
    rw [hm]; exact (show Function.IsPeriodicPt exp (N q) q.1 from hNq q).iterate_mod_apply m
  have := hU.fintype
  have hUe : ∀ u : U, e u.1 ∈ U := by
    rintro ⟨p, q, hq, m, hm⟩
    exact ⟨q, hq, m + 1, by simp [e, hm, Function.iterate_succ_apply']⟩
  have hmain := invariant_algebraicIndependent hS (fun u : U => (u.1.1 : ℂ))
    (fun i j ⟨k, hk⟩ => by
      apply Subtype.ext; apply Subtype.ext
      apply periodic_inj i.1.2 j.1.2
      rw [exp_eq_exp_iff_exists_int]; exact ⟨k, by rw [← hk]; ring⟩)
    (fun u => ⟨e u.1, hUe u⟩) (fun u => ⟨0, by simp [e]⟩)
  let f : s → Option U := fun i => match i with
    | ⟨none, _⟩ => none
    | ⟨some p, hp⟩ => some ⟨p, p, hp, 0, rfl⟩
  have hf : Function.Injective f := by
    rintro ⟨_ | p, hp⟩ ⟨_ | q, hq⟩ h <;> simp [f] at h ⊢
    exact h
  have := hmain.comp f hf
  convert this using 1
  funext i
  rcases i with ⟨_ | p, hp⟩ <;> rfl

/-- A fixed point of `exp` has imaginary part outside `πℤ` (in particular, it is not real). -/
private theorem fixedPoint_im_ne_int_mul_pi {z : ℂ} (hz : exp z = z) (k : ℤ) :
    z.im ≠ k * Real.pi := by
  intro h
  have h1 := congrArg Complex.re hz
  have h2 := congrArg Complex.im hz
  rw [Complex.exp_re] at h1
  rw [Complex.exp_im, h, Real.sin_int_mul_pi, mul_zero] at h2
  rw [h, ← h2, Real.cos_zero, mul_one] at h1
  linarith [Real.add_one_le_exp z.re]

/-- A fixed point of `exp` is not purely imaginary. -/
private theorem fixedPoint_re_ne_zero {z : ℂ} (hz : exp z = z) : z.re ≠ 0 := by
  intro h
  have h1 := congrArg Complex.re hz
  have h2 := congrArg Complex.im hz
  rw [Complex.exp_re, h, Real.exp_zero, one_mul] at h1
  rw [Complex.exp_im, h, Real.exp_zero, one_mul] at h2
  have hsq := Real.sin_sq_add_cos_sq z.im
  rw [h1, h2] at hsq
  have hcos : 0 < Real.cos 1 :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_gt_three], by linarith [Real.pi_gt_three]⟩
  have : (z.im - 1) * (z.im + 1) = 0 := by nlinarith
  rcases mul_eq_zero.mp this with h3 | h3
  · rw [show z.im = 1 by linarith] at h1; linarith
  · rw [show z.im = -1 by linarith, Real.cos_neg] at h1; linarith

/-- For a fixed point `z` of `exp`, `π` is transcendental over `ℚ[z, z̄]`. -/
private theorem fixedPoint_pi_transcendental (hS : SchanuelConjecture) {z : ℂ} (hz : exp z = z) :
    Transcendental (Algebra.adjoin ℚ (range ![z, (starRingEnd ℂ) z])) (Real.pi : ℂ) := by
  have key : ∀ k : ℤ, z - (starRingEnd ℂ) z ≠ k * (2 * Real.pi * I) := by
    intro k hk
    have := congrArg Complex.im hk
    simp at this
    exact fixedPoint_im_ne_int_mul_pi hz k (by linarith)
  have h := invariant_algebraicIndependent hS ![z, (starRingEnd ℂ) z] ?_ id ?_
  · exact (AlgebraicIndependent.option_iff.mp h).2
  · rintro i j ⟨k, hk⟩
    fin_cases i <;> fin_cases j
    · rfl
    · exact absurd hk (key k)
    · refine absurd ?_ (key (-k))
      have hk' : (starRingEnd ℂ) z - z = k * (2 * Real.pi * I) := hk
      push_cast; rw [neg_mul, ← hk']; ring
    · rfl
  · intro i
    refine ⟨0, ?_⟩
    fin_cases i
    · simpa using hz
    · simp [hz]

/-- If `π = a · b⁻¹` with `a`, `b` algebraic over `ℚ[z, z̄]`, contradiction. -/
private theorem fixedPoint_pi_ne_div (hS : SchanuelConjecture) {z : ℂ} (hz : exp z = z) {a b : ℂ}
    (ha : IsAlgebraic (Algebra.adjoin ℚ (range ![z, (starRingEnd ℂ) z])) a)
    (hb : IsAlgebraic (Algebra.adjoin ℚ (range ![z, (starRingEnd ℂ) z])) b) :
    (Real.pi : ℂ) ≠ a * b⁻¹ := by
  intro h
  exact fixedPoint_pi_transcendental hS hz (h ▸ ha.mul hb.inv)

/-- **Fixed points of `exp`: `Im z / π` is transcendental.** For every `z` with `exp z = z` (e.g. Bickford's `ϱ`, the
fixed point in the strip `0 < Im z < π`, arXiv:2606.01668, §14, Question 2), under Schanuel's conjecture. -/
theorem fixedPoint_im_div_pi_transcendental (hS : SchanuelConjecture) {z : ℂ} (hz : exp z = z) :
    Transcendental ℚ (z.im / Real.pi) := by
  intro hq
  have hy : z.im ≠ 0 := by simpa using fixedPoint_im_ne_int_mul_pi hz 0
  have hpi : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  have hqC : IsAlgebraic ℚ ((z.im / Real.pi : ℝ) : ℂ) := hq.algebraMap
  refine fixedPoint_pi_ne_div hS hz (a := z - (starRingEnd ℂ) z)
    (b := 2 * ((z.im / Real.pi : ℝ) : ℂ) * I)
    (Cycles.alg_of_mem_adjoin (Subalgebra.sub_mem _ (Algebra.subset_adjoin ⟨0, rfl⟩)
      (Algebra.subset_adjoin ⟨1, rfl⟩)))
    (IsAlgebraic.mul (IsAlgebraic.mul (Fork.alg_ofQ (by exact_mod_cast isAlgebraic_natCast (R := ℚ) (A := ℂ) 2)) (Fork.alg_ofQ hqC))
      (Fork.alg_ofQ algI)) ?_
  rw [Complex.sub_conj]
  have hyC : (z.im : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hy
  push_cast
  field_simp

/-- **Fixed points of `exp`: `Re z · π` is transcendental** (Bickford, §14, Question 1: `Re ϱ · π = 0.99944…` is not
explained by any algebraic relation between `ϱ` and `π`), under Schanuel's conjecture. -/
theorem fixedPoint_re_mul_pi_transcendental (hS : SchanuelConjecture) {z : ℂ} (hz : exp z = z) :
    Transcendental ℚ (z.re * Real.pi) := by
  intro hq
  have hx : (z.re : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (fixedPoint_re_ne_zero hz)
  have hqC : IsAlgebraic ℚ ((z.re * Real.pi : ℝ) : ℂ) := hq.algebraMap
  refine fixedPoint_pi_ne_div hS hz (a := 2 * ((z.re * Real.pi : ℝ) : ℂ))
    (b := z + (starRingEnd ℂ) z)
    (IsAlgebraic.mul (Fork.alg_ofQ (by exact_mod_cast isAlgebraic_natCast (R := ℚ) (A := ℂ) 2)) (Fork.alg_ofQ hqC))
    (Cycles.alg_of_mem_adjoin (Subalgebra.add_mem _ (Algebra.subset_adjoin ⟨0, rfl⟩)
      (Algebra.subset_adjoin ⟨1, rfl⟩))) ?_
  rw [Complex.add_conj]
  push_cast
  field_simp

end Diaz.Consequences.ModTwoPiI
