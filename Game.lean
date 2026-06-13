import Game.Doc.Tactics
import Game.Doc.Theorems
import Game.Levels.CubeBasics
import Game.Levels.Tutorial
import Game.Levels.InverseProduct
import Game.Levels.Powers
import Game.Levels.Commutators
import Game.Levels.Conjugation
import Game.Levels.Order
import Game.Levels.ModularArithmetic
import Game.Levels.SquareRotations
import Game.Levels.KleinFour
import Game.Levels.DihedralD4
import Game.Levels.Homomorphisms
import Game.Levels.DirectProducts

Title "The Rubik's Cube Group Game"

Introduction "
Welcome.

**47 levels across 13 worlds.** You'll prove your way through the
algebra of Rubik's cube moves — and discover that the same algebra
shows up in a clock, in the rotations of a square, in the symmetries
of two reflections, and in every group ever defined. One short
tactic at a time:

- **Cube Algebra** — the type, identity, and associativity. Meet
  `rfl` and `exact`.
- **Inverses** — undoing a move, rewriting with `rw`, the reversal
  payoff.
- **The Inverse-of-Product Theorem** — how the inverse of a sequence
  reverses the order and inverts each step. Meet the `cube_group`
  tactic.
- **Powers and Repetition** — `U^n`, the recurrence, and the
  homomorphism `U^m * U^n = U^(m+n)`.
- **Commutators** — the bread and butter of speedcubing, ending with
  the abstract proof that the cube group is *not* abelian.
- **Conjugation** — the setup-and-undo philosophy that lets one short
  algorithm act anywhere on the cube. Ends with the algebraic engine
  of every speedcubing 3-cycle method.
- **Order** — the first cube-specific axiom (`U^4 = 1`) and six
  derivations: modular arithmetic for cubers, including the deep
  identity `U^3 = U⁻¹`.
- **Modular Arithmetic** *(side trip)* — re-prove three Order
  theorems for ℤ/4ℤ. Same proofs, completely different intuition.
- **Square Rotations** *(side trip)* — re-prove them once more for
  the rotation group of a square. By now the universality of group
  theory is impossible to miss.
- **Klein Four-Group** *(side trip)* — the other group of order 4.
  Not cyclic; every element has order 2. Order alone doesn't tell
  you the group.
- **Dihedral D₄** *(side trip)* — the smallest non-abelian group
  with cube-flavored relations. Rotations + reflections of a square.
- **Homomorphisms** — the formal connector that explains *why* the
  side-trip proofs ported. Functions that preserve group operations
  automatically preserve identity and inverses too.
- **Direct Products** — the construction that builds bigger groups
  from smaller ones. Capstone.

Each level's 3D cube panel plays the lemma's move sequence so you can
watch the algebra as physical cube state.

Click **Cube Algebra** below to begin.
"

Info "
**The Rubik's Cube Group Game**

Built by mihirp on top of the [lean4game framework](https://github.com/leanprover-community/lean4game/).

**No Mathlib in this game.** The `Cube` type, its operations, and the
group axioms are all hand-rolled in `Game/Algebra/Cube.lean`, so the
whole closure loads in seconds instead of minutes. The trade-off: the
underlying model is a single-element type and the named axioms are
`rfl`-true. Pedagogically, the player invokes lemmas by name to learn
the *structure* of group theory, the same way Natural Number Game
teaches arithmetic on a hand-rolled `MyNat`.
"

Languages "en"
CaptionShort "Group theory through Rubik's cube"
CaptionLong "A short introduction to abstract group theory, motivated by the algebra of Rubik's cube moves."

CoverImage "images/cube-placeholder.png"

Dependency CubeBasics → Tutorial → InverseProduct → Powers → Commutators → Conjugation → Order
Dependency Order → ModularArithmetic
Dependency Order → SquareRotations
Dependency Order → KleinFour
Dependency Order → DihedralD4
Dependency Order → Homomorphisms → DirectProducts

MakeGame
