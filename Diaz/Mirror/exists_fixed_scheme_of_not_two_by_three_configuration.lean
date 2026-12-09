/-
Mirrored from Prove2Me: `DiazModulus.exists_fixed_scheme_of_not_two_by_three_configuration`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.exists_fixed_scheme_of_not_two_by_three_configuration__0f689b3d.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Mirror.sylvester_hankel_kernel
public import Diaz.Mirror.two_mul_finrank_le_finrank_inf_hankel_ker_add_of_isotropic
public import Diaz.Mirror.annihilator_sq_vanishes_on_mul_degreeLT_of_max_hankel_rank
public import Diaz.Mirror.mem_of_forall_dual_apply_eq_zero

@[expose] public section

namespace Diaz

open Polynomial

theorem exists_fixed_scheme_of_not_two_by_three_configuration_aux_finrank_degreeLT {k : Type*} [Field k] (n : ℕ) :
    Module.finrank k ↥(degreeLT k n) = n := by
  rw [(degreeLTEquiv k n).finrank_eq]; simp

instance exists_fixed_scheme_of_not_two_by_three_configuration_aux_fd {k : Type*} [Field k] (n : ℕ) :
    FiniteDimensional k ↥(degreeLT k n) :=
  LinearEquiv.finiteDimensional (degreeLTEquiv k n).symm

/-- The Hankel kernel as a submodule of `k[X]`: membership and dimension. -/
theorem exists_fixed_scheme_of_not_two_by_three_configuration_aux_ker {k : Type*} [Field k] (m : ℕ) (φ : k[X] →ₗ[k] k) :
    (∀ f : k[X], f ∈ (LinearMap.ker ((((LinearMap.mul k k[X]).compr₂ φ).domRestrict₁₂
        (degreeLT k (m + 1)) (degreeLT k (m + 1))))).map (degreeLT k (m + 1)).subtype ↔
      (f ∈ degreeLT k (m + 1) ∧ ∀ g ∈ degreeLT k (m + 1), φ (f * g) = 0)) ∧
    Module.finrank k ↥((LinearMap.ker ((((LinearMap.mul k k[X]).compr₂ φ).domRestrict₁₂
        (degreeLT k (m + 1)) (degreeLT k (m + 1))))).map (degreeLT k (m + 1)).subtype) =
      Module.finrank k ↥(LinearMap.ker ((((LinearMap.mul k k[X]).compr₂ φ).domRestrict₁₂
        (degreeLT k (m + 1)) (degreeLT k (m + 1))))) := by
  refine ⟨fun f => ?_, ?_⟩
  · simp only [Submodule.mem_map, LinearMap.mem_ker, Submodule.coe_subtype]
    constructor
    · rintro ⟨v, hv, rfl⟩
      refine ⟨v.2, fun g hg => ?_⟩
      have := LinearMap.congr_fun hv ⟨g, hg⟩
      simpa only [LinearMap.domRestrict₁₂_apply, LinearMap.compr₂_apply, LinearMap.mul_apply',
        LinearMap.zero_apply] using this
    · rintro ⟨hf, h⟩
      refine ⟨⟨f, hf⟩, ?_, rfl⟩
      ext g
      simpa only [LinearMap.domRestrict₁₂_apply, LinearMap.compr₂_apply, LinearMap.mul_apply',
        LinearMap.zero_apply] using h g g.2
  · exact (Submodule.equivMapOfInjective _ Subtype.val_injective _).finrank_eq.symm

