import GameServer

/-! Tactic documentation for the in-game help panel.

Each `TacticDoc` declares a one-line explanation that the framework shows
when a learner clicks on a tactic name in the side panel.
-/

/-- `rfl` closes a goal of the form `a = a`. It is short for *reflexivity*. -/
TacticDoc rfl

/-- `exact e` closes the current goal when `e` has exactly the goal's type.
    Useful for finishing a proof with a known theorem applied to specific
    arguments, e.g. `exact mul_inv_cancel U`. -/
TacticDoc exact

/-- `rw [h]` rewrites the goal using the equation proved by `h`
    (left to right). `rw [← h]` rewrites right to left. `rw [h₁, h₂, h₃]`
    chains multiple rewrites in order. -/
TacticDoc rw

/-- `cube_group` closes goals that are true purely from the cube group
    axioms — no `simp` needed for inverse cancellation, associativity,
    identity reshapes, etc. Drop-in replacement for Mathlib's `group`. -/
TacticDoc cube_group

/-- `intro x` introduces a universally-quantified or function-typed variable
    into the local context. -/
TacticDoc intro

/-- `show t` changes the current goal to `t`, provided `t` is definitionally
    equal to the current goal. Useful when you want to expose computation
    that matches a lemma's syntactic shape (e.g. `show U^(4+4) = 1`). -/
TacticDoc «show»

/-- `apply h` reduces the goal by applying lemma `h` whose conclusion matches
    the goal, leaving the lemma's hypotheses as new subgoals. -/
TacticDoc apply

/-- `have h : t := e` introduces a local fact `h` of type `t`, proved by `e`,
    for use in the rest of the proof. -/
TacticDoc «have»

/-- `.symm` (postfix on a proof of an equation) flips its sides:
    if `h : a = b`, then `h.symm : b = a`. -/
TacticDoc symm
