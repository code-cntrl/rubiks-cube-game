import Game.Metadata

World "Order"
Level 6
Title "Two Full Cycles"

Introduction "
You proved `U^5 = U` (one extra after one cycle) and `U^6 = U^2`
(two extra). The pattern is clear: any multiple of 4 comes home.

`U^8 = 1`

Two full cycles. The proof chains `pow_add` to split `U^8` into
`U^4 * U^4`, then applies the cube relation twice.

Strategy:
1. Reshape the goal: `U^8 = U^(4+4)` (true by definition of Nat
   addition).
2. Backward-rewrite with `pow_add` to turn `U^(4+4)` into `U^4 * U^4`.
3. Apply `U_pow_four` to collapse the two `U^4` factors (a single
   `rw` rewrites both occurrences).
4. Clean up the resulting `1 * 1` with `one_mul`.

The `show` tactic lets you state the reshaped goal explicitly.

![eight U turns vs nothing — both end at solved](cube:lhs=U,U,U,U,U,U,U,U|rhs=)
"

Statement Order.uPowEight : U^8 = 1 := by
  Hint "First `show U^(4+4) = 1`. Then chain three rewrites: `← pow_add`, `U_pow_four`, `one_mul`."
  Hint (hidden := true) "Use `show U^(4+4) = 1; rw [← pow_add, U_pow_four, one_mul]`."
  show U^(4+4) = 1
  rw [← pow_add, U_pow_four, one_mul]

NewTactic «show»

Conclusion "
**Every finite-order element is at the heart of group theory.** This
is your first glimpse of **Lagrange's theorem**: in any finite group,
the order of any element divides the size of the group. The cube
group has size `43 252 003 274 489 856 000` — so the order of any
move you can dream up *divides* that number. Some moves have order 2.
Some have order 1260 (the legendary `R U R' U' D' R U' R' D` pattern).
But all of them, eventually, come home.

This concludes the game's core sequence. From here, every speedcubing
algorithm you've ever memorized is just a clever element of finite
order in this group, hand-picked because its disruption is small.
"
