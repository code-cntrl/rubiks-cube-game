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
the next world. Don't try to be clever — reach for the dedicated tactic
that closes any goal true purely from cube group axioms.

![the long sequence vs nothing — both end at solved](cube:lhs=U,R,F',R',R,F,R',U'|rhs=)
"

Statement InverseProduct.fullSequence :
    (U * R) * (F⁻¹ * R⁻¹) * (R * F * R⁻¹ * U⁻¹) = 1 := by
  Hint "Pure group-axiom collapse — let the dedicated tactic handle it."
  Hint (hidden := true) "Use `cube_group`."
  cube_group

Conclusion "
The `cube_group` tactic does all the rewriting automatically. It's what
you reach for when the goal is true \"by group axioms\" but the manual
chain would be tedious.
"

NewTactic cube_group
