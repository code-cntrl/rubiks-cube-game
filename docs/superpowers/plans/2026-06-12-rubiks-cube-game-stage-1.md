# Rubik's Cube Group Game — Stage 1 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Stand up a locally-runnable Lean 4 game ("The Rubik's Cube Group Game") with one Tutorial world containing 5 levels that teach abstract group-theoretic lemmas through Rubik's cube moves, on native Windows 11.

**Architecture:** Two-repo setup — our game (`C:\Users\mihirp\rubiks-cube-game`, pure Lean built with `lake`) and a sibling clone of `leanprover-community/lean4game` (Node/React dev server). The cube algebra is `Cube := FreeGroup Face` where `Face` is an inductive type with six constructors (U/D/L/R/F/B). Level proofs use Mathlib's `Group` instance lemmas (`mul_inv_cancel`, `mul_assoc`, `inv_mul_cancel`, `one_mul`). The 5 levels build from `rfl` through chained `rw` proofs, finishing with `(U*R)*(R⁻¹*U⁻¹) = 1`.

**Tech Stack:** Lean 4 (via elan), Mathlib4 (via Lake dependency), lean4game framework (sibling clone), Node.js + npm (already installed). One placeholder PNG asset; markdown image embeds in level Introductions for inline rendering.

**Reference spec:** `C:\Users\mihirp\rubiks-cube-game\docs\superpowers\specs\2026-06-12-rubiks-cube-game-design.md`

**Working directory throughout this plan:** `C:\Users\mihirp` (use cd into specific subdirs as needed; absolute paths are used for clarity).

---

## File map

Files this plan creates or modifies, with their single responsibility:

