import Game.Algebra.Cube

/-! # Homomorphisms

A **group homomorphism** is a function `f : G → H` that respects the
group operation: `f (a * b) = f a * f b`. The Homomorphisms world
proves that any homomorphism automatically respects identity and
inverses as well — facts that fall out of the multiplication-respecting
condition plus the group axioms.

We define `IsHom` as a `Prop`-valued predicate on functions between
two groups, kept generic via the `MyGroup` typeclass so the same proof
works for `Cube → Mod4`, `Mod4 → Square`, `D4 → V4`, or any other pair
of groups that have `MyGroup` instances.
-/

/-- `IsHom f` says: `f` respects the group operation. -/
def IsHom {G H : Type} [Mul G] [Mul H] (f : G → H) : Prop :=
  ∀ a b : G, f (a * b) = f a * f b
