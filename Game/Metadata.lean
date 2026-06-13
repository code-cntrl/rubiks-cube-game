import GameServer

/-! Shared imports for all level files in The Rubik's Cube Group Game.

Each level file does `import Game.Metadata`, which transitively gives it
`GameServer` (the game DSL: `Statement`, `Hint`, `NewTactic`, ...) and the
cube algebra (once added in Task 7, this file will also import
`Game.Algebra.Cube`).

Per the GameSkeleton template's note: keep one file per world that
imports all its levels, in a deterministic order.
-/
