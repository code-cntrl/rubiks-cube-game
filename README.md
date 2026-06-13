# The Rubik's Cube Group Game

A Lean 4 game that teaches abstract group theory through the algebra of
Rubik's cube moves. **47 levels across 13 worlds**, no Mathlib required
(everything is hand-rolled in `Game/Algebra/`).

Built on the [lean4game](https://github.com/leanprover-community/lean4game)
framework — the same engine behind the Natural Number Game, Set Theory
Game, Knights and Knaves, and other proof-assistant teaching tools.

## What you learn

Starting from `1 = 1` and ending at projection homomorphisms on direct
products, you'll prove your way through:

- **The cube algebra itself** — identity, inverse, associativity, the
  reversal payoff `(U * R) * (R⁻¹ * U⁻¹) = 1`.
- **Powers and order** — the cube-specific axiom `U⁴ = 1` and its
  modular-arithmetic consequences: `U⁵ = U`, `U³ = U⁻¹`, `U⁶ = U²`.
- **Commutators and conjugation** — the algebraic engine of every
  speedcubing 3-cycle algorithm, ending with the abstract proof that
  the cube group is non-abelian.
- **Side trips through other groups** — the same proofs port to ℤ/4ℤ,
  to square rotations, to the Klein four-group, to the dihedral group
  D₄. Groups are universal.
- **Homomorphisms and direct products** — the structural concepts that
  formalize why the side-trip proofs ported.

## Playing

Once published, the hosted version will live at
<https://adam.math.hhu.de/#/g/code-cntrl/rubiks-cube-game>.

## Local development

Requires [elan](https://github.com/leanprover/elan) (Lean toolchain
manager). For the full interactive experience with the custom 3D cube
panel, you also need [lean4game](https://github.com/leanprover-community/lean4game)
checked out as a sibling directory.

```sh
git clone https://github.com/code-cntrl/rubiks-cube-game
cd rubiks-cube-game
lake update -R
lake build
```

For the dev server with the 3D cube panel:

```sh
cd ../lean4game
npm install
npm start
```

Open <http://localhost:3000/#/g/local/rubiks-cube-game>.

## World map

```
CubeBasics → Tutorial → InverseProduct → Powers → Commutators → Conjugation → Order
                                                                                │
                              ┌──────────────┬──────────────┬─────────┴────┬──────────────┐
                              ↓              ↓              ↓              ↓              ↓
                       ModularArithmetic SquareRotations KleinFour    DihedralD4    Homomorphisms
                                                                                          ↓
                                                                                    DirectProducts
```

The main story is linear; four side trips branch from **Order** to
show that the same algebra structures appear all over math. The final
two worlds resume the main line with the structural concepts that
explain why universality works.

## Publishing

The repo is set up for the standard lean4game publishing flow:

1. Push to `main` → GitHub Action builds `game.zip`.
2. Trigger import:
   <https://adam.math.hhu.de/import/trigger/code-cntrl/rubiks-cube-game>
3. Play at:
   <https://adam.math.hhu.de/#/g/code-cntrl/rubiks-cube-game>

See [`doc/publish_game.md`](https://github.com/leanprover-community/lean4game/blob/main/doc/publish_game.md)
upstream for details.

## A note on the 3D cube panels

Level introductions reference an interactive 3D cube via the
`![alt](cube:...)` markdown extension, which is only rendered by a
forked copy of the lean4game client (in `client/src/components/RubiksCube3D/`).
On the official `adam.math.hhu.de` server those images will appear as
broken placeholders, but the Lean proofs themselves work unchanged.
Upstreaming the extension to lean4game is on the roadmap.

## Credits

Built by [mihirp](https://github.com/code-cntrl) on top of the
lean4game framework by Jon Eugster, Alexander Bentkamp, Patrick
Massot, and the [hhu-adam](https://github.com/hhu-adam) team. Group
theory pedagogy loosely inspired by Janet Chen's *Group Theory and
the Rubik's Cube* (Harvard).
