import Game.Metadata

World "InverseProduct"
Level 3
Title "Three Moves Reversed"

Introduction "
Now three moves. To invert `U * R * F`, we apply `mul_inv_rev` twice:

`(U * R * F)⁻¹ = F⁻¹ * (U * R)⁻¹ = F⁻¹ * (R⁻¹ * U⁻¹)`

So the pattern stays: **reverse the order, invert each move**.

`((U * R) * F)⁻¹ = F⁻¹ * (R⁻¹ * U⁻¹)`

Chain the rewrites:

```
rw [mul_inv_rev, mul_inv_rev]
```

![U R F then its inverse F⁻¹ R⁻¹ U⁻¹](cube:U,R,F,F',R',U')
"

Statement InverseProduct.chainInvRev : ((U * R) * F)⁻¹ = F⁻¹ * (R⁻¹ * U⁻¹) := by
  rw [mul_inv_rev, mul_inv_rev]

Conclusion "
The same reversal pattern works for any number of moves. Inducted properly, it
holds for arbitrary sequences — the foundation of why commutator-based solving
algorithms compose so naturally.
"
