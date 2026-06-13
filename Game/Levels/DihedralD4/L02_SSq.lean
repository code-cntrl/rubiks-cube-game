import Game.Metadata

World "DihedralD4"
Level 2
Title "The Reflection Has Order 2"

Introduction "
Reflect a square across some axis. Reflect it again, across the same
axis. You're back where you started.

`D4.s * D4.s = 1`

The other defining relation, by axiom. (In `D4` we expose it as
`s_sq` rather than `s^2 = 1`, because in D4 the power notation isn't
needed at this point.)

Apply it.

![reflections are involutions — abstract](cube:)
"

Statement DihedralD4.sSq : D4.s * D4.s = 1 := by
  Hint "Apply the axiom."
  Hint (hidden := true) "Use `exact D4.s_sq`."
  exact D4.s_sq

NewTheorem D4.s_sq

Conclusion "
`s` has order 2. Together with `r` (order 4), that's not enough to
pin down D4 — there's still a free question: do they commute? In an
abelian group like `Mod4 × Mod2`, the answer is yes, and the result
would be order 8 but abelian.

But in D4, they emphatically *do not* commute. The next level proves
the relation that breaks abelian behavior.
"
