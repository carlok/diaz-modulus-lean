/-
Mirrored from Prove2Me: `DiazModulus.finrank_adjoinRoot_eq_natDegree`.

Ported mechanically from the accepted submission archived as
`archive/prove2me/DiazModulus.finrank_adjoinRoot_eq_natDegree__0dd00341.lean.txt`. Statement and proof are the platform's; only
imports, namespaces and the theorem's name were rewritten.
-/
module

public import Mathlib

public section

namespace Diaz

open Polynomial

/-- `dim k[X]/(w) = deg w` (via `AdjoinRoot.powerBasis`). -/
theorem finrank_adjoinRoot_eq_natDegree {k : Type*} [Field k] (w : k[X]) (hw : w ≠ 0) :
    Module.finrank k (AdjoinRoot w) = w.natDegree := by
  rw [(AdjoinRoot.powerBasis hw).finrank, AdjoinRoot.powerBasis_dim]

end Diaz
