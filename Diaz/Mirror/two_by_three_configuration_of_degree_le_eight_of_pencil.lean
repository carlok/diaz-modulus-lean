/-
Mirrored from Prove2Me: `DiazModulus.two_by_three_configuration_of_degree_le_eight_of_pencil`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.two_by_three_configuration_of_degree_le_eight_of_pencil__622f3b7d.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Mirror.finrank_ratio_mod_add_finrank_mul_mem_eq
public import Diaz.Mirror.two_by_three_configuration_of_pencil_kernel
public import Diaz.Mirror.finrank_adjoinRoot_eq_natDegree

public section

namespace Diaz

open Polynomial

theorem two_by_three_configuration_of_degree_le_eight_of_pencil_aux_finrank_degreeLT {k : Type*} [Field k] (n : ℕ) :
    Module.finrank k (degreeLT k n) = n := by
  rw [(degreeLTEquiv k n).finrank_eq]; simp

theorem two_by_three_configuration_of_degree_le_eight_of_pencil_aux_mk_mod {k : Type*} [Field k] (w : k[X]) (h : k[X]) :
    AdjoinRoot.mk w (h % w) = AdjoinRoot.mk w h := by
  rw [AdjoinRoot.mk_eq_mk]
  exact ⟨-(h / w), by have := EuclideanDomain.mod_add_div h w; linear_combination this⟩

theorem two_by_three_configuration_of_degree_le_eight_of_pencil_aux_mem {k : Type*} [Field k] (q : k[X]) (d : ℕ) (h : q.natDegree < d) :
    q ∈ degreeLT k d := by
  rw [mem_degreeLT]
  by_cases hq : q = 0
  · simp [hq]
  rw [degree_eq_natDegree hq]; exact_mod_cast h

theorem two_by_three_configuration_of_degree_le_eight_of_pencil_aux_natDegree {k : Type*} [Field k] (q : k[X]) (d : ℕ)
    (h : q ∈ degreeLT k (d + 1)) : q.natDegree ≤ d := by
  rw [mem_degreeLT] at h
  by_cases hq : q = 0
  · simp [hq]
  rw [degree_eq_natDegree hq] at h
  have : q.natDegree < d + 1 := by exact_mod_cast h
  omega

