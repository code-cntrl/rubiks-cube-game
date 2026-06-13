import Game.Metadata

World "KleinFour"
Level 2
Title "Inverse Equals Self"

Introduction "
If `a * a = 1`, then `a` is its own inverse:

`V4.a⁻¹ = V4.a`

The argument:
- `a * a = 1` (axiom).
- `a * a⁻¹ = 1` (group axiom `mul_inv_cancel`).
- So `a * a = a * a⁻¹`.
- Cancel `a` on the left, or `a` on the right — same conclusion: `a = a⁻¹`.

We'll use right cancellation. The strategy is the same one you used
in `Order.uCubedIsInv`.

![Klein four — abstract](cube:)
"

Statement KleinFour.aInv : V4.a⁻¹ = V4.a := by
  Hint "`apply V4.mul_right_cancel (y := V4.a)`, then use `inv_mul_cancel` to collapse `a⁻¹ * a` and `a_sq` to collapse `a * a`."
  Hint (hidden := true) "Use `apply V4.mul_right_cancel (y := V4.a); rw [V4.inv_mul_cancel, V4.a_sq]`."
  apply V4.mul_right_cancel (y := V4.a)
  rw [V4.inv_mul_cancel, V4.a_sq]

NewTheorem V4.mul_right_cancel V4.inv_mul_cancel

Conclusion "
**Every element of V4 equals its own inverse.** In group-theoretic
terms: every element has order dividing 2. This is the structural
fingerprint of V4 — and it's why V4 ≠ ℤ/4ℤ even though both have
four elements.

You've now seen two genuinely different groups of order 4. There's
a deep theorem: these are the *only* two up to isomorphism. The
finite cyclic group of order 4 and the Klein four-group.
"
