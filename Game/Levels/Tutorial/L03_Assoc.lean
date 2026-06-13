import Game.Metadata

open Cube

World "Tutorial"
Level 3
Title "Associativity"

Introduction "
When you do three moves in a row — say `U`, then `R`, then `F` — it doesn't
matter how you mentally group them. \"(U then R) then F\" produces the same
final cube state as \"U then (R then F)\".

This is **associativity**:

`(U * R) * F = U * (R * F)`

It's a group axiom, and Mathlib calls it `mul_assoc`.

A new tactic: **`rw`** (rewrite). Given a proof of an equation `a = b`, the
tactic `rw [h]` finds occurrences of `a` in the goal and replaces them with
`b`. Here we'll rewrite using `mul_assoc`, which says
`mul_assoc a b c : (a * b) * c = a * (b * c)` — exactly the shape of our
goal.

```
rw [mul_assoc]
```

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.assoc : (U * R) * F = U * (R * F) := by
  rw [mul_assoc]

Conclusion "
Associativity is what lets us write sequences of moves without parentheses.
From now on, `U * R * F` unambiguously means a specific cube state.
"

NewTactic rw
NewTheorem mul_assoc
