import Game.Metadata

World "Powers"
Level 1
Title "Powers, Defined"

Introduction "
Doing the same move twice has a notation: `U^2 = U * U`.

In Mathlib's groups, `a^n` is recursively `a^0 = 1` and `a^(n+1) = a * a^n`.
So `U^2 = U * U^1 = U * (U * U^0) = U * (U * 1) = U * U`.

For this level, prove it directly:

`U^2 = U * U`

Mathlib's `pow_two` is exactly this statement, parametric over any group
element.

![U² vs U·U — both reach a 180° turn of Up](cube:lhs=U,U|rhs=U,U)
"

Statement Powers.powTwo : U^2 = U * U := by
  Hint "Apply `pow_two` to `U`."
  Hint (hidden := true) "Use `exact pow_two U`."
  exact pow_two U

Conclusion "
Powers count repetitions. `U^n` means \"do U, n times\".
"

NewTheorem pow_two
