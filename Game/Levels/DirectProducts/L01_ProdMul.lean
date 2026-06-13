import Game.Metadata

World "DirectProducts"
Level 1
Title "Componentwise Multiplication"

Introduction "
Two groups `G` and `H` can be combined into one: the **direct
product** `G × H`, whose elements are pairs `(g, h)`. The
multiplication is componentwise:

`(g₁, h₁) * (g₂, h₂) = (g₁ * g₂, h₁ * h₂)`

We've already set up `Mul (G × H)` to do exactly this. Your first
job is to prove the unfolding rule for a concrete instance — that
in `Cube × Mod4`:

`(U, Mod4.gen) * (R, Mod4.gen) = (U * R, Mod4.gen * Mod4.gen)`

Since the multiplication is *defined* to be componentwise, this is
true by `rfl` (or by `Prod.mul_def`).

![direct product — abstract](cube:)
"

Statement DirectProducts.prodMul :
    ((U, Mod4.gen) : Cube × Mod4) * (R, Mod4.gen) = (U * R, Mod4.gen * Mod4.gen) := by
  Hint "Either `rfl` or `exact Prod.mul_def _ _` works."
  Hint (hidden := true) "Use `rfl`."
  rfl

NewTheorem Prod.mul_def Prod.one_def Prod.inv_def

Conclusion "
**The direct product structure is component-wise.** Multiplication,
identity, and inverse all decompose: the `Cube`-side and the `Mod4`-
side operate independently.

In a real cube, you can think of this as 'do the cube move on the
cube part of the state, and separately, do the modular move on the
other state'. The two components never interact.
"
