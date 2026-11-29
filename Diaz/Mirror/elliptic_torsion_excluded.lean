/-
Mirrored from Prove2Me: `Diaz.elliptic_torsion_excluded`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/Diaz.elliptic_torsion_excluded__38034568.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib
public import Diaz.Closure
public import Diaz.Instantiation
public import Diaz.Mirror.elliptic_axis_alignment

public section

namespace Diaz

open ComplexConjugate
open Diaz

namespace S7W1_elliptic_torsion_excluded

theorem alg_conj {x : ℂ} (h : IsAlgebraic ℚ x) : IsAlgebraic ℚ (conj x) :=
  h.algHom ((starRingEnd ℂ).toRatAlgHom)

end S7W1_elliptic_torsion_excluded

open S7W1_elliptic_torsion_excluded in
theorem elliptic_torsion_excluded {ω lam α : ℂ} (hω : ¬ IsAlgebraic ℚ ω)
    (hlam : IsAlgebraic ℚ lam) (hcω : conj ω = lam * ω)
    (hα : IsAlgebraic ℚ α) (hα0 : α ≠ 0) :
    ¬ IsAlgebraic ℚ ((α * ω) * conj (α * ω)) := by
  intro hcon
  have hu : ¬ IsAlgebraic ℚ (α * ω) := by
    intro h
    apply hω
    have : ω = (α * ω) / α := by field_simp
    rw [this]
    exact mem_algebraicClosure_iff.mp
      (div_mem (mem_algebraicClosure_iff.mpr h) (mem_algebraicClosure_iff.mpr hα))
  have hcu : conj (α * ω) = (conj α * lam / α) * (α * ω) := by
    rw [map_mul, hcω]; field_simp
  refine (Diaz.elliptic_axis_alignment hu hcon).2 (conj α * lam / α) ?_ hcu
  exact mem_algebraicClosure_iff.mp
    (div_mem (mul_mem (mem_algebraicClosure_iff.mpr (alg_conj hα))
      (mem_algebraicClosure_iff.mpr hlam)) (mem_algebraicClosure_iff.mpr hα))

end Diaz
