# The Rubik's Cube Group Game — Stage 2 Design

**Status:** approved (2026-06-12)
**Scope:** stage 2 of a multi-stage project
**Builds on:** stage 1 (committed to git, tag `stage-1-complete`)
**Repositories touched:** `C:\Users\mihirp\rubiks-cube-game` (5 file edits) + `C:\Users\mihirp\lean4game` (3 files: 1 new component, 1 modification, 1 dep bump)

## 1. Goal

Add an animated 3D Rubik's cube to each Tutorial level's introduction panel.
On level load, the cube auto-plays the lemma's move sequence (e.g., L05's
`(U * R) * (R⁻¹ * U⁻¹) = 1` plays as U → R → R⁻¹ → U⁻¹), making the abstract
algebra physical. The user can drag-rotate to inspect; they cannot yet twist
the cube interactively — that's stage 3.

This is scope "A" from the brainstorming session: **animated playback only**,
not the interactive proof-coupled cube. Stage 2's purpose is to nail the
React/Three.js integration with lean4game's frontend so stage 3 can add
interactivity without throwing any work away.

## 2. Stage 2 acceptance criteria

A reviewer can verify stage 2 by walking this checklist:

1. `cd lean4game && npm install && npm start` succeeds. Server still serves
   the game at `http://localhost:3000/#/g/local/rubiks-cube-game`.
2. Opening Tutorial L02 / L03 / L04 / L05 shows a 3D Rubik's cube in the
   intro panel where the placeholder PNG used to be. The cube auto-plays the
   lemma's move sequence and ends at its final state.
3. L01 (identity) shows a static solved cube — no animation, no errors.
4. After playback ends, a "Replay" button overlay (lower-right of cube
   canvas) appears. Clicking it replays the sequence from solved.
5. The user can drag the cube with the mouse to rotate the camera view.
6. `lake build` in the game directory stays clean — only the level
   Introduction strings changed.
7. The existing proof-submission flow still works (typing `rfl`, Execute,
   level completes).

## 3. Out of scope (deferred to stage 3+)

- No interactive twisting — user watches, doesn't perform moves.
- No cube state synced to proof state — cube animation runs independently
  of the editor.
- No cube state persistence across navigation — each level (re)plays from
  solved.
- No mobile / touch optimization.
- No accessibility (reduced motion, keyboard control).
- No `U2` / double-turn / slice / wide / rotation move syntax.
- No replacement of the world-level center image — that's its own
  framework-managed `<img>` tag, not markdown-rendered.
- No tests beyond visual verification in the browser.
- No bundle-size optimization (Three.js ≈ 600KB gzipped; we accept it).

## 4. Architectural decisions (locked in via brainstorming)

| Decision | Value | Why |
|---|---|---|
| Integration approach | **(a) markdown interception** in `client/src/components/markdown.tsx` | Smallest surface area; no GameServer backend changes; isolated to ~10 lines of frontend code. |
| Move source | **(c) parse Statement** — *deferred to follow-up*; **(a) sentinel URL** in markdown for stage 2 | Statement-auto-extraction is implemented as a utility but levels use explicit sentinels for clarity in v1. Auto-extract becomes a layered enhancement. |
| 3D library | `three` + `@react-three/fiber` + `@react-three/drei` | r3f integrates cleanly with React 18 + Vite; drei provides `<OrbitControls>` for free; standard stack. |
| Embed location | Replace the existing intro markdown image (the `![cube placeholder](images/cube-placeholder.png)` line) | Minimal disruption to lean4game's three-pane layout; the spatial slot exists already. |
| Cube size | ~280 × 280 px | Fits the left intro panel without making the panel scroll-heavy. |
| Playback | Auto-play once on level load + Replay button overlay | No infinite loop (visually noisy); explicit replay matches NNG's "ponder, then re-attempt" rhythm. |
| Animation speed | 500ms per quarter turn, ease-in-out | Slow enough to follow, fast enough not to bore a speedcuber audience. |
| Camera | Fixed isometric default (~30° pitch / 45° yaw); free drag-rotate via `<OrbitControls enablePan={false} enableZoom={false}>` | Default angle is unambiguous; user can inspect but not break the framing. |
| Color scheme | Standard western (white top / yellow bottom / red front / orange back / green right / blue left) | Universal cube convention; audience expects it. |

