import Game.Metadata

World "Tutorial"
Level 1
Title "Doing Nothing"

Introduction "
The cube has a special element called the **identity**: the cube state
where no moves have been performed. We write it as `1`.

This level's goal is the most trivial fact you can state about it: the
identity equals itself.

In Lean, when a goal has the form `a = a`, the tactic **`rfl`** closes it
in one step. `rfl` is short for *reflexivity*.

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)

Type `rfl` on the line below and hit Enter.
"

Statement Tutorial.identity : (1 : Cube) = 1 := by
  rfl

Conclusion "
You did it. The identity element is well-defined; `rfl` knows.

This is the only level whose proof is exactly one symbol. Every subsequent
level introduces one new tactic or one new theorem to build with.
"

NewTactic rfl
NewDefinition Face Cube U D L R F B
