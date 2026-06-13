import Game.Metadata

World "InverseProduct"
Level 2
Title "The Inverse-of-Product Theorem"

Introduction "
You proved `(U * R) * (R⁻¹ * U⁻¹) = 1` in the Tutorial. That fact has a name:
the **inverse of a product is the reversed product of inverses**.

`(U * R)⁻¹ = R⁻¹ * U⁻¹`

Read it carefully: the order **reverses**. To undo \"do U, then R\", you must
first undo R (R⁻¹), THEN undo U (U⁻¹). Like reversing the order of putting on
socks-then-shoes (take off shoes first, then socks).

Mathlib calls this `mul_inv_rev`.

![U R then its inverse R⁻¹ U⁻¹](cube:U,R,R',U')
"

Statement InverseProduct.mulInvRev : (U * R)⁻¹ = R⁻¹ * U⁻¹ := by
  exact mul_inv_rev U R

Conclusion "
The theorem holds for ANY two group elements. We instantiated it at `U` and `R`.
This is the algebraic core of every commutator-based solving algorithm.
"

NewTheorem mul_inv_rev
