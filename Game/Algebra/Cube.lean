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

/-- The clockwise quarter turn of the Up face. -/
def U : Cube := FreeGroup.of Face.U

/-- The clockwise quarter turn of the Down face. -/
def D : Cube := FreeGroup.of Face.D

/-- The clockwise quarter turn of the Left face. -/
def L : Cube := FreeGroup.of Face.L

/-- The clockwise quarter turn of the Right face. -/
def R : Cube := FreeGroup.of Face.R

/-- The clockwise quarter turn of the Front face. -/
def F : Cube := FreeGroup.of Face.F

/-- The clockwise quarter turn of the Back face. -/
def B : Cube := FreeGroup.of Face.B
