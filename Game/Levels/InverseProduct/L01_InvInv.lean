import Game.Metadata

World "InverseProduct"
Level 1
Title "Undoing the Undo"

Introduction "
The inverse of `U` is `U⁻¹`. So what's the inverse of `U⁻¹`?

It's `U` itself. Undoing an undo brings you back.

`(U⁻¹)⁻¹ = U`

Mathlib calls this `inv_inv`.

![(U⁻¹)⁻¹ vs U — both are a single clockwise quarter turn](cube:lhs=U|rhs=U)
"

Statement InverseProduct.invInv : (U⁻¹)⁻¹ = U := by
  Hint "Apply `inv_inv` to `U`."
  Hint (hidden := true) "Use `exact inv_inv U`."
  exact inv_inv U

Conclusion "
The double-inverse cancels. This holds in every group, not just the cube.
"

NewTheorem inv_inv
