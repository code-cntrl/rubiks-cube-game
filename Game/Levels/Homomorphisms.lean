import Game.Levels.Homomorphisms.L01_IdHom
import Game.Levels.Homomorphisms.L02_CompHom
import Game.Levels.Homomorphisms.L03_HomOne
import Game.Levels.Homomorphisms.L04_HomInv

World "Homomorphisms"
Title "Homomorphisms: The Formal Connector"

Introduction "
**Four levels on group homomorphisms.**

The side trips kept showing you the same proofs in different groups.
This world formalizes *why* that worked. A **homomorphism** is a
function `f : G → H` that respects the group operation:

`f (a * b) = f a * f b`

The same condition that makes the cube proofs identical to the
ℤ/4ℤ proofs identical to the square-rotation proofs: at the level
of multiplication, the algebra is structurally the same.

You'll prove four structural facts:

1. Identity is a homomorphism (the simplest hom).
2. Composition of two homomorphisms is a homomorphism.
3. Every homomorphism sends `1 → 1`.
4. Every homomorphism sends `a⁻¹ → (f a)⁻¹`.

The last two are *automatic*: they follow from the multiplication-
preservation alone. That's the elegance of the homomorphism axioms —
they pull the right structural consequences along for free.

This is the foundation that, in a fuller textbook, leads to
**isomorphisms** (\"groups are the same\"), **kernels** (\"how much
information a hom loses\"), and **the isomorphism theorems** (\"how
to decompose any hom\"). Categories of groups, ring theory, and
homological algebra all rest on this single definition.

![an abstract structural concept — no cube here](cube:)
"

Image "images/cube-placeholder.png"
