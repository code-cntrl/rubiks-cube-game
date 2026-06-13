import Game.Metadata

World "SquareRotations"
Level 1
Title "Four 90° Rotations"

Introduction "
Picture a square. Rotate it 90° clockwise. Rotate it again. And
again. **And again.** It's right back where you started.

This is a group! The elements are the rotations:
- `1` (no rotation)
- `rot` (90° clockwise)
- `rot^2` (180°, equivalently a flip)
- `rot^3` (270° clockwise, equivalently 90° counter-clockwise)

The operation is composition: do one rotation, then another. The
identity is \"don't rotate\". And the defining cyclic relation is:

`Square.rot ^ 4 = 1`

Four 90° rotations equal no rotation. Same algebraic relation that
governs the cube's Up face. Same algebraic relation that governs
adding 1 four times modulo 4.

Apply the axiom by name.

![the same proof, different group — abstract](cube:)
"

Statement SquareRotations.rotFour : Square.rot ^ (4 : Nat) = 1 := by
  Hint "Apply the axiom directly."
  Hint (hidden := true) "Use `exact Square.rot_pow_four`."
  exact Square.rot_pow_four

NewTheorem Square.rot_pow_four
NewDefinition Square Square.rot

Conclusion "
**Three cyclic groups of order 4 down.** `⟨U⟩` (cube), `ℤ/4ℤ`
(integers mod 4), and now `C₄` (square rotations). All three
satisfy `g^4 = 1` and *nothing else* beyond the standard group
axioms. So all three are — algebraically — the same group.

This is the meaning of mathematical **structure**. The square doesn't
know it's secretly the same as a clock or as one face of a Rubik's
cube. But the axioms know.
"
