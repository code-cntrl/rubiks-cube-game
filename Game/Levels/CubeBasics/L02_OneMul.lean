import Game.Metadata

World "CubeBasics"
Level 2
Title "The Left Identity"

Introduction "
Doing nothing then doing `U` is the same as just doing `U`. In symbols:

`1 * U = U`

This is the **left identity** axiom of any group, and our `Cube` algebra
exports it under the name `one_mul`.

To use a known theorem to close a goal, use the tactic **`exact`**:
`exact e` says \"the proof of the goal is exactly the term `e`.\"

![1·U vs U — both land at the same single quarter turn](cube:lhs=U|rhs=U)
"

Statement CubeBasics.leftOne : (1 : Cube) * U = U := by
  Hint "Apply `one_mul` at `U`."
  Hint (hidden := true) "Use `exact one_mul U`."
  exact one_mul U

Conclusion "
You used the first group axiom: prepending the identity move leaves the
sequence unchanged.
"

NewTactic exact
NewTheorem one_mul