/-- Steps 1–3: without a configuration, `F` has a fixed scheme `w` (output `Q(F, w, ρ)`). -/
theorem exists_fixed_scheme_of_not_two_by_three_configuration {k : Type*} [Field k] [Infinite k] (n m : ℕ) (hn : 6 ≤ n) (hm : m = 2 * n - 4)
    (F : Submodule k k[X]) (hF : F ≤ degreeLT k (m + 1)) (hdim : Module.finrank k F = n)
    (hsq : Module.finrank k ↥(F * F) ≤ 3 * n - 3)
    (hnc : ¬ ∃ (x : Fin 2 → k[X]) (y : Fin 3 → k[X]), LinearIndependent k x ∧ LinearIndependent k y ∧ ∀ i j, x i * y j ∈ F) :
    ∃ (w : k[X]) (ρ : ℕ), (w ≠ 0 ∧ (w).natDegree ≤ ρ ∧ ρ + 2 ≤ m ∧
      (∀ z ∈ degreeLT k (2 * m + 1 - ρ), w * z ∈ F * F) ∧
      ∃ ψ : k[X] →ₗ[k] k, (∀ f ∈ F * F, ψ f = 0) ∧
        ∀ f : k[X], (f ∈ degreeLT k (m + 1) ∧ ∀ g ∈ degreeLT k (m + 1), ψ (f * g) = 0) ↔
          ∃ z ∈ degreeLT k (m + 1 - ρ), f = w * z) := by
  classical
  -- a form in `(F²)^⊥` whose Hankel kernel has minimal dimension
  have hex : ∃ j, ∃ ψ : k[X] →ₗ[k] k, (∀ f ∈ F * F, ψ f = 0) ∧
      Module.finrank k ↥(LinearMap.ker ((((LinearMap.mul k k[X]).compr₂ ψ).domRestrict₁₂
        (degreeLT k (m + 1)) (degreeLT k (m + 1))))) = j :=
    ⟨_, 0, fun _ _ => rfl, rfl⟩
  obtain ⟨ψ₀, h₀, hj⟩ := Nat.find_spec hex
  have hmax : ∀ ψ : k[X] →ₗ[k] k, (∀ f ∈ F * F, ψ f = 0) →
      Module.finrank k ↥(LinearMap.ker ((((LinearMap.mul k k[X]).compr₂ (ψ₀)).domRestrict₁₂ (degreeLT k (m + 1)) (degreeLT k (m + 1))))) ≤ Module.finrank k ↥(LinearMap.ker ((((LinearMap.mul k k[X]).compr₂ (ψ)).domRestrict₁₂ (degreeLT k (m + 1)) (degreeLT k (m + 1))))) := by
    intro ψ hψ
    rw [hj]
    exact Nat.find_min' hex ⟨ψ, hψ, rfl⟩
  obtain ⟨hK₀, hd₀⟩ := exists_fixed_scheme_of_not_two_by_three_configuration_aux_ker m ψ₀
  set K₀ := (LinearMap.ker ((((LinearMap.mul k k[X]).compr₂ ψ₀).domRestrict₁₂
        (degreeLT k (m + 1)) (degreeLT k (m + 1))))).map (degreeLT k (m + 1)).subtype
  have hKV : K₀ ≤ degreeLT k (m + 1) := fun f hf => ((hK₀ f).1 hf).1
  have : FiniteDimensional k K₀ := Submodule.finiteDimensional_of_le hKV
  have hKle : Module.finrank k K₀ ≤ m + 1 := by
    rw [← exists_fixed_scheme_of_not_two_by_three_configuration_aux_finrank_degreeLT (k := k) (m + 1)]
    exact Submodule.finrank_mono hKV
  have hmeet := two_mul_finrank_le_finrank_inf_hankel_ker_add_of_isotropic m F K₀ hF ψ₀ h₀ hK₀
  have hinf : Module.finrank k ↥(F ⊓ K₀) ≤ Module.finrank k K₀ :=
    Submodule.finrank_mono inf_le_right
  have hK3 : 3 ≤ Module.finrank k K₀ := by omega
  have hne : K₀ ≠ ⊥ := by
    intro h; rw [h, finrank_bot] at hK3; omega
  set ρ := m + 1 - Module.finrank k K₀ with hρdef
  obtain ⟨w, hw, hdeg, hkw, -⟩ := sylvester_hankel_kernel ψ₀ m ρ K₀ hK₀ hne (by omega)
  have hk : ∀ f : k[X], (f ∈ degreeLT k (m + 1) ∧ ∀ g ∈ degreeLT k (m + 1), ψ₀ (f * g) = 0) ↔
      ∃ z ∈ degreeLT k (m + 1 - ρ), f = w * z := fun f => by rw [← hK₀, hkw]
  have hall := annihilator_sq_vanishes_on_mul_degreeLT_of_max_hankel_rank n m ρ hn hm (by omega) F hF hdim hnc ψ₀ h₀ hmax w hw hk
  refine ⟨w, ρ, hw, hdeg, by omega, ?_, ψ₀, h₀, hk⟩
  intro z hz
  exact mem_of_forall_dual_apply_eq_zero (F * F) (w * z) (fun ψ hψ => hall ψ hψ z hz)

end Diaz
