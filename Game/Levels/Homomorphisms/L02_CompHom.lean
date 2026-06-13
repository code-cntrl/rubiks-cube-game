import Game.Metadata

World "Homomorphisms"
Level 2
Title "Compositions of Homomorphisms"

Introduction "
Two homomorphisms `f : G → H` and `g : H → K` can be composed: define
`g ∘ f : G → K` to be \"first apply `f`, then apply `g`\". The result
is also a homomorphism.

`IsHom f → IsHom g → IsHom (g ∘ f)`

The proof: unfold the `IsHom` definition, then use `f`'s hom property
to push the operation into the inner layer, and `g`'s hom property
to push it through the outer layer.

`(g ∘ f) (a * b) = g (f (a * b)) = g (f a * f b) = g (f a) * g (f b)`

Three steps. The middle equation uses `f`'s hom property; the last
uses `g`'s.

![composition of homomorphisms — abstract](cube:)
"

Statement Homomorphisms.compHom {G H K : Type} [Mul G] [Mul H] [Mul K]
    (f : G → H) (g : H → K) (hf : IsHom f) (hg : IsHom g) : IsHom (g ∘ f) := by
  Hint "After `intro a b`, the goal is `g (f (a * b)) = g (f a) * g (f b)`. Rewrite by `hf a b` to expose `f a * f b` inside the outer `g`, then by `hg (f a) (f b)`."
  Hint (hidden := true) "Use `intro a b; show g (f (a * b)) = g (f a) * g (f b); rw [hf, hg]`."
  intro a b
  show g (f (a * b)) = g (f a) * g (f b)
  rw [hf, hg]

Conclusion "
**Composition of homomorphisms is a homomorphism.** Combined with the
previous level, this says: homomorphisms behave like functions but
preserve structure. You can chain them, you can identity them. (You
will not — within this game — invert them, but that's the next
natural step, leading into isomorphism theory.)

Notice the proof was utterly type-agnostic: nothing about cubes, mod
arithmetic, or rotations entered. The fact is about ANY three groups.
That's the power of working at the right level of abstraction.
"
