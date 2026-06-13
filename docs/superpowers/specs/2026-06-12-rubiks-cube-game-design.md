# The Rubik's Cube Group Game — Stage 1 Design

**Status:** approved (2026-06-12)
**Scope:** stage 1 of a multi-stage project
**Repository:** `C:\Users\mihirp\rubiks-cube-game`

## 1. Goal

Build a locally-runnable Lean 4 game, modeled after the Natural Number Game (NNG4),
in which the learner proves elementary group-theoretic facts about Rubik's cube moves.
Stage 1 delivers the smallest interesting end-to-end slice: a working toolchain,
a single playable World ("Tutorial") with 5 levels, and a placeholder image asset
in the integration point that stage 2 will replace with a live 3D cube.

The long-term roadmap (informational, not a stage-1 deliverable) targets ~10–12
worlds spanning abstract group theory, the cube's concrete permutation
representation, the cubie decomposition, commutator-based solving theory, and
the cube-group counting theorem (|G| = 43,252,003,274,489,856,000).

## 2. Stage 1 acceptance criteria

A reviewer can verify stage 1 is done by walking this checklist:

1. `lake exe cache get && lake build` in `rubiks-cube-game` exits 0 with no
   `sorry` warnings and no `"tactic X used but not introduced"` warnings.
2. `npm run dev_server` in a sibling `lean4game` clone opens `localhost:3000`
   showing "The Rubik's Cube Group Game" as the title, the placeholder cube
   image on the title screen, and one clickable World ("Tutorial").
3. Each of the 5 Tutorial levels can be completed interactively by typing the
   intended proof (see §6). The framework shows the level-complete indicator
   and allows progression.
4. Finishing L05 shows the world-complete screen with the conclusion text.
5. The placeholder image renders in three places: the title screen (via
   `CoverImage`), the Tutorial world's introduction panel (via `Image`),
   and inline inside each level's instruction text (via markdown embed).

If any criterion fails, that's a bug to fix before declaring stage 1 done.

## 3. Out of scope for stage 1

Explicit non-deliverables, so the spec doesn't drift:

- No live 3D cube — stage 2.
- No per-level distinct images — stage 2 (also constrained by the framework
  itself, which currently only renders world-level images; see §8).
- No deployment to adam.math.hhu.de or any production host — local dev only.
- No additional worlds, no group relations (`U^4 = 1`), no homomorphism to
  permutations, no cubie/sticker model — stages 3+.
- No CI, no tests beyond `lake build` succeeding.
- No hints, branches, templates, or holes inside level proofs — stage-2 polish.
- No localization — English only.

## 4. Toolchain & environment

- **Platform:** Windows 11 Enterprise, native (no WSL2 per user choice).
- **Lean:** installed via `elan` (Lean version manager). The exact toolchain
  version is pinned in `lean-toolchain` to whatever the lean4game server's
  bundled `GameServer` expects at the commit we clone (read from lean4game's
  own `lean-toolchain` and mirrored). This pin matters: drifting Lean versions
  break the server/game ABI.
- **Mathlib:** declared as a Lake dependency in the package config. The
  exact revision is pinned in `lake-manifest.json`, which is committed.
  *Note:* Lake supports two config formats — `lake.toml` (TOML) and
  `lakefile.lean` (Lean DSL). `create_game.md` shows `lake.toml`,
  `update_game.md` references `lakefile.lean`. Either works. We pick
  whichever the current GameSkeleton template ships with at clone time
  (verified during step 0 of implementation; the template's choice is
  authoritative).
- **Game server:** `leanprover-community/lean4game` cloned as a sibling repo to
  `rubiks-cube-game`. `npm install` once; `npm run dev_server` to serve.
- **Pre-existing tooling:** the developer's machine already has `git`
  (mingw64), `node`, and `npm`. `elan` is the only new install.

## 5. Repository layout