| Path | Responsibility |
|---|---|
| `C:\Users\mihirp\rubiks-cube-game\.gitignore` | Lake build artifacts excluded from git |
| `C:\Users\mihirp\rubiks-cube-game\lean-toolchain` | Pins Lean version (mirrors lean4game sibling's pin) |
| `C:\Users\mihirp\rubiks-cube-game\lake.toml` *or* `lakefile.lean` | Package config; declares Mathlib + GameServer deps (format dictated by GameSkeleton template) |
| `C:\Users\mihirp\rubiks-cube-game\lake-manifest.json` | Pins Mathlib revision (auto-generated; committed) |
| `C:\Users\mihirp\rubiks-cube-game\README.md` | Short "what + how to run" doc |
| `C:\Users\mihirp\rubiks-cube-game\Game.lean` | Root: imports worlds, declares title/intro/cover image, ends with `MakeGame` |
| `C:\Users\mihirp\rubiks-cube-game\Game\Algebra\Cube.lean` | Cube algebra: `Face` inductive, `Cube := FreeGroup Face`, scoped notations U/D/L/R/F/B |
| `C:\Users\mihirp\rubiks-cube-game\Game\Doc\Tactics.lean` | `TacticDoc` entries for `rfl`, `rw`, `exact` |
| `C:\Users\mihirp\rubiks-cube-game\Game\Doc\Theorems.lean` | `TheoremDoc` entries for the Mathlib lemmas used in proofs |
| `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean` | World "Tutorial": title, introduction, image, imports L01–L05 |
| `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L01_Identity.lean` | Level 1: `(1 : Cube) = 1` by `rfl` |
| `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L02_InverseCancel.lean` | Level 2: `U * U⁻¹ = 1` |
| `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L03_Assoc.lean` | Level 3: `(U*R)*F = U*(R*F)` |
| `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L04_Cancel.lean` | Level 4: `U⁻¹*(U*R) = R` |
| `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L05_Payoff.lean` | Level 5: `(U*R)*(R⁻¹*U⁻¹) = 1` |
| `C:\Users\mihirp\rubiks-cube-game\images\cube-placeholder.png` | The single placeholder cube illustration |
| `C:\Users\mihirp\lean4game\` (sibling clone) | Dev server; not part of our repo |

---

## Verification model

This project has no traditional test suite. Verification is layered:

- **Compile-time (Lean type checker):** `lake build` succeeds with no errors and no `sorry` warnings. The Lean type checker is the test — a level's `Statement` is the assertion, the proof is the implementation.
- **Build-time (framework):** No `"tactic X used but not introduced"` warnings from the lean4game `MakeGame` step.
- **Runtime (browser):** The dev server renders the game; each level is interactively completable; finishing L05 shows the world-complete screen.

Each task below ends with the most-specific verification command available at that point in the build.

---

## Task 1: Install elan (Lean version manager)

**Files:** none modified in our repo; this installs system-level tooling.

- [ ] **Step 1: Check whether elan is already installed**

Run in git-bash:
```bash
command -v elan && elan --version
```
Expected: either prints a path + version (skip rest of this task), or prints nothing / "command not found" (continue).

- [ ] **Step 2: Download the elan Windows installer**

Open in browser: https://github.com/leanprover/elan/releases/latest
Download the asset named `elan-x86_64-pc-windows-msvc.zip` (or `.exe` if a direct installer is offered) to `C:\Users\mihirp\Downloads`.

- [ ] **Step 3: Run the installer**

Extract the zip. Run `elan-init.exe`. Accept all defaults (it installs to `%USERPROFILE%\.elan`, adds `%USERPROFILE%\.elan\bin` to `PATH`).

- [ ] **Step 4: Open a fresh git-bash terminal so PATH refresh takes effect**

Close the current terminal and open a new one (PATH changes don't propagate to running shells).

- [ ] **Step 5: Verify the install**

Run in the new terminal:
```bash
command -v elan && elan --version && command -v lake && lake --version && command -v lean && lean --version
```
Expected output: a path and version for each of elan, lake, and lean (lake and lean are installed by elan as proxies that defer to the project's `lean-toolchain` pin).

- [ ] **Step 6: Commit** — no files changed in our repo, skip.

---

## Task 2: Clone the GameSkeleton template (for reference + infrastructure files)

**Files:**
- Create: `C:\Users\mihirp\GameSkeleton-reference\` (a sibling reference clone, not part of our repo)

- [ ] **Step 1: Clone GameSkeleton next to our project**

```bash
cd /c/Users/mihirp
git clone https://github.com/hhu-adam/GameSkeleton.git GameSkeleton-reference
```
Expected: clones successfully, ~5 MB.

- [ ] **Step 2: Inspect which config format the template uses**

```bash
ls /c/Users/mihirp/GameSkeleton-reference/lake.toml /c/Users/mihirp/GameSkeleton-reference/lakefile.lean 2>&1
```
Expected: exactly one of the two paths exists (the template ships with one of `lake.toml` or `lakefile.lean`). Record which it is — call this `<TEMPLATE_CONFIG>` for the rest of the plan.

- [ ] **Step 3: Read the template's pin files**

```bash
cat /c/Users/mihirp/GameSkeleton-reference/lean-toolchain
cat /c/Users/mihirp/GameSkeleton-reference/<TEMPLATE_CONFIG>
```
Expected: `lean-toolchain` contains a single line like `leanprover/lean4:v4.x.x`. The config file declares dependencies on `mathlib` and `GameServer`. Record both for use in Task 4.

- [ ] **Step 4: List the template's overall structure**

```bash
ls -la /c/Users/mihirp/GameSkeleton-reference/
ls -la /c/Users/mihirp/GameSkeleton-reference/Game/ 2>/dev/null
ls -la /c/Users/mihirp/GameSkeleton-reference/Game/Levels/ 2>/dev/null
```
Expected: shows `.gitignore`, `Game.lean`, `Game/` directory, possibly an `images/` directory, README. Confirms the layout matches the spec's §5.

- [ ] **Step 5: Commit** — reference clone is outside our repo, no commit.

---

## Task 3: Clone lean4game (sibling, the dev server)

**Files:**
- Create: `C:\Users\mihirp\lean4game\` (sibling, not part of our repo)

- [ ] **Step 1: Clone**

```bash
cd /c/Users/mihirp
git clone https://github.com/leanprover-community/lean4game.git
```
Expected: clones successfully, ~20 MB.

- [ ] **Step 2: Install npm deps**

```bash
cd /c/Users/mihirp/lean4game
npm install
```
Expected: completes in 1–3 min. Possibly warnings about deprecated packages — non-fatal. If `npm install` errors, see the spec's risk register for `CDPATH` gotcha (`unset CDPATH` before retrying).

- [ ] **Step 3: Read lean4game's own Lean version pin (so we can mirror it)**

```bash
cat /c/Users/mihirp/lean4game/lean-toolchain 2>/dev/null || find /c/Users/mihirp/lean4game -name "lean-toolchain" -maxdepth 3
```
Expected: prints a toolchain line. This is the version our game's `lean-toolchain` must match to avoid server/game ABI drift. Record it as `<LEAN_VERSION>`.

- [ ] **Step 4: Commit** — sibling clone is outside our repo, no commit.

---

## Task 4: Adopt template infrastructure into our repo

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\.gitignore`
- Create: `C:\Users\mihirp\rubiks-cube-game\lean-toolchain`
- Create: `C:\Users\mihirp\rubiks-cube-game\<TEMPLATE_CONFIG>` (lake.toml or lakefile.lean, whichever the template uses)

- [ ] **Step 1: Copy `.gitignore` from the template**

```bash
cp /c/Users/mihirp/GameSkeleton-reference/.gitignore /c/Users/mihirp/rubiks-cube-game/.gitignore
```
Expected: copies. Verify with `cat`:
```bash
cat /c/Users/mihirp/rubiks-cube-game/.gitignore
```
Expected: contains at minimum `.lake/`.

- [ ] **Step 2: Create `lean-toolchain` mirroring lean4game's pin**

If `<LEAN_VERSION>` recorded in Task 3 is e.g. `leanprover/lean4:v4.12.0`, write that single line to `lean-toolchain`:
```bash
echo "leanprover/lean4:v4.12.0" > /c/Users/mihirp/rubiks-cube-game/lean-toolchain
```
(Substitute the real version recorded.) Verify:
```bash
cat /c/Users/mihirp/rubiks-cube-game/lean-toolchain
```
Expected: prints the version string with no extra whitespace.

- [ ] **Step 3: Copy the template's package config**

```bash
cp /c/Users/mihirp/GameSkeleton-reference/<TEMPLATE_CONFIG> /c/Users/mihirp/rubiks-cube-game/<TEMPLATE_CONFIG>
```
Expected: copies. (Substitute `<TEMPLATE_CONFIG>` with the actual filename, `lake.toml` or `lakefile.lean`.)

- [ ] **Step 4: Verify Lean recognizes the project**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake env lean --version
```
Expected: prints the Lean version matching `lean-toolchain`. May trigger a one-time elan download of the toolchain (~30 sec).

- [ ] **Step 5: Commit the infrastructure**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add .gitignore lean-toolchain <TEMPLATE_CONFIG>
git commit -m "Adopt GameSkeleton template infrastructure (toolchain, lake config, gitignore)"
```

---

## Task 5: Resolve dependencies and download Mathlib cache

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\lake-manifest.json` (auto-generated)

- [ ] **Step 1: Run `lake update -R`**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake update -R
```
Expected: resolves Mathlib + GameServer deps, generates `lake-manifest.json`, ~30–60 sec. If it fails with a hook error, see risk register entry on `gameserver` build hook.

- [ ] **Step 2: Download the Mathlib oleans cache**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake exe cache get
```
Expected: prints "Downloaded N files" and exits 0, ~3–8 min depending on network. This pre-fetches Mathlib's compiled artifacts so we don't compile Mathlib from source (which would take 30–60 min).

If it fails with a "corrupted cache" error, run `lake exe cache get!` (with bang) to force a re-fetch.

- [ ] **Step 3: Inspect the manifest**

```bash
cat /c/Users/mihirp/rubiks-cube-game/lake-manifest.json | head -30
```
Expected: JSON with `packages` array including entries for `mathlib` and `GameServer` with `rev` fields containing specific git SHAs.

- [ ] **Step 4: Commit the manifest**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add lake-manifest.json
git commit -m "Pin Mathlib and GameServer dependency revisions"
```

---

## Task 6: Initial empty-game skeleton (verifies the toolchain end-to-end before any custom content)

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\Game.lean`
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean`
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L01_Identity.lean` (placeholder with `sorry`)

This is the smallest skeleton that satisfies the framework — one game, one world, one level using `sorry`. The point is to verify `lake build` succeeds before we add real content.

- [ ] **Step 1: Create the directory tree**

```bash
mkdir -p /c/Users/mihirp/rubiks-cube-game/Game/Levels/Tutorial
mkdir -p /c/Users/mihirp/rubiks-cube-game/Game/Algebra
mkdir -p /c/Users/mihirp/rubiks-cube-game/Game/Doc
mkdir -p /c/Users/mihirp/rubiks-cube-game/images
```
Expected: directories created.

- [ ] **Step 2: Write minimal `L01_Identity.lean` (uses `sorry` so we don't depend on Cube yet)**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L01_Identity.lean`
Content:
```lean
import GameServer

World "Tutorial"
Level 1
Title "Placeholder"
Introduction "Skeleton placeholder — will be replaced in Task 12."

Statement : True := by
  sorry

Conclusion ""
```

- [ ] **Step 3: Write minimal `Game/Levels/Tutorial.lean` world declaration**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean`
Content:
```lean
import Game.Levels.Tutorial.L01_Identity

World "Tutorial"
Title "Tutorial"
Introduction "Skeleton placeholder — will be replaced in Task 11."
```

- [ ] **Step 4: Write minimal `Game.lean` root**

Path: `C:\Users\mihirp\rubiks-cube-game\Game.lean`
Content:
```lean
import GameServer
import Game.Levels.Tutorial

Title "The Rubik's Cube Group Game"
Introduction "Skeleton placeholder — will be replaced in Task 10."
Info "Built by mihirp on top of the lean4game framework."
Languages "English"
CaptionShort "Group theory through Rubik's cube"
CaptionLong "Skeleton placeholder — will be replaced in Task 10."

MakeGame
```

- [ ] **Step 5: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds in 1–3 min (Mathlib was cached in Task 5; only our code compiles). Output will include one warning about `sorry` in L01 — that's expected and goes away in Task 12. No errors.

- [ ] **Step 6: Verify dev server boots and shows the skeleton game**

```bash
cd /c/Users/mihirp/lean4game
npm start
```
In a browser, open: `http://localhost:3000/#/g/local/rubiks-cube-game`
Expected: page renders showing "The Rubik's Cube Group Game" as the title, with a "Tutorial" world that is clickable, leading to a Level 1 page that shows the `True` goal.

Leave `npm start` running in its terminal for the rest of the plan — it hot-reloads as we edit files. (If you need to stop it, Ctrl-C; restart with `npm start` later.)

- [ ] **Step 7: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game.lean Game/Levels/Tutorial.lean Game/Levels/Tutorial/L01_Identity.lean
git commit -m "Skeleton game: one world, one placeholder level (verifies toolchain)"
```

---

## Task 7: Add the cube algebra (`Game/Algebra/Cube.lean`)

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Algebra\Cube.lean`

- [ ] **Step 1: Write the file**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Algebra\Cube.lean`
Content:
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
```

- [ ] **Step 2: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds in <30 sec (only the new file plus its Mathlib import chain compiles, all of which is cached). No new errors or warnings beyond the existing `sorry` in L01.

- [ ] **Step 3: Verify `Group Cube` is derivable**

Quick sanity check via a one-off test file (will be deleted in step 4):
Path: `C:\Users\mihirp\rubiks-cube-game\Game\Algebra\CubeTest.lean`
Content:
```lean
import Game.Algebra.Cube

open Cube

example : Group Cube := inferInstance
example : U * U⁻¹ = (1 : Cube) := mul_inv_cancel U
```

Run:
```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds. If the second `example` fails with "unknown identifier `mul_inv_cancel`", the Mathlib version uses a different name (likely `mul_right_inv`); record the correct name for use in Tasks 12 and 16. Adjust the example to use that name and re-run.

- [ ] **Step 4: Delete the test file**

```bash
rm /c/Users/mihirp/rubiks-cube-game/Game/Algebra/CubeTest.lean
```

- [ ] **Step 5: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Algebra/Cube.lean
git commit -m "Add cube algebra (Face inductive, Cube := FreeGroup Face, scoped notations)"
```

---

## Task 8: Add the placeholder cube image

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\images\cube-placeholder.png`

- [ ] **Step 1: Pick a source image**

Use one of:
- **Option A (zero-effort):** Open https://en.wikipedia.org/wiki/Rubik%27s_Cube → right-click the main cube image → "Save image as" → save to `C:\Users\mihirp\rubiks-cube-game\images\cube-placeholder.png`. Wikipedia's main cube image is CC-licensed.
- **Option B (custom):** Use any 200×200-ish PNG of a Rubik's cube illustration. Place it at the path above.

- [ ] **Step 2: Verify the file**

```bash
ls -la /c/Users/mihirp/rubiks-cube-game/images/cube-placeholder.png
file /c/Users/mihirp/rubiks-cube-game/images/cube-placeholder.png 2>/dev/null
```
Expected: file exists, size > 1 KB. `file` command (if available in git-bash) prints "PNG image data".

- [ ] **Step 3: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add images/cube-placeholder.png
git commit -m "Add placeholder cube image (used as CoverImage, World Image, and inline level embed)"
```

---

## Task 9: Replace skeleton `Game.lean` with full metadata + cover image

**Files:**
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game.lean`

- [ ] **Step 1: Overwrite `Game.lean` with the full version**

Path: `C:\Users\mihirp\rubiks-cube-game\Game.lean`
Content:
```lean
import GameServer
import Game.Algebra.Cube
import Game.Levels.Tutorial

Title "The Rubik's Cube Group Game"
Introduction "Welcome. You will prove your way through the algebra of Rubik's
cube moves, one short tactic at a time. Click the Tutorial world to begin."
Info "Built by mihirp on top of the lean4game framework."
CoverImage "images/cube-placeholder.png"
Languages "English"
CaptionShort "Group theory through Rubik's cube"
CaptionLong "A short introduction to abstract group theory, motivated by the
algebra of Rubik's cube moves. Stage 1 = one Tutorial world."

open Cube

MakeGame
```

- [ ] **Step 2: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds. The `open Cube` after the `Introduction` etc. directives makes the `U R F L D B` scoped notations visible to all subsequently-imported worlds and levels.

- [ ] **Step 3: Refresh the browser**

In the browser tab (running from Task 6's `npm start`), reload `http://localhost:3000/#/g/local/rubiks-cube-game`.
Expected: title screen shows the placeholder cube image alongside the full introduction text.

- [ ] **Step 4: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game.lean
git commit -m "Full Game.lean: title, intro, cover image, open Cube before MakeGame"
```

---

## Task 10: Replace skeleton world file with the full Tutorial world declaration

**Files:**
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean`

- [ ] **Step 1: Overwrite `Game/Levels/Tutorial.lean`**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean`
Content (only imports L01 for now — the rest are added in subsequent tasks):
```lean
import Game.Levels.Tutorial.L01_Identity

World "Tutorial"
Title "Tutorial"
Introduction "
**Welcome to the Tutorial world.**

Five short levels. Each teaches one new Lean tactic (or one new Mathlib
theorem) and proves one fact about Rubik's cube moves. By the end, you'll
have proved that doing two moves and then undoing them in reverse returns
the cube to where it started — the principle behind every commutator trick
used to solve a real cube.
"
Image \"images/cube-placeholder.png\"
```

Note: the framework parses `Image "..."` directly (not inside the markdown of `Introduction`). The escaped quotes around the path show the literal Lean syntax — actually, write it without escaping (this note exists so you don't get confused by markdown rendering of this plan file):
```lean
Image "images/cube-placeholder.png"
```

- [ ] **Step 2: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds. Still one `sorry` warning (from skeleton L01).

- [ ] **Step 3: Refresh the browser and click into Tutorial**

In the browser, click "Tutorial". Expected: world-introduction panel shows the placeholder cube image and the intro text.

- [ ] **Step 4: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Levels/Tutorial.lean
git commit -m "Full Tutorial world declaration with title, intro, and world image"
```

---

## Task 11: Level 1 — `(1 : Cube) = 1` by `rfl`

**Files:**
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L01_Identity.lean`

This is the first level with real content. Follow a tight TDD-shaped cycle: write the statement with `sorry` first (verifies the type), then add the real proof (verifies correctness).

- [ ] **Step 1: Write the level with `sorry` to verify the statement type-checks**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L01_Identity.lean`
Content:
```lean
import GameServer
import Game.Algebra.Cube

open Cube

World "Tutorial"
Level 1
Title "Doing Nothing"

Introduction "
The cube has a special element called the **identity**: the cube state
where no moves have been performed. We write it as `1`.

This level's goal is the most trivial fact you can state about it: the
identity equals itself.

In Lean, when a goal has the form `a = a`, the tactic **`rfl`** closes it
in one step. `rfl` is short for *reflexivity*.

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)

Type `rfl` on the line below and hit Enter.
"

Statement Tutorial.identity : (1 : Cube) = 1 := by
  sorry

Conclusion "
You did it. The identity element is well-defined; `rfl` knows.

This is the only level whose proof is exactly one symbol. Every subsequent
level introduces one new tactic or one new theorem to build with.
"

NewTactic rfl
```

- [ ] **Step 2: Build to verify the statement type-checks**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds with a `sorry` warning on `Tutorial.identity`. If it errors with "unknown identifier `Cube`", check that `import Game.Algebra.Cube` is present.

- [ ] **Step 3: Replace `sorry` with the real proof**

In the file, change:
```lean
Statement Tutorial.identity : (1 : Cube) = 1 := by
  sorry
```
to:
```lean
Statement Tutorial.identity : (1 : Cube) = 1 := by
  rfl
```

- [ ] **Step 4: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds with no `sorry` warning on this level.

- [ ] **Step 5: Verify in browser**

Refresh `http://localhost:3000/#/g/local/rubiks-cube-game`, click Tutorial → Level 1. Expected: the level page shows the introduction text + placeholder image + a code editor pre-loaded with the statement. Typing `rfl` (in the editor area) should make the level complete (green check). Verify the green check appears.

- [ ] **Step 6: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Levels/Tutorial/L01_Identity.lean
git commit -m "Level 1 (Tutorial.identity): (1 : Cube) = 1 by rfl"
```

---

## Task 12: Level 2 — `U * U⁻¹ = 1` by `exact mul_inv_cancel U`

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L02_InverseCancel.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean` (add import)

- [ ] **Step 1: Write the level with `sorry`**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L02_InverseCancel.lean`
Content:
```lean
import GameServer
import Game.Algebra.Cube

open Cube

World "Tutorial"
Level 2
Title "Undoing a Move"

Introduction "
Now consider the move `U` — a clockwise quarter turn of the Up face. Its
inverse is `U⁻¹` (type `U\\inv` to enter it), the counter-clockwise quarter
turn that undoes it.

Performing a move and then undoing it should return the cube to identity:
`U * U⁻¹ = 1`.

This is one of the **group axioms** that every group satisfies. Mathlib
already proves it as a theorem called `mul_inv_cancel`. To use a known
theorem to close a goal, use the tactic **`exact`**:

```
exact mul_inv_cancel U
```

`exact e` says \"the proof of the goal is exactly the term `e`.\"

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.inverseCancel : U * U⁻¹ = 1 := by
  sorry

Conclusion "
Every group element times its right-inverse equals identity. You just
applied the group axiom to a specific element (`U`). The same argument
works for `R`, `F`, `L`, `D`, `B`, or any sequence of moves.
"

NewTactic exact
NewTheorem mul_inv_cancel
```

- [ ] **Step 2: Add the import to the Tutorial world file**

Modify `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean` — add the new import line at the top:
```lean
import Game.Levels.Tutorial.L01_Identity
import Game.Levels.Tutorial.L02_InverseCancel

World "Tutorial"
Title "Tutorial"
Introduction "
... (unchanged) ...
"
Image "images/cube-placeholder.png"
```

- [ ] **Step 3: Build to verify the statement type-checks**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds with one `sorry` warning.

- [ ] **Step 4: Replace `sorry` with the real proof**

Change:
```lean
Statement Tutorial.inverseCancel : U * U⁻¹ = 1 := by
  sorry
```
to:
```lean
Statement Tutorial.inverseCancel : U * U⁻¹ = 1 := by
  exact mul_inv_cancel U
```

- [ ] **Step 5: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds with no `sorry` warnings.

**If it fails with "unknown identifier mul_inv_cancel":** the current Mathlib uses a different name. Common alternatives: `mul_right_inv`, `mul_inv_self`. Run:
```bash
cd /c/Users/mihirp/rubiks-cube-game
lake env lean --run <(echo 'open Cube in #check @mul_inv_cancel')
```
or open Lean's editor docs, or search for `theorem.*_inv.*= 1` in Mathlib source. Substitute the correct name in both the proof and the `NewTheorem` directive.

- [ ] **Step 6: Verify in browser**

Refresh and click Tutorial → Level 2. Type the proof (`exact mul_inv_cancel U`) into the editor area. Verify the green check appears.

- [ ] **Step 7: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Levels/Tutorial/L02_InverseCancel.lean Game/Levels/Tutorial.lean
git commit -m "Level 2 (Tutorial.inverseCancel): U * U⁻¹ = 1 by mul_inv_cancel"
```

---

## Task 13: Level 3 — `(U * R) * F = U * (R * F)` by `rw [mul_assoc]`

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L03_Assoc.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean`

- [ ] **Step 1: Write the level with `sorry`**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L03_Assoc.lean`
Content:
```lean
import GameServer
import Game.Algebra.Cube

open Cube

World "Tutorial"
Level 3
Title "Associativity"

Introduction "
When you do three moves in a row — say `U`, then `R`, then `F` — it doesn't
matter how you mentally group them. \"(U then R) then F\" produces the same
final cube state as \"U then (R then F)\".

This is **associativity**: `(U * R) * F = U * (R * F)`. It's a group axiom,
and Mathlib calls it `mul_assoc`.

A new tactic: **`rw`** (rewrite). Given a proof of an equation `a = b`, the
tactic `rw [h]` finds occurrences of `a` in the goal and replaces them with
`b`. Here we'll rewrite using `mul_assoc`, which says
`mul_assoc a b c : (a * b) * c = a * (b * c)` — exactly the shape of our goal.

```
rw [mul_assoc]
```

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.assoc : (U * R) * F = U * (R * F) := by
  sorry

Conclusion "
Associativity is what lets us write sequences of moves without parentheses.
From now on, `U * R * F` unambiguously means a specific cube state.
"

NewTactic rw
NewTheorem mul_assoc
```

- [ ] **Step 2: Add the import**

Modify `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean`:
```lean
import Game.Levels.Tutorial.L01_Identity
import Game.Levels.Tutorial.L02_InverseCancel
import Game.Levels.Tutorial.L03_Assoc

-- (rest unchanged)
```

- [ ] **Step 3: Build to verify the statement type-checks**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds with one `sorry` warning.

- [ ] **Step 4: Replace `sorry` with the real proof**

```lean
Statement Tutorial.assoc : (U * R) * F = U * (R * F) := by
  rw [mul_assoc]
```

- [ ] **Step 5: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds.

- [ ] **Step 6: Verify in browser**

Refresh, navigate to Level 3, type `rw [mul_assoc]`, verify green check.

- [ ] **Step 7: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Levels/Tutorial/L03_Assoc.lean Game/Levels/Tutorial.lean
git commit -m "Level 3 (Tutorial.assoc): (U*R)*F = U*(R*F) by mul_assoc"
```

---

## Task 14: Level 4 — `U⁻¹ * (U * R) = R` by `rw [← mul_assoc, inv_mul_cancel, one_mul]`

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L04_Cancel.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean`

- [ ] **Step 1: Write the level with `sorry`**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L04_Cancel.lean`
Content:
```lean
import GameServer
import Game.Algebra.Cube

open Cube

World "Tutorial"
Level 4
Title "Cancellation"

Introduction "
Here's a slightly longer proof. We want to show that `U⁻¹ * (U * R) = R`:
if you do `U`, then `R`, then undo `U` first... the `U⁻¹` and the `U`
cancel, leaving just `R`.

But there's a wrinkle: the way Lean writes the goal, `U⁻¹` is on the *left*
and there's a parenthesis between it and the `U`. To cancel them, we first
need to **re-associate**, moving the `U⁻¹ * U` next to each other.

The new theorems for this level:

- `inv_mul_cancel a : a⁻¹ * a = 1` — the **left** inverse axiom (we used
  the right-inverse `mul_inv_cancel` in Level 2).
- `one_mul a : 1 * a = a` — multiplying by identity on the left does nothing.

A new trick with `rw`: writing `rw [← h]` rewrites *backwards* (right-to-left
instead of left-to-right). For `mul_assoc`, `rw [mul_assoc]` would rewrite
`(a*b)*c` into `a*(b*c)`; `rw [← mul_assoc]` does the opposite — it rewrites
`a*(b*c)` into `(a*b)*c`, which is exactly what we need here.

The full proof:
```
rw [← mul_assoc, inv_mul_cancel, one_mul]
```

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.cancel : U⁻¹ * (U * R) = R := by
  sorry

Conclusion "
Three rewrites in one line. `rw [a, b, c]` is shorthand for `rw [a]; rw [b]; rw [c]`.
"

NewTheorem inv_mul_cancel one_mul
```

- [ ] **Step 2: Add the import**

Add `import Game.Levels.Tutorial.L04_Cancel` to `Game/Levels/Tutorial.lean`.

- [ ] **Step 3: Build to verify the statement type-checks**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds with one `sorry` warning.

- [ ] **Step 4: Replace `sorry` with the real proof**

```lean
Statement Tutorial.cancel : U⁻¹ * (U * R) = R := by
  rw [← mul_assoc, inv_mul_cancel, one_mul]
```

- [ ] **Step 5: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds.

**If `inv_mul_cancel` isn't found:** try `mul_left_inv` or `inv_mul_self`. The pattern matches Step 5 of Task 12 — substitute and re-run.

- [ ] **Step 6: Verify in browser**

Refresh, navigate to Level 4, type the proof, verify green check.

- [ ] **Step 7: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Levels/Tutorial/L04_Cancel.lean Game/Levels/Tutorial.lean
git commit -m "Level 4 (Tutorial.cancel): U⁻¹*(U*R) = R via re-associate + cancel + one_mul"
```

---

## Task 15: Level 5 — `(U * R) * (R⁻¹ * U⁻¹) = 1` (the payoff lemma)

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L05_Payoff.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial.lean`

- [ ] **Step 1: Write the level with `sorry`**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L05_Payoff.lean`
Content:
```lean
import GameServer
import Game.Algebra.Cube

open Cube

World "Tutorial"
Level 5
Title "The Reversal Theorem"

Introduction "
The payoff. You're about to prove the principle behind every commutator
trick used to solve a real Rubik's cube: **the inverse of a sequence of
moves is its reversal, with each move individually inverted.**

Concretely: doing `U`, then `R`, then `R⁻¹`, then `U⁻¹` returns the cube
to where it started.

`(U * R) * (R⁻¹ * U⁻¹) = 1`

The proof chains everything you've learned. Strategy:
1. Re-associate to bring `R` and `R⁻¹` next to each other: `rw [mul_assoc]`.
   After this, the goal looks like `U * (R * (R⁻¹ * U⁻¹)) = 1`.
   But notice the inner part `R * (R⁻¹ * U⁻¹)` still has `R⁻¹` and `U⁻¹`
   grouped together. We need to bring `R⁻¹` next to `R`. So:
2. Re-associate again, this time backwards on the inner pair:
   `rw [← mul_assoc R R⁻¹ U⁻¹]`. After this:
   `U * ((R * R⁻¹) * U⁻¹) = 1`.
3. Cancel `R * R⁻¹` to `1`: `rw [mul_inv_cancel]`. After this:
   `U * (1 * U⁻¹) = 1`.
4. Clean up the `1 *`: `rw [one_mul]`. After this:
   `U * U⁻¹ = 1`.
5. Cancel the outer pair: `rw [mul_inv_cancel]`.

All in one `rw`:
```
rw [mul_assoc, ← mul_assoc R R⁻¹ U⁻¹, mul_inv_cancel, one_mul, mul_inv_cancel]
```

![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
"

Statement Tutorial.payoff : (U * R) * (R⁻¹ * U⁻¹) = 1 := by
  sorry

Conclusion "
**You just proved the algebraic foundation of every speed-cubing technique.**

A commutator `[a, b] = a * b * a⁻¹ * b⁻¹` becomes the identity when `a` and
`b` commute — and is a small \"corrective tweak\" when they nearly commute.
The fact that `(a * b) * (b⁻¹ * a⁻¹) = 1` (which is what you just proved
for `a = U`, `b = R`) generalizes to a theorem about *every* group, and is
the reason commutators are the building blocks of cube solutions.

Stage 1 ends here. A second world — Relations — will introduce the *actual*
Rubik's cube relations like `U⁴ = 1`, and show how the free-group algebra
you've been working with becomes the concrete cube group.
"
```

(Note: no `NewTactic` or `NewTheorem` — this level uses only things introduced in earlier levels.)

- [ ] **Step 2: Add the import**

Add `import Game.Levels.Tutorial.L05_Payoff` to `Game/Levels/Tutorial.lean`.

- [ ] **Step 3: Build to verify the statement type-checks**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds with one `sorry` warning.

- [ ] **Step 4: Replace `sorry` with the real proof**

```lean
Statement Tutorial.payoff : (U * R) * (R⁻¹ * U⁻¹) = 1 := by
  rw [mul_assoc, ← mul_assoc R R⁻¹ U⁻¹, mul_inv_cancel, one_mul, mul_inv_cancel]
```

- [ ] **Step 5: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds with no warnings.

**If the proof doesn't go through:** the issue is almost always how Lean unifies the implicit arguments of `mul_assoc` and `mul_inv_cancel`. Try variations in this order:
1. `rw [mul_assoc U R (R⁻¹ * U⁻¹), ← mul_assoc R R⁻¹ U⁻¹, mul_inv_cancel R, one_mul, mul_inv_cancel U]` (fully explicit args)
2. `simp [mul_assoc, mul_inv_cancel, one_mul]` (let `simp` figure it out — but only acceptable as a fallback since it doesn't teach the tactic story)
3. The structural strategy is fixed (associativity → cancel → one_mul → cancel); only the literal `rw` form may need tweaking.

If you used a fallback (`simp`), update the level's Introduction text to reference `simp` and add `NewTactic simp` at the bottom.

- [ ] **Step 6: Verify in browser**

Refresh, navigate to Level 5, type the proof, verify green check. Then verify the world-complete screen appears with the conclusion text.

- [ ] **Step 7: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Levels/Tutorial/L05_Payoff.lean Game/Levels/Tutorial.lean
git commit -m "Level 5 (Tutorial.payoff): (U*R)*(R⁻¹*U⁻¹) = 1 — the reversal theorem"
```

---

## Task 16: Add `Game/Doc/Tactics.lean` (tactic docstrings for the help panel)

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Doc\Tactics.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game.lean` (add import)

- [ ] **Step 1: Write the doc file**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Doc\Tactics.lean`
Content:
```lean
import GameServer

/-- `rfl` closes a goal of the form `a = a`. It is short for *reflexivity*. -/
TacticDoc rfl

/-- `exact e` closes the current goal when `e` has exactly the goal's type.
    Useful for finishing a proof with a known theorem applied to specific
    arguments, e.g. `exact mul_inv_cancel U`. -/
TacticDoc exact

/-- `rw [h]` rewrites the goal using the equation proved by `h` (left to right).
    `rw [← h]` rewrites right to left. `rw [h₁, h₂, h₃]` chains multiple
    rewrites in order. -/
TacticDoc rw
```

- [ ] **Step 2: Add the import to `Game.lean`**

Modify `C:\Users\mihirp\rubiks-cube-game\Game.lean`. After the existing imports, add:
```lean
import Game.Doc.Tactics
```
(Place it before `import Game.Levels.Tutorial` for consistency.)

- [ ] **Step 3: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds.

- [ ] **Step 4: Verify in browser**

Refresh, navigate to any level, open the tactic-help side panel, click `rfl` / `exact` / `rw`. Expected: each shows the corresponding docstring text.

- [ ] **Step 5: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Doc/Tactics.lean Game.lean
git commit -m "Tactic docstrings for rfl, exact, rw (in-game help panel)"
```

---

## Task 17: Add `Game/Doc/Theorems.lean` (theorem docstrings for the help panel)

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\Game\Doc\Theorems.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game.lean` (add import)

- [ ] **Step 1: Write the doc file**

Path: `C:\Users\mihirp\rubiks-cube-game\Game\Doc\Theorems.lean`
Content:
```lean
import GameServer
import Game.Algebra.Cube

/-- `mul_inv_cancel a : a * a⁻¹ = 1` — every group element times its
    inverse on the right is the identity. -/
TheoremDoc mul_inv_cancel as "mul_inv_cancel" in "Group"

/-- `inv_mul_cancel a : a⁻¹ * a = 1` — every group element's inverse times
    itself (on the left) is the identity. -/
TheoremDoc inv_mul_cancel as "inv_mul_cancel" in "Group"

/-- `mul_assoc a b c : (a * b) * c = a * (b * c)` — multiplication in
    a group is associative. -/
TheoremDoc mul_assoc as "mul_assoc" in "Group"

/-- `one_mul a : 1 * a = a` — multiplying by the identity on the left
    leaves the element unchanged. -/
TheoremDoc one_mul as "one_mul" in "Group"
```

If the Mathlib names were substituted in Tasks 12/14 (e.g., `mul_right_inv` instead of `mul_inv_cancel`), make the same substitution here.

- [ ] **Step 2: Add the import to `Game.lean`**

Modify `C:\Users\mihirp\rubiks-cube-game\Game.lean`. Add:
```lean
import Game.Doc.Theorems
```
(Place it next to `import Game.Doc.Tactics`.)

- [ ] **Step 3: Build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build
```
Expected: succeeds.

- [ ] **Step 4: Verify in browser**

Refresh, navigate to a level (e.g., Level 2), open the theorem-help side panel, click `mul_inv_cancel`. Expected: shows the docstring.

- [ ] **Step 5: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Doc/Theorems.lean Game.lean
git commit -m "Theorem docstrings for mul_inv_cancel, inv_mul_cancel, mul_assoc, one_mul"
```

---

## Task 18: Write `README.md`

**Files:**
- Create: `C:\Users\mihirp\rubiks-cube-game\README.md`

- [ ] **Step 1: Write the README**

Path: `C:\Users\mihirp\rubiks-cube-game\README.md`
Content:
```markdown
# The Rubik's Cube Group Game

A local Lean 4 game in the style of the [Natural Number Game](https://adam.math.hhu.de/#/g/leanprover-community/nng4),
teaching abstract group theory through Rubik's cube moves.

**Stage 1** delivers one playable world ("Tutorial") with 5 levels. The cube
algebra is modeled as a free group on 6 face generators (U / D / L / R / F / B);
levels build from `rfl` through chained `rw` rewrites, finishing with the
algebraic foundation of every commutator-based solving technique:
`(U * R) * (R⁻¹ * U⁻¹) = 1`.

The top-level Lean package is named `Game` (the lean4game framework's
convention). The game's display name lives only in the `Title` directive
inside `Game.lean`, not in the package name.

## Run it locally

You need [elan](https://github.com/leanprover/elan) (Lean version manager)
plus Node.js + npm. On a fresh machine:

1. Install elan: see https://github.com/leanprover/elan/releases.
2. Clone the lean4game dev server next to this repo:
   ```
   cd ..
   git clone https://github.com/leanprover-community/lean4game.git
   cd lean4game && npm install
   ```
3. Build this game (in this directory):
   ```
   lake update -R
   lake exe cache get
   lake build
   ```
   First-time Mathlib download is ~5 min; subsequent builds are seconds.
4. Start the dev server (in the sibling lean4game directory):
   ```
   cd ../lean4game
   npm start
   ```
5. Open http://localhost:3000/#/g/local/rubiks-cube-game

## Project layout

See `docs/superpowers/specs/2026-06-12-rubiks-cube-game-design.md` for the
full architectural spec.

```
rubiks-cube-game/
├── Game.lean                          # root: imports, metadata, MakeGame
├── Game/
│   ├── Algebra/Cube.lean              # Face, Cube := FreeGroup Face
│   ├── Doc/                           # tactic + theorem docstrings
│   └── Levels/
│       ├── Tutorial.lean              # world declaration
│       └── Tutorial/L01–L05.lean      # the five levels
├── images/cube-placeholder.png        # placeholder cube illustration
└── docs/superpowers/                  # spec + implementation plan
```

## Roadmap

Stage 1 (this) → 1 world, 5 levels, placeholder image, no 3D.
Stages 2+ are sketched in §13 of the spec — eventually ~10–12 worlds spanning
abstract algebra, the cube's permutation representation, commutator-based
solving theory, and the cube-group counting theorem (|G| = 4.3 × 10¹⁹).
```

- [ ] **Step 2: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add README.md
git commit -m "README: one-paragraph description + setup instructions"
```

---

## Task 19: Final acceptance-criteria sweep

**Files:** none changed (verification only)

Walk the spec's §2 acceptance criteria one by one.

- [ ] **Step 1: Acceptance #1 — clean `lake build`**

```bash
cd /c/Users/mihirp/rubiks-cube-game
lake build 2>&1 | tee /tmp/build-output.txt
echo "---"
grep -i "sorry\|warning\|error" /tmp/build-output.txt | head -50
```
Expected: exits 0. The grep should produce **no** `sorry` warnings and no `"used but not introduced"` warnings. Other innocuous Mathlib-side warnings are acceptable.

- [ ] **Step 2: Acceptance #2 — dev server serves the game**

If `npm start` is not still running from earlier tasks, restart it:
```bash
cd /c/Users/mihirp/lean4game
npm start
```
Open `http://localhost:3000/#/g/local/rubiks-cube-game` in a browser.

Verify:
- Title shown: "The Rubik's Cube Group Game"
- Cover image: the placeholder cube renders on the title screen
- "Tutorial" world is the only world, clickable

- [ ] **Step 3: Acceptance #3 — complete each level interactively**

Click into Tutorial. For each of L01 through L05, type the intended proof from the spec's §6.2 table (or the substituted version after Task 12/14/15's adjustments) and verify:
- Proof closes the goal (green check)
- "Next level" advances correctly

- [ ] **Step 4: Acceptance #4 — world-complete screen**

After finishing L05, verify the framework shows a world-complete indicator with the Conclusion text from L05.

- [ ] **Step 5: Acceptance #5 — placeholder image renders in three places**

Confirm visible cube image in:
- Title screen (CoverImage)
- Tutorial world entry (World Image)
- At least one level's instruction text (markdown embed)

- [ ] **Step 6: Tag the stage-1 release**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git tag -a stage-1-complete -m "Stage 1 complete: 1 world, 5 levels, placeholder image"
git log --oneline | head -25
```
Expected: tag created. The log shows the full sequence of commits.

- [ ] **Step 7: Final commit (none required)**

Stage 1 is shipped. No more code changes.

---

## What's intentionally not in this plan

Per the spec's §3 (out of scope):
- No live 3D cube — stage 2.
- No per-level distinct images — stage 2.
- No second world, no relations (`U⁴ = 1`), no homomorphism, no cubie model — stages 3+.
- No CI, no test suite beyond `lake build`.
- No deployment to adam.math.hhu.de — local only.
- No hints / branches / templates inside level proofs — stage-2 polish.

If you (the implementer) feel an urge to add any of these "while we're here," resist. The spec calls them out specifically as cut points to keep stage 1 shippable.
