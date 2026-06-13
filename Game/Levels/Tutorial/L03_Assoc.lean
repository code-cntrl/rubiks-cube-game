import Game.Metadata

World "Tutorial"
Level 2
Title "Rewriting"

Introduction "
You already met `mul_assoc` in World 1. Now meet a *second* way to use it.

A new tactic: **`rw`** (rewrite). Given a proof of an equation `a = b`,
the tactic `rw [h]` finds occurrences of `a` in the goal and replaces
them with `b`. With no arguments, `rw [mul_assoc]` rewrites the first
left-associated triple it finds.

This is the same goal as `CubeBasics.assoc`, solved by rewriting instead
of `exact`:

`(U * R) * F = U * (R * F)`

Two cubes below — left plays `(U * R) * F`, right plays `U * (R * F)`.
Click through each independently; both land in **exactly the same final
state**. The parentheses are bookkeeping for our eyes, not for the cube.

![U then R then F — three moves, no cancellation](cube:lhs=U,R,F|rhs=U,R,F)
"

Statement Tutorial.assoc : (U * R) * F = U * (R * F) := by
  Hint "Rewrite with `mul_assoc`. The shape of the lemma matches the goal exactly, so no extra arguments are needed."
  Hint (hidden := true) "Use `rw [mul_assoc]`."
  rw [mul_assoc]

Conclusion "
`rw` is the workhorse tactic for chaining algebraic rewrites. Most
proofs in the later worlds use `rw [a, b, c]` to apply several steps in
one line.
"

NewTactic rw
