import Mathlib.GroupTheory.FreeGroup.Basic

/-- The six faces of the Rubik's cube, each interpreted as a clockwise
    quarter turn. -/
inductive Face : Type
  | U  -- Up
  | D  -- Down
  | L  -- Left
  | R  -- Right
  | F  -- Front
  | B  -- Back
  deriving DecidableEq

/-- The cube group, modeled abstractly as the free group on the six face
    generators. An element of `Cube` is a sequence of quarter-turn moves
    and their inverses, with no relations imposed yet. -/
abbrev Cube : Type := FreeGroup Face

namespace Cube

/-- Convenience: lift a face into the cube group. -/
def of (f : Face) : Cube := FreeGroup.of f

-- One-letter notation matching standard Rubik's cube notation. `scoped`
-- confines visibility to files that explicitly do `open Cube`.
scoped notation "U" => Cube.of Face.U
scoped notation "D" => Cube.of Face.D
scoped notation "L" => Cube.of Face.L
scoped notation "R" => Cube.of Face.R
scoped notation "F" => Cube.of Face.F
scoped notation "B" => Cube.of Face.B

end Cube
