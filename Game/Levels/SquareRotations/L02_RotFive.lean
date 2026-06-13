import Game.Metadata

World "SquareRotations"
Level 2
Title "Five Rotations Equal One"

Introduction "
Five 90° rotations of a square. Where does it land?

Four rotations bring it home (the cyclic relation). The fifth is a
fresh 90° from there. So it ends up rotated by 90° — the same place
one rotation alone would have left it.

`Square.rot ^ 5 = Square.rot`

The proof is **structurally identical** to your two earlier `^5 = ^1`
proofs (from the Order world and the Mod4 world). Reshape the 5 as
`4 + 1`, split with `pow_add`, kill the `rot^4` with the cyclic
relation, drop the leading `1`, finish with `pow_one`.

![the same proof, third group — abstract](cube:)
"

Statement SquareRotations.rotFive : Square.rot ^ (5 : Nat) = Square.rot := by
  Hint "Same shape as your `Mod4.gen^5 = Mod4.gen` proof, with `Square.` prefixes instead."
  Hint (hidden := true) "Use `show Square.rot^(4+1) = Square.rot; rw [← Square.pow_add, Square.rot_pow_four, Square.one_mul, Square.pow_one]`."
  show Square.rot^(4+1) = Square.rot
  rw [← Square.pow_add, Square.rot_pow_four, Square.one_mul, Square.pow_one]

NewTheorem Square.pow_add Square.one_mul Square.pow_one

Conclusion "
Three identical proofs across three completely different objects.
Welcome to the deepest joke in math: **a theorem about \"any group\"
is automatically a theorem about every group, all at once.** That
generality is what makes algebra so powerful and so general.
"
