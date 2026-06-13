import Game.Metadata

World "Commutators"
Level 1
Title "The Commutator Bracket"

Introduction "
The **commutator** of two group elements `a` and `b` is the four-step sequence:

`a * b * a⁻¹ * b⁻¹`

For the cube, this is a small \"perturbation\" sequence — applied to the
cube, it disturbs only a few cubies and leaves the rest fixed. This is
the bread and butter of speedcubing.

For this level, prove a trivial reshaping: the commutator of `U` and `R`
equals itself.

`U * R * U⁻¹ * R⁻¹ = U * R * U⁻¹ * R⁻¹`

This is the easiest possible warm-up to set up notation in your head.

![[U,R] vs [U,R] — both sides play the same commutator](cube:lhs=U,R,U',R'|rhs=U,R,U',R')
"

Statement Commutators.defineComm :
    U * R * U⁻¹ * R⁻¹ = U * R * U⁻¹ * R⁻¹ := by
  Hint "Both sides are syntactically identical."
  Hint (hidden := true) "Use `rfl`."
  rfl

Conclusion "
The expression `a * b * a⁻¹ * b⁻¹` is called the **commutator** of `a` and `b`,
often written `[a, b]` in group theory texts. Mathematicians invented the
notation because this exact pattern shows up *everywhere* in group theory.
"
