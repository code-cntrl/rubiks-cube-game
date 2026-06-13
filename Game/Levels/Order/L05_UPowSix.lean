import Game.Metadata

World "Order"
Level 5
Title "Two Extra Turns"

Introduction "
The pattern from `U^5 = U` generalizes. What about six turns?

`U^6 = U^2`

`6 mod 4 = 2`, so six quarter turns of `U` end at the same state as
two — a half turn of the Up face.

The proof is structurally identical to `U^5 = U`. Reshape `6` as
`4 + 2`, split with `pow_add`, cancel the `U^4`, drop the leading `1`.
No `pow_one` needed this time because `U^2` is already in its
canonical form.

![U^6 vs U^2 — both are a half turn of Up](cube:lhs=U,U,U,U,U,U|rhs=U,U)
"

Statement Order.uPowSix : U^6 = U^2 := by
  Hint "Same shape as the `U^5 = U` proof, minus the final `pow_one` step."
  Hint (hidden := true) "Use `show U^(4+2) = U^2; rw [← pow_add, U_pow_four, one_mul]`."
  show U^(4+2) = U^2
  rw [← pow_add, U_pow_four, one_mul]

Conclusion "
You're now fluent in the cube's modular arithmetic. Every power of `U`
collapses to one of four canonical residues: `1`, `U`, `U^2`, `U^3`.
That's exactly four — the order of `U`. The cyclic subgroup generated
by `U` has size 4, and these four elements *are* it.

This is **Lagrange's theorem in miniature**: the subgroup `⟨U⟩` has
size 4, which (per Lagrange) divides the size of the whole cube
group (43 quintillion). Spoiler: it does.

After the final level of this world, take the side trips — modular
arithmetic and square rotations both exhibit the *exact same*
order-4 structure. Group theory's universality on display.
"
