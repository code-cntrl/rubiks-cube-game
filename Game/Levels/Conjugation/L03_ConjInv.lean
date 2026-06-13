import Game.Metadata

World "Conjugation"
Level 3
Title "Conjugation Respects Inverse"

Introduction "
You set up with `g`, ran algorithm `a`, undid the setup. You got the
conjugated algorithm `g * a * g⁻¹`. Now suppose you want to **undo**
the whole conjugated thing — what's its inverse?

Spoiler: it's the conjugate of the inverse:

`(g * a * g⁻¹)⁻¹ = g * a⁻¹ * g⁻¹`

The setup and undo stay the same; only the inner algorithm flips.
That's intuitively right — to undo \"setup, twist, undo-setup\", you
re-do the setup, twist backward, undo-setup again.

Pure group axioms. The tactic from World 2 collapses both sides.

![(R·U·R⁻¹)⁻¹ vs R·U⁻¹·R⁻¹ — both reach the same state](cube:lhs=R,U',R'|rhs=R,U',R')
"

Statement Conjugation.conjInv (g a : Cube) :
    (g * a * g⁻¹)⁻¹ = g * a⁻¹ * g⁻¹ := by
  Hint "Inverse-of-product reverses order and inverts each factor; `inv_inv` cleans up the `(g⁻¹)⁻¹`. `cube_group` does it all."
  Hint (hidden := true) "Use `cube_group`."
  cube_group

Conclusion "
Conjugation respects the inverse operation. Combined with the previous
level (conjugation respects multiplication), this means **conjugation
is a group automorphism** — it shuffles the group around but preserves
its structure perfectly.
"
