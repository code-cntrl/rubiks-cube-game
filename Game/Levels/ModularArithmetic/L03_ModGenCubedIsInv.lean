import Game.Metadata

World "ModularArithmetic"
Level 3
Title "Three is Negative One"

Introduction "
The deepest analogue of `U^3 = U⁻¹` is:

`Mod4.gen ^ 3 = Mod4.gen⁻¹`

In ℤ/4ℤ this reads: `1 + 1 + 1 ≡ -1 (mod 4)`, because `3 + 1 = 4 ≡ 0`.
Adding 1 three times is the same as subtracting 1 once. Three forward
turns of the Up face equal one backward turn. **Same fact, two
narrators.**

The proof is — once again — structurally identical to its cube
counterpart. Right-cancel with `Mod4.gen`, fold with `← Mod4.pow_succ`,
apply the cyclic relation, cancel with `Mod4.inv_mul_cancel`.

![same algebra, different group — abstract](cube:)
"

Statement ModularArithmetic.modGenCubedIsInv :
    Mod4.gen ^ (3 : Nat) = (Mod4.gen)⁻¹ := by
  Hint "`apply Mod4.mul_right_cancel (y := Mod4.gen)`, then mirror your `Order.uCubedIsInv` proof with `Mod4.` prefixes."
  Hint (hidden := true) "Use `apply Mod4.mul_right_cancel (y := Mod4.gen); rw [← Mod4.pow_succ, Mod4.gen_pow_four, Mod4.inv_mul_cancel]`."
  apply Mod4.mul_right_cancel (y := Mod4.gen)
  rw [← Mod4.pow_succ, Mod4.gen_pow_four, Mod4.inv_mul_cancel]

NewTheorem Mod4.pow_succ Mod4.inv_mul_cancel Mod4.mul_right_cancel

Conclusion "
You just *re-derived* speedcubing intuition from the additive
arithmetic of a clock. That's how powerful the group-axiom framework
is — six identities, true in any group, automatically give you
modular arithmetic and finger-shortcut cube algorithms simultaneously.

Up next: the side trip to **Square Rotations**, the rotations of a
square. Also cyclic of order 4. Also the same proofs.
"
