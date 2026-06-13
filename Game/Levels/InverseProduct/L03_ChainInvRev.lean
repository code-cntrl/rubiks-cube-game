import Game.Metadata

World "InverseProduct"
Level 3
Title "Three Moves Reversed"

Introduction "
Now three moves. To invert `U * R * F`, we apply `mul_inv_rev` twice:

`(U * R * F)⁻¹ = F⁻¹ * (U * R)⁻¹ = F⁻¹ * (R⁻¹ * U⁻¹)`

So the pattern stays: **reverse the order, invert each move**.

`((U * R) * F)⁻¹ = F⁻¹ * (R⁻¹ * U⁻¹)`

![((U·R)·F)⁻¹ vs F⁻¹·R⁻¹·U⁻¹ — both undo a URF scramble](cube:lhs=F',R',U'|rhs=F',R',U')
"

Statement InverseProduct.chainInvRev : ((U * R) * F)⁻¹ = F⁻¹ * (R⁻¹ * U⁻¹) := by
  Hint "Apply `mul_inv_rev` twice — once on the outer pair, then again on the inner."
  Hint (hidden := true) "Use `rw [mul_inv_rev, mul_inv_rev]`."
  rw [mul_inv_rev, mul_inv_rev]

Conclusion "
The same reversal pattern works for any number of moves. Inducted properly, it
holds for arbitrary sequences — the foundation of why commutator-based solving
algorithms compose so naturally.
"
