import Game.Metadata

World "Commutators"
Level 3
Title "When Commutators Vanish"

Introduction "
In an **abelian** (commutative) group, `a * b = b * a` for all `a, b`. So the
commutator collapses to identity:

`a * b * a⁻¹ * b⁻¹ = 1`

For this level, prove it abstractly in any commutative group `G`. The
`MyCommGroup` typeclass — our minimal stand-in for Mathlib's `CommGroup`
— gives you `mul_comm` plus all the standard group axioms.

Strategy: introduce the type/instance/elements with `intro`; swap one
adjacent pair via commutativity so the `a` and `a⁻¹` become neighbors;
then chain through associativity, cancellation, and identity laws.

This level's payoff is conceptual, not visual — the **Rubik's cube
group is NOT abelian**. You've seen empirically that `U * R ≠ R * U`
(try it on a real cube). So this level's theorem doesn't apply to
`Cube`. It applies in any *commutative* group, and the contrapositive —
\"if some commutator isn't 1, the group isn't abelian\" — is exactly
how you prove the cube group is non-commutative.

![abelian collapse — abstract, no cube motion](cube:)
"

Statement Commutators.abelianTrivial :
    ∀ (G : Type) [MyCommGroup G] (a b : G), a * b * a⁻¹ * b⁻¹ = 1 := by
  Hint "First `intro G _ a b`. Then commute the first two factors so `a` meets `a⁻¹`. Then reassociate, cancel, drop the `1`, and cancel the final pair."
  Hint (hidden := true) "Use `intro G _ a b`, then `rw [mul_comm a b, MyCommGroup.mul_assoc b a a⁻¹, MyCommGroup.mul_inv_cancel a, MyCommGroup.mul_one b]`, then `exact MyCommGroup.mul_inv_cancel b`."
  intro G _ a b
  rw [mul_comm a b, MyCommGroup.mul_assoc b a a⁻¹, MyCommGroup.mul_inv_cancel a, MyCommGroup.mul_one b]
  exact MyCommGroup.mul_inv_cancel b

NewTactic intro
NewTheorem mul_comm MyCommGroup.mul_assoc MyCommGroup.mul_one MyCommGroup.mul_inv_cancel

Conclusion "
**The cube group is non-abelian.** This level's theorem says: in any commutative
group, every commutator equals 1. The Rubik's cube has nontrivial commutators
(any 3-cycle algorithm demonstrates this), so the cube group is not commutative.

You just proved — abstractly — why CFOP, Roux, and every other speedcubing
method needs commutators in the first place. In an abelian world, every
move would commute, and any sequence would simplify by sorting the moves
alphabetically. The cube is interesting precisely *because* it isn't.
"
