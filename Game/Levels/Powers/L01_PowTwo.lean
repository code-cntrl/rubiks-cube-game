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

Mathlib's `pow_two` is exactly this. Just `exact pow_two U`.

![U squared = U then U](cube:U,U)
"

Statement Powers.powTwo : U^2 = U * U := by
  exact pow_two U

Conclusion "
Powers count repetitions. `U^n` means \"do U, n times\".
"

NewTheorem pow_two
