import GameServer
import Game.Algebra.Cube
import Game.Algebra.CyclicGroups
import Game.Algebra.MoreGroups
import Game.Algebra.Homomorphisms
import Game.Algebra.DirectProducts

/-! Theorem and definition documentation for the in-game inventory panel.

All names live in the global namespace (defined in `Game.Algebra.Cube`),
mirroring the names Mathlib uses so player proofs read like real algebra
even though the underlying type is our hand-rolled Cube. -/

-- Group axioms (re-exported from `Game.Algebra.Cube`).

/-- `mul_inv_cancel a : a * a⁻¹ = 1` — every move times its inverse on
    the right is the identity. -/
TheoremDoc mul_inv_cancel as "mul_inv_cancel" in "Group"

/-- `inv_mul_cancel a : a⁻¹ * a = 1` — every move's inverse times itself
    is the identity. -/
TheoremDoc inv_mul_cancel as "inv_mul_cancel" in "Group"

/-- `mul_assoc a b c : (a * b) * c = a * (b * c)` — composition of cube
    moves associates. -/
TheoremDoc mul_assoc as "mul_assoc" in "Group"

/-- `one_mul a : 1 * a = a` — left identity. -/
TheoremDoc one_mul as "one_mul" in "Group"

/-- `mul_one a : a * 1 = a` — right identity. -/
TheoremDoc mul_one as "mul_one" in "Group"

/-- `inv_inv a : (a⁻¹)⁻¹ = a` — the inverse of the inverse. -/
TheoremDoc inv_inv as "inv_inv" in "Group"

/-- `mul_inv_rev a b : (a * b)⁻¹ = b⁻¹ * a⁻¹` — inverse-of-product
    reverses the order. -/
TheoremDoc mul_inv_rev as "mul_inv_rev" in "Group"

/-- `pow_one a : a^1 = a`. -/
TheoremDoc pow_one as "pow_one" in "Group"

/-- `pow_two a : a^2 = a * a`. -/
TheoremDoc pow_two as "pow_two" in "Group"

/-- `mul_right_cancel : x * y = z * y → x = z`. -/
TheoremDoc mul_right_cancel as "mul_right_cancel" in "Group"

/-- `pow_succ a n : a^(n+1) = a^n * a`. -/
TheoremDoc pow_succ as "pow_succ" in "Group"

/-- `pow_add a m n : a^m * a^n = a^(m+n)`. -/
TheoremDoc pow_add as "pow_add" in "Group"

/-- `mul_comm a b : a * b = b * a` — commutativity (in any `MyCommGroup`). -/
TheoremDoc mul_comm as "mul_comm" in "Group"

/-- `U_pow_four : U^4 = 1` — the Up-face quarter turn has order 4. The
    only cube-specific relation we expose (everything else is just group
    axioms over the free group on six generators). -/
TheoremDoc U_pow_four as "U_pow_four" in "Cube"

-- Generic-group axioms exposed via the `MyCommGroup` typeclass, surfaced
-- so the abelian-commutator level can use them in the inventory panel.

/-- `MyCommGroup.mul_assoc a b c : (a * b) * c = a * (b * c)` — generic
    associativity inside an arbitrary `MyCommGroup`. -/
TheoremDoc MyCommGroup.mul_assoc as "MyCommGroup.mul_assoc" in "Group"

/-- `MyCommGroup.mul_one a : a * 1 = a` — generic right identity. -/
TheoremDoc MyCommGroup.mul_one as "MyCommGroup.mul_one" in "Group"

/-- `MyCommGroup.mul_inv_cancel a : a * a⁻¹ = 1` — generic right-inverse axiom. -/
TheoremDoc MyCommGroup.mul_inv_cancel as "MyCommGroup.mul_inv_cancel" in "Group"

-- Player-proved statements in W1-W5.

/-- The very first move identity. -/
TheoremDoc CubeBasics.identity as "identity" in "CubeBasics"
/-- Left identity applied to U. -/
TheoremDoc CubeBasics.leftOne as "leftOne" in "CubeBasics"
/-- Right identity applied to U. -/
TheoremDoc CubeBasics.rightOne as "rightOne" in "CubeBasics"
/-- Associativity on three concrete moves. -/
TheoremDoc CubeBasics.assoc as "assoc" in "CubeBasics"

