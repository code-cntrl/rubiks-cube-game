import Game.Metadata

World "Homomorphisms"
Level 4
Title "Homomorphisms Preserve Inverses"

Introduction "
The third structural consequence: a homomorphism sends inverses to
inverses.

`f a⁻¹ = (f a)⁻¹`

Strategy: right-cancel by `f a`. The goal becomes:

`f a⁻¹ * f a = (f a)⁻¹ * f a`

- RHS = `1` by `inv_mul_cancel`.
- LHS = `f (a⁻¹ * a)` by `IsHom f` (applied backward).
- `a⁻¹ * a = 1` by `inv_mul_cancel`.
- So LHS = `f 1`.
- By the previous level, `f 1 = 1`.

Chain it all together.

![hom respects inverses — abstract](cube:)
"

Statement Homomorphisms.homInv {G H : Type}
    [Mul G] [One G] [Inv G] [MyGroup G]
    [Mul H] [One H] [Inv H] [MyGroup H]
    (f : G → H) (h : IsHom f) (a : G) : f a⁻¹ = (f a)⁻¹ := by
  Hint "First derive `f 1 = 1` as a local fact (same proof as the previous level). Then `apply MyGroup.mul_right_cancel (y := f a)` and chain rewrites."
  Hint (hidden := true) "First prove `have hOne : f 1 = 1 := by apply MyGroup.mul_right_cancel (y := f 1); rw [← h 1 1, MyGroup.one_mul, MyGroup.one_mul]`. Then `apply MyGroup.mul_right_cancel (y := f a); rw [← h, MyGroup.inv_mul_cancel, hOne, MyGroup.inv_mul_cancel]`."
  have hOne : f 1 = 1 := by
    apply MyGroup.mul_right_cancel (y := f 1)
    rw [← h 1 1, MyGroup.one_mul, MyGroup.one_mul]
  apply MyGroup.mul_right_cancel (y := f a)
  rw [← h, MyGroup.inv_mul_cancel, hOne, MyGroup.inv_mul_cancel]

NewTactic «have»
NewTheorem MyGroup.inv_mul_cancel

Conclusion "
**Homomorphisms preserve identity AND inverses.** Together with the
multiplication condition you started with, these are the three
*automatically respected* structural properties of any homomorphism.
Sometimes people define a homomorphism by all three; we showed two of
them are redundant.

This world built the foundation for the deepest concept in group
theory — **isomorphism**: a bijective homomorphism. When two groups
have a bijective hom between them, they are 'the same' (algebraically).
This is the formal reason `⟨U⟩ ≅ Mod4 ≅ Square`.

The next world looks at one more way to build new groups: **direct
products**. After that, the game closes out.
"