```
C:\Users\mihirp\rubiks-cube-game\
├── lake.toml                          # package config (Lake's TOML form,
│                                      # NOT lakefile.lean)
├── lean-toolchain                     # pins Lean version
├── lake-manifest.json                 # pins Mathlib revision (committed)
├── .gitignore                         # ignores .lake/, build artifacts
├── README.md                          # one-paragraph "what + how to run"
│
├── Game.lean                          # root: imports GameServer + worlds,
│                                      # declares Title/Introduction/CoverImage,
│                                      # ends with `MakeGame`
│
├── Game\
│   ├── Algebra\
│   │   └── Cube.lean                  # Face inductive, Cube := FreeGroup Face,
│   │                                  # U R F L D B notations
│   │
│   ├── Doc\
│   │   ├── Tactics.lean               # TacticDoc rfl / rw / exact
│   │   └── Theorems.lean              # TheoremDoc mul_inv_cancel /
│   │                                  # mul_assoc / inv_mul_cancel /
│   │                                  # one_mul / mul_one
│   │
│   └── Levels\
│       ├── Tutorial.lean              # World "Tutorial" + Title +
│       │                              # Introduction + Image, imports L01–L05
│       └── Tutorial\
│           ├── L01_Identity.lean
│           ├── L02_InverseCancel.lean
│           ├── L03_Assoc.lean
│           ├── L04_Cancel.lean
│           └── L05_Payoff.lean
│
├── images\
│   └── cube-placeholder.png           # the world-level image, also reused
│                                      # as cover image at the title screen
│
└── docs\
    └── superpowers\
        └── specs\
            └── 2026-06-12-rubiks-cube-game-design.md  # this file
```

The top-level Lean package is named `Game` (lean4game framework convention).
The game's *display name* lives only in the `Title` directive inside `Game.lean`,
not in the package name. This is opposite to what an unfamiliar reader might
guess, and worth flagging in the README.

## 6. Lean content

### 6.1 The cube algebra (`Game/Algebra/Cube.lean`)

```lean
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
    and their inverses, with no relations imposed yet. Stage 1 leaves the
    group free; future stages will quotient by the cube's actual relations
    (e.g. `U^4 = 1`) and define the homomorphism to the permutation
    representation. -/
abbrev Cube : Type := FreeGroup Face

namespace Cube

/-- Convenience: lift a face into the cube group. -/
def of (f : Face) : Cube := FreeGroup.of f

-- One-letter notation matching standard Rubik's cube notation. Declared
-- `scoped` so the single-letter identifiers only collide with anything in
-- scope when a downstream file (Game.lean, level files) explicitly does
-- `open Cube`. This keeps these very-common letters from leaking into
-- every file that happens to transitively import this module.
scoped notation "U" => Cube.of Face.U
scoped notation "D" => Cube.of Face.D
scoped notation "L" => Cube.of Face.L
scoped notation "R" => Cube.of Face.R
scoped notation "F" => Cube.of Face.F
scoped notation "B" => Cube.of Face.B

end Cube
```

`Group Cube` is provided by Mathlib (since `FreeGroup α` is a group). All
five level proofs rely on lemmas from this `Group` instance: `mul_assoc`,
`mul_inv_cancel`, `inv_mul_cancel`, `one_mul`, `mul_one`. No proofs of these
are stated by the game itself; the game cites them as `NewTheorem`s.

### 6.2 The five Tutorial levels

Each level file follows the pattern:

```lean
import GameServer
import Game.Algebra.Cube

open Cube     -- required so scoped notations U/R/F/L/D/B resolve below

World "Tutorial"
Level <n>
Title "..."
Introduction "
Short narrative motivating the lemma in cube-physical terms.

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.<name> : <goal> := by
  <tactic chain>

Conclusion "..."

NewTactic <tactic>      -- only on the level that first introduces it
NewTheorem <theorem>    -- only on the level that first introduces it
```

The `![...](images/cube-placeholder.png)` markdown embed renders inline in
the level's instruction panel because `doc/markdown.md` documents that the
server auto-prefixes URLs starting with `images/` (see §8).

The five levels in order:

