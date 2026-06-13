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

/-- `group` closes goals that are true purely from group axioms — no `simp`
    needed for inverse cancellation, associativity, identity reshapes, etc. -/
TacticDoc group

/-- `intro x` introduces a universally-quantified or function-typed variable
    into the local context. -/
TacticDoc intro

/-- `.symm` (postfix on a proof of an equation) flips its sides:
    if `h : a = b`, then `h.symm : b = a`. -/
TacticDoc symm
