import Game.Metadata

World "Powers"
Level 2
Title "One More Turn"

Introduction "
Adding one more turn: `U^3 = U * U^2`.

The recursive definition gives: `U^(n+1) = U * U^n`. This is `pow_succ U n`.
Wait — Mathlib's exact form is `pow_succ : a^(n+1) = a^n * a`. The factor goes
on the **right** in Mathlib's convention. So:

`U^3 = U^2 * U`

Use `pow_succ`:

```
exact pow_succ U 2
```

![U^3 = U then U then U](cube:U,U,U)
"

Statement Powers.powSucc : U^3 = U^2 * U := by
  exact pow_succ U 2

Conclusion "
The recursive structure of powers is built into Lean's `Pow` instance for
groups. You get all the lemmas (`pow_zero`, `pow_one`, `pow_succ`, `pow_add`)
for free.
"

NewTheorem pow_succ
