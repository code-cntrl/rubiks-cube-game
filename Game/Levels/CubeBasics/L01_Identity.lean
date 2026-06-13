import Game.Metadata

World "CubeBasics"
Level 1
Title "Doing Nothing"

Introduction "
Welcome. Before any moves, the cube is in a special state called the
**identity**, written `1`. This level's goal is the most trivial fact
you can state about it: the identity equals itself.

In Lean, when a goal has the form `a = a`, the tactic **`rfl`** closes
it in one step. `rfl` is short for *reflexivity*.

![identity — no moves performed, cube stays solved](cube:)
"

Statement CubeBasics.identity : (1 : Cube) = 1 := by
  Hint "Reflexivity: `1 = 1` is true by definition."
  Hint (hidden := true) "Use `rfl`."
  rfl

Conclusion "
You did it. The identity element is well-defined; `rfl` knows.

Every subsequent level introduces one new tactic or theorem to build with.
"

NewTactic rfl
NewDefinition Face Cube U D L R F B
