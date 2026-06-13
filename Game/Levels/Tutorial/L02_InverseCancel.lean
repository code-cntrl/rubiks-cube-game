import Game.Metadata

World "Tutorial"
Level 1
Title "Undoing a Move"

Introduction "
Now consider the move `U` — a clockwise quarter turn of the Up face. Its
inverse is `U⁻¹` (type `U\\inv` to enter it), the counter-clockwise quarter
turn that undoes it.

Performing a move and then undoing it should return the cube to identity:

`U * U⁻¹ = 1`

This is one of the **group axioms** that every group satisfies. Our
cube algebra exports it under the name `mul_inv_cancel`.

![U·U⁻¹ vs nothing — both end at solved](cube:lhs=U,U'|rhs=)
"

Statement Tutorial.inverseCancel : U * U⁻¹ = 1 := by
  Hint "Apply `mul_inv_cancel` to the specific element `U`."
  Hint (hidden := true) "Use `exact mul_inv_cancel U`."
  exact mul_inv_cancel U

Conclusion "
Every group element times its right-inverse equals identity. You just
applied the axiom to a specific element (`U`). The same argument works
for `R`, `F`, `L`, `D`, `B`, or any sequence of moves.
"

NewTheorem mul_inv_cancel