/-- `Tutorial.inverseCancel : U * U⁻¹ = 1`. -/
TheoremDoc Tutorial.inverseCancel as "inverseCancel" in "Tutorial"
/-- `Tutorial.assoc : (U * R) * F = U * (R * F)` proved via `rw`. -/
TheoremDoc Tutorial.assoc as "assoc" in "Tutorial"
/-- `Tutorial.cancel : U⁻¹ * (U * R) = R`. -/
TheoremDoc Tutorial.cancel as "cancel" in "Tutorial"
/-- `Tutorial.payoff : (U * R) * (R⁻¹ * U⁻¹) = 1`. -/
TheoremDoc Tutorial.payoff as "payoff" in "Tutorial"

/-- Inverse of inverse on a cube generator. -/
TheoremDoc InverseProduct.invInv as "invInv" in "InverseProduct"
/-- Inverse-of-product on U and R. -/
TheoremDoc InverseProduct.mulInvRev as "mulInvRev" in "InverseProduct"
/-- Three-move inverse via chained mul_inv_rev. -/
TheoremDoc InverseProduct.chainInvRev as "chainInvRev" in "InverseProduct"
/-- A scrambled-looking sequence that group-axiomatically collapses to 1. -/
TheoremDoc InverseProduct.fullSequence as "fullSequence" in "InverseProduct"

/-- U^2 = U * U. -/
TheoremDoc Powers.powTwo as "powTwo" in "Powers"
/-- The power recurrence on the right. -/
TheoremDoc Powers.powSucc as "powSucc" in "Powers"
/-- The power-addition homomorphism. -/
TheoremDoc Powers.powAdd as "powAdd" in "Powers"

/-- Trivial commutator identity (reshaping). -/
TheoremDoc Commutators.defineComm as "defineComm" in "Commutators"
/-- Inverting a commutator swaps its arguments. -/
TheoremDoc Commutators.invSwap as "invSwap" in "Commutators"
/-- Every commutator vanishes in an abelian group. -/
TheoremDoc Commutators.abelianTrivial as "abelianTrivial" in "Commutators"

/-- Conjugating the identity returns the identity. -/
TheoremDoc Conjugation.conjOne as "conjOne" in "Conjugation"
/-- Conjugation distributes over multiplication. -/
TheoremDoc Conjugation.conjMul as "conjMul" in "Conjugation"
/-- Conjugation respects inverses. -/
TheoremDoc Conjugation.conjInv as "conjInv" in "Conjugation"
/-- The conjugate of a commutator is the commutator of the conjugates. -/
TheoremDoc Conjugation.conjComm as "conjComm" in "Conjugation"

/-- `U^4 = 1`, proved by direct application of the cube relation. -/
TheoremDoc Order.uPowFour as "uPowFour" in "Order"
/-- `U^3 * U = 1`, the unrolled form of `U^4 = 1`. -/
TheoremDoc Order.uCubedTimesU as "uCubedTimesU" in "Order"
/-- `U^5 = U`, the cube speaking `5 mod 4 = 1`. -/
TheoremDoc Order.uPowFive as "uPowFive" in "Order"
/-- `U^3 = U⁻¹`, three forward turns equal one back. -/
TheoremDoc Order.uCubedIsInv as "uCubedIsInv" in "Order"
/-- `U^6 = U^2`, `6 mod 4 = 2`. -/
TheoremDoc Order.uPowSix as "uPowSix" in "Order"
/-- `U^8 = 1`, two full cycles. -/
TheoremDoc Order.uPowEight as "uPowEight" in "Order"

-- Modular arithmetic side trip.

/-- `Mod4.gen_pow_four : gen^4 = 1` — the defining relation of ℤ/4ℤ. -/
TheoremDoc Mod4.gen_pow_four as "Mod4.gen_pow_four" in "Mod4"
/-- `Mod4.mul_assoc`. -/
TheoremDoc Mod4.mul_assoc as "Mod4.mul_assoc" in "Mod4"
/-- `Mod4.one_mul`. -/
TheoremDoc Mod4.one_mul as "Mod4.one_mul" in "Mod4"
/-- `Mod4.mul_one`. -/
TheoremDoc Mod4.mul_one as "Mod4.mul_one" in "Mod4"
/-- `Mod4.pow_succ`. -/
TheoremDoc Mod4.pow_succ as "Mod4.pow_succ" in "Mod4"
/-- `Mod4.pow_add`. -/
TheoremDoc Mod4.pow_add as "Mod4.pow_add" in "Mod4"
/-- `Mod4.pow_one`. -/
TheoremDoc Mod4.pow_one as "Mod4.pow_one" in "Mod4"
/-- `Mod4.inv_mul_cancel`. -/
TheoremDoc Mod4.inv_mul_cancel as "Mod4.inv_mul_cancel" in "Mod4"
/-- `Mod4.mul_right_cancel`. -/
TheoremDoc Mod4.mul_right_cancel as "Mod4.mul_right_cancel" in "Mod4"

