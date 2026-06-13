import Game.Metadata

World "Order"
Level 4
Title "Three Forward = One Back"

Introduction "
The intuition every cuber has, now provable:

`U^3 = U⁻¹`

Three clockwise quarter turns of the Up face equal one
counter-clockwise quarter turn. (You've felt this every time you've
done `U U U` instead of `U⁻¹` because your fingers were already moving.)

The proof uses **cancellation**. The strategy: if we can show
`U^3 * U = U⁻¹ * U`, then we can cancel the trailing `U` from both
sides and conclude `U^3 = U⁻¹`. That cancellation move has a name:
**`mul_right_cancel`**. Given a proof of `x * y = z * y`, it produces
the proof of `x = z`.

Strategy:
1. `apply mul_right_cancel (y := U)` — reduces the goal to
   `U^3 * U = U⁻¹ * U`.
2. Backward `pow_succ` rewrites `U^3 * U` into `U^4`.
3. `U_pow_four` collapses `U^4` to `1`.
4. `inv_mul_cancel` collapses `U⁻¹ * U` to `1`, closing the goal.

![U³ vs U⁻¹ — both rotate the Up face 90° counter-clockwise](cube:lhs=U,U,U|rhs=U')
"

Statement Order.uCubedIsInv : U^3 = U⁻¹ := by
  Hint "First `apply mul_right_cancel (y := U)`. Then the goal becomes a Nat-arithmetic fact about U^4 and the inverse axiom."
  Hint (hidden := true) "Use `apply mul_right_cancel (y := U); rw [← pow_succ, U_pow_four, inv_mul_cancel]`."
  apply mul_right_cancel (y := U)
  rw [← pow_succ, U_pow_four, inv_mul_cancel]

NewTactic apply
NewTheorem mul_right_cancel

Conclusion "
**A deep little fact.** In every finite cyclic group of order n, the
inverse of any element equals that element raised to the power n-1.
Here n=4 and `U⁻¹ = U^3`. In a cyclic group of order 7, `g⁻¹ = g^6`.
The cube doesn't actually compute inverses — it computes 'three more
turns'. Same destination, sometimes faster path.

Speedcubers exploit this constantly: when they want `U⁻¹` but their
right hand is positioned for `U`, they'll often just chain three U
turns. Identical physical result.
"
