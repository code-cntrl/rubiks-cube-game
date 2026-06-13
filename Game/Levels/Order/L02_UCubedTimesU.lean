import Game.Metadata

World "Order"
Level 2
Title "Unrolling the Recurrence"

Introduction "
Same fact, different phrasing. The recurrence `pow_succ` (from World 4)
says `a^(n+1) = a^n * a`. So `U^4 = U^3 * U`. Combine that with
`U^4 = 1` and you get:

`U^3 * U = 1`

The proof: rewrite backward with `pow_succ` to fold `U^3 * U` into
`U^4`, then apply `U_pow_four`.

This is how speedcubers think about it: \"I did `U^3` (which is the
same as `U⁻¹` on a real cube), then one more `U` to come home.\"

![U³ then U vs nothing — both end at solved](cube:lhs=U,U,U,U|rhs=)
"

Statement Order.uCubedTimesU : U^3 * U = 1 := by
  Hint "Use `← pow_succ` to fold `U^3 * U` into `U^(3+1) = U^4`, then `exact U_pow_four`."
  Hint (hidden := true) "Use `rw [← pow_succ]; exact U_pow_four`."
  rw [← pow_succ]
  exact U_pow_four

Conclusion "
A useful corollary: `U^3 = U⁻¹`. Multiply both sides of
`U^3 * U = 1` on the right by `U⁻¹`, and the right cancellation gives
`U^3 = U⁻¹`. In the real cube, this matches your intuition: three
clockwise quarter turns is the same physical move as one
counter-clockwise quarter turn.
"
