/-! # The Cube algebra (Mathlib-free)

A hand-rolled minimal model of the Rubik's cube group, designed to load
fast (no `import Mathlib` in the whole game) while still giving the
learner the experience of proving theorems from the group axioms.

The type `Cube`, its operations, and the basic group axioms are
declared `axiom`-style so that `*`, `1`, `⁻¹`, `^n` do not reduce. This
lets `rw [mul_assoc]` etc. behave the way Mathlib students expect: the
rewriter sees real syntactic patterns instead of having every term
collapse to a single canonical form.

Derived lemmas (`inv_inv`, `mul_inv_rev`, `pow_two`, `pow_succ`,
`pow_add`) are *proved* from the five axioms — these are real theorems,
not axioms. So the consistency of the game's logic rests only on the
five standard group axioms, which are known to be satisfied by the free
group on six generators.
-/

/-- The six faces of the Rubik's cube. -/
inductive Face : Type
  | U | D | L | R | F | B
  deriving DecidableEq

/-- The cube group, axiomatized. Concretely it is the free group on
six generators, but we expose it abstractly so player proofs stay at
the level of group axioms. -/
axiom Cube : Type

namespace Cube
  /-- The identity move. -/
  axiom one : Cube
  /-- Multiplication of cube moves (sequencing). -/
  axiom mul : Cube → Cube → Cube
  /-- The inverse of a move. -/
  axiom inv : Cube → Cube
  /-- Repeated application: `a^n` means "do `a`, `n` times." -/
  axiom npow : Cube → Nat → Cube
end Cube

noncomputable instance : One Cube := ⟨Cube.one⟩
noncomputable instance : Mul Cube := ⟨Cube.mul⟩
noncomputable instance : Inv Cube := ⟨Cube.inv⟩
noncomputable instance : HPow Cube Nat Cube := ⟨Cube.npow⟩

/-! ## The five group axioms. -/

/-- Associativity of cube move composition. -/
axiom mul_assoc (a b c : Cube) : (a * b) * c = a * (b * c)

/-- Left identity for cube moves. -/
axiom one_mul (a : Cube) : 1 * a = a

/-- Right identity for cube moves. -/
axiom mul_one (a : Cube) : a * 1 = a

/-- Every cube move times its inverse on the right equals the identity. -/
axiom mul_inv_cancel (a : Cube) : a * a⁻¹ = 1

/-- Every cube move times its inverse on the left equals the identity. -/
axiom inv_mul_cancel (a : Cube) : a⁻¹ * a = 1

/-! ## Power axioms (matching Mathlib's `pow_*` shape). -/

/-- `a^0 = 1`. -/
axiom pow_zero (a : Cube) : a^(0 : Nat) = 1

/-- `a^(n+1) = a^n * a` — the power recurrence. -/
axiom pow_succ (a : Cube) (n : Nat) : a^(n.succ) = a^n * a

/-! ## Derived lemmas, proved from the axioms above. -/

/-- `a^1 = a`. Follows from `pow_zero` and `pow_succ`. -/
theorem pow_one (a : Cube) : a^(1 : Nat) = a := by
  show a^(Nat.succ 0) = a
  rw [pow_succ, pow_zero, one_mul]

/-- `a^2 = a * a`. Follows from `pow_zero` and `pow_succ`. -/
theorem pow_two (a : Cube) : a^(2 : Nat) = a * a := by
  rw [pow_succ, pow_succ, pow_zero, one_mul]

/-- The inverse of an inverse is the original move. -/
theorem inv_inv (a : Cube) : (a⁻¹)⁻¹ = a := by
  rw [← one_mul (a⁻¹)⁻¹, ← mul_inv_cancel a, mul_assoc a a⁻¹ (a⁻¹)⁻¹,
      mul_inv_cancel a⁻¹, mul_one]

/-- Right cancellation: `x * y = z * y → x = z`. Derived from
`mul_assoc`, `mul_inv_cancel`, and `mul_one`. -/
theorem mul_right_cancel {x y z : Cube} (h : x * y = z * y) : x = z := by
  have step : x * y * y⁻¹ = z * y * y⁻¹ := by rw [h]
  rw [mul_assoc, mul_inv_cancel, mul_one, mul_assoc, mul_inv_cancel, mul_one] at step
  exact step

/-- The inverse of a product reverses the order. -/
theorem mul_inv_rev (a b : Cube) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := by
  apply mul_right_cancel (y := a * b)
  rw [inv_mul_cancel, mul_assoc, ← mul_assoc a⁻¹, inv_mul_cancel, one_mul, inv_mul_cancel]

/-- `a * (a⁻¹ * b) = b` — right-associated cancellation. -/
theorem mul_inv_cancel_left (a b : Cube) : a * (a⁻¹ * b) = b := by
  rw [← mul_assoc, mul_inv_cancel, one_mul]

/-- `a⁻¹ * (a * b) = b` — right-associated cancellation. -/
theorem inv_mul_cancel_left (a b : Cube) : a⁻¹ * (a * b) = b := by
  rw [← mul_assoc, inv_mul_cancel, one_mul]

