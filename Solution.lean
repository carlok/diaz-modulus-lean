/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import Diaz

/-!
# The library, as the answer to `Challenge.lean`

Every theorem pinned in `Challenge.lean` is a theorem of the library with the same name, so this
module only imports the library. `lake comparator` (configuration `comparator.json`) checks that
each one has the pinned statement, that every definition the statements mention is the pinned
one, that the proofs use `propext`, `Classical.choice` and `Quot.sound` only, and that the kernel
accepts them.
-/
