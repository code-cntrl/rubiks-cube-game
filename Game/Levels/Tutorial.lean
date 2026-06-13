import Game.Levels.Tutorial.L01_Identity
import Game.Levels.Tutorial.L02_InverseCancel
import Game.Levels.Tutorial.L03_Assoc
import Game.Levels.Tutorial.L04_Cancel
import Game.Levels.Tutorial.L05_Payoff

World "Tutorial"
Title "Tutorial"

Introduction "
**Five short levels.**

Each teaches one new Lean tactic (or one new Mathlib theorem) and proves
one fact about Rubik's cube moves. By the end you'll have proved that doing
two moves and then undoing them in reverse returns the cube to where it
started — the principle behind every commutator trick used to solve a real
cube.

![cube placeholder — stage 2 will animate this with the actual move](images/cube-placeholder.png)
"

Image "images/cube-placeholder.png"
