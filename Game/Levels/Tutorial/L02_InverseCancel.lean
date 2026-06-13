import Game.Metadata

open Cube

World "Tutorial"
Level 2
Title "Undoing a Move"

Introduction "
Now consider the move `U` — a clockwise quarter turn of the Up face. Its
inverse is `U⁻¹` (type `U\\inv` to enter it), the counter-clockwise quarter
turn that undoes it.

Performing a move and then undoing it should return the cube to identity:

`U * U⁻¹ = 1`

This is one of the **group axioms** that every group satisfies. Mathlib
already proves it as a theorem called `mul_inv_cancel`. To use a known
theorem to close a goal, use the tactic **`exact`**:

```
exact mul_inv_cancel U
```

`exact e` says \"the proof of the goal is exactly the term `e`.\"

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.inverseCancel : U * U⁻¹ = 1 := by
  exact mul_inv_cancel U

Conclusion "
Every group element times its right-inverse equals identity. You just
applied the group axiom to a specific element (`U`). The same argument
works for `R`, `F`, `L`, `D`, `B`, or any sequence of moves.
"

NewTactic exact
NewTheorem mul_inv_cancel