| # | Filename | Statement name | Goal | Intended proof | New introductions |
|---|----------|----------------|------|----------------|-------------------|
| 1 | `L01_Identity.lean` | `Tutorial.identity` | `(1 : Cube) = 1` | `rfl` | `NewTactic rfl` |
| 2 | `L02_InverseCancel.lean` | `Tutorial.inverseCancel` | `U * U⁻¹ = 1` | `exact mul_inv_cancel U` | `NewTactic exact`, `NewTheorem mul_inv_cancel` |
| 3 | `L03_Assoc.lean` | `Tutorial.assoc` | `(U * R) * F = U * (R * F)` | `rw [mul_assoc]` | `NewTactic rw`, `NewTheorem mul_assoc` |
| 4 | `L04_Cancel.lean` | `Tutorial.cancel` | `U⁻¹ * (U * R) = R` | `rw [← mul_assoc, inv_mul_cancel, one_mul]` | `NewTheorem inv_mul_cancel`, `NewTheorem one_mul` |
| 5 | `L05_Payoff.lean` | `Tutorial.payoff` | `(U * R) * (R⁻¹ * U⁻¹) = 1` | `rw [mul_assoc U R (R⁻¹ * U⁻¹), ← mul_assoc R R⁻¹ U⁻¹, mul_inv_cancel R, one_mul, mul_inv_cancel U]` | none (composition of prior) |

Notes on level 5's proof shape: the exact `rw` arguments may need slight
adjustment depending on how `mul_assoc`'s implicit arguments unify in the
specific Mathlib revision we pin. The *structure* — "apply associativity to
group the inner pair, cancel them, clean up the remaining identity, cancel
the outer pair" — is fixed. The literal tactic string is verified during
implementation, not in this spec.

Intent of statement names: future worlds may need to cite stage-1 results
(e.g., a stage-2 lemma about commutators may build on `Tutorial.payoff`).
Naming them as `Tutorial.<name>` gives those future worlds a stable
identifier.

## 7. lean4game integration

The lean4game ecosystem has two repos that must cooperate:

1. **Our game** (`rubiks-cube-game`) — pure Lean, built with `lake`.
2. **The game server** (`lean4game`, cloned from `leanprover-community/lean4game`
   as a sibling directory) — a Node/React app that reads our compiled game's
   metadata and serves the playable interface.

Build flow on the developer's Windows machine:

```
Step 0 (one-time):  install elan from
                    https://github.com/leanprover/elan/releases
Step 1 (per repo):  cd rubiks-cube-game
                    lake update -R              # resolve Mathlib + GameServer deps
                    lake exe cache get          # download Mathlib oleans, ~5 min
                    lake build                  # compile our game (also builds
                                                # gameserver executable via post-
                                                # update hook), ~1 min after cache
Step 2 (one-time):  cd ..\lean4game
                    npm install
Step 3 (every dev): cd lean4game
                    npm start                   # serves the game in a browser tab
```

After `npm start`, the game is reachable at:

```
http://localhost:3000/#/g/local/rubiks-cube-game
```

