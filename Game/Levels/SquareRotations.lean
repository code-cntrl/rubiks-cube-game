import Game.Levels.SquareRotations.L01_RotFour
import Game.Levels.SquareRotations.L02_RotFive
import Game.Levels.SquareRotations.L03_RotCubedIsInv

World "SquareRotations"
Title "Side Trip: Rotations of a Square"

Introduction "
**Three levels. Another side trip.**

Take a square — any square. The rotations that send it back to
itself are 0°, 90°, 180°, and 270°. Compose two rotations and you
get another rotation. The set of these four rotations forms a
group: composition is the operation, 'don't rotate' is the
identity.

This group is called `C₄` (the cyclic group of order 4). And — by
now you've guessed — it has the *same* algebraic structure as the
cube's `⟨U⟩` and as ℤ/4ℤ. **Three completely different objects, one
abstract algebra.**

You'll re-prove three theorems for the third time. By now the
pattern should be second nature: the proofs barely change between
worlds. That's the point of group theory.

After this side trip, the game ends. You've seen the cube algebra,
the inverse-of-product theorem, powers, commutators, conjugation,
finite order, modular arithmetic, and rotation groups — all
unified by six axioms.

![an abstract rotation group — no cube here](cube:)
"

Image "images/cube-placeholder.png"
