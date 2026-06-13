import Game.Metadata

World "Conjugation"
Level 2
Title "Conjugation Distributes"

Introduction "
Two algorithms `a` and `b`, each conjugated by the same setup `g`. Do
the first, then the second:

`(g * a * g⁻¹) * (g * b * g⁻¹)`

The middle `g⁻¹ * g` cancels — you undid the setup and then re-did it
back-to-back. What's left is one setup, both algorithms, one undo:

`(g * a * g⁻¹) * (g * b * g⁻¹) = g * (a * b) * g⁻¹`

**This is the load-bearing fact of speedcubing.** It says: you can
batch algorithms inside a single setup. Don't undo and redo `g`
between `a` and `b`; the algebra promises it's the same.

The proof: pure group axiom collapse. Reach for the tactic from World 2.

![R U R' R F R' vs R U F R' — both reach the same state](cube:lhs=R,U,R',R,F,R'|rhs=R,U,F,R')
"

Statement Conjugation.conjMul (g a b : Cube) :
    (g * a * g⁻¹) * (g * b * g⁻¹) = g * (a * b) * g⁻¹ := by
  Hint "The middle `g⁻¹ * g` is begging to cancel. Use `cube_group`."
  Hint (hidden := true) "Use `cube_group`."
  cube_group

Conclusion "
Conjugation is a **homomorphism**: it takes products to products. This
is exactly the property that lets you compose algorithms inside a
shared setup — the same property that, in group theory, makes the map
`a ↦ g * a * g⁻¹` an isomorphism of the group with itself.
"
