import Game.Metadata

open Cube

World "Tutorial"
Level 4
Title "Cancellation"

Introduction "
Here's a slightly longer proof. We want to show:

`U⁻¹ * (U * R) = R`

If you undo `U` after doing `U * R`, the `U⁻¹` and the `U` cancel, leaving
just `R`.

But there's a wrinkle: in the goal, `U⁻¹` is on the *left* and there's a
parenthesis between it and the `U`. To cancel them, we first need to
**re-associate**, moving the `U⁻¹` and `U` next to each other.

The new theorems for this level:

- `inv_mul_cancel a : a⁻¹ * a = 1` — the **left** inverse axiom (we used
  the right-inverse `mul_inv_cancel` in Level 2).
- `one_mul a : 1 * a = a` — multiplying by identity on the left does
  nothing.

A new trick with `rw`: writing `rw [← h]` rewrites *backwards*
(right-to-left instead of left-to-right). For `mul_assoc`,
`rw [mul_assoc]` rewrites `(a*b)*c` into `a*(b*c)`; `rw [← mul_assoc]`
does the opposite — it rewrites `a*(b*c)` into `(a*b)*c`, which is what
we need here.

The full proof:

```
rw [← mul_assoc, inv_mul_cancel, one_mul]
```

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.cancel : U⁻¹ * (U * R) = R := by
  rw [← mul_assoc, inv_mul_cancel, one_mul]

Conclusion "
Three rewrites in one line. `rw [a, b, c]` is shorthand for
`rw [a]; rw [b]; rw [c]`.
"

NewTheorem inv_mul_cancel one_mul
