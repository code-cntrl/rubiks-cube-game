import Game.Metadata

World "ModularArithmetic"
Level 2
Title "Five Equals One, Modulo Four"

Introduction "
Same idea, different group.

`Mod4.gen ^ 5 = Mod4.gen`

`5 = 4 + 1`, so adding `1` five times is the same as adding it once.
This is what \"modulo 4\" *means* — anything past 4 wraps.

Use `Mod4.pow_add`, `Mod4.gen_pow_four`, `Mod4.one_mul`, and
`Mod4.pow_one` — the *same lemmas* as the cube version, just prefixed
with `Mod4`.

![the same proof, different group — abstract](cube:)
"

Statement ModularArithmetic.modGenFive : Mod4.gen ^ (5 : Nat) = Mod4.gen := by
  Hint "Reshape `5` as `4 + 1`, then mirror your `Order.uPowFive` proof. Use Mod4-namespaced versions of each lemma."
  Hint (hidden := true) "Use `show Mod4.gen^(4+1) = Mod4.gen; rw [← Mod4.pow_add, Mod4.gen_pow_four, Mod4.one_mul, Mod4.pow_one]`."
  show Mod4.gen^(4+1) = Mod4.gen
  rw [← Mod4.pow_add, Mod4.gen_pow_four, Mod4.one_mul, Mod4.pow_one]

NewTheorem Mod4.pow_add Mod4.one_mul Mod4.pow_one

Conclusion "
That's the deepest sentence in this game so far: **the proof works
because the axioms work**. We never used anything specific about the
cube, or about ℤ/4ℤ. We used five axioms about a binary operation
called `*`, an identity called `1`, and a generator that wraps after
four. Two different worlds, one algebra.
"
