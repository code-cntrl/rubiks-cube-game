import Game.Levels.ModularArithmetic.L01_ModGenFour
import Game.Levels.ModularArithmetic.L02_ModGenFive
import Game.Levels.ModularArithmetic.L03_ModGenCubedIsInv

World "ModularArithmetic"
Title "Side Trip: ℤ/4ℤ Under Addition"

Introduction "
**Three levels. A side trip from the cube.**

You're stepping off the cube briefly into a totally different world.
The integers modulo 4: just `{0, 1, 2, 3}`, addition that wraps when
it hits 4. No moves. No 3D rendering. No physical object at all —
just abstract arithmetic.

And yet: it has the **exact same structure** as the cyclic subgroup
`⟨U⟩` from the Order world. Same axioms, same theorems, same proofs.
Mathematicians call this **isomorphism**, and it's *the* idea that
makes group theory powerful: one set of theorems applies to a
million different physical situations.

You'll re-prove three of the Order world's results — `gen^4 = 1`,
`gen^5 = gen`, `gen^3 = gen⁻¹` — using the `Mod4` type. Watch the
proofs. They're identical to what you wrote about `U` — only the
names change.

This is what \"groups are universal\" *means*: when the algebra is
the same, the proofs port for free.

![this world is about abstract arithmetic, not a cube](cube:)
"

Image "images/cube-placeholder.png"
