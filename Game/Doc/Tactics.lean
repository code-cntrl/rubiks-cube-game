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
