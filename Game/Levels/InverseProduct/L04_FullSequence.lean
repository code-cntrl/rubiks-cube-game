import Game.Metadata

World "InverseProduct"
Level 4
Title "Putting It Together"

Introduction "
A challenge that combines what you know.

Prove that `(U * R) * (F⁻¹ * R⁻¹) * (R * F * R⁻¹ * U⁻¹) = 1`.

This looks intimidating, but **most of the middle cancels**. Group the
terms wisely and use associativity + inverse cancellation.

A helper: `mul_inv_cancel_left` cancels `a * a⁻¹` in the middle of an
expression. `mul_assoc` regroups.

This is just a warm-up for the more interesting structures coming in
the next world. Don't try to be clever — use `group`, the Mathlib tactic
that closes any goal that's true purely from group axioms.

```
group
```

![U R F⁻¹ R⁻¹ R F R⁻¹ U⁻¹ — should be solved at the end](cube:U,R,F',R',R,F,R',U')
"

Statement InverseProduct.fullSequence :
    (U * R) * (F⁻¹ * R⁻¹) * (R * F * R⁻¹ * U⁻¹) = 1 := by
  group

Conclusion "
The `group` tactic does all the rewriting automatically. It's what you reach for
when the goal is true \"by group axioms\" but the manual chain would be tedious.
"

NewTactic group
