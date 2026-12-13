module

public import Diaz.SchanuelConsequences

/-! # Dynamics of `exp` under Schanuel's conjecture

* `Fork.fork_algebraicIndependent`: the fork tree above an algebraic `x ≠ 0`
  (`fork x (b :: l) = e^{c_b · fork x l}`, `c_true = i`, `c_false = 1`) has algebraically independent nodes
  away from the root; `Fork.forkG_algebraicIndependent` for any `ℚ`-linearly independent algebraic multipliers.
* `Cycles.cycles_algebraicIndependent`: a finite union of cycles of `exp` is algebraically independent, with no
  linear-independence hypothesis. Fixed points (`Cycles.fixedPoints_algebraicIndependent`) are the case
  stated by Pellarin (arXiv:1610.04048, p. 2, from Marker 2006, Th. 1.6).

Every theorem carries `hS : SchanuelConjecture` as a hypothesis. Routine once Schanuel is granted. -/

public section

open Complex Set Diaz Diaz.Consequences

namespace Diaz.Consequences

/-- Schanuel for any finite index type (the library's form is `Fin n`-indexed). -/
theorem schanuel_fintype (hS : SchanuelConjecture) {ι : Type*} [Fintype ι] (z t : ι → ℂ)
    (hz : LinearIndependent ℚ z)
    (h1 : ∀ i, IsAlgebraic (Algebra.adjoin ℚ (range t)) (z i))
    (h2 : ∀ i, IsAlgebraic (Algebra.adjoin ℚ (range t)) (exp (z i))) :
    AlgebraicIndependent ℚ t := by
  let e := Fintype.equivFin ι
  have hr : range (t ∘ e.symm) = range t := e.symm.surjective.range_comp t
  have key : ∀ (s s' : Set ℂ) (y : ℂ), s = s' → IsAlgebraic (Algebra.adjoin ℚ s') y →
      IsAlgebraic (Algebra.adjoin ℚ s) y := by
    rintro s _ y rfl h; exact h
  have h := algebraicIndependent_of_schanuel hS (z ∘ e.symm) (t ∘ e.symm)
    (hz.comp _ e.symm.injective) (fun i => key _ _ _ hr (h1 _)) (fun i => key _ _ _ hr (h2 _))
  have := h.comp e e.injective
  simpa [Function.comp_def] using this


namespace Fork

theorem alg_mem {s : Set ℂ} {y : ℂ} (h : y ∈ s) : IsAlgebraic (Algebra.adjoin ℚ s) y :=
  isAlgebraic_algebraMap (⟨y, Algebra.subset_adjoin h⟩ : Algebra.adjoin ℚ s)

theorem alg_ofQ {s : Set ℂ} {y : ℂ} (h : IsAlgebraic ℚ y) : IsAlgebraic (Algebra.adjoin ℚ s) y :=
  h.extendScalars (algebraMap ℚ (Algebra.adjoin ℚ s)).injective

/-- An algebraically independent family together with a nonzero scalar is linearly independent. -/
theorem li_option {K ι A : Type*} [Field K] [CommRing A] [Algebra K A] {t : ι → A}
    (ht : AlgebraicIndependent K t) {c : K} (hc : c ≠ 0) :
    LinearIndependent K (fun o => Option.casesOn' o (algebraMap K A c) t : Option ι → A) := by
  have h1 : LinearIndependent K
      (fun o => Option.casesOn' o (MvPolynomial.C c) MvPolynomial.X : Option ι → MvPolynomial ι K) := by
    refine (MvPolynomial.linearIndependent_X (R := K) (σ := ι)).option ?_
    intro hmem
    have hle : Submodule.span K (range (MvPolynomial.X : ι → MvPolynomial ι K)) ≤
        LinearMap.ker (MvPolynomial.lcoeff K 0) := by
      rw [Submodule.span_le]
      rintro _ ⟨i, rfl⟩
      simp [MvPolynomial.lcoeff, MvPolynomial.coeff_zero_X]
    have := hle hmem
    simp [MvPolynomial.lcoeff, MvPolynomial.coeff_zero_C] at this
    exact hc this
  have h2 := h1.map' (MvPolynomial.aeval t).toLinearMap (LinearMap.ker_eq_bot.mpr ht)
  convert h2 using 1
  funext o
  cases o <;> simp

/-- The fork tree. -/
@[expose] noncomputable def fork (x : ℂ) : List Bool → ℂ
  | [] => x
  | b :: l => Complex.exp ((if b then Complex.I else 1) * fork x l)

/-- Lists of length `< n`. -/
@[expose] def S : ℕ → Finset (List Bool)
  | 0 => ∅
  | n + 1 => insert [] ((Finset.univ ×ˢ S n).image fun p => p.1 :: p.2)

theorem mem_S : ∀ (n : ℕ) (l : List Bool), l ∈ S n ↔ l.length < n
  | 0, l => by simp [S]
  | n + 1, [] => by simp [S]
  | n + 1, b :: l => by simp [S, mem_S n l]

/-- The nodes of depth `1, …, n`. -/
@[expose] noncomputable def node (x : ℂ) (n : ℕ) : Bool × S n → ℂ := fun p => fork x (p.1 :: p.2.1)

/-- `Option (Bool × S n) ≃ S (n + 1)`: the root, or a child. -/
@[expose] noncomputable def eqv (n : ℕ) : Option (Bool × S n) ≃ S (n + 1) :=
  Equiv.ofBijective
    (fun o => Option.casesOn' o ⟨[], by simp [mem_S]⟩
      (fun p => ⟨p.1 :: p.2.1, by have := (mem_S n p.2.1).mp p.2.2; simp [mem_S]; omega⟩))
    (by
      constructor
      · rintro (_ | ⟨b, l, hl⟩) (_ | ⟨b', l', hl'⟩) h <;> simp at h ⊢
        obtain ⟨rfl, rfl⟩ := h
        simp
      · rintro ⟨l, hl⟩
        cases l with
        | nil => exact ⟨none, rfl⟩
        | cons b l =>
          have := (mem_S _ _).mp hl
          exact ⟨some (b, ⟨l, (mem_S _ _).mpr (by simp at this; omega)⟩), rfl⟩)

@[expose] noncomputable def cI : Bool → Qbar := fun b => if b then ⟨I, mem_Qbar_iff.mpr algI⟩ else 1

theorem cI_coe (b : Bool) : ((cI b : Qbar) : ℂ) = if b then I else 1 := by
  cases b <;> simp [cI]

theorem cI_li : LinearIndependent ℚ cI := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have h := congrArg (fun y : Qbar => (y : ℂ)) hg
  simp only [Fintype.sum_bool] at h
  have e : ∀ (q : ℚ) (y : Qbar), ((q • y : Qbar) : ℂ) = (q : ℂ) * (y : ℂ) := fun q y => by
    rw [Rat.smul_def]; simp
  simp only [Subfield.coe_add, e, cI_coe, ite_true, Bool.false_eq_true, ite_false] at h
  have hr := congrArg Complex.re h
  have hi := congrArg Complex.im h
  simp at hr hi
  intro b; cases b
  · exact hr
  · exact hi

theorem fork_fin (hS : SchanuelConjecture) {x : ℂ} (hx : IsAlgebraic ℚ x) (hx0 : x ≠ 0) :
    ∀ n : ℕ, AlgebraicIndependent ℚ (node x n) := by
  intro n
  induction n with
  | zero =>
    have : IsEmpty (Bool × S 0) := ⟨fun p => Nat.not_lt_zero _ ((mem_S 0 _).mp p.2.2)⟩
    exact algebraicIndependent_empty_type
  | succ n ih =>
    let w : S (n + 1) → ℂ := fun l => fork x l.1
    have hw : LinearIndependent Qbar w := by
      rw [← linearIndependent_equiv (eqv n)]
      let xb : Qbar := ⟨x, mem_Qbar_iff.mpr hx⟩
      have hxb : xb ≠ 0 := fun h => hx0 (by simpa [xb] using congrArg Subtype.val h)
      convert li_option (ih.extendScalars Qbar) hxb using 1
      funext o
      cases o with
      | none => rfl
      | some p => rfl
    refine schanuel_fintype hS (fun p : Bool × S (n + 1) => cI p.1 • w p.2) (node x (n + 1))
      (linearIndependent_smul cI_li hw) ?_ ?_
    · rintro ⟨b, l, hl⟩
      show IsAlgebraic _ (((cI b : Qbar) : ℂ) * fork x l)
      refine IsAlgebraic.mul (alg_ofQ (mem_Qbar_iff.mp (cI b).2)) ?_
      cases l with
      | nil => exact alg_ofQ hx
      | cons b' l' =>
        have := (mem_S _ _).mp hl
        exact alg_mem ⟨(b', ⟨l', (mem_S _ _).mpr (by simp at this; omega)⟩), rfl⟩
    · rintro ⟨b, l⟩
      have : exp (cI b • w l) = node x (n + 1) (b, l) := by
        simp only [node, fork, w, qbar_smul, cI_coe]
      rw [this]
      exact alg_mem ⟨_, rfl⟩

/-- **The fork tree above an algebraic `x ≠ 0`.** Under Schanuel's conjecture, all nodes other than the
root are algebraically independent. -/
theorem fork_algebraicIndependent (hS : SchanuelConjecture) {x : ℂ} (hx : IsAlgebraic ℚ x)
    (hx0 : x ≠ 0) :
    AlgebraicIndependent ℚ (fun l : {l : List Bool // l ≠ []} => fork x l.1) := by
  refine algebraicIndependent_of_finite_type fun s hs => ?_
  obtain ⟨M, hM⟩ := (hs.image (fun i => i.1.length)).bddAbove
  have hlen : ∀ i ∈ s, i.1.length ≤ M := fun i hi => hM ⟨i, hi, rfl⟩
  let f : s → Bool × S (M + 1) := fun i =>
    (i.1.1.head i.1.2, ⟨i.1.1.tail, (mem_S _ _).mpr (by
      have := hlen i.1 i.2; simp only [List.length_tail]; omega)⟩)
  have hf : Function.Injective f := by
    intro a b h
    simp only [f, Prod.mk.injEq, Subtype.mk.injEq] at h
    apply Subtype.ext; apply Subtype.ext
    rw [← List.cons_head_tail a.1.2, ← List.cons_head_tail b.1.2, h.1, h.2]
  have := (fork_fin hS hx hx0 (M + 1)).comp f hf
  convert this using 1
  funext i
  simp only [Function.comp, node, f, List.cons_head_tail]

/-! ### General branching: `k` children `e^{c_j v}`, `c` algebraic and `ℚ`-linearly independent -/

section general

variable {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- The tree with children `e^{c_j v}`. -/
@[expose] noncomputable def forkG (c : κ → ℂ) (x : ℂ) : List κ → ℂ
  | [] => x
  | j :: l => Complex.exp (c j * forkG c x l)

/-- Lists of length `< n`. -/
@[expose] def SG (κ : Type*) [Fintype κ] [DecidableEq κ] : ℕ → Finset (List κ)
  | 0 => ∅
  | n + 1 => insert [] ((Finset.univ ×ˢ SG κ n).image fun p => p.1 :: p.2)

theorem mem_SG : ∀ (n : ℕ) (l : List κ), l ∈ SG κ n ↔ l.length < n
  | 0, l => by simp [SG]
  | n + 1, [] => by simp [SG]
  | n + 1, b :: l => by simp [SG, mem_SG n l]

@[expose] noncomputable def nodeG (c : κ → ℂ) (x : ℂ) (n : ℕ) : κ × SG κ n → ℂ :=
  fun p => forkG c x (p.1 :: p.2.1)

@[expose] noncomputable def eqvG (n : ℕ) : Option (κ × SG κ n) ≃ SG κ (n + 1) :=
  Equiv.ofBijective
    (fun o => Option.casesOn' o ⟨[], by simp [mem_SG]⟩
      (fun p => ⟨p.1 :: p.2.1, by have := (mem_SG n p.2.1).mp p.2.2; simp [mem_SG]; omega⟩))
    (by
      constructor
      · rintro (_ | ⟨b, l, hl⟩) (_ | ⟨b', l', hl'⟩) h <;> simp at h ⊢
        obtain ⟨rfl, rfl⟩ := h
        simp
      · rintro ⟨l, hl⟩
        cases l with
        | nil => exact ⟨none, rfl⟩
        | cons b l =>
          have := (mem_SG _ _).mp hl
          exact ⟨some (b, ⟨l, (mem_SG _ _).mpr (by simp at this; omega)⟩), rfl⟩)

theorem forkG_fin (hS : SchanuelConjecture) {c : κ → ℂ} (hc : ∀ j, IsAlgebraic ℚ (c j))
    (hli : LinearIndependent ℚ c) {x : ℂ} (hx : IsAlgebraic ℚ x) (hx0 : x ≠ 0) :
    ∀ n : ℕ, AlgebraicIndependent ℚ (nodeG c x n) := by
  let cQ : κ → Qbar := fun j => ⟨c j, mem_Qbar_iff.mpr (hc j)⟩
  have hcQ : LinearIndependent ℚ cQ := by
    rw [Fintype.linearIndependent_iff] at hli ⊢
    intro g hg
    apply hli g
    have h := congrArg (fun y : Qbar => (y : ℂ)) hg
    have e : ∀ (q : ℚ) (y : Qbar), ((q • y : Qbar) : ℂ) = q • (y : ℂ) := fun q y => by
      rw [Rat.smul_def, Rat.smul_def]; simp
    simpa [e, cQ] using h
  intro n
  induction n with
  | zero =>
    have : IsEmpty (κ × SG κ 0) := ⟨fun p => Nat.not_lt_zero _ ((mem_SG 0 _).mp p.2.2)⟩
    exact algebraicIndependent_empty_type
  | succ n ih =>
    let w : SG κ (n + 1) → ℂ := fun l => forkG c x l.1
    have hw : LinearIndependent Qbar w := by
      rw [← linearIndependent_equiv (eqvG n)]
      let xb : Qbar := ⟨x, mem_Qbar_iff.mpr hx⟩
      have hxb : xb ≠ 0 := fun h => hx0 (by simpa [xb] using congrArg Subtype.val h)
      convert li_option (ih.extendScalars Qbar) hxb using 1
      funext o
      cases o with
      | none => rfl
      | some p => rfl
    refine schanuel_fintype hS (fun p : κ × SG κ (n + 1) => cQ p.1 • w p.2) (nodeG c x (n + 1))
      (linearIndependent_smul hcQ hw) ?_ ?_
    · rintro ⟨b, l, hl⟩
      show IsAlgebraic _ (c b * forkG c x l)
      refine IsAlgebraic.mul (alg_ofQ (hc b)) ?_
      cases l with
      | nil => exact alg_ofQ hx
      | cons b' l' =>
        have := (mem_SG _ _).mp hl
        exact alg_mem ⟨(b', ⟨l', (mem_SG _ _).mpr (by simp at this; omega)⟩), rfl⟩
    · rintro ⟨b, l⟩
      show IsAlgebraic _ (exp (c b * forkG c x l.1))
      exact alg_mem ⟨(b, l), rfl⟩

/-- **General branching (Theorem 2 of the note).** With `k` children `e^{c_j v}`, `c_j` algebraic and
`ℚ`-linearly independent, all non-root nodes above an algebraic `x ≠ 0` are algebraically independent. -/
theorem forkG_algebraicIndependent (hS : SchanuelConjecture) {c : κ → ℂ}
    (hc : ∀ j, IsAlgebraic ℚ (c j)) (hli : LinearIndependent ℚ c) {x : ℂ} (hx : IsAlgebraic ℚ x)
    (hx0 : x ≠ 0) :
    AlgebraicIndependent ℚ (fun l : {l : List κ // l ≠ []} => forkG c x l.1) := by
  refine algebraicIndependent_of_finite_type fun s hs => ?_
  obtain ⟨M, hM⟩ := (hs.image (fun i => i.1.length)).bddAbove
  have hlen : ∀ i ∈ s, i.1.length ≤ M := fun i hi => hM ⟨i, hi, rfl⟩
  let f : s → κ × SG κ (M + 1) := fun i =>
    (i.1.1.head i.1.2, ⟨i.1.1.tail, (mem_SG _ _).mpr (by
      have := hlen i.1 i.2; simp only [List.length_tail]; omega)⟩)
  have hf : Function.Injective f := by
    intro a b h
    simp only [f, Prod.mk.injEq, Subtype.mk.injEq] at h
    apply Subtype.ext; apply Subtype.ext
    rw [← List.cons_head_tail a.1.2, ← List.cons_head_tail b.1.2, h.1, h.2]
  have := (forkG_fin hS hc hli hx hx0 (M + 1)).comp f hf
  convert this using 1
  funext i
  simp only [Function.comp, nodeG, f, List.cons_head_tail]

end general


end Fork

namespace Cycles

open MvPolynomial

theorem alg_of_mem_adjoin {s : Set ℂ} {y : ℂ} (h : y ∈ Algebra.adjoin ℚ s) :
    IsAlgebraic (Algebra.adjoin ℚ s) y :=
  isAlgebraic_algebraMap (⟨y, h⟩ : Algebra.adjoin ℚ s)

/-- `p ≠ 0`, not a unit, `p ^ b = p ^ m * u` with `u` a unit forces `b = m`. -/
theorem pow_eq_pow_mul_unit {R : Type*} [CommRing R] [IsDomain R] {p u : R} (hp : p ≠ 0)
    (hpu : ¬ IsUnit p) (hu : IsUnit u) {b m : ℕ} (h : p ^ b = p ^ m * u) : b = m := by
  rcases lt_trichotomy b m with hbm | hbm | hbm
  · exfalso
    have e : p ^ b * 1 = p ^ b * (p ^ (m - b) * u) := by
      rw [mul_one, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' hbm.le]; exact h
    have e' := mul_left_cancel₀ (pow_ne_zero _ hp) e
    have : IsUnit (p ^ (m - b)) := isUnit_iff_exists_inv.mpr ⟨u, e'.symm⟩
    exact hpu ((isUnit_pow_iff (by omega)).mp this)
  · exact hbm
  · exfalso
    have e : p ^ m * p ^ (b - m) = p ^ m * u := by
      rw [← pow_add, Nat.add_sub_cancel' hbm.le, h]
    have e' := mul_left_cancel₀ (pow_ne_zero _ hp) e
    have : IsUnit (p ^ (b - m)) := e' ▸ hu
    exact hpu ((isUnit_pow_iff (by omega)).mp this)

/-- `∏ L (σ i) ^ (n i)⁺`. -/
@[expose] noncomputable def Ppos {κ ι : Type*} [Fintype ι] (L : ι → MvPolynomial κ ℚ) (σ : ι ≃ ι) (n : ι → ℤ) :
    MvPolynomial κ ℚ :=
  ∏ i, L (σ i) ^ (n i).toNat

section abstract

variable {κ ι : Type*} [Fintype ι] {w : κ → ℂ} (hw : AlgebraicIndependent ℚ w)
  {z : ι → ℂ} {L : ι → MvPolynomial κ ℚ} (hL : ∀ i, aeval w (L i) = z i)
  (hirr : ∀ i, Irreducible (L i)) (hinj : Function.Injective z) {σ : ι ≃ ι}
  (hcyc : ∀ i, exp (z i) = z (σ i))
set_option linter.unusedSectionVars false
include hw hL hirr hinj hcyc

theorem ne_zero' (i : ι) : z i ≠ 0 := by
  rw [← σ.apply_symm_apply i, ← hcyc]; exact exp_ne_zero _

theorem poly_eq {P Q : MvPolynomial κ ℚ} (h : aeval w P = aeval w Q) : P = Q :=
  (algebraicIndependent_iff_injective_aeval.mp hw) h

/-- **Corollary D.** No two distinct points of the cycle are rationally proportional. -/
theorem no_prop {k l : ι} (hkl : k ≠ l) (d : ℚ) : z l ≠ d * z k := by
  intro hd
  have hz := ne_zero' hw hL hirr hinj hcyc
  have hd0 : d ≠ 0 := by rintro rfl; simp at hd; exact hz l hd
  have hd1 : d ≠ 1 := by rintro rfl; simp at hd; exact hkl (hinj hd).symm
  have hb : (d.den : ℂ) * z l = (d.num : ℂ) * z k := by
    rw [hd, ← mul_assoc]; congr 1
    rw [show (d : ℂ) = (d.num : ℂ) / (d.den : ℂ) by exact_mod_cast (Rat.num_div_den d).symm]
    field_simp
  have he : z (σ l) ^ d.den = z (σ k) ^ d.num := by
    rw [← hcyc, ← hcyc, ← exp_nat_mul, ← exp_int_mul, hb]
  have ha0 : d.num ≠ 0 := Rat.num_ne_zero.mpr hd0
  have hab : d.num ≠ (d.den : ℤ) := by
    intro h; apply hd1
    rw [← Rat.num_div_den d, h]; simp [Rat.den_ne_zero]
  have hden : d.den ≠ 0 := d.den_ne_zero
  set p := L (σ l)
  have hp0 : p ≠ 0 := (hirr _).ne_zero
  have hpu : ¬ IsUnit p := (hirr _).not_isUnit
  rcases lt_or_gt_of_ne ha0 with hneg | hpos
  · -- negative exponent: `p ^ b * q ^ m = 1`
    have e2 : z (σ l) ^ d.den * z (σ k) ^ (-d.num).toNat = 1 := by
      have : ((-d.num).toNat : ℤ) = -d.num := Int.toNat_of_nonneg (by omega)
      rw [he, ← zpow_natCast (z (σ k)), this, zpow_neg, mul_inv_cancel₀ (zpow_ne_zero _ (hz _))]
    have e3 : p ^ d.den * L (σ k) ^ (-d.num).toNat = 1 :=
      poly_eq hw hL hirr hinj hcyc (by simpa [map_mul, map_pow, hL, p] using e2)
    exact hpu ((isUnit_pow_iff hden).mp (isUnit_iff_exists_inv.mpr ⟨_, e3⟩))
  · set m := d.num.toNat
    have hm : (m : ℤ) = d.num := Int.toNat_of_nonneg hpos.le
    have e2 : z (σ l) ^ d.den = z (σ k) ^ m := by rw [he, ← hm, zpow_natCast]
    have e3 : p ^ d.den = L (σ k) ^ m :=
      poly_eq hw hL hirr hinj hcyc (by simpa [map_pow, hL, p] using e2)
    have hdvd : p ∣ L (σ k) := by
      have hpr : Prime p := UniqueFactorizationMonoid.irreducible_iff_prime.mp (hirr _)
      exact hpr.dvd_of_dvd_pow (e3 ▸ dvd_pow_self p hden)
    obtain ⟨u, hu⟩ := (hirr _).associated_of_dvd (hirr _) hdvd
    rw [← hu, mul_pow] at e3
    have := pow_eq_pow_mul_unit hp0 hpu (u ^ m).isUnit e3
    apply hab; rw [← hm, this]

/-- **Lemma B.** An integer relation gives `∏ L (σ i) ^ (n i)⁺ = ∏ L (σ i) ^ (n i)⁻`. -/
theorem prod_identity (n : ι → ℤ) (hn : ∑ i, n i • z i = 0) : Ppos L σ n = Ppos L σ (-n) := by
  apply poly_eq hw hL hirr hinj hcyc
  simp only [Ppos, map_prod, map_pow, hL, Pi.neg_apply]
  have hz := ne_zero' hw hL hirr hinj hcyc
  have hex : exp (∑ i, n i • z i) = ∏ i, z (σ i) ^ n i := by
    rw [exp_sum]; congr 1; funext i; rw [zsmul_eq_mul, exp_int_mul, hcyc]
  have h1 : ∏ i, z (σ i) ^ n i = 1 := by rw [← hex, hn, exp_zero]
  have hf : ∀ i, z (σ i) ^ (n i).toNat = z (σ i) ^ n i * z (σ i) ^ (-n i).toNat := by
    intro i
    rw [← zpow_natCast, ← zpow_natCast, ← zpow_add₀ (hz _)]
    congr 1; omega
  simp only [hf, Finset.prod_mul_distrib, h1, one_mul]

/-- **Theorem 1 (1), integer form.** The points of the cycle have no `ℤ`-relation. -/
theorem int_rel_zero (n : ι → ℤ) (hn : ∑ i, n i • z i = 0) : n = 0 := by
  have key : ∀ n : ι → ℤ, Ppos L σ n = Ppos L σ (-n) → ∀ i0, ¬ 0 < n i0 := by
    intro n hP i0 hpos
    have hpr : Prime (L (σ i0)) := UniqueFactorizationMonoid.irreducible_iff_prime.mp (hirr _)
    have h1 : L (σ i0) ∣ Ppos L σ n :=
      (dvd_pow_self _ (by omega : (n i0).toNat ≠ 0)).trans
        (Finset.dvd_prod_of_mem (fun i => L (σ i) ^ (n i).toNat) (Finset.mem_univ i0))
    rw [hP] at h1
    obtain ⟨j, -, hj⟩ := (hpr.dvd_finsetProd_iff _).mp h1
    have hnj : ((-n) j).toNat ≠ 0 := by
      intro h0; rw [h0, pow_zero] at hj; exact hpr.not_isUnit (isUnit_of_dvd_one hj)
    have hji : j ≠ i0 := by rintro rfl; simp at hnj; omega
    obtain ⟨u, hu⟩ := (hirr _).associated_of_dvd (hirr _) (hpr.dvd_of_dvd_pow hj)
    obtain ⟨c, -, hc⟩ := (MvPolynomial.isUnit_iff_eq_C_of_isReduced).mp u.isUnit
    have h2 := congrArg (aeval w) hu
    rw [map_mul, hc, aeval_C, hL, hL] at h2
    exact no_prop hw hL hirr hinj hcyc (σ.injective.ne hji.symm) c
      (by rw [← h2]; simp [mul_comm])
  funext i
  by_contra h
  rcases lt_or_gt_of_ne h with hlt | hgt
  · exact key (-n) (by rw [neg_neg]; exact (prod_identity hw hL hirr hinj hcyc n hn).symm) i
      (by simp at hlt ⊢; omega)
  · exact key n (prod_identity hw hL hirr hinj hcyc n hn) i hgt

end abstract

/-- **Periodic cycles of `exp`, with no linear-independence hypothesis.** If the points `z i` of a finite
union of cycles of `exp` are pairwise distinct (`exp (z i) = z (σ i)`, `σ` a permutation), Schanuel's
conjecture makes them algebraically independent. -/
theorem cycles_algebraicIndependent (hS : SchanuelConjecture) {ι : Type*} [Fintype ι] (z : ι → ℂ)
    (hinj : Function.Injective z) (σ : ι ≃ ι) (hcyc : ∀ i, exp (z i) = z (σ i)) :
    AlgebraicIndependent ℚ z := by
  obtain ⟨B, hBsub, hBspan, hBli⟩ := exists_linearIndependent ℚ (range z)
  have : Finite B := (finite_range z).subset hBsub
  have := Fintype.ofFinite B
  let w : B → ℂ := Subtype.val
  have hrw : range w = B := Subtype.range_coe
  have hmem : ∀ i, z i ∈ Submodule.span ℚ (range w) := fun i => by
    rw [hrw, hBspan]; exact Submodule.subset_span ⟨i, rfl⟩
  have hw : AlgebraicIndependent ℚ w := by
    refine schanuel_fintype hS w w hBli (fun j => alg_of_mem_adjoin (Algebra.subset_adjoin ⟨j, rfl⟩))
      (fun j => ?_)
    obtain ⟨i, hi⟩ := hBsub j.2
    have : exp (w j) = z (σ i) := by rw [← hcyc, hi]
    rw [this]; exact alg_of_mem_adjoin (Algebra.span_le_adjoin ℚ _ (hmem (σ i)))
  choose q hq using fun i => (Submodule.mem_span_range_iff_exists_fun ℚ).mp (hmem i)
  let L : ι → MvPolynomial B ℚ := fun i => ∑ j, C (q i j) * X j
  have hL : ∀ i, aeval w (L i) = z i := by
    intro i; rw [← hq i]; simp [L, Rat.smul_def]
  have hz0 : ∀ i, z i ≠ 0 := fun i => by
    rw [← σ.apply_symm_apply i, ← hcyc]; exact exp_ne_zero _
  have hirr : ∀ i, Irreducible (L i) := by
    intro i
    have hL0 : L i ≠ 0 := by intro h; apply hz0 i; rw [← hL i, h, map_zero]
    refine irreducible_of_totalDegree_eq_one ?_ ?_
    · apply le_antisymm
      · refine totalDegree_finsetSum_le fun j _ => ?_
        refine (totalDegree_mul _ _).trans ?_
        simp [totalDegree_C, totalDegree_X]
      · by_contra h0
        have h0' : (L i).totalDegree = 0 := by omega
        rw [totalDegree_eq_zero_iff_eq_C] at h0'
        have hc0 : (L i).coeff 0 = 0 := by simp [L, coeff_C_mul, coeff_zero_X]
        exact hL0 (by rw [h0', hc0, C_0])
    · intro x hx
      obtain ⟨m, hm⟩ : ∃ m, (L i).coeff m ≠ 0 := by
        by_contra! h; exact hL0 (MvPolynomial.ext _ _ (by simpa using h))
      exact isUnit_iff_ne_zero.mpr (fun h0 => hm (by rw [h0] at hx; exact zero_dvd_iff.mp (hx m)))
  have hli : LinearIndependent ℤ z := by
    rw [Fintype.linearIndependent_iff]
    intro n hn
    exact congrFun (int_rel_zero hw hL hirr hinj hcyc n hn)
  have hliQ := (LinearIndependent.iff_fractionRing ℤ ℚ).mp hli
  exact schanuel_fintype hS z z hliQ (fun i => alg_of_mem_adjoin (Algebra.subset_adjoin ⟨i, rfl⟩))
    (fun i => by rw [hcyc]; exact alg_of_mem_adjoin (Algebra.subset_adjoin ⟨_, rfl⟩))

/-- **Pellarin's fixed-point statement.** Distinct fixed points of `exp` are algebraically independent
under Schanuel's conjecture, with no linear-independence hypothesis. -/
theorem fixedPoints_algebraicIndependent (hS : SchanuelConjecture) {n : ℕ} (z : Fin n → ℂ)
    (hinj : Function.Injective z) (hfix : ∀ i, Complex.exp (z i) = z i) : AlgebraicIndependent ℚ z :=
  cycles_algebraicIndependent hS z hinj (Equiv.refl _) hfix


end Cycles

end Diaz.Consequences
