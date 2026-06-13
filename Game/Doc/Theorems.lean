import GameServer
import Game.Algebra.Cube

/-! Theorem and definition documentation for the in-game inventory panel.

The framework requires fully-qualified names; for Mathlib root-namespace
lemmas, the name itself suffices.
-/

-- Mathlib's group-axiom lemmas used in level proofs.

/-- `mul_inv_cancel a : a * a⁻¹ = 1` — every group element times its
    inverse on the right is the identity. -/
TheoremDoc mul_inv_cancel as "mul_inv_cancel" in "Group"

/-- `inv_mul_cancel a : a⁻¹ * a = 1` — every group element's inverse
    times itself (on the left) is the identity. -/
TheoremDoc inv_mul_cancel as "inv_mul_cancel" in "Group"

/-- `mul_assoc a b c : (a * b) * c = a * (b * c)` — multiplication in
    a group is associative. -/
TheoremDoc mul_assoc as "mul_assoc" in "Group"

/-- `one_mul a : 1 * a = a` — multiplying by the identity on the left
    leaves the element unchanged. -/
TheoremDoc one_mul as "one_mul" in "Group"

-- Theorems proved by the player in each Tutorial level.

/-- `Tutorial.identity : (1 : Cube) = 1` — the identity move equals itself. -/
TheoremDoc Tutorial.identity as "identity" in "Tutorial"

/-- `Tutorial.inverseCancel : U * U⁻¹ = 1` — undoing a move on the right
    returns the cube to identity. -/
TheoremDoc Tutorial.inverseCancel as "inverseCancel" in "Tutorial"

/-- `Tutorial.assoc : (U * R) * F = U * (R * F)` — three moves
    associate. -/
TheoremDoc Tutorial.assoc as "assoc" in "Tutorial"

/-- `Tutorial.cancel : U⁻¹ * (U * R) = R` — undo `U` after `U * R` to
    leave only `R`. -/
TheoremDoc Tutorial.cancel as "cancel" in "Tutorial"

/-- `Tutorial.payoff : (U * R) * (R⁻¹ * U⁻¹) = 1` — the inverse of a
    move sequence is its reversal-with-each-step-inverted. The principle
    behind every commutator solving technique. -/
TheoremDoc Tutorial.payoff as "payoff" in "Tutorial"

-- Cube algebra definitions, surfaced so the inventory panel shows them.

/-- `Face : Type` — the six faces of the Rubik's cube. -/
DefinitionDoc Face as "Face"

/-- `Cube : Type` — the cube group, modeled as `FreeGroup Face`. -/
DefinitionDoc Cube as "Cube"

/-- `U : Cube` — the clockwise quarter turn of the Up face. -/
DefinitionDoc U as "U"

/-- `D : Cube` — the clockwise quarter turn of the Down face. -/
DefinitionDoc D as "D"

/-- `L : Cube` — the clockwise quarter turn of the Left face. -/
DefinitionDoc L as "L"

/-- `R : Cube` — the clockwise quarter turn of the Right face. -/
DefinitionDoc R as "R"

/-- `F : Cube` — the clockwise quarter turn of the Front face. -/
DefinitionDoc F as "F"

/-- `B : Cube` — the clockwise quarter turn of the Back face. -/
DefinitionDoc B as "B"
