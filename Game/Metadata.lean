import GameServer
import Game.Algebra.Cube
import Game.Doc.Tactics
import Game.Doc.Theorems

/-! Shared imports for all level files in The Rubik's Cube Group Game.

Each level file does `import Game.Metadata`, which gives it:
- `GameServer` (the game DSL: `Statement`, `Hint`, `NewTactic`, ...)
- `Game.Algebra.Cube` (the `Face` inductive, `Cube := FreeGroup Face`, and
  scoped notations `U`/`D`/`L`/`R`/`F`/`B`).
- All `TacticDoc` and `TheoremDoc` declarations the framework needs to
  resolve `NewTactic` / `NewTheorem` directives in level files.

Level files still need to explicitly `open Cube` after the import to pull
the scoped face notations into scope.
-/
