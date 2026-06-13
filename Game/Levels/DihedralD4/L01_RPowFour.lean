import Game.Metadata

World "DihedralD4"
Level 1
Title "The Rotation Has Order 4"

Introduction "
You've seen the cube — it's a big non-abelian group. You've seen
`V4` and `Mod4` and `Square` — all small, all abelian. Where does
non-abelian start?

Meet **`D4`**, the dihedral group of order 8. It's the symmetries
of a square: four rotations *plus* four reflections.

- `r : D4` is a 90° rotation
- `s : D4` is a reflection

You can rotate by 90°, 180°, 270°, or 0°. You can flip across any
of four axes (vertical, horizontal, two diagonals). Combine these
two generators and you get all 8 elements.

The first relation is familiar from the cyclic side trips:

`D4.r ^ 4 = 1`

Four rotations equal no rotation. Apply the axiom.

![an abstract non-abelian group](cube:)
"

Statement DihedralD4.rPowFour : D4.r ^ (4 : Nat) = 1 := by
  Hint "Apply the axiom directly."
  Hint (hidden := true) "Use `exact D4.r_pow_four`."
  exact D4.r_pow_four

NewTheorem D4.r_pow_four
NewDefinition D4 D4.r D4.s

Conclusion "
`r` alone generates a cyclic-of-order-4 subgroup inside D4. You've
seen the structure before — it's morally `Square` sitting inside the
bigger D4. That subgroup is **all four rotations**.

But add `s` and the picture changes completely. The reflections
*don't* commute with rotations, and that's where non-abelian behavior
enters.
"
