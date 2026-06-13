import Game.Metadata

World "Homomorphisms"
Level 1
Title "The Identity is a Homomorphism"

Introduction "
The side trips kept showing you the same proofs in different groups.
Now we'll *formalize* the connection. The bridge between two groups
is called a **homomorphism**: a function that preserves the group
operation.

`f : G → H` is a homomorphism when, for every pair `a, b` in `G`:

`f (a * b) = f a * f b`

We've defined `IsHom f` as exactly this condition.

Your first proof: the **identity function** `id : Cube → Cube` (which
sends every cube state to itself) is a homomorphism. This is the
simplest possible case — the multiplication structure is unchanged.

Strategy: unfold `IsHom`, take any two cubes `a` and `b`, and observe
that `id (a * b) = id a * id b` is true by `rfl` (both sides are
literally `a * b`).

![an abstract structural fact — no cube illustration](cube:)
"

Statement Homomorphisms.idHom : IsHom (@id Cube) := by
  Hint "After `intro a b`, both sides of the goal reduce to `a * b`. Close with `rfl`."
  Hint (hidden := true) "Use `intro a b; rfl`."
  intro a b
  rfl

NewDefinition IsHom

Conclusion "
**Identity is always a homomorphism.** The same proof works for
`id : Mod4 → Mod4`, `id : Square → Square`, `id : D4 → D4`, `id : V4 → V4`
— any group at all. Nothing was specific to the cube.

Homomorphisms are the *morphisms* of group theory: the structure-
preserving maps. They make groups into a *category*, which is the
next abstraction up (a category is a system of objects and morphisms).
You won't see categories in this game, but the foundation you're
building now is exactly that.
"
