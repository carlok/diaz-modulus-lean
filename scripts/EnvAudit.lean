/-
Environment audit of the compiled library.

Run it from the project root after `lake build`:

    lake env lean --run scripts/EnvAudit.lean [--json FILE] [--names FILE]... [--root MODULE]

It loads the compiled environment of `Diaz` (default root) at the private level, so that proof
bodies are visible, and checks it directly, without the axiom lists that each `.olean` records for
its own declarations (which is what `#print axioms`, and so `scripts/check_axioms.py`, reads for
imported theorems since Lean 4.35):

1. Every declaration of every module named `Diaz` or `Diaz.*` (auxiliary declarations included,
   `_proof_i`, `match_i`, private ones) is walked. It is a violation if the declaration
   * is an `axiom`;
   * mentions `sorryAx`, any axiom other than `propext`, `Classical.choice`, `Quot.sound`, or one of
     `Lean.ofReduceBool`, `Lean.ofReduceNat`, `Lean.trustCompiler`, `Lean.reduceBool`,
     `Lean.reduceNat` (the compiler trust behind `native_decide`) in its type or its value;
   * is `unsafe`, `partial` or `opaque`, or carries `@[implemented_by]` or `@[extern]`. (A
     `partial def f` is an `opaque f` plus the compiler's `f._unsafe_rec`; Lean also adds a
     `partial` `f._unsafe_rec` to compile an ordinary recursive `def f`. The kernel keeps safe
     declarations from mentioning it, so that auxiliary alone is counted, not reported.)
2. The dependency closure of those declarations (types and values, constructors of inductive
   types, down through Mathlib and core) is computed, and it is a violation if an axiom other than
   the three standard ones is reachable from it. This part is exact: it is reachability in the
   graph of constants, not a cached per-module summary.
3. For every name in the `--names` files (one per line, `#` comments allowed) it reports whether the
   name exists and the axioms it depends on, computed on the same graph. A missing name is reported,
   not a violation; `scripts/check_ledgers.py` decides what a missing name means.

The exit status is 0 when there is no violation, 1 when there is one, 2 when the audit could not
run (bad arguments, a detector that fails its self-test on a known declaration of core Lean).

What this does not do: re-check proofs with the kernel (that is `lake check`, in CI), or see a
declaration added with `debug.skipKernelTC` (it looks like any other in the `.olean`; the kernel
replay rejects it).
-/
module

public import Lean

public section

open Lean

namespace EnvAudit

/-- The axioms a clean proof may use. -/
def standardAxioms : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]

/-- Constants whose mention means an unfinished proof or trust in the compiler. The names are
written with single backticks: some of them no longer exist in recent toolchains. -/
def trustNames : Array Name :=
  #[`sorryAx, `Lean.ofReduceBool, `Lean.ofReduceNat, `Lean.trustCompiler, `Lean.reduceBool,
    `Lean.reduceNat]

structure Options where
  json : Option System.FilePath := none
  names : Array System.FilePath := #[]
  root : Name := `Diaz

def parseArgs : List String → Options → Except String Options
  | [], o => .ok o
  | "--" :: rest, o => parseArgs rest o
  | "--json" :: f :: rest, o => parseArgs rest { o with json := some f }
  | "--names" :: f :: rest, o => parseArgs rest { o with names := o.names.push f }
  | "--root" :: r :: rest, o => parseArgs rest { o with root := r.toName }
  | a :: _, _ => .error s!"unknown argument {a}"

/-- The constants a constant mentions, as `Lean.collectAxioms` follows them. -/
def deps : ConstantInfo → Array Name
  | .defnInfo v => v.type.getUsedConstants ++ v.value.getUsedConstants
  | .thmInfo v => v.type.getUsedConstants ++ v.value.getUsedConstants
  | .opaqueInfo v => v.type.getUsedConstants ++ v.value.getUsedConstants
  | .axiomInfo v => v.type.getUsedConstants
  | .quotInfo _ => #[]
  | .ctorInfo v => v.type.getUsedConstants
  | .recInfo v => v.type.getUsedConstants
  | .inductInfo v => v.type.getUsedConstants ++ v.ctors.toArray

def kindOf : ConstantInfo → String
  | .defnInfo _ => "def"
  | .thmInfo _ => "theorem"
  | .opaqueInfo _ => "opaque"
  | .axiomInfo _ => "axiom"
  | .quotInfo _ => "quot"
  | .ctorInfo _ => "constructor"
  | .recInfo _ => "recursor"
  | .inductInfo _ => "inductive"

