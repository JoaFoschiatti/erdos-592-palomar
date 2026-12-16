import Lake
open Lake DSL System

package Ordinal592 where
  version := v!"0.1.0"
  moreLeanArgs := #["-s196608", "-j1"]

require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "v4.37.0"

input_dir generatorInputs where
  path := "generator"
  text := true

/-- Regenerate the candidate tables from compact inputs. Lean verifies the proof
terms made from these tables. The digest list only guards against build drift. -/
target certificates pkg : FilePath := do
  let inputs ← generatorInputs.fetch
  let out := pkg.buildDir / "certificates"
  buildFileAfterDep (out / "ready") inputs fun _ => do
    proc { cmd := "python3", args := #["-B", (pkg.dir / "generator/build.py").toString, out.toString] }

lean_lib Ordinal592 where
  globs := #[.submodules `Ordinal592]

lean_lib Tables where
  globs := #[.submodules `Tables]
  needs := #[certificates]

@[default_target]
lean_lib Challenge

@[default_target]
lean_lib Solution
