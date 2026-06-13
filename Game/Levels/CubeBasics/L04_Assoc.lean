import Game.Metadata

World "CubeBasics"
Level 4
Title "Associativity"

Introduction "
When you do three moves in a row — say `U`, then `R`, then `F` — it
doesn't matter how you mentally group them. `\"(U then R) then F\"`
produces the same cube state as `\"U then (R then F)\"`.

`(U * R) * F = U * (R * F)`

This is **associativity**, and Mathlib's name for it (which we re-use)
is `mul_assoc`. It takes three arguments — the three group elements
being regrouped.

Two cubes below — left side plays `(U * R) * F`, right side plays
`U * (R * F)`. Click through each side independently and watch both
land in **exactly the same final state**. That's associativity made
physical: regrouping the parentheses doesn't change where you end up.

![U then R then F — three moves, no cancellation](cube:lhs=U,R,F|rhs=U,R,F)
"

Statement CubeBasics.assoc : (U * R) * F = U * (R * F) := by
  Hint "Apply `mul_assoc` to `U`, `R`, `F` in that order."
  Hint (hidden := true) "Use `exact mul_assoc U R F`."
  exact mul_assoc U R F

Conclusion "
Associativity is what lets us write sequences of moves without
parentheses. From now on, `U * R * F` unambiguously means a specific
cube state.

That's the **four core group axioms** under your belt: `rfl` for trivial
equalities, `one_mul`, `mul_one`, and `mul_assoc`. The next world adds
inverses.
"

NewTheorem mul_assoc
