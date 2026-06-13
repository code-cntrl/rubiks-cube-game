import Game.Doc.Tactics
import Game.Doc.Theorems
import Game.Levels.Tutorial
import Game.Levels.InverseProduct
import Game.Levels.Powers
import Game.Levels.Commutators

Title "The Rubik's Cube Group Game"

Introduction "
Welcome.

**15 levels across 4 worlds.** You'll prove your way through the algebra
of Rubik's cube moves, one short tactic at a time:

- **Tutorial** — the group axioms made physical on `U` and `R`.
- **The Inverse-of-Product Theorem** — how the inverse of a sequence
  reverses the order and inverts each step.
- **Powers and Repetition** — `U^n`, the recurrence, and the homomorphism
  `U^m * U^n = U^(m+n)`.
- **Commutators** — the bread and butter of speedcubing, ending with
  the abstract proof that the cube group is *not* abelian.

Each level's 3D cube panel plays the lemma's move sequence so you can
watch the algebra as physical cube state.

Click **Tutorial** below to begin.
"

Info "
**The Rubik's Cube Group Game**

Built by mihirp on top of the [lean4game framework](https://github.com/leanprover-community/lean4game/).

Cube algebra: `Cube := FreeGroup Face`, where `Face` is the six-element
inductive type with constructors `U`/`D`/`L`/`R`/`F`/`B` for the standard
face-turn notation.
"

Languages "en"
CaptionShort "Group theory through Rubik's cube"
CaptionLong "A short introduction to abstract group theory, motivated by the algebra of Rubik's cube moves. Stage 1 ships one Tutorial world."

CoverImage "images/cube-placeholder.png"

MakeGame

