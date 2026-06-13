import Game.Metadata

World "Conjugation"
Level 1
Title "Setup and Undo"

Introduction "
The story this world tells: a speedcuber almost never has the piece
they want sitting where their algorithm operates. So they do a
**setup move** `g` to maneuver the piece into place, perform the
algorithm `a`, then undo the setup with `g⁻¹`. The whole thing is
`g * a * g⁻¹`, and group theorists call it the **conjugate of `a`
by `g`**.

Start with the simplest case: what if the algorithm in the middle is
nothing? Setup-then-undo with no twist between should leave the cube
alone:

`g * 1 * g⁻¹ = 1`

Two tiny rewrites: drop the middle `1`, then cancel `g * g⁻¹`.

![R·1·R⁻¹ vs 1 — both end at solved](cube:lhs=R,R'|rhs=)
"

Statement Conjugation.conjOne (g : Cube) : g * 1 * g⁻¹ = 1 := by
  Hint "Use `mul_one` to drop the middle `1`, then `mul_inv_cancel`."
  Hint (hidden := true) "Use `rw [mul_one, mul_inv_cancel]`."
  rw [mul_one, mul_inv_cancel]

Conclusion "
Conjugation of the identity is the identity. Even if your setup
sequence is twenty moves long, doing nothing in the middle is still
doing nothing.
"
