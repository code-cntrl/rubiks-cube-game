import Game.Metadata

World "Powers"
Level 3
Title "Adding the Exponents"

Introduction "
Composing repetitions: doing U n times then m more times is the same as doing
it n+m times.

`U^n * U^m = U^(n + m)`

This is `pow_add`. Note the argument order in Mathlib: `pow_add a m n : a^(m+n) = a^m * a^n`,
so we'll `rw [← pow_add]` to go from the right-hand side to the left, or use
`pow_add` directly with `exact`.

```
exact (pow_add U n m).symm
```

The `.symm` flips the equation around, since `pow_add` proves `U^(n+m) = U^n * U^m`
and we want the reverse direction.

![exponent addition — abstract; the cube stays solved as motivation](cube:)
"

Statement Powers.powAdd (n m : ℕ) : U^n * U^m = U^(n + m) := by
  exact (pow_add U n m).symm

Conclusion "
This is the homomorphism property: the map `n ↦ U^n` from ℕ to Cube preserves
addition. It's the seed of the homomorphism `ℤ → ⟨U⟩` you'd build in a more
advanced world.
"

NewTheorem pow_add
NewTactic symm
