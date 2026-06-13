import Game.Metadata

World "KleinFour"
Level 1
Title "Every Element is Its Own Inverse"

Introduction "
You proved three groups all have the same algebra: `⟨U⟩` (cube),
`Mod4` (mod-4 arithmetic), `Square` (90° rotations). They're all
cyclic of order 4 — which makes them isomorphic. *Same group, three
disguises.*

Easy temptation: \"order 4 ⇒ same group\". **WRONG.** There's another
group of order 4 entirely, and you can't reach it from any single
generator no matter how many times you apply it.

Meet `V4`, the **Klein four-group**. It has four elements: `1`, `a`,
`b`, and `a*b`. It's abelian (commutes). But:

- `a * a = 1` — `a` has order 2, not 4
- `b * b = 1` — same for `b`
- No single element generates the whole thing

Start with the relation that defines it.

`V4.a * V4.a = 1`

Apply the axiom by name.

![an abstract group — no cube here](cube:)
"

Statement KleinFour.aSq : V4.a * V4.a = 1 := by
  Hint "Apply the axiom directly."
  Hint (hidden := true) "Use `exact V4.a_sq`."
  exact V4.a_sq

NewTheorem V4.a_sq V4.b_sq
NewDefinition V4 V4.a V4.b

Conclusion "
**`a` has order 2.** So does `b`. So does `a*b` (you'll prove that
next). The Klein four-group is the smallest group where *every*
non-identity element has order 2.

This is what distinguishes V4 from the cyclic group of order 4: in
the cyclic version, the generator has order 4, not 2. Same number of
elements, different algebra. The order of a single element is enough
to tell them apart.
"
