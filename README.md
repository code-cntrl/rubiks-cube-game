# The Rubik's Cube Group Game

A local Lean 4 game in the style of the [Natural Number Game](https://adam.math.hhu.de/#/g/leanprover-community/nng4),
teaching abstract group theory through Rubik's cube moves.

**Stage 1** delivers one playable world ("Tutorial") with 5 levels. The cube
algebra is modeled as a free group on 6 face generators (`U` / `D` / `L` /
`R` / `F` / `B`); the levels build from `rfl` through chained `rw` rewrites,
finishing with the algebraic foundation of every commutator-based solving
technique: `(U * R) * (R⁻¹ * U⁻¹) = 1`.

The top-level Lean package is named `Game` (the lean4game framework's
convention). The game's display name lives only in the `Title` directive
inside `Game.lean`, not in the package name.

## Run it locally

You need [elan](https://github.com/leanprover/elan) (Lean version manager)
plus Node.js + npm.

On Windows, install elan via winget:

```
winget install Lean.Elan
```

Then clone the lean4game dev server next to this repo (matching version
tag) and install its npm deps:

```
cd ..
git clone https://github.com/leanprover-community/lean4game.git
cd lean4game
git checkout v4.23.0
npm install
```

Build this game (from this directory):

```
lake update -R
lake build
```

First build downloads Mathlib's pre-compiled oleans (~5 min). Subsequent
builds are seconds.

Start the dev server (from the sibling `lean4game` directory):

```
npm start
```

Open <http://localhost:3000/#/g/local/rubiks-cube-game>.

## Project layout

```
rubiks-cube-game/
├── Game.lean                          # root: title, intro, MakeGame
├── Game/
│   ├── Metadata.lean                  # shared imports for all levels
│   ├── Algebra/Cube.lean              # Face, Cube := FreeGroup Face,
│   │                                  # U/D/L/R/F/B generators
│   ├── Doc/
│   │   ├── Tactics.lean               # TacticDoc rfl/exact/rw
│   │   └── Theorems.lean              # TheoremDoc + DefinitionDoc
│   └── Levels/
│       ├── Tutorial.lean              # world declaration
│       └── Tutorial/L01–L05.lean      # the five levels
├── images/cube-placeholder.png        # placeholder cube illustration
├── lakefile.lean                      # package config (Mathlib + GameServer deps)
├── lean-toolchain                     # pinned to leanprover/lean4:v4.23.0
└── docs/superpowers/                  # spec + implementation plan
```

## Level summary

| # | Statement | Goal | Lemma introduced |
|---|-----------|------|------------------|
| 1 | `Tutorial.identity` | `(1 : Cube) = 1` | — (`rfl`) |
| 2 | `Tutorial.inverseCancel` | `U * U⁻¹ = 1` | `mul_inv_cancel` |
| 3 | `Tutorial.assoc` | `(U * R) * F = U * (R * F)` | `mul_assoc` |
| 4 | `Tutorial.cancel` | `U⁻¹ * (U * R) = R` | `inv_mul_cancel`, `one_mul` |
| 5 | `Tutorial.payoff` | `(U * R) * (R⁻¹ * U⁻¹) = 1` | (composition of prior) |

## Roadmap

Stage 1 (this) → 1 world, 5 levels, placeholder image, no 3D.

Future stages are sketched in §13 of the design spec — eventually ~10–12
worlds spanning abstract algebra, the cube's permutation representation,
commutator-based solving theory, and the cube-group counting theorem
(|G| = 4.3 × 10¹⁹).

## Documentation

- Full architectural spec: `docs/superpowers/specs/2026-06-12-rubiks-cube-game-design.md`
- Stage 1 implementation plan: `docs/superpowers/plans/2026-06-12-rubiks-cube-game-stage-1.md`
