import Game.Metadata

World "DihedralD4"
Level 3
Title "The Conjugation Relation"

Introduction "
Here's the relation that makes D4 non-abelian — and that explains
*how* it's non-abelian:

`D4.s * D4.r * D4.s = D4.r⁻¹`

Read it geometrically: \"reflect, then rotate 90°, then reflect\"
equals \"rotate 90° the other way\". The two reflections sandwich
a rotation and reverse its direction.

You proved a *very* similar fact in the Conjugation world: that's
exactly the algebra of `s` conjugating `r`! The proof comes straight
from the dihedral relation `s * r = r⁻¹ * s`, plus the involutive
`s_sq` and the `mul_one` cleanup.

Strategy:
1. `D4.dihedral_rel` rewrites `s * r` as `r⁻¹ * s`.
2. Associativity regroups the trailing `s * s`.
3. `s_sq` collapses `s * s` to `1`.
4. `mul_one` drops the trailing `1`.

![the non-abelian relation — abstract](cube:)
"

Statement DihedralD4.sRSEqRInv : D4.s * D4.r * D4.s = D4.r⁻¹ := by
  Hint "Apply `dihedral_rel` first to rewrite `s * r`. Then reassociate, collapse `s * s`, drop the `1`."
  Hint (hidden := true) "Use `rw [D4.dihedral_rel, D4.mul_assoc, D4.s_sq, D4.mul_one]`."
  rw [D4.dihedral_rel, D4.mul_assoc, D4.s_sq, D4.mul_one]

NewTheorem D4.dihedral_rel D4.mul_assoc D4.mul_one

Conclusion "
**You just proved the conjugation pattern for D4 from its dihedral
relation.** Sandwich a rotation between two reflections and you
*invert* it. Apply this to a real-world square: reflect across the
vertical axis, rotate 90° clockwise, reflect back — the net effect
is 90° counter-clockwise.

This is the cube's behavior in microcosm. D4 is non-abelian for the
same algebraic reason the cube is: a relation `s * r = r⁻¹ * s` that
*won't* let you swap factors freely.

After this side trip, you've now seen four genuinely distinct group
structures of small order: cyclic-of-4, Klein four, dihedral D4, and
the full cube group. Group theory's zoo is small but rich.
"
