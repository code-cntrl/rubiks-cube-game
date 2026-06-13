import Game.Algebra.Cube

/-! # Direct products of groups

Given two groups `G` and `H`, the direct product `G × H` is the set
of pairs `(g, h)` with componentwise multiplication:

`(g₁, h₁) * (g₂, h₂) = (g₁ * g₂, h₁ * h₂)`

It's automatically a group: associativity, identity `(1, 1)`, and
inverse `(g⁻¹, h⁻¹)` all hold componentwise.

We instance these for Lean's built-in `Prod` type so that anywhere we
need `Cube × Mod4`, `D4 × V4`, etc., the multiplication, identity, and
inverse are already defined.
-/

namespace Prod
  instance instMul {G H : Type} [Mul G] [Mul H] : Mul (G × H) where
    mul p q := (p.1 * q.1, p.2 * q.2)

  instance instOne {G H : Type} [One G] [One H] : One (G × H) where
    one := (1, 1)

  instance instInv {G H : Type} [Inv G] [Inv H] : Inv (G × H) where
    inv p := (p.1⁻¹, p.2⁻¹)

  /-- Componentwise multiplication, exposed for `rw`. -/
  theorem mul_def {G H : Type} [Mul G] [Mul H] (p q : G × H) :
      p * q = (p.1 * q.1, p.2 * q.2) := rfl

  /-- Componentwise identity. -/
  theorem one_def {G H : Type} [One G] [One H] : (1 : G × H) = (1, 1) := rfl

  /-- Componentwise inverse. -/
  theorem inv_def {G H : Type} [Inv G] [Inv H] (p : G × H) :
      p⁻¹ = (p.1⁻¹, p.2⁻¹) := rfl
end Prod

/-- The direct product of two groups is a group. -/
instance {G H : Type} [Mul G] [One G] [Inv G] [MyGroup G]
                     [Mul H] [One H] [Inv H] [MyGroup H] : MyGroup (G × H) where
  mul_assoc a b c := by
    show ((a.1 * b.1) * c.1, (a.2 * b.2) * c.2) = (a.1 * (b.1 * c.1), a.2 * (b.2 * c.2))
    rw [MyGroup.mul_assoc, MyGroup.mul_assoc]
  one_mul a := by
    show (1 * a.1, 1 * a.2) = a
    rw [MyGroup.one_mul, MyGroup.one_mul]
  mul_one a := by
    show (a.1 * 1, a.2 * 1) = a
    rw [MyGroup.mul_one, MyGroup.mul_one]
  mul_inv_cancel a := by
    show (a.1 * a.1⁻¹, a.2 * a.2⁻¹) = (1, 1)
    rw [MyGroup.mul_inv_cancel, MyGroup.mul_inv_cancel]
  inv_mul_cancel a := by
    show (a.1⁻¹ * a.1, a.2⁻¹ * a.2) = (1, 1)
    rw [MyGroup.inv_mul_cancel, MyGroup.inv_mul_cancel]
