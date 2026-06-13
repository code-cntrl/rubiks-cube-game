import Game.Metadata

World "Homomorphisms"
Level 3
Title "Homomorphisms Preserve Identity"

Introduction "
A homomorphism `f : G → H` was only *defined* to preserve
multiplication. Does it automatically preserve the identity element?

`f 1 = 1`

Yes. And the proof is a small algebraic gem.

Strategy:
1. By `IsHom f`, `f (1 * 1) = f 1 * f 1`.
2. The left side simplifies: `1 * 1 = 1`, so it's `f 1`.
3. We now have `f 1 = f 1 * f 1`.
4. **Cancel `f 1` from both sides** (using `mul_right_cancel`):
   the right-hand side is `f 1 * f 1`; the left-hand side, after a
   small reshape, is `1 * f 1`. Cancellation gives `1 = f 1`.

The Lean version of this proof: `apply MyGroup.mul_right_cancel (y := f 1)`
to turn the goal `f 1 = 1` into `f 1 * f 1 = 1 * f 1`, then unfold
`f 1 * f 1` via `← h 1 1` and clean up with two `MyGroup.one_mul`s.

![an abstract structural derivation](cube:)
"

Statement Homomorphisms.homOne {G H : Type}
    [Mul G] [One G] [Inv G] [MyGroup G]
    [Mul H] [One H] [Inv H] [MyGroup H]
    (f : G → H) (h : IsHom f) : f 1 = 1 := by
  Hint "`apply MyGroup.mul_right_cancel (y := f 1)`. The goal becomes `f 1 * f 1 = 1 * f 1`."
  Hint (hidden := true) "Use `apply MyGroup.mul_right_cancel (y := f 1); rw [← h 1 1, MyGroup.one_mul, MyGroup.one_mul]`."
  apply MyGroup.mul_right_cancel (y := f 1)
  rw [← h 1 1, MyGroup.one_mul, MyGroup.one_mul]

NewTheorem MyGroup.mul_right_cancel MyGroup.one_mul

Conclusion "
**Every homomorphism sends the identity to the identity.** And we
didn't axiomatize it — it falls out of the multiplication-preservation
condition. This is the first hint that the homomorphism axioms are
'just right': any reasonable consequence is automatic.

In the next level we'll see another consequence: homomorphisms also
respect inverses.
"