def moduleOf (env : Environment) (n : Name) : Option Name := do
  let idx ← env.getModuleIdxFor? n
  env.header.moduleNames[idx.toNat]?

def isAxiom (env : Environment) (n : Name) : Bool :=
  match env.find? n with
  | some (.axiomInfo _) => true
  | _ => false

/-- The compiler's copy `f._unsafe_rec` of a recursive definition `f`. -/
def isUnsafeRecAux (n : Name) (ci : ConstantInfo) : Bool :=
  ci.isPartial && match n with
    | .str _ "_unsafe_rec" => true
    | _ => false

/-- What is wrong with one declaration of the audited modules, if anything. -/
def problems (env : Environment) (n : Name) (ci : ConstantInfo) : Array String := Id.run do
  let mut out := #[]
  if ci matches .axiomInfo _ then out := out.push "is an axiom"
  if ci.isUnsafe then out := out.push "is unsafe"
  if ci.isPartial && !isUnsafeRecAux n ci then out := out.push "is partial"
  if ci matches .opaqueInfo _ then out := out.push "is opaque"
  if let some impl := Compiler.getImplementedBy? env n then
    out := out.push s!"is implemented_by {impl}"
  if isExtern env n then out := out.push "is extern"
  let mut seen : NameSet := {}
  for d in deps ci do
    if seen.contains d then continue
    seen := seen.insert d
    if trustNames.contains d then
      out := out.push s!"uses {d}"
    else if isAxiom env d && !standardAxioms.contains d then
      out := out.push s!"uses the axiom {d}"
  return out

/-- Every node from which `start` is reachable, as a membership array over node ids. -/
def reachedFrom (pred : Array (Array Nat)) (start : Nat) : Array Bool := Id.run do
  let mut seen := Array.replicate pred.size false
  seen := seen.set! start true
  let mut stack := #[start]
  while !stack.isEmpty do
    let x := stack.back!
    stack := stack.pop
    for y in pred[x]! do
      unless seen[y]! do
        seen := seen.set! y true
        stack := stack.push y
  return seen

def readNames (path : System.FilePath) : IO (Array Name) := do
  let lines := (← IO.FS.readFile path).splitOn "\n"
  return lines.toArray.filterMap fun line =>
    let line := line.trimAscii.toString
    if line.isEmpty || line.startsWith "#" then none else some line.toName

/-- The detectors must recognise known declarations of core Lean before their silence counts. -/
def selfTest (env : Environment) : Array String := Id.run do
  let mut out := #[]
  unless isExtern env ``Nat.add do out := out.push "extern: Nat.add not recognised"
  unless (Compiler.getImplementedBy? env ``Array.foldlM).isSome do
    out := out.push "implemented_by: Array.foldlM not recognised"
  unless isAxiom env ``sorryAx do out := out.push "axiom: sorryAx not recognised"
  unless (env.find? ``Array.foldlMUnsafe).any (·.isUnsafe) do
    out := out.push "unsafe: Array.foldlMUnsafe not recognised"
  unless (deps <$> env.find? ``Classical.indefiniteDescription).any (·.contains ``Classical.choice) do
    out := out.push "dependencies: Classical.indefiniteDescription does not mention Classical.choice"
  return out