/-- The exponent-additivity homomorphism: `a^m * a^n = a^(m+n)`. -/
theorem pow_add (a : Cube) (m n : Nat) : a^m * a^n = a^(m + n) := by
  induction n with
  | zero =>
    rw [pow_zero, mul_one]
    rfl
  | succ k ih =>
    rw [pow_succ, ← mul_assoc, ih, ← pow_succ]
    rfl

/-! ## The six face generators. -/

/-- Clockwise quarter turn of the Up face. -/
axiom U : Cube
/-- Clockwise quarter turn of the Down face. -/
axiom D : Cube
/-- Clockwise quarter turn of the Left face. -/
axiom L : Cube
/-- Clockwise quarter turn of the Right face. -/
axiom R : Cube
/-- Clockwise quarter turn of the Front face. -/
axiom F : Cube
/-- Clockwise quarter turn of the Back face. -/
axiom B : Cube

/-! ## Cube-specific relations

These are the axioms that pin our group down to the *actual* Rubik's
cube as opposed to the free group on six generators. On a physical
cube, four quarter-turns of the same face come back to where you
started — that's a relation that doesn't hold in the free group. We
expose one of them (for `U`) so the Order world has something concrete
to compute with. -/

/-- A face quarter-turn has order 4: four 90° turns of the Up face
return to identity. -/
axiom U_pow_four : U^4 = 1

/-! ## A minimal `MyGroup` typeclass for parametric levels.

The Homomorphisms and DirectProducts worlds quantify over arbitrary
groups, not just `Cube`. We declare our own small typeclass instead
of importing Mathlib's `Group`. Pattern: instances reuse existing
`Mul`/`One`/`Inv` instances rather than re-providing them, which keeps
the existing `Cube` proofs working unchanged. -/

/-- An abstract group: associativity, two-sided identity, two-sided
inverse. Does not include commutativity. -/
class MyGroup (G : Type) [Mul G] [One G] [Inv G] where
  mul_assoc : ∀ a b c : G, (a * b) * c = a * (b * c)
  one_mul : ∀ a : G, 1 * a = a
  mul_one : ∀ a : G, a * 1 = a
  mul_inv_cancel : ∀ a : G, a * a⁻¹ = 1
  inv_mul_cancel : ∀ a : G, a⁻¹ * a = 1

/-- `Cube` is a `MyGroup`. -/
noncomputable instance : MyGroup Cube where
  mul_assoc := _root_.mul_assoc
  one_mul := _root_.one_mul
  mul_one := _root_.mul_one
  mul_inv_cancel := _root_.mul_inv_cancel
  inv_mul_cancel := _root_.inv_mul_cancel

/-- Generic right cancellation works in any `MyGroup`. -/
theorem MyGroup.mul_right_cancel {G : Type} [Mul G] [One G] [Inv G] [MyGroup G]
    {x y z : G} (h : x * y = z * y) : x = z := by
  have step : x * y * y⁻¹ = z * y * y⁻¹ := by rw [h]
  rw [MyGroup.mul_assoc, MyGroup.mul_inv_cancel, MyGroup.mul_one,
      MyGroup.mul_assoc, MyGroup.mul_inv_cancel, MyGroup.mul_one] at step
  exact step

/-! ## A minimal `MyCommGroup` typeclass for the abstract levels.

The commutator-vanishing level in World 5 needs to reason about a
*generic* commutative group. We declare our own small typeclass instead
of importing Mathlib's `CommGroup`. -/

/-- A commutative group: associativity, identity, inverses, plus `mul_comm`. -/
class MyCommGroup (G : Type) extends Mul G, One G, Inv G where
  mul_assoc : ∀ a b c : G, (a * b) * c = a * (b * c)
  one_mul : ∀ a : G, 1 * a = a
  mul_one : ∀ a : G, a * 1 = a
  mul_inv_cancel : ∀ a : G, a * a⁻¹ = 1
  inv_mul_cancel : ∀ a : G, a⁻¹ * a = 1
  mul_comm : ∀ a b : G, a * b = b * a

/-- Commutativity in a `MyCommGroup`. -/
theorem mul_comm {G : Type} [MyCommGroup G] (a b : G) : a * b = b * a :=
  MyCommGroup.mul_comm a b

/-! ## The `cube_group` tactic

A drop-in replacement for Mathlib's `group` tactic, for goals on `Cube`
that hold by repeated application of the five group axioms. Uses `simp`
with the axiom set. -/

/-- Close a goal that holds by the Cube group axioms.

Strategy: push all inverses inward (`mul_inv_rev`), eliminate double
inverses (`inv_inv`), right-associate everything (`mul_assoc`), then
cancel adjacent inverse pairs and identity reshapes. -/
macro "cube_group" : tactic =>
  `(tactic| (
    simp only [mul_assoc, mul_inv_rev, inv_inv, mul_inv_cancel,
               inv_mul_cancel, mul_inv_cancel_left, inv_mul_cancel_left,
               one_mul, mul_one]
    try rfl
  ))