/-- ℤ/4ℤ analogue of `Order.uPowFour`. -/
TheoremDoc ModularArithmetic.modGenFour as "modGenFour" in "ModularArithmetic"
/-- ℤ/4ℤ analogue of `Order.uPowFive`. -/
TheoremDoc ModularArithmetic.modGenFive as "modGenFive" in "ModularArithmetic"
/-- ℤ/4ℤ analogue of `Order.uCubedIsInv`. -/
TheoremDoc ModularArithmetic.modGenCubedIsInv as "modGenCubedIsInv" in "ModularArithmetic"

-- Square rotations side trip.

/-- `Square.rot_pow_four : rot^4 = 1` — four 90° rotations return to start. -/
TheoremDoc Square.rot_pow_four as "Square.rot_pow_four" in "Square"
/-- `Square.mul_assoc`. -/
TheoremDoc Square.mul_assoc as "Square.mul_assoc" in "Square"
/-- `Square.one_mul`. -/
TheoremDoc Square.one_mul as "Square.one_mul" in "Square"
/-- `Square.pow_succ`. -/
TheoremDoc Square.pow_succ as "Square.pow_succ" in "Square"
/-- `Square.pow_add`. -/
TheoremDoc Square.pow_add as "Square.pow_add" in "Square"
/-- `Square.pow_one`. -/
TheoremDoc Square.pow_one as "Square.pow_one" in "Square"
/-- `Square.inv_mul_cancel`. -/
TheoremDoc Square.inv_mul_cancel as "Square.inv_mul_cancel" in "Square"
/-- `Square.mul_right_cancel`. -/
TheoremDoc Square.mul_right_cancel as "Square.mul_right_cancel" in "Square"

-- KleinFour world.

/-- `V4.a_sq : a * a = 1`. -/
TheoremDoc V4.a_sq as "V4.a_sq" in "V4"
/-- `V4.b_sq : b * b = 1`. -/
TheoremDoc V4.b_sq as "V4.b_sq" in "V4"
/-- `V4.mul_assoc`. -/
TheoremDoc V4.mul_assoc as "V4.mul_assoc" in "V4"
/-- `V4.one_mul`. -/
TheoremDoc V4.one_mul as "V4.one_mul" in "V4"
/-- `V4.mul_comm`. -/
TheoremDoc V4.mul_comm as "V4.mul_comm" in "V4"
/-- `V4.inv_mul_cancel`. -/
TheoremDoc V4.inv_mul_cancel as "V4.inv_mul_cancel" in "V4"
/-- `V4.mul_right_cancel`. -/
TheoremDoc V4.mul_right_cancel as "V4.mul_right_cancel" in "V4"

/-- KleinFour analogue of `Order.uPowFour`. -/
TheoremDoc KleinFour.aSq as "aSq" in "KleinFour"
/-- KleinFour: `a⁻¹ = a`. -/
TheoremDoc KleinFour.aInv as "aInv" in "KleinFour"
/-- KleinFour: `(a*b)*(a*b) = 1`. -/
TheoremDoc KleinFour.abSq as "abSq" in "KleinFour"

-- DihedralD4 world.

/-- `D4.r_pow_four : r^4 = 1`. -/
TheoremDoc D4.r_pow_four as "D4.r_pow_four" in "D4"
/-- `D4.s_sq : s * s = 1`. -/
TheoremDoc D4.s_sq as "D4.s_sq" in "D4"
/-- `D4.dihedral_rel : s * r = r⁻¹ * s`. -/
TheoremDoc D4.dihedral_rel as "D4.dihedral_rel" in "D4"
/-- `D4.mul_assoc`. -/
TheoremDoc D4.mul_assoc as "D4.mul_assoc" in "D4"
/-- `D4.mul_one`. -/
TheoremDoc D4.mul_one as "D4.mul_one" in "D4"

