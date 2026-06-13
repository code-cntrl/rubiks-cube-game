import Game.Levels.Order.L01_UPowFour
import Game.Levels.Order.L02_UCubedTimesU
import Game.Levels.Order.L03_UPowFive
import Game.Levels.Order.L04_UCubedIsInv
import Game.Levels.Order.L05_UPowSix
import Game.Levels.Order.L06_UPowEight

World "Order"
Title "Order: The Cube Comes Home"

Introduction "
**Six levels on finite order.**

Every move on the cube has an **order**: a smallest positive number
`n` such that applying it `n` times returns to the start. A quarter
turn `U` has order 4. A half turn `U^2` has order 2. The full sequence
`R U` has order 105.

This world introduces one new cube-specific axiom — `U^4 = 1` — and
mines it for the modular arithmetic the cube actually uses. You'll
prove:

- `U^4 = 1` (the relation itself)
- `U^3 · U = 1` (its unrolled cousin)
- `U^5 = U` (the cube speaks `5 mod 4 = 1`)
- `U^3 = U⁻¹` (three forward = one back; the speedcuber's intuition)
- `U^6 = U^2` (`6 mod 4 = 2`)
- `U^8 = 1` (two full cycles)

Six tractable derivations from a single new fact. This is also your
first taste of **Lagrange's theorem** and of group-theoretic modular
arithmetic.

After finishing, take the two side trips — **Modular Arithmetic** and
**Square Rotations**. Both groups are cyclic of order 4, and both
satisfy the *same proofs you just wrote here*. That's the universality
of group theory in concrete miniature.

![U^4 = 1 — four quarter turns of Up come home](cube:U,U,U,U)
"

Image "images/cube-placeholder.png"
