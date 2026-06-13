import GameServer
import Game.Algebra.Cube
import Game.Doc.Tactics
import Game.Doc.Theorems

/-! Shared imports for all level files in The Rubik's Cube Group Game.

Each level file does `import Game.Metadata`, which gives it:
- `GameServer` (the game DSL: `Statement`, `Hint`, `NewTactic`, ...)
- `Game.Algebra.Cube` (the `Cube` type, the six face generators
  `U`/`D`/`L`/`R`/`F`/`B`, the group axioms, and the `cube_group`
  tactic).
- All `TacticDoc` and `TheoremDoc` declarations the framework needs to
  resolve `NewTactic` / `NewTheorem` directives in level files.

**No `import Mathlib.*` anywhere.** The whole closure is Lean core +
`Std` + `GameServer`, which loads in ~3-5 s instead of the ~30-60 s
Mathlib startup penalty.
-/

open Cube
