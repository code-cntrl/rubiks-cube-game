import Game.Metadata

World "SquareRotations"
Level 3
Title "Three Forward Equals One Back"

Introduction "
The closing analogue:

`Square.rot ^ 3 = Square.rot⁻¹`

Three 90° rotations clockwise equal one 90° rotation
counter-clockwise — same destination, different journey.

You've proved this twice already, once for `U` and once for `Mod4.gen`.
Now for `Square.rot`. *Same proof.* `apply mul_right_cancel (y := rot)`,
backward `pow_succ`, the cyclic relation, `inv_mul_cancel`.

![third proof, same shape — abstract](cube:)
"

Statement SquareRotations.rotCubedIsInv :
    Square.rot ^ (3 : Nat) = (Square.rot)⁻¹ := by
  Hint "Identical shape to your other two proofs. `Square.` prefixes everywhere."
  Hint (hidden := true) "Use `apply Square.mul_right_cancel (y := Square.rot); rw [← Square.pow_succ, Square.rot_pow_four, Square.inv_mul_cancel]`."
  apply Square.mul_right_cancel (y := Square.rot)
  rw [← Square.pow_succ, Square.rot_pow_four, Square.inv_mul_cancel]

NewTheorem Square.pow_succ Square.inv_mul_cancel Square.mul_right_cancel

Conclusion "
**Three groups, three proofs, three identical sequences of tactics.**

You have just experienced — viscerally — what mathematicians mean
when they say two groups are *the same*. Up to renaming, your proof
of `rot^3 = rot⁻¹` is also a proof of `Mod4.gen^3 = Mod4.gen⁻¹` is
also a proof of `U^3 = U⁻¹`. The abstract framework collapses three
miles of redundancy.

When Mathlib proves a theorem about `Group`, every concrete group
inherits it instantly. That's why mathematicians chase generality:
not for elegance, but for *automation*.
"
