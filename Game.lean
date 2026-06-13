import Game.Doc.Tactics
import Game.Doc.Theorems
import Game.Levels.Tutorial

Title "The Rubik's Cube Group Game"

Introduction "
Welcome.

You're about to prove your way through the algebra of Rubik's cube moves,
one short tactic at a time. By the end of the Tutorial world, you'll have
proved the algebraic principle behind every commutator trick used to solve
a real cube: doing two moves and then undoing them in reverse returns the
cube to where it started.

Click the **Tutorial** world below to begin.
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

