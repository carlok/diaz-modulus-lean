/-
Mirrored from Prove2Me: `DiazModulus.two_by_three_configuration_of_le_subalgebra_mul`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.two_by_three_configuration_of_le_subalgebra_mul__e5e77aba.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Mirror.exists_pencil_finrank_ker_ge_of_le_subalgebra_mul
public import Diaz.Mirror.two_by_three_configuration_of_pencil_kernel

public section

namespace Diaz

open Polynomial

/-- Corollary T4 in degree `m = 2n − 4`: a configuration. Stated with `F ⊆ P_m` and
`F/f₀ mod w ⊆ B` (that is, `F ⊆ N`). -/
theorem two_by_three_configuration_of_le_subalgebra_mul {k : Type*} [Field k] (n : ℕ) (hn : 6 ≤ n) (w f₀ : k[X]) (hw : w ≠ 0)
    (hρ : w.natDegree ≤ 2 * n - 3) (hf₀ : IsCoprime f₀ w) (B : Subalgebra k (AdjoinRoot w))
    (p : ℕ) (hp : Module.finrank k (AdjoinRoot w) = Module.finrank k B + p) (hp2 : 2 ≤ p)
    (F : Submodule k k[X]) (hF : F ≤ degreeLT k (2 * n - 3)) (hdim : Module.finrank k F = n)
    (hFB : ∀ f ∈ F, ∃ b ∈ B, AdjoinRoot.mk w f = b * AdjoinRoot.mk w f₀) :
    ∃ (x : Fin 2 → k[X]) (y : Fin 3 → k[X]), LinearIndependent k x ∧ LinearIndependent k y ∧ ∀ i j, x i * y j ∈ F := by
  have hm : 2 * n - 4 + 1 = 2 * n - 3 := by omega
  let N : Submodule k k[X] := degreeLT k (2 * n - 4 + 1) ⊓
    (Submodule.map (LinearMap.mulRight k (AdjoinRoot.mk w f₀)) (Subalgebra.toSubmodule B)).comap
      (AdjoinRoot.mkₐ w).toLinearMap
  have hN : ∀ f : k[X], f ∈ N ↔ f ∈ degreeLT k (2 * n - 4 + 1) ∧
      ∃ b ∈ B, AdjoinRoot.mk w f = b * AdjoinRoot.mk w f₀ := by
    intro f
    simp only [N, Submodule.mem_inf, Submodule.mem_comap, Submodule.mem_map,
      Subalgebra.mem_toSubmodule, LinearMap.mulRight_apply]
    constructor
    · rintro ⟨h1, b, hb, he⟩; exact ⟨h1, b, hb, he.symm⟩
    · rintro ⟨h1, b, hb, he⟩; exact ⟨h1, b, hb, he.symm⟩
  have hFN : F ≤ N := by
    intro f hf
    rw [hN, hm]
    exact ⟨hF hf, hFB f hf⟩
  obtain ⟨a, b, hab, hK⟩ := exists_pencil_finrank_ker_ge_of_le_subalgebra_mul n (2 * n - 4) p w f₀ hw (by omega) hf₀ B hp hp2 N hN F hFN hdim
  exact two_by_three_configuration_of_pencil_kernel F a b hab (F.comap (LinearMap.mulLeft k a) ⊓ F.comap (LinearMap.mulLeft k b)) (by omega) (fun z hz => by
    rw [Submodule.mem_inf, Submodule.mem_comap, Submodule.mem_comap] at hz
    exact hz)

end Diaz