def run (args : List String) : IO UInt32 := do
  let opts ← match parseArgs args {} with
    | .ok o => pure o
    | .error e => IO.eprintln s!"EnvAudit: {e}"; return 2
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := opts.root }] {} (loadExts := false)
  let broken := selfTest env
  unless broken.isEmpty do
    for b in broken do IO.eprintln s!"EnvAudit: self-test failed: {b}"
    return 2
  let inRoot (m : Name) : Bool := opts.root.isPrefixOf m
  let auditedModules := env.header.moduleNames.filter inRoot
  -- 1. Every declaration of the audited modules.
  let decls : Array (Name × ConstantInfo) := env.constants.fold (init := #[]) fun acc n ci =>
    match moduleOf env n with
    | some m => if inRoot m then acc.push (n, ci) else acc
    | none => acc
  let decls := decls.qsort (fun a b => a.1.quickLt b.1)
  let mut violations : Array Json := #[]
  let mut kinds : Std.HashMap String Nat := {}
  let mut unsafeRecAux : Array Name := #[]
  for (n, ci) in decls do
    kinds := kinds.insert (kindOf ci) (kinds.getD (kindOf ci) 0 + 1)
    if isUnsafeRecAux n ci then unsafeRecAux := unsafeRecAux.push n
    for p in problems env n ci do
      violations := violations.push <| Json.mkObj
        [("declaration", toString n), ("module", toString ((moduleOf env n).getD .anonymous)),
         ("kind", kindOf ci), ("problem", p)]
  -- 2. The dependency closure, as a graph over integer ids.
  let mut requested : Array Name := #[]
  for f in opts.names do requested := requested ++ (← readNames f)
  let mut ids : Std.HashMap Name Nat := {}
  let mut names : Array Name := #[]
  for n in decls.map (·.1) ++ requested do
    unless ids.contains n do
      ids := ids.insert n names.size
      names := names.push n
  let mut succ : Array (Array Nat) := #[]
  let mut axiomIds : Array Nat := #[]
  let mut unresolved : Array Name := #[]
  let mut i := 0
  while i < names.size do
    let n := names[i]!
    let mut s : Array Nat := #[]
    match env.find? n with
    | none => unresolved := unresolved.push n
    | some ci =>
      if ci matches .axiomInfo _ then axiomIds := axiomIds.push i
      for d in deps ci do
        match ids[d]? with
        | some j => s := s.push j
        | none =>
          ids := ids.insert d names.size
          s := s.push names.size
          names := names.push d
    succ := succ.push s
    i := i + 1
  let mut pred : Array (Array Nat) := Array.replicate names.size #[]
  for x in [0:names.size] do
    for y in succ[x]! do
      pred := pred.modify y (·.push x)
  let axiomNames := axiomIds.map (names[·]!)
  let reach := axiomIds.map (reachedFrom pred ·)
  let nonstandard := axiomIds.filter (!standardAxioms.contains names[·]!)
  for a in nonstandard do
    let users := (pred[a]!.map (names[·]!)).qsort Name.quickLt
    violations := violations.push <| Json.mkObj
      [("declaration", toString names[a]!), ("module", toString ((moduleOf env names[a]!).getD .anonymous)),
       ("kind", "axiom"), ("problem", "non-standard axiom reachable from the audited modules"),
       ("used_directly_by", toJson ((users.extract 0 50).map toString))]
  -- Names that the closure mentions but the environment lacks: a broken environment.
  let requestedSet : NameSet := requested.foldl (·.insert ·) {}
  let brokenRefs := unresolved.filter (!requestedSet.contains ·)
  for n in brokenRefs do
    violations := violations.push <| Json.mkObj
      [("declaration", toString n), ("module", ""), ("kind", "unknown"),
       ("problem", "mentioned in the closure but not in the environment")]
  -- 3. The requested names.
  let mut report : Array (String × Json) := #[]
  for n in requested do
    match ids[n]?, env.find? n with
    | some j, some ci =>
      let axs := (Array.range axiomIds.size).filterMap fun k =>
        if reach[k]![j]! then some (toString axiomNames[k]!) else none
      report := report.push (toString n, Json.mkObj
        [("exists", true), ("kind", kindOf ci),
         ("module", toString ((moduleOf env n).getD .anonymous)),
         ("axioms", toJson (axs.qsort (· < ·)))])
    | _, _ => report := report.push (toString n, Json.mkObj [("exists", false)])
  let ok := violations.isEmpty
  let kindList := (kinds.toArray.qsort (fun a b => a.1 < b.1)).map fun (k, c) => (k, toJson c)
  let summary := Json.mkObj
    [("tool", "scripts/EnvAudit.lean"),
     ("lean_version", Lean.versionString), ("lean_githash", Lean.githash),
     ("root", toString opts.root),
     ("modules_audited", auditedModules.size),
     ("declarations_audited", decls.size),
     ("declarations_by_kind", Json.mkObj kindList.toList),
     ("compiler_unsafe_rec_auxiliaries", toJson (unsafeRecAux.map toString)),
     ("closure_size", names.size),
     ("axioms_in_closure", toJson ((axiomNames.map toString).qsort (· < ·))),
     ("standard_axioms", toJson (standardAxioms.map toString)),
     ("violations", Json.arr violations),
     ("names", Json.mkObj report.toList),
     ("ok", ok)]
  if let some path := opts.json then
    IO.FS.writeFile path (summary.pretty ++ "\n")
  for v in violations do
    IO.println s!"::error::EnvAudit: {v.compress}"
  let missingNames := report.filter fun (_, j) => j.getObjValD "exists" == false
  IO.println s!"EnvAudit: {auditedModules.size} modules, {decls.size} declarations of {opts.root}, \
    closure of {names.size} constants, axioms reachable: \
    {(axiomNames.map toString).qsort (· < ·)}; {violations.size} violations; \
    {requested.size} requested names, {missingNames.size} not found"
  return if ok then 0 else 1

end EnvAudit

def main (args : List String) : IO UInt32 := EnvAudit.run args
