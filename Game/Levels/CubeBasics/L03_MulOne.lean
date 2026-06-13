import Game.Metadata

World "CubeBasics"
Level 3
Title "The Right Identity"

Introduction "
The mirror axiom: appending the identity move at the end also changes
nothing.

`U * 1 = U`

The lemma is called `mul_one`.

![U·1 vs U — both land at the same single quarter turn](cube:lhs=U|rhs=U)
"

Statement CubeBasics.rightOne : U * (1 : Cube) = U := by
  Hint "Apply `mul_one` at `U`."
  Hint (hidden := true) "Use `exact mul_one U`."
  exact mul_one U

Conclusion "
`one_mul` and `mul_one` together say the identity is a two-sided
identity element.
"

NewTheorem mul_one
