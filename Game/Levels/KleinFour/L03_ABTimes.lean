import Game.Metadata

World "KleinFour"
Level 3
Title "The Third Non-Identity Element"

Introduction "
The four elements of V4 are `1`, `a`, `b`, and one more. That one
more is `a * b` — and it's also its own inverse.

`(V4.a * V4.b) * (V4.a * V4.b) = 1`

The proof has a beautiful structure. Expand both occurrences, swap
the middle `b * a` to `a * b` (V4 is abelian, so `mul_comm` applies),
then the inner `a * a` and outer `b * b` both vanish to `1`.

`(a*b)*(a*b) = a*(b*a)*b = a*(a*b)*b = (a*a)*(b*b) = 1 * 1 = 1`

Chain the rewrites. You'll need `mul_assoc`, `mul_comm`, `a_sq`,
`b_sq`, and `one_mul`.

![the Klein four-group's third element — abstract](cube:)
"

Statement KleinFour.abSq : (V4.a * V4.b) * (V4.a * V4.b) = 1 := by
  Hint "Reassociate to expose `b * a`, commute it to `a * b`, then group `a * a` and `b * b` and cancel."
  Hint (hidden := true) "Use `rw [V4.mul_assoc, ← V4.mul_assoc V4.b V4.a V4.b, V4.mul_comm V4.b V4.a, V4.mul_assoc, ← V4.mul_assoc, V4.a_sq, V4.one_mul, V4.b_sq]`."
  rw [V4.mul_assoc, ← V4.mul_assoc V4.b V4.a V4.b, V4.mul_comm V4.b V4.a,
      V4.mul_assoc, ← V4.mul_assoc, V4.a_sq, V4.one_mul, V4.b_sq]

NewTheorem V4.mul_assoc V4.mul_comm V4.one_mul

Conclusion "
**All three non-identity elements of V4 have order 2.** That's the
defining structural fact. Compare to the cyclic group of order 4,
where one element has order 4 and one has order 2. Different orders,
different group.

Now you have the full lay of the land for order-4 groups. They come
in exactly two flavors: cyclic (your `Mod4`, `Square`, `⟨U⟩` worlds)
and Klein four. The classification of finite groups starts here.
"