/-- D4: `r^4 = 1`. -/
TheoremDoc DihedralD4.rPowFour as "rPowFour" in "DihedralD4"
/-- D4: `s² = 1`. -/
TheoremDoc DihedralD4.sSq as "sSq" in "DihedralD4"
/-- D4: `s * r * s = r⁻¹`. -/
TheoremDoc DihedralD4.sRSEqRInv as "sRSEqRInv" in "DihedralD4"

-- Homomorphisms world.

/-- `MyGroup.mul_right_cancel`. -/
TheoremDoc MyGroup.mul_right_cancel as "MyGroup.mul_right_cancel" in "Group"
/-- `MyGroup.one_mul`. -/
TheoremDoc MyGroup.one_mul as "MyGroup.one_mul" in "Group"
/-- `MyGroup.inv_mul_cancel`. -/
TheoremDoc MyGroup.inv_mul_cancel as "MyGroup.inv_mul_cancel" in "Group"

/-- Identity is a homomorphism. -/
TheoremDoc Homomorphisms.idHom as "idHom" in "Homomorphisms"
/-- Composition of homs is a hom. -/
TheoremDoc Homomorphisms.compHom as "compHom" in "Homomorphisms"
/-- Homomorphism preserves identity. -/
TheoremDoc Homomorphisms.homOne as "homOne" in "Homomorphisms"
/-- Homomorphism preserves inverse. -/
TheoremDoc Homomorphisms.homInv as "homInv" in "Homomorphisms"

-- DirectProducts world.

/-- `Prod.mul_def`. -/
TheoremDoc Prod.mul_def as "Prod.mul_def" in "Prod"
/-- `Prod.one_def`. -/
TheoremDoc Prod.one_def as "Prod.one_def" in "Prod"
/-- `Prod.inv_def`. -/
TheoremDoc Prod.inv_def as "Prod.inv_def" in "Prod"

/-- DirectProducts: componentwise multiplication. -/
TheoremDoc DirectProducts.prodMul as "prodMul" in "DirectProducts"
/-- DirectProducts: componentwise inverse. -/
TheoremDoc DirectProducts.prodInv as "prodInv" in "DirectProducts"
/-- DirectProducts: projection is a homomorphism. -/
TheoremDoc DirectProducts.fstHom as "fstHom" in "DirectProducts"

/-- D4-rotation analogue of `Order.uPowFour`. -/
TheoremDoc SquareRotations.rotFour as "rotFour" in "SquareRotations"
/-- D4-rotation analogue of `Order.uPowFive`. -/
TheoremDoc SquareRotations.rotFive as "rotFive" in "SquareRotations"
/-- D4-rotation analogue of `Order.uCubedIsInv`. -/
TheoremDoc SquareRotations.rotCubedIsInv as "rotCubedIsInv" in "SquareRotations"

-- Cube algebra definitions, surfaced in the inventory panel.

/-- `Face : Type` — the six faces of the Rubik's cube. -/
DefinitionDoc Face as "Face"
/-- `Cube : Type` — our hand-rolled cube group. -/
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

/-- `Mod4 : Type` — the cyclic group of order 4 (integers mod 4 under addition). -/
DefinitionDoc Mod4 as "Mod4"
/-- `Mod4.gen : Mod4` — the cyclic generator, morally `1 mod 4`. -/
DefinitionDoc Mod4.gen as "Mod4.gen"
/-- `Square : Type` — the rotation group of a square (also called C₄). -/
DefinitionDoc Square as "Square"
/-- `Square.rot : Square` — the generating 90° clockwise rotation. -/
DefinitionDoc Square.rot as "Square.rot"
/-- `V4 : Type` — the Klein four-group. -/
DefinitionDoc V4 as "V4"
/-- `V4.a : V4` — one of the two independent generators. -/
DefinitionDoc V4.a as "V4.a"
/-- `V4.b : V4` — the other generator. -/
DefinitionDoc V4.b as "V4.b"
/-- `D4 : Type` — the dihedral group of order 8. -/
DefinitionDoc D4 as "D4"
/-- `D4.r : D4` — a 90° rotation of the square. -/
DefinitionDoc D4.r as "D4.r"
/-- `D4.s : D4` — a reflection of the square. -/
DefinitionDoc D4.s as "D4.s"
/-- `IsHom f` — the homomorphism predicate on a function between groups. -/
DefinitionDoc IsHom as "IsHom"
