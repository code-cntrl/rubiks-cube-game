import Game.Metadata

World "Order"
Level 3
Title "One Extra Turn"

Introduction "
You came home after 4 turns. What about 5?

`U^5 = U`

Five turns is four turns (back to start) plus one more — so you end up
exactly where you'd be after a single `U`. This is your first taste of
**modular arithmetic**: `5 mod 4 = 1`, so `U^5` behaves like `U^1`.

We need a small new lemma to clean up the `U^1`. **`pow_one`** says
`a^1 = a` for any group element. It's not an axiom — it follows from
`pow_succ` and `pow_zero` — but we've packaged it as a theorem you can
invoke.

Strategy:
1. Reshape `5` as `4 + 1` (the modular split).
2. Backward-rewrite with `pow_add` to get `U^4 * U^1`.
3. Apply `U_pow_four` to collapse the `U^4` to `1`.
4. Use `one_mul` to drop the leading `1`.
5. Use `pow_one` to finish: `U^1 = U`.

![U^5 vs U — both reach the same state](cube:lhs=U,U,U,U,U|rhs=U)
"

Statement Order.uPowFive : U^5 = U := by
  Hint "Begin with `show U^(4+1) = U` to expose the modular split, then chain rewrites."
  Hint (hidden := true) "Use `show U^(4+1) = U; rw [← pow_add, U_pow_four, one_mul, pow_one]`."
  show U^(4+1) = U
  rw [← pow_add, U_pow_four, one_mul, pow_one]

NewTheorem pow_one

Conclusion "
**`5 ≡ 1 mod 4`.** When the exponent goes past 4, only the *remainder*
matters. This is the cube speaking modular arithmetic — the same rule
clock hands obey when they wrap past 12.

In the next level you'll see the most surprising consequence: doing
three quarter turns one way equals one quarter turn the *other* way.
"
