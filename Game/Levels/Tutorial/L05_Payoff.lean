import Game.Metadata

open Cube

World "Tutorial"
Level 5
Title "The Reversal Theorem"

Introduction "
The payoff. You're about to prove the principle behind every commutator
trick used to solve a real Rubik's cube: **the inverse of a sequence of
moves is its reversal, with each move individually inverted.**

Concretely: doing `U`, then `R`, then `R⁻¹`, then `U⁻¹` returns the cube
to where it started.

`(U * R) * (R⁻¹ * U⁻¹) = 1`

The proof chains everything you've learned. Strategy:

1. Re-associate the outer pair so the inner `R * R⁻¹` becomes adjacent.
2. Cancel `R * R⁻¹` to `1`.
3. Clean up the `1 *`.
4. Cancel the outer `U * U⁻¹`.

All in one `rw`:

```
rw [mul_assoc, ← mul_assoc R R⁻¹ U⁻¹, mul_inv_cancel, one_mul, mul_inv_cancel]
```

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.payoff : (U * R) * (R⁻¹ * U⁻¹) = 1 := by
  rw [mul_assoc, ← mul_assoc R R⁻¹ U⁻¹, mul_inv_cancel, one_mul, mul_inv_cancel]

Conclusion "
**You just proved the algebraic foundation of every speed-cubing technique.**

A commutator `[a, b] = a * b * a⁻¹ * b⁻¹` becomes the identity when `a`
and `b` commute — and is a small \"corrective tweak\" when they nearly
commute. The fact that `(a * b) * (b⁻¹ * a⁻¹) = 1` (which is what you
just proved for `a = U`, `b = R`) generalizes to a theorem about *every*
group, and is the reason commutators are the building blocks of cube
solutions.

Stage 1 ends here. A second world — Relations — will introduce the
*actual* Rubik's cube relations like `U⁴ = 1`, and show how the
free-group algebra you've been working with becomes the concrete cube
group.
"
