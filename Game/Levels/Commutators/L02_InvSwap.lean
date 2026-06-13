import Game.Metadata

World "Commutators"
Level 2
Title "Inverting Swaps the Order"

Introduction "
Take a commutator and invert it. By the inverse-of-product theorem you proved
in World 2, the order reverses and each step inverts:

`(U * R * U⁻¹ * R⁻¹)⁻¹ = R * U * R⁻¹ * U⁻¹`

That's the commutator of `R` and `U` — the same pattern with the arguments
swapped. So: **inverting a commutator swaps its arguments.**

```
group
```

The `group` tactic from World 2 closes it: the equation is purely a consequence
of group axioms.

![commutator R U R⁻¹ U⁻¹ — same cubies disturbed, opposite direction](cube:R,U,R',U')
"

Statement Commutators.invSwap :
    (U * R * U⁻¹ * R⁻¹)⁻¹ = R * U * R⁻¹ * U⁻¹ := by
  group

Conclusion "
**For speedcubers:** if `U * R * U⁻¹ * R⁻¹` rotates three corners forward,
`R * U * R⁻¹ * U⁻¹` rotates the same three corners backward. Knowing the
inverse is just the swap is how you undo a commutator without re-thinking.
"
