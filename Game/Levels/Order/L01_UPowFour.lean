import Game.Metadata

World "Order"
Level 1
Title "The Cube Comes Home"

Introduction "
A quarter turn of the Up face goes 90° clockwise. Do it again, you're
at 180°. Three times, 270°. **Four times, you're back where you
started.**

`U^4 = 1`

This is the first cube relation that isn't a generic group axiom. In
the free group on six generators, `U^4` is just a four-letter word
that doesn't equal anything else. On a *physical* cube — and in the
real Rubik's cube group — that word genuinely closes back to identity.

We expose this single fact as a named axiom, `U_pow_four`. (We could
add the analogous axioms for `D^4 = 1`, `R^4 = 1`, etc., but one is
enough to play with.) Use `exact` to apply it.

![four U turns vs nothing — both end at solved](cube:lhs=U,U,U,U|rhs=)
"

Statement Order.uPowFour : U^4 = 1 := by
  Hint "Apply the axiom directly. Its name is `U_pow_four`."
  Hint (hidden := true) "Use `exact U_pow_four`."
  exact U_pow_four

Conclusion "
Welcome to the world of **finite order**. In the free group, no
nontrivial word equals 1. In the cube group, every element does
eventually — that's what makes the cube group finite (a mere 43
quintillion elements) instead of infinite.

The smallest power of `U` that equals 1 is called its *order*. You
just showed the order of `U` divides 4. (Showing it's exactly 4
requires proving `U`, `U^2`, `U^3` are all *not* identity, which
needs more structure than our minimal setup — but you've already
seen physically that they aren't!)
"

NewTheorem U_pow_four