(The framework's per-game URL pattern is `/#/g/local/<sibling-game-directory-name>`.)

The dev server watches our Lean files and hot-reloads on save. Useful env vars:
`CLIENT_PORT` (default 3000) changes the frontend port; `PORT` (default 8080)
changes the Lean relay port.

## 8. Image asset handling

The framework supports images at two distinct levels — top-level `Image` /
`CoverImage` directives, and inline markdown image embeds inside the
text strings of `Introduction` / `Conclusion`. We use both.

**Two mechanisms, both documented:**

- **`Image "images/foo.png"` directive** on a World or Game — `create_game.md`
  notes that as of the framework's current version, *level*-scoped `Image`
  directives are inert (only world-level images render in the world's
  introduction panel). So we put `Image` directives at the *world* level
  only, and `CoverImage` at the *game* level.
- **Markdown image embed** — per `doc/markdown.md`, the level/world/game
  `Introduction` and `Conclusion` strings are markdown-rendered, and the
  server auto-prefixes URLs starting with `images/` with the correct path.
  So `![cube](images/cube-placeholder.png)` inside an `Introduction "..."`
  string renders the image inline. This works at **every** scope including
  individual levels.

**Stage 1's concrete plan:**

- One PNG committed: `images/cube-placeholder.png` — a generic Rubik's
  cube illustration.
- `Game.lean` references it via `CoverImage "images/cube-placeholder.png"`
  for the title screen.
- `Game/Levels/Tutorial.lean` references it via `Image "images/cube-placeholder.png"`
  for the world-entry screen.
- Each of the 5 level files embeds it inline via markdown in the
  `Introduction` string: `![cube placeholder — stage 2 will animate this with
  the actual move](images/cube-placeholder.png)`. This gives every level a
  visible cube illustration even though all 5 use the same placeholder.

**Stage 2's integration story is now clearer:**

The stage-2 live 3D cube replaces the markdown `![cube](images/cube-placeholder.png)`
embed in each level. The replacement strategy options are: (i) per-level
customized React component injected into the lean4game frontend that
recognizes a sentinel URL like `images/3d/U.gif`, (ii) a fork of
lean4game's markdown renderer that special-cases `![3d:U](...)` syntax,
(iii) a full custom panel in the frontend that reads each level's
metadata and renders the appropriate move. Stage 1 doesn't pick between
these; it commits only to placing the asset reference where the framework
already looks.

## 9. Documentation entries

`Game/Doc/Tactics.lean` declares one-line docstrings for each tactic the
Tutorial introduces, in the format the framework expects:

```lean
/-- `rfl` closes a goal of the form `a = a`. -/
TacticDoc rfl

/-- `exact e` closes a goal whose type matches `e`'s type. -/
TacticDoc exact

/-- `rw [h]` rewrites the goal using equation `h` (left to right).
    `rw [← h]` rewrites right to left. -/
TacticDoc rw
```

`Game/Doc/Theorems.lean` does the same for the Mathlib lemmas the levels
surface, each tagged into a tab so the in-game theorem panel groups them:

```lean
/-- `mul_inv_cancel a : a * a⁻¹ = 1` — every group element times its
    inverse on the right is the identity. -/
TheoremDoc mul_inv_cancel as "mul_inv_cancel" in "Group"

/-- ... -/
TheoremDoc inv_mul_cancel as "inv_mul_cancel" in "Group"

-- (mul_assoc, one_mul similarly tagged "Group")
```

The framework requires **fully-qualified names** in `NewTheorem` / `TheoremDoc`
declarations. Mathlib's `mul_inv_cancel` lives at the root namespace in current
Mathlib; if a future Mathlib rev moves it, both the level proofs and the doc
entries are adjusted in lockstep.

## 10. Game.lean root file

The structure, abstracted. **The exact prose for `Introduction`, `Info`,
`CaptionShort`, and `CaptionLong` is finalized during implementation; the
strings below are illustrative, not the final copy.**

```lean
import GameServer
import Game.Doc.Tactics
import Game.Doc.Theorems
import Game.Levels.Tutorial

Title "The Rubik's Cube Group Game"
Introduction "Welcome. You will prove your way through the algebra of Rubik's
cube moves, one short tactic at a time. Click the Tutorial world to begin."
Info "Built by mihirp on top of the lean4game framework."
CoverImage "images/cube-placeholder.png"
Languages "English"
CaptionShort "Group theory through Rubik's cube"
CaptionLong "A short introduction to abstract group theory, motivated by
the algebra of Rubik's cube moves. Stage 1 = one Tutorial world."

-- The cube algebra defines scoped notation U, R, F, L, D, B for moves.
-- They must be in scope before MakeGame so they appear correctly in level
-- statements rendered to the browser.
open Cube

MakeGame
```

**Each level file also does `open Cube`** after its imports so the
`U`/`R`/`F`/`L`/`D`/`B` notations resolve inside its `Statement` and proof.

## 11. Risk register (with mitigation)

| Risk | Likelihood | Mitigation if it bites |
|---|---|---|
| Mathlib lemma names differ from those above (`mul_inv_cancel` vs `mul_right_inv` etc.) | medium | `lake build` reports the real name; substitute. ~5 min per occurrence. |
| `elan` Windows install path issues (spaces in path, OneDrive syncing `.elan/`) | medium-low | Install elan to `C:\elan` instead of `C:\Users\mihirp\.elan` if the user dir misbehaves; document in README. |
| First Mathlib build takes 30–60 min even with `lake exe cache get` | low impact, high time cost | Run once during setup; document that subsequent builds are seconds. |
| lean4game server's expected Lean toolchain version drifts from our pin | low | At clone time, read lean4game's `lean-toolchain` and mirror it in ours. Verify with `lake env lean --version`. |
| `gameserver` executable not built by `lake build` (post-update hook silently fails) | low-medium | `troubleshoot.md` documents this. Diagnose via `lake build gameserver`; if needed, `rm -rf .lake lake-manifest.json && lake update -R && lake build` to fully reset. |
| `npm start` crashes with `cd: server: No such file or directory` | low | `troubleshoot.md`: caused by a set `CDPATH` env var. Unset it before running. |
| `lake exe cache get` returns a corrupted Mathlib cache | very low | Run `lake exe cache get!` (with bang) to invalidate and re-fetch. |
| `Image` directive on world or `CoverImage` on game fails to render | low | Acceptance criterion #5 catches it. Fallback to a markdown embed in the world's `Introduction` (already documented as the per-level approach in §8). |
| Markdown image embed in level `Introduction` doesn't auto-prefix `images/` | very low | `markdown.md` documents this works. If it fails, use a full relative path or remote URL as a fallback. |
| `FreeGroup`'s `Group` instance proves things by reduction that I assumed need explicit `rw [...]` (or vice versa) | low | `lake build` will tell us. Per-level tactic strings are simplified accordingly. Doesn't change spec structure. |
| Custom notation `U R F L D B` shadows or conflicts with Mathlib identifiers in scope | low | `scoped notation` inside `namespace Cube` confines visibility; only files that do `open Cube` see them. Verified at first `lake build`. |

## 12. Stage-2 cut points (informational only)

Stage 1 is deliberately structured so stage 2+ inherit clean handoff:

- **The cube algebra (`Game/Algebra/Cube.lean`) is stable.** Stage 2 imports it
  unchanged. Stage 3 (Relations) defines a quotient `RubiksCube := Cube ⧸ rels`
  in a new file `Game/Algebra/Relations.lean`. Stage 1's file is not edited.
- **The `Game/Levels/` namespace structure scales.** Stage 2 adds
  `Game/Levels/Relations.lean` + `Game/Levels/Relations/` without touching
  Tutorial. `Game.lean` grows by one import and one
  `Dependency Tutorial → Relations` directive.
- **The `images/` directory is the integration point for stage 2's 3D cube.**
  Whatever stage 2 lands on for live 3D, it draws its initial cube state from
  the same path or replaces the image element. Stage 1 having proved "the
  path resolves and renders" de-risks the stage-2 integration.
- **Statement names (`Tutorial.identity`, ..., `Tutorial.payoff`) let stage 2
  cite stage 1 results.** A stage-2 lemma about commutators can
  `NewTheorem Tutorial.payoff` and use it directly.

## 13. The long-term roadmap (informational, ~10–12 worlds)

For reference and motivation; **not** part of this spec's commitments.

- **Tier 1 — Abstract algebra via the cube (W1–W4).** Tutorial (W1, this spec)
  → inverse-of-product (W2) → conjugation (W3) → powers and order (W4).
- **Tier 2 — From free group to the real cube (W5–W7).** First relation
  `U^4 = 1` and the quotient (W5) → homomorphism `φ : Cube → Perm (Fin 48)`
  (W6) → cubie decomposition `Perm 8 × Perm 12 × (ZMod 3)^8 × (ZMod 2)^12` (W7).
- **Tier 3 — Solving theory (W8–W10).** Commutators `[a,b]` and the "only
  affects 3 cubies" theorem (W8) → conjugation as setup moves (W9) → why
  CFOP/Roux solving methods work (W10).
- **Tier 4 — The counting theorem (W11–W12).** Compute |G| = 43,252,003,274,489,856,000
  by characterizing the kernel/image of the parity-and-orientation homomorphism.

Past W12 thins out: God's number requires computer search, deeper structure
theorems are specialized.