## 5. Component architecture

### File tree (in lean4game)

```
lean4game/client/src/components/
├── markdown.tsx                    # modified — ~10 lines added
└── RubiksCube3D/
    ├── index.tsx                   # the React component (~120 lines)
    ├── cube-state.ts               # CubeState type + applyMove + initialState
    ├── parse-moves.ts              # parseMoves function
    └── cube-mesh.tsx               # the 27-cubie THREE primitives
```

### Component shape

```tsx
type RubiksCube3DProps = {
  moves: string       // e.g., "U U' R F' R'" or "U,R,R',U'"
  altText?: string    // for screen readers — falls through from the markdown alt
}

<RubiksCube3D moves="..." />
│
├── <Canvas>                        // @react-three/fiber root
│   ├── <OrbitControls />           // drei
│   ├── <ambientLight />            // soft fill
│   ├── <directionalLight />        // key light, ~45° angle
│   │
│   └── <CubeMesh state={state} animatingFace={face} progress={t} />
│       │
│       └── 27 × <Cubie position rotation />
│           └── <mesh>
│               <boxGeometry args={[0.95, 0.95, 0.95]} />
│               <meshStandardMaterial color={faceColor} />  // ×6 per cubie
│
└── <ReplayButton onClick={replay} />  // absolutely positioned overlay
```

### Cube data model

```ts
type Cubie = {
  position: [number, number, number]  // logical position, ±1 / 0 on each axis
  rotation: Quaternion                  // current orientation
}

type CubeState = Cubie[]               // length 27
```

A face turn (e.g., `U`) selects all cubies with `y === 1` and applies a 90°
rotation around the Y axis to their positions and orientations.

### Animation model

For each 500ms quarter-turn window:
1. Take the 9 cubies in the selected face.
2. Group them into a temporary `THREE.Group`.
3. Rotate the group from 0° → 90° around the face axis with ease-in-out.
4. On completion, "commit" — pop cubies back out of the group with final
   positions and orientations baked in.

This is the standard three.js cube-renderer technique. The naïve alternative
(per-cubie quaternion interpolation) duplicates work and has subtle bugs
around shared edge cubies.

The animation loop lives in a React state machine driven by `useFrame` from
r3f: `idle → animating(face, t) → idle → animating(nextFace, t) → ... → done`.
When `moves` finishes, the Replay button reappears.

### Move parser

`parseMoves(input: string): Move[]` — accepts both URL-safe and Lean-source
forms:

| Input token | Parsed |
|---|---|
| `U` / `D` / `L` / `R` / `F` / `B` | `{face, dir: 'cw'}` |
| `U'` / `Uinv` / `U⁻¹` | `{face: 'U', dir: 'ccw'}` |
| Separators: space, comma | sequence delimiter |

Unparseable tokens are skipped with a `console.warn`. Stage 2 does not
support `U2` (double turn), `M/E/S` (slice), `u/r/f` (wide), or `x/y/z`
(whole-cube rotation) — added in later stages when the math actually needs
them.

## 6. Markdown integration

The `client/src/components/markdown.tsx` modification adds a `components`
prop to the existing `<ReactMarkdown>` invocation. The custom `<img>`
renderer detects sentinel URLs that start with `cube:` and substitutes our
component:

```tsx
import { RubiksCube3D } from './RubiksCube3D'
import type { Components } from 'react-markdown'

const components: Components = {
  img: ({ src, alt }) => {
    if (typeof src === 'string' && src.startsWith('cube:')) {
      const moves = decodeURIComponent(src.slice('cube:'.length))
      return <RubiksCube3D moves={moves} altText={alt ?? ''} />
    }
    return <img src={src} alt={alt} />
  }
}
```

