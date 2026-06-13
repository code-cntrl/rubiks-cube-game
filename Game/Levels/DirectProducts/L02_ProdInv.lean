import Game.Metadata

World "DirectProducts"
Level 2
Title "Componentwise Inverse"

Introduction "
The inverse in a direct product is also componentwise:

`((U, Mod4.gen) : Cube × Mod4)⁻¹ = (U⁻¹, Mod4.gen⁻¹)`

This is the defining behavior of the `Inv (G × H)` instance. Prove
it by `rfl`.

![inverse in the product — abstract](cube:)
"

Statement DirectProducts.prodInv :
    ((U, Mod4.gen) : Cube × Mod4)⁻¹ = (U⁻¹, Mod4.gen⁻¹) := by
  Hint "True by definition; `rfl` closes it."
  Hint (hidden := true) "Use `rfl`."
  rfl

Conclusion "
**Inverse is componentwise.** Together with the previous level's
multiplication fact, this completely characterizes the direct-product
structure: every operation runs in parallel on the two coordinates,
with no cross-talk.

Direct products are how mathematicians build complicated groups out
of simpler ones. The cube group, for instance, *embeds* into a
direct product `S₈ × S₁₂ × (ℤ/3)⁸ × (ℤ/2)¹²`. Each factor handles a
specific aspect — corner permutation, edge permutation, corner
orientation, edge orientation. (The cube group is a subgroup, not
the whole thing, because of parity constraints.)
"
