import Game.Metadata

World "Tutorial"
Level 3
Title "Cancellation"

Introduction "
Here's a slightly longer proof. We want to show:

`U⁻¹ * (U * R) = R`

If you undo `U` after doing `U * R`, the `U⁻¹` and the `U` cancel, leaving
just `R`.

But there's a wrinkle: in the goal, `U⁻¹` is on the *left* and there's a
parenthesis between it and the `U`. To cancel them, we first need to
**re-associate**, moving the `U⁻¹` and `U` next to each other.

The new theorem for this level:

- `inv_mul_cancel a : a⁻¹ * a = 1` — the **left** inverse axiom (we used
  the right-inverse `mul_inv_cancel` in Level 1).

A new trick with `rw`: writing `rw [← h]` rewrites *backwards*
(right-to-left instead of left-to-right). For `mul_assoc`,
`rw [mul_assoc]` rewrites `(a*b)*c` into `a*(b*c)`; `rw [← mul_assoc]`
does the opposite — it rewrites `a*(b*c)` into `(a*b)*c`, which is what
we need here.

Two cubes below. The left cube plays the full LHS `U⁻¹ * U * R` — three
moves where the first two visibly cancel each other out. The right cube
plays just `R` — one move. Both land in the same final state, which is
the equality you're about to prove.

![U⁻¹ then U then R — the first two cancel, R remains](cube:lhs=U',U,R|rhs=R)
"

Statement Tutorial.cancel : U⁻¹ * (U * R) = R := by
  Hint "Three rewrites: re-associate (backwards), cancel `U⁻¹ * U`, drop the leading `1`."
  Hint (hidden := true) "Use `rw [← mul_assoc, inv_mul_cancel, one_mul]`."
  rw [← mul_assoc, inv_mul_cancel, one_mul]

Conclusion "
Three rewrites in one line. `rw [a, b, c]` is shorthand for
`rw [a]; rw [b]; rw [c]`.
"

NewTheorem inv_mul_cancel
