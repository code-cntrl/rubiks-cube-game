import GameServer
import Game.Algebra.Cube

/-! Shared imports for all level files in The Rubik's Cube Group Game.

Each level file does `import Game.Metadata`, which gives it:
- `GameServer` (the game DSL: `Statement`, `Hint`, `NewTactic`, ...)
- `Game.Algebra.Cube` (the `Face` inductive, `Cube := FreeGroup Face`, and
  scoped notations `U`/`D`/`L`/`R`/`F`/`B`). Level files still need to
  explicitly `open Cube` to pull the scoped notations into scope.
-/