/-- Preimage count: `{f ∈ P_{d−1} : f̄ u ∈ T}` has dimension `d − deg w + dim T` when `deg w ≤ d`
and `u` is a unit. -/
theorem two_by_three_configuration_of_degree_le_eight_of_pencil_aux_preimage {k : Type*} [Field k] (w : k[X]) (hw : w ≠ 0) (d : ℕ)
    (hd : w.natDegree ≤ d) (u v : AdjoinRoot w) (huv : v * u = 1) (T : Submodule k (AdjoinRoot w)) :
    ∃ C : Submodule k k[X], (∀ f, f ∈ C ↔ f ∈ degreeLT k d ∧ AdjoinRoot.mk w f * u ∈ T) ∧
      Module.finrank k C + w.natDegree = d + Module.finrank k T := by
  haveI : FiniteDimensional k (AdjoinRoot w) := (AdjoinRoot.powerBasis hw).finite
  haveI : FiniteDimensional k (degreeLT k d) :=
    LinearEquiv.finiteDimensional (degreeLTEquiv k d).symm
  have hA := finrank_adjoinRoot_eq_natDegree w hw
  set V := degreeLT k d
  let φ : k[X] →ₗ[k] AdjoinRoot w :=
    (LinearMap.mulRight k u).comp (AdjoinRoot.mkₐ w).toLinearMap
  have hφ : ∀ f, φ f = AdjoinRoot.mk w f * u := fun f => rfl
  let C := V ⊓ T.comap φ
  have hC : ∀ f, f ∈ C ↔ f ∈ V ∧ AdjoinRoot.mk w f * u ∈ T := by
    intro f; simp only [C, Submodule.mem_inf, Submodule.mem_comap, hφ]
  refine ⟨C, hC, ?_⟩
  let π := φ.comp V.subtype
  have hπsurj : Function.Surjective π := by
    intro x
    obtain ⟨h, hh⟩ := AdjoinRoot.mk_surjective (x * v)
    have hmem : h % w ∈ V := by
      rw [mem_degreeLT]
      calc (h % w).degree < w.degree := degree_mod_lt h hw
        _ = w.natDegree := degree_eq_natDegree hw
        _ ≤ ↑d := by exact_mod_cast hd
    refine ⟨⟨h % w, hmem⟩, ?_⟩
    change AdjoinRoot.mk w (h % w) * u = _
    rw [two_by_three_configuration_of_degree_le_eight_of_pencil_aux_mk_mod, hh, mul_assoc, huv, mul_one]
  let ψ := T.mkQ.comp π
  have hψsurj : Function.Surjective ψ := (Submodule.mkQ_surjective T).comp hπsurj
  have hrk := LinearMap.finrank_range_add_finrank_ker ψ
  rw [LinearMap.range_eq_top.2 hψsurj, finrank_top, two_by_three_configuration_of_degree_le_eight_of_pencil_aux_finrank_degreeLT] at hrk
  have hq := Submodule.finrank_quotient_add_finrank T
  have hCle : C ≤ V := fun f hf => ((hC f).1 hf).1
  have hker : C.comap V.subtype = LinearMap.ker ψ := by
    ext f
    simp only [Submodule.mem_comap, Submodule.coe_subtype, LinearMap.mem_ker, ψ,
      LinearMap.coe_comp, Function.comp_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    rw [hC]
    exact ⟨fun h => h.2, fun h => ⟨f.2, h⟩⟩
  have := (Submodule.comapSubtypeEquivOfLe hCle).finrank_eq
  rw [← this, hker]
  omega

/-- Step 7 (back in `P_8`): `F` is the full preimage of `S`, so `π₀Z, gZ ⊆ F` with `dim Z ≥ 3`. -/
theorem two_by_three_configuration_of_degree_le_eight_of_pencil {k : Type*} [Field k] (F : Submodule k k[X]) (hF : F ≤ degreeLT k 9)
    (hdim : Module.finrank k F = 6) (w f₀ : k[X]) (hw : w.natDegree = 6) (hf₀ : IsCoprime f₀ w)
    (hwF : ∀ z ∈ degreeLT k 3, w * z ∈ F)
    (S : Submodule k (AdjoinRoot w)) (hS : ∀ s : AdjoinRoot w, s ∈ S ↔ ∃ f ∈ F, AdjoinRoot.mk w f = s * AdjoinRoot.mk w f₀)
    (π₀ g : k[X]) (hπ₀ : π₀.natDegree ≤ 2) (hg : g.natDegree ≤ 2)
    (hind : LinearIndependent k ![π₀, g])
    (hker : 2 ≤ Module.finrank k ↥(S.comap (LinearMap.mulLeft k (AdjoinRoot.mk w π₀)) ⊓ S.comap (LinearMap.mulLeft k (AdjoinRoot.mk w g)))) :
    ∃ (x : Fin 2 → k[X]) (y : Fin 3 → k[X]), LinearIndependent k x ∧ LinearIndependent k y ∧ ∀ i j, x i * y j ∈ F := by
  have hw0 : w ≠ 0 := by intro h; rw [h] at hw; simp at hw
  -- dim S = 3
  have hSd := finrank_ratio_mod_add_finrank_mul_mem_eq 8 6 F hF w f₀ hw0 hw hf₀ S hS (degreeLT k 3) (fun z => by
    constructor
    · intro hz; exact ⟨hz, hwF z hz⟩
    · intro hz; exact hz.1)
  rw [two_by_three_configuration_of_degree_le_eight_of_pencil_aux_finrank_degreeLT] at hSd
  -- the inverse of f₀
  obtain ⟨a, c, hac⟩ := hf₀
  set u := AdjoinRoot.mk w a
  have hu : AdjoinRoot.mk w f₀ * u = 1 := by
    have := congrArg (AdjoinRoot.mk w) hac
    rw [map_add, map_mul, map_mul, AdjoinRoot.mk_self, mul_zero, add_zero, map_one] at this
    rw [mul_comm]; exact this
  -- F is the full preimage of S
  obtain ⟨C, hC, hCd⟩ := two_by_three_configuration_of_degree_le_eight_of_pencil_aux_preimage w hw0 9 (by omega) u _ hu S
  have hFC : F ≤ C := by
    intro f hf
    rw [hC]
    refine ⟨hF hf, (hS _).2 ⟨f, hf, ?_⟩⟩
    rw [mul_assoc, mul_comm u, hu, mul_one]
  haveI : FiniteDimensional k (degreeLT k 9) :=
    LinearEquiv.finiteDimensional (degreeLTEquiv k 9).symm
  haveI : FiniteDimensional k C :=
    Submodule.finiteDimensional_of_le (fun f hf => ((hC f).1 hf).1)
  have hFeq : F = C := Submodule.eq_of_le_of_finrank_eq hFC (by omega)
  -- the space Z
  set Z' := S.comap (LinearMap.mulLeft k (AdjoinRoot.mk w π₀)) ⊓
    S.comap (LinearMap.mulLeft k (AdjoinRoot.mk w g))
  obtain ⟨Z, hZ, hZd⟩ := two_by_three_configuration_of_degree_le_eight_of_pencil_aux_preimage w hw0 7 (by omega) u _ hu Z'
  refine two_by_three_configuration_of_pencil_kernel F π₀ g hind Z (by omega) (fun z hz => ?_)
  rw [hZ] at hz
  obtain ⟨hz7, hzS⟩ := hz
  rw [Submodule.mem_inf, Submodule.mem_comap, Submodule.mem_comap] at hzS
  have hzd := two_by_three_configuration_of_degree_le_eight_of_pencil_aux_natDegree z 6 hz7
  rw [hFeq, hC, hC]
  refine ⟨⟨two_by_three_configuration_of_degree_le_eight_of_pencil_aux_mem _ _ ?_, ?_⟩, ⟨two_by_three_configuration_of_degree_le_eight_of_pencil_aux_mem _ _ ?_, ?_⟩⟩
  · exact lt_of_le_of_lt natDegree_mul_le (by omega)
  · rw [map_mul, mul_assoc]; exact hzS.1
  · exact lt_of_le_of_lt natDegree_mul_le (by omega)
  · rw [map_mul, mul_assoc]; exact hzS.2

end Diaz