The existing URL rewrite (`images/X.png` → `data/<gameId>/images/X.png`)
is preserved untouched; cube sentinels never start with `images/`, so they
don't get rewritten.

## 7. Per-level changes

Each Tutorial level's `Introduction` string gets one line swapped — the
placeholder image becomes a cube sentinel:

```
- ![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
+ ![cube animation](cube:<moves>)
```

| Level | Goal | Sentinel |
|---|---|---|
| L01 — Identity | `(1 : Cube) = 1` | `cube:` *(empty → static solved cube)* |
| L02 — InverseCancel | `U * U⁻¹ = 1` | `cube:U,U'` |
| L03 — Assoc | `(U * R) * F = U * (R * F)` | `cube:U,R,F` |
| L04 — Cancel | `U⁻¹ * (U * R) = R` | `cube:U',U,R` |
| L05 — Payoff | `(U * R) * (R⁻¹ * U⁻¹) = 1` | `cube:U,R,R',U'` |

The placeholder PNG (`images/cube-placeholder.png`) stays in the repo —
it's still referenced by `CoverImage` in `Game.lean` and `Image` in
`Game/Levels/Tutorial.lean` (the world-level image). Those don't go
through markdown rendering; they're framework-managed `<img>` tags and
keep working as-is.

## 8. Risk register

| Risk | Likelihood | Mitigation |
|---|---|---|
| Three.js bundle adds ~600KB gzipped, slower first load | medium | Accept for stage 2. Optional follow-up: `React.lazy` gating so cost is paid only when a cube sentinel is detected. |
| `parseMoves` chokes on an unanticipated sentinel form | low | Component degrades to static cube + console warning; level still loads. |
| r3f + react-markdown + Vite interaction breaks on first integration | medium-low | r3f is well-known with Vite; SPA-only (no SSR) avoids common pitfalls. |
| `<OrbitControls>` steals scroll/keyboard events from the rest of the page | medium | Configure `enablePan={false} enableZoom={false}` — drag-rotate only. Verified during browser acceptance. |
| Quaternion math bug on chained moves (cubie ends up wrong position) | medium | Visual verification catches this immediately — each level's sequence is short and the final state is known (solved for L01/L02/L05; non-solved but predictable for L03/L04). |
| Future lean4game upstream changes to `markdown.tsx` cause merge conflicts | low | Our edit is isolated to one `components` prop; small conflict surface even after heavy upstream refactors. |
| Mid-implementation discovery that `cube:` sentinel breaks react-markdown's URL parsing (it might reject non-http schemes) | medium | If so, fall back to a data-URL sentinel (`data:cube,U,R`) or a non-image markdown form like a backticked code span the renderer picks up. Implementation-time decision. |

## 9. Stage 3 cut points (informational only)

The architecture is designed so stage 3 (C — interactive cube wired to
proofs) inherits cleanly:

- **`RubiksCube3D` is reused.** Stage 3 adds an `onMove?: (move: string) => void` prop. When the user drags to perform a face turn, the cube fires `onMove("U")` and a hook in the lean4game editor injects the corresponding tactic into the proof buffer.
- **The move parser is reused.** Stage 3 reads moves the user drags AND moves the user types in the editor through the same parser.
- **The markdown integration point is unchanged.** Stage 3 adds an optional second sentinel form like `cube-interactive:<initial-moves>`.
- **`parseMoves` absorbs `U2`, slice, wide, and rotation moves when stage 3 actually needs them.** No retroactive support required.
- **Three.js / r3f / drei deps are already installed.** Stage 3 doesn't add npm dependencies (unless adding gesture libraries).

Nothing in stage 2 becomes throwaway when we add stage 3. Clean inheritance.
