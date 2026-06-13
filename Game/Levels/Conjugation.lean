import Game.Levels.Conjugation.L01_ConjOne
import Game.Levels.Conjugation.L02_ConjMul
import Game.Levels.Conjugation.L03_ConjInv
import Game.Levels.Conjugation.L04_ConjComm

World "Conjugation"
Title "Conjugation: Setup, Twist, Undo"

Introduction "
**Four levels on conjugation.**

The pattern `g * a * g⁻¹` shows up everywhere a speedcuber needs to
apply an algorithm somewhere the algorithm doesn't natively reach.
You move the cube into the right shape with `g`, run the algorithm
`a`, then undo your setup with `g⁻¹`.

This world proves the four algebraic facts that make the
setup-and-undo philosophy *work*: conjugating the identity gives
identity, conjugation distributes over multiplication, conjugation
respects inverses, and — the payoff — the conjugate of a commutator
is itself a commutator (of the conjugates). That last fact is why one
short pattern, paired with the right setup, can solve any 3-cycle on
the cube.

![sune-like commutator R U R' U R U2 R'](cube:R,U,R',U,R,U,U,R')
"

Image "images/cube-placeholder.png"
