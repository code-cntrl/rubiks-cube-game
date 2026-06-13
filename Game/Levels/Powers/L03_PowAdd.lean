import Game.Metadata

World "Powers"
Level 3
Title "Adding the Exponents"

Introduction "
Composing repetitions: doing U n times then m more times is the same as
doing it n+m times.

`U^n * U^m = U^(n + m)`

This is `pow_add`: in our cube algebra it has the exact shape of the
goal, so you can apply it directly without flipping sides.

![exponent addition — abstract; the cube stays solved as motivation](cube:)
"

Statement Powers.powAdd (n m : Nat) : U^n * U^m = U^(n + m) := by
  Hint "Apply `pow_add` to `U`, `n`, `m` in that order."
  Hint (hidden := true) "Use `exact pow_add U n m`."
  exact pow_add U n m

Conclusion "
This is the homomorphism property: the map `n ↦ U^n` from `Nat` to
`Cube` preserves addition. It's the seed of the homomorphism `ℤ → ⟨U⟩`
you'd build in a more advanced world.
"

NewTheorem pow_add
