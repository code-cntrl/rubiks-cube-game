import Game.Metadata

World "Conjugation"
Level 4
Title "Conjugate of a Commutator"

Introduction "
The payoff of this world — and the reason a single 4-move commutator
solves an entire cube. Take any commutator `⁅a, b⁆ = a * b * a⁻¹ * b⁻¹`
and conjugate the whole thing by `g`:

`g * (a * b * a⁻¹ * b⁻¹) * g⁻¹ = (g*a*g⁻¹) * (g*b*g⁻¹) * (g*a*g⁻¹)⁻¹ * (g*b*g⁻¹)⁻¹`

The right-hand side is the commutator of `g*a*g⁻¹` and `g*b*g⁻¹`. In
words: **conjugating a commutator gives another commutator**, just
with the two arguments conjugated.

This is *why* speedcubers love commutators. You discover one short
4-move pattern that cycles three specific corners; conjugating it by
any setup `g` moves it to act on any three corners you want. Every
PLL, OLL, BLD comm method is built on this single algebraic fact.

The proof: cube_group.

![the 6-move LHS vs the 12-move RHS — same final state](cube:lhs=R,U,F,U',F',R'|rhs=R,U,R',R,F,R',R,U',R',R,F',R')
"

Statement Conjugation.conjComm (g a b : Cube) :
    g * (a * b * a⁻¹ * b⁻¹) * g⁻¹ =
      (g * a * g⁻¹) * (g * b * g⁻¹) * (g * a * g⁻¹)⁻¹ * (g * b * g⁻¹)⁻¹ := by
  Hint "Pure group-axiom collapse — `cube_group` will reduce both sides to the same right-associated form."
  Hint (hidden := true) "Use `cube_group`."
  cube_group

Conclusion "
You just proved the algebraic engine of speedcubing's **commutator-and-setup**
solving philosophy. Every advanced corner/edge cycling algorithm in
Roux, Petrus, or BLD methods is some setup `g`, some short commutator
`⁅a, b⁆`, then `g⁻¹`. Now you know why it works in general — not by
checking 43 quintillion cases, but by *six lines of group axioms*.
"
