import Game.Levels.DirectProducts.L01_ProdMul
import Game.Levels.DirectProducts.L02_ProdInv
import Game.Levels.DirectProducts.L03_FirstHom

World "DirectProducts"
Title "Direct Products: Building Bigger Groups"

Introduction "
**Three levels. The game's capstone.**

We've taken many groups apart in this game. This world takes the
opposite tack — it builds new groups from old ones.

The **direct product** `G × H` of two groups is the set of pairs
`(g, h)`, with multiplication, identity, and inverse all defined
componentwise. The result is automatically a group: a bigger group
made from two smaller ones.

You'll prove three small facts that together pin the direct-product
structure down:

1. Multiplication is componentwise.
2. Inverse is componentwise.
3. The projection map `(g, h) ↦ g` is a homomorphism — connecting
   this world back to the previous one.

The third level closes the loop: the homomorphism machinery you built
in the last world applies to the direct-product structure you build
in this one. Groups, projections, homomorphisms — all interlocking.

The cube group has a near-direct-product structure (corners ×
edges × orientations); the full picture requires a more subtle
construction called a **semidirect product**, but the building block
is here.

![building bigger groups from smaller ones — abstract](cube:)
"

Image "images/cube-placeholder.png"
