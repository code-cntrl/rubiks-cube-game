import Game.Metadata

World "ModularArithmetic"
Level 1
Title "Same Shape, New Name"

Introduction "
Take the integers `0, 1, 2, 3`. Add modulo 4: when a sum reaches 4,
loop back to 0. So `1 + 1 + 1 + 1 = 4 ≡ 0 (mod 4)`.

This is a **group**. Its identity is `0`. Its operation is `+ mod 4`.
Its generator (the element from which all others arise by repeated
operation) is `1`.

We're using **multiplicative notation** anyway, because the
group-theoretic algebra is the same regardless of how you write the
operation. So:

- `Mod4` is the type
- `1 : Mod4` is the additive identity (we still write it `1` because
  the typeclass calls multiplicative identities `1`)
- `Mod4.gen : Mod4` is the cyclic generator, morally `1 mod 4`
- `gen * gen` morally means `1 + 1 = 2`
- `gen ^ 4 = 1` is the cyclic relation — four uses of the generator
  return you to the additive identity

Sound familiar? It's exactly the structure of `⟨U⟩` from the previous
world. Same axioms, same algebra, totally different intuition.

Your first job: prove the relation directly.

`Mod4.gen ^ 4 = 1`

The axiom that does it: `Mod4.gen_pow_four`.

![the same proof, different group — abstract](cube:)
"

Statement ModularArithmetic.modGenFour : Mod4.gen ^ (4 : Nat) = 1 := by
  Hint "Apply the axiom by name."
  Hint (hidden := true) "Use `exact Mod4.gen_pow_four`."
  exact Mod4.gen_pow_four

NewTheorem Mod4.gen_pow_four
NewDefinition Mod4 Mod4.gen

Conclusion "
**Notice the proof.** It was the *same proof* as `Order.uPowFour` —
just with different names. That's not a coincidence. Both `⟨U⟩` and
`ℤ/4ℤ` are cyclic groups of order 4, and any theorem true about one
is true about the other, with names mechanically renamed.

Mathematicians say they are **isomorphic**. In a textbook with
Mathlib, we'd write `⟨U⟩ ≅ ℤ/4ℤ` and prove it once. Here we let you
*feel* the isomorphism by writing the same proof twice.
"
