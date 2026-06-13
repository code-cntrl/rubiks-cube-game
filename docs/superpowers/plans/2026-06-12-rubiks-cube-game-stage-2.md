# Rubik's Cube Group Game — Stage 2 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add an animated 3D Rubik's cube to each Tutorial level's introduction panel — it auto-plays the lemma's move sequence and supports drag-rotate, with a Replay button.

**Architecture:** Modify the lean4game frontend's `markdown.tsx` (~10 lines added) to intercept a custom image sentinel (`![alt](cube:U,U')`), substituting a new `RubiksCube3D` React component. The component lives at `lean4game/client/src/components/RubiksCube3D/` and uses `@react-three/fiber` + `@react-three/drei` + `three`. Each Tutorial level's `Introduction` markdown swaps the placeholder image for a cube sentinel encoding its move sequence.

**Tech Stack:** React 18 + Vite (already in lean4game), `three` (~0.180), `@react-three/fiber` (~9.x), `@react-three/drei` (~10.x).

**Reference spec:** `C:\Users\mihirp\rubiks-cube-game\docs\superpowers\specs\2026-06-12-rubiks-cube-game-stage-2-design.md`

**Two repos touched:**
- `C:\Users\mihirp\lean4game\` — 4 new files in `client/src/components/RubiksCube3D/`, 1 modified (`markdown.tsx`), 1 modified (`client/package.json`)
- `C:\Users\mihirp\rubiks-cube-game\` — 5 level files edited (Introduction strings)

**Working directory throughout:** absolute paths used; `cd` only when explicit.

---

## File map

| Path | Responsibility |
|---|---|
| `C:\Users\mihirp\lean4game\client\package.json` | Adds `three`, `@react-three/fiber`, `@react-three/drei` deps |
| `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\index.tsx` | Public component: orchestrates state, animation loop, Replay button |
| `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\parse-moves.ts` | `parseMoves(input: string): Move[]` — accepts spaces/commas + `U`/`U'`/`U⁻¹`/`Uinv` forms |
| `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\cube-state.ts` | `Move`, `Axis`, `Sign` types; `initialState()`; `applyMove(state, move)` |
| `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\cube-mesh.tsx` | 27-cubie THREE primitives + per-face color logic; animation-aware group |
| `C:\Users\mihirp\lean4game\client\src\components\markdown.tsx` | Modified: adds `components.img` to intercept `cube:` sentinels |
| `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L01_Identity.lean` | Swap placeholder image → `cube:` empty sentinel |
| `…\L02_InverseCancel.lean` | Swap → `cube:U,U'` |
| `…\L03_Assoc.lean` | Swap → `cube:U,R,F` |
| `…\L04_Cancel.lean` | Swap → `cube:U',U,R` |
| `…\L05_Payoff.lean` | Swap → `cube:U,R,R',U'` |

---

## Verification model

- **Compile-time:** TypeScript compiles in lean4game's Vite dev server with zero TS errors related to our new files.
- **Build-time:** `lake build` in rubiks-cube-game stays clean (level Introduction is just a string; framework parser doesn't care about the markdown).
- **Runtime:** Visual checks in the browser at `http://localhost:3000/#/g/local/rubiks-cube-game`. Each Tutorial level's intro panel shows a 3D cube playing the right sequence.

Pure-logic pieces (parser, state transitions) get unit tests via Vitest, which lean4game already has configured.

---

## Task 1: Install npm dependencies

**Files:**
- Modify: `C:\Users\mihirp\lean4game\client\package.json`

- [ ] **Step 1: Check Vitest is configured in lean4game**

```bash
cd /c/Users/mihirp/lean4game
cat client/package.json | grep -E "vitest|@testing-library" || echo "no vitest"
```
Expected: prints lines mentioning vitest (lean4game already uses it). If "no vitest" prints, add `vitest` and `@types/node` to devDependencies in step 2.

- [ ] **Step 2: Install three + react-three-fiber + drei**

```bash
cd /c/Users/mihirp/lean4game/client
npm install three@^0.180.0 @react-three/fiber@^9.0.0 @react-three/drei@^10.0.0
npm install --save-dev @types/three
```
Expected: completes in ~30s. Updates `client/package.json` and `client/package-lock.json`. No peer-dependency errors. If npm warns about peer deps with React 18, accept the warning — these packages work with React 18 despite their stated peer ranges.

- [ ] **Step 3: Verify dev server still boots**

If `npm start` is running (lean4game root), it should hot-reload. Otherwise:
```bash
cd /c/Users/mihirp/lean4game
npm start
```
Wait for `VITE ready` + `Server listening on 8080`. Browse to `http://localhost:3000/#/g/local/rubiks-cube-game` — title screen should render (no cube yet, no regressions).

- [ ] **Step 4: Commit (in lean4game)**

```bash
cd /c/Users/mihirp/lean4game
git add client/package.json client/package-lock.json
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "Add three + react-three-fiber + drei for Rubik's cube component"
```

---

## Task 2: `cube-state.ts` — types and initial state

**Files:**
- Create: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\cube-state.ts`
- Create: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\cube-state.test.ts`

- [ ] **Step 1: Create the directory**

```bash
mkdir -p /c/Users/mihirp/lean4game/client/src/components/RubiksCube3D
```

- [ ] **Step 2: Write the failing test**

Path: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\cube-state.test.ts`
```ts
import { describe, it, expect } from 'vitest'
import { initialState, applyMove } from './cube-state'
import { Quaternion } from 'three'

describe('initialState', () => {
  it('produces 27 cubies', () => {
    expect(initialState()).toHaveLength(27)
  })

  it('every cubie has integer-grid position in {-1, 0, 1}^3', () => {
    for (const c of initialState()) {
      for (const coord of c.position) {
        expect([-1, 0, 1]).toContain(coord)
      }
    }
  })

  it('every cubie starts with identity rotation', () => {
    const identity = new Quaternion()
    for (const c of initialState()) {
      // Quaternion equality via component check (tolerant)
      expect(c.rotation.x).toBeCloseTo(identity.x)
      expect(c.rotation.y).toBeCloseTo(identity.y)
      expect(c.rotation.z).toBeCloseTo(identity.z)
      expect(c.rotation.w).toBeCloseTo(identity.w)
    }
  })
})

describe('applyMove', () => {
  it('U turn: 9 cubies with y === 1 get rotated; the rest unchanged', () => {
    const before = initialState()
    const after = applyMove(before, { face: 'U', dir: 'cw' })
    const movedBefore = before.filter(c => c.position[1] === 1)
    const movedAfter = after.filter(c =>
      // After U, a cubie that WAS at y=1 still is at y=1 (the layer rotates)
      c.position[1] === 1
    )
    expect(movedBefore.length).toBe(9)
    expect(movedAfter.length).toBe(9)
    // The unmoved cubies (y < 1) are pointwise identical
    const unmovedBefore = before.filter(c => c.position[1] < 1)
    const unmovedAfter = after.filter(c => c.position[1] < 1)
    for (let i = 0; i < unmovedBefore.length; i++) {
      expect(unmovedAfter[i].position).toEqual(unmovedBefore[i].position)
    }
  })

  it('U U U U returns the cube to its initial state', () => {
    let state = initialState()
    for (let i = 0; i < 4; i++) {
      state = applyMove(state, { face: 'U', dir: 'cw' })
    }
    const init = initialState()
    for (let i = 0; i < 27; i++) {
      expect(state[i].position).toEqual(init[i].position)
      // Quaternion equivalence after 4 quarter-turns (may be ±1 on w due to representation)
      const dot = Math.abs(state[i].rotation.dot(init[i].rotation))
      expect(dot).toBeCloseTo(1)
    }
  })

  it('U then U⁻¹ returns to initial state', () => {
    let state = initialState()
    state = applyMove(state, { face: 'U', dir: 'cw' })
    state = applyMove(state, { face: 'U', dir: 'ccw' })
    const init = initialState()
    for (let i = 0; i < 27; i++) {
      expect(state[i].position).toEqual(init[i].position)
    }
  })
})
```

- [ ] **Step 3: Run the test, expect failure**

```bash
cd /c/Users/mihirp/lean4game/client
npx vitest run src/components/RubiksCube3D/cube-state.test.ts
```
Expected: FAIL with "Cannot find module './cube-state'".

- [ ] **Step 4: Write the implementation**

Path: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\cube-state.ts`
```ts
import { Quaternion, Vector3 } from 'three'

export type Face = 'U' | 'D' | 'L' | 'R' | 'F' | 'B'
export type Dir = 'cw' | 'ccw'

export type Move = {
  face: Face
  dir: Dir
}

export type Cubie = {
  position: [number, number, number]   // ±1 / 0 on each axis
  rotation: Quaternion
}

export type CubeState = Cubie[]

/** Builds the 27 cubies of a solved cube. Indices not stable; consumers
 *  should match by position. */
export function initialState(): CubeState {
  const cubies: CubeState = []
  for (let x = -1; x <= 1; x++) {
    for (let y = -1; y <= 1; y++) {
      for (let z = -1; z <= 1; z++) {
        cubies.push({
          position: [x, y, z],
          rotation: new Quaternion(),
        })
      }
    }
  }
  return cubies
}

/** Map a face to its rotation axis (unit vector) and the layer it selects. */
const FACE_INFO: Record<Face, { axis: Vector3; layer: (p: [number, number, number]) => boolean }> = {
  U: { axis: new Vector3(0, 1, 0), layer: p => p[1] === 1 },
  D: { axis: new Vector3(0, -1, 0), layer: p => p[1] === -1 },
  R: { axis: new Vector3(1, 0, 0), layer: p => p[0] === 1 },
  L: { axis: new Vector3(-1, 0, 0), layer: p => p[0] === -1 },
  F: { axis: new Vector3(0, 0, 1), layer: p => p[2] === 1 },
  B: { axis: new Vector3(0, 0, -1), layer: p => p[2] === -1 },
}

/** Apply a single quarter-turn move to the state, returning a new state.
 *  Pure: does not mutate the input. */
export function applyMove(state: CubeState, move: Move): CubeState {
  const { axis, layer } = FACE_INFO[move.face]
  // Clockwise when looking from the +axis direction.
  // For the D/L/B faces (axis pointing the negative direction), this means
  // the rotation is around the +axis with a flipped sign.
  const sign = move.dir === 'cw' ? -1 : 1
  // Rotation around the outward face normal. For U the outward normal is +Y;
  // CW (looking down the +Y axis from above) is a negative rotation in
  // right-handed coordinates.
  const angle = (sign * Math.PI) / 2

  return state.map(cubie => {
    if (!layer(cubie.position)) return cubie
    // Rotate the position vector around `axis` by `angle`.
    const pos = new Vector3(...cubie.position).applyAxisAngle(axis, angle)
    const newPos: [number, number, number] = [
      Math.round(pos.x),
      Math.round(pos.y),
      Math.round(pos.z),
    ]
    // Rotate the cubie's orientation: pre-multiply by the same rotation.
    const q = new Quaternion().setFromAxisAngle(axis, angle)
    const newRot = q.clone().multiply(cubie.rotation)
    return { position: newPos, rotation: newRot }
  })
}
```

- [ ] **Step 5: Run tests, expect pass**

```bash
cd /c/Users/mihirp/lean4game/client
npx vitest run src/components/RubiksCube3D/cube-state.test.ts
```
Expected: 4 tests PASS.

**If the rotation-direction tests fail** (a U turn moves the wrong cubies, or doesn't return after 4 turns): flip the `sign` value in the `applyMove` function. The sign of the angle depends on whether you treat "CW" from looking inward or outward. Toggling that one constant fixes it.

- [ ] **Step 6: Commit (in lean4game)**

```bash
cd /c/Users/mihirp/lean4game
git add client/src/components/RubiksCube3D/cube-state.ts client/src/components/RubiksCube3D/cube-state.test.ts
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "RubiksCube3D: cube-state.ts (types, initialState, applyMove) + tests"
```

---

## Task 3: `parse-moves.ts` — the move-string parser

**Files:**
- Create: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\parse-moves.ts`
- Create: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\parse-moves.test.ts`

- [ ] **Step 1: Write the failing test**

Path: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\parse-moves.test.ts`
```ts
import { describe, it, expect } from 'vitest'
import { parseMoves } from './parse-moves'

describe('parseMoves', () => {
  it('parses a single face turn', () => {
    expect(parseMoves('U')).toEqual([{ face: 'U', dir: 'cw' }])
  })

  it('parses U prime (apostrophe)', () => {
    expect(parseMoves("U'")).toEqual([{ face: 'U', dir: 'ccw' }])
  })

  it('parses Uinv (alphabetic form)', () => {
    expect(parseMoves('Uinv')).toEqual([{ face: 'U', dir: 'ccw' }])
  })

  it('parses unicode U⁻¹', () => {
    expect(parseMoves('U⁻¹')).toEqual([{ face: 'U', dir: 'ccw' }])
  })

  it('accepts space-separated sequences', () => {
    expect(parseMoves('U R F')).toEqual([
      { face: 'U', dir: 'cw' },
      { face: 'R', dir: 'cw' },
      { face: 'F', dir: 'cw' },
    ])
  })

  it('accepts comma-separated sequences', () => {
    expect(parseMoves('U,R,F')).toEqual([
      { face: 'U', dir: 'cw' },
      { face: 'R', dir: 'cw' },
      { face: 'F', dir: 'cw' },
    ])
  })

  it('accepts mixed separators and primes', () => {
    expect(parseMoves("U' R F'")).toEqual([
      { face: 'U', dir: 'ccw' },
      { face: 'R', dir: 'cw' },
      { face: 'F', dir: 'ccw' },
    ])
  })

  it('returns empty array for empty input', () => {
    expect(parseMoves('')).toEqual([])
  })

  it('skips unparseable tokens silently', () => {
    expect(parseMoves('U xyz R')).toEqual([
      { face: 'U', dir: 'cw' },
      { face: 'R', dir: 'cw' },
    ])
  })
})
```

- [ ] **Step 2: Run, expect FAIL**

```bash
cd /c/Users/mihirp/lean4game/client
npx vitest run src/components/RubiksCube3D/parse-moves.test.ts
```
Expected: FAIL with "Cannot find module './parse-moves'".

- [ ] **Step 3: Implement the parser**

Path: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\parse-moves.ts`
```ts
import type { Face, Move } from './cube-state'

const FACES = new Set<Face>(['U', 'D', 'L', 'R', 'F', 'B'])

/** Parses a move string into an array of moves.
 *  Accepts forms:
 *    U, U', Uinv, U⁻¹  (face turn / counter-clockwise)
 *  Tokens separated by whitespace or commas.
 *  Unparseable tokens are skipped silently (a `console.warn` is emitted). */
export function parseMoves(input: string): Move[] {
  const tokens = input
    .split(/[\s,]+/)
    .map(t => t.trim())
    .filter(t => t.length > 0)
  const moves: Move[] = []
  for (const token of tokens) {
    const move = parseOne(token)
    if (move) {
      moves.push(move)
    } else {
      console.warn(`[RubiksCube3D] Skipping unparseable move token: ${token}`)
    }
  }
  return moves
}

function parseOne(token: string): Move | null {
  if (token.length === 0) return null
  const head = token[0].toUpperCase()
  if (!FACES.has(head as Face)) return null
  const rest = token.slice(1)
  // Counter-clockwise markers
  if (rest === "'" || rest === '⁻¹' || rest.toLowerCase() === 'inv') {
    return { face: head as Face, dir: 'ccw' }
  }
  // Plain face turn
  if (rest === '') {
    return { face: head as Face, dir: 'cw' }
  }
  return null
}
```

- [ ] **Step 4: Run, expect PASS**

```bash
cd /c/Users/mihirp/lean4game/client
npx vitest run src/components/RubiksCube3D/parse-moves.test.ts
```
Expected: 9 tests PASS.

- [ ] **Step 5: Commit**

```bash
cd /c/Users/mihirp/lean4game
git add client/src/components/RubiksCube3D/parse-moves.ts client/src/components/RubiksCube3D/parse-moves.test.ts
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "RubiksCube3D: parse-moves.ts + tests"
```

---

## Task 4: `cube-mesh.tsx` — static 27-cubie rendering

**Files:**
- Create: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\cube-mesh.tsx`

This task renders a *static* solved cube — no animation yet. We confirm the geometry, materials, and coordinate frame look right before adding animation in Task 5.

- [ ] **Step 1: Write the component**

Path: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\cube-mesh.tsx`
```tsx
import { Group, MeshStandardMaterial } from 'three'
import type { CubeState, Cubie } from './cube-state'
import { useMemo } from 'react'

/** Standard western color scheme. */
const COLORS = {
  U: '#ffffff',   // white (up)
  D: '#ffeb3b',   // yellow (down)
  F: '#ef4444',   // red (front)
  B: '#fb923c',   // orange (back)
  R: '#22c55e',   // green (right) — western convention puts green on right
  L: '#3b82f6',   // blue (left)
  inner: '#1a1a1a', // black for non-visible faces (cubie interiors)
}

/** A single cubie. Six face materials in order:
 *  +X (R), -X (L), +Y (U), -Y (D), +Z (F), -Z (B) */
function Cubie({ cubie }: { cubie: Cubie }) {
  const [x, y, z] = cubie.position
  const materials = useMemo(() => {
    // For each face direction, color it iff the cubie is on that face of the cube
    return [
      new MeshStandardMaterial({ color: x === 1 ? COLORS.R : COLORS.inner }),
      new MeshStandardMaterial({ color: x === -1 ? COLORS.L : COLORS.inner }),
      new MeshStandardMaterial({ color: y === 1 ? COLORS.U : COLORS.inner }),
      new MeshStandardMaterial({ color: y === -1 ? COLORS.D : COLORS.inner }),
      new MeshStandardMaterial({ color: z === 1 ? COLORS.F : COLORS.inner }),
      new MeshStandardMaterial({ color: z === -1 ? COLORS.B : COLORS.inner }),
    ]
  }, [x, y, z])

  return (
    <mesh
      position={cubie.position}
      quaternion={cubie.rotation}
      material={materials}
    >
      <boxGeometry args={[0.95, 0.95, 0.95]} />
    </mesh>
  )
}

export type CubeMeshProps = {
  state: CubeState
  /** If an animation is in progress, the face being rotated and the
   *  progress in [0, 1] of the current quarter-turn. */
  animation?: {
    face: 'U' | 'D' | 'L' | 'R' | 'F' | 'B'
    progressRadians: number
  }
}

/** Renders the 27 cubies, optionally grouping the animating-face cubies
 *  into a rotating `<group>` for smooth animation. */
export function CubeMesh({ state, animation }: CubeMeshProps) {
  // Partition cubies into animating-face vs static
  const ANIM_LAYER: Record<string, (c: Cubie) => boolean> = {
    U: c => c.position[1] === 1,
    D: c => c.position[1] === -1,
    R: c => c.position[0] === 1,
    L: c => c.position[0] === -1,
    F: c => c.position[2] === 1,
    B: c => c.position[2] === -1,
  }
  const animLayerPred = animation ? ANIM_LAYER[animation.face] : null
  const animCubies = animLayerPred ? state.filter(animLayerPred) : []
  const staticCubies = animLayerPred ? state.filter(c => !animLayerPred(c)) : state

  // Animation axis as Euler XYZ rotation
  const animRot: [number, number, number] = useMemo(() => {
    if (!animation) return [0, 0, 0]
    const r = animation.progressRadians
    switch (animation.face) {
      case 'U': return [0, r, 0]
      case 'D': return [0, -r, 0]
      case 'R': return [r, 0, 0]
      case 'L': return [-r, 0, 0]
      case 'F': return [0, 0, r]
      case 'B': return [0, 0, -r]
    }
  }, [animation])

  return (
    <>
      {staticCubies.map((c, i) => <Cubie key={`s${i}`} cubie={c} />)}
      <group rotation={animRot}>
        {animCubies.map((c, i) => <Cubie key={`a${i}`} cubie={c} />)}
      </group>
    </>
  )
}
```

- [ ] **Step 2: Quick TS check — no test yet (mesh is visual)**

```bash
cd /c/Users/mihirp/lean4game/client
npx tsc --noEmit -p .
```
Expected: no errors. If `tsc` is not run in lean4game, the dev server's Vite type-check covers this.

- [ ] **Step 3: Commit**

```bash
cd /c/Users/mihirp/lean4game
git add client/src/components/RubiksCube3D/cube-mesh.tsx
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "RubiksCube3D: cube-mesh.tsx (27-cubie static rendering, animation slot)"
```

---

## Task 5: `index.tsx` — the public component with animation loop

**Files:**
- Create: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\index.tsx`

- [ ] **Step 1: Write the component**

Path: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\index.tsx`
```tsx
import { Canvas, useFrame } from '@react-three/fiber'
import { OrbitControls } from '@react-three/drei'
import { useEffect, useRef, useState } from 'react'
import { initialState, applyMove, type CubeState, type Move } from './cube-state'
import { parseMoves } from './parse-moves'
import { CubeMesh } from './cube-mesh'

const QUARTER_TURN_MS = 500
const PI_OVER_2 = Math.PI / 2

export type RubiksCube3DProps = {
  moves: string
  altText?: string
}

/** Top-level cube component: parses the moves prop, plays them once on
 *  mount, and exposes a Replay button when finished. */
export function RubiksCube3D({ moves, altText }: RubiksCube3DProps) {
  const parsed = parseMoves(moves)

  return (
    <div style={{
      position: 'relative',
      width: 280,
      height: 280,
      margin: '8px auto',
      borderRadius: 6,
      overflow: 'hidden',
      background: '#f3f4f6'
    }} aria-label={altText}>
      <Canvas camera={{ position: [3.2, 3.2, 4.5], fov: 35 }}>
        <ambientLight intensity={0.7} />
        <directionalLight position={[5, 5, 5]} intensity={0.6} />
        <OrbitControls enablePan={false} enableZoom={false} />
        <Player moves={parsed} />
      </Canvas>
    </div>
  )
}

/** Drives the cube state through the move sequence. Renders nothing of its
 *  own — delegates display to <CubeMesh>. */
function Player({ moves }: { moves: Move[] }) {
  const [state, setState] = useState<CubeState>(() => initialState())
  const [moveIdx, setMoveIdx] = useState(0)
  const [progress, setProgress] = useState(0)  // 0..1 within current move
  const [done, setDone] = useState(moves.length === 0)
  const startTimeRef = useRef<number | null>(null)

  // Reset on moves change
  useEffect(() => {
    setState(initialState())
    setMoveIdx(0)
    setProgress(0)
    setDone(moves.length === 0)
    startTimeRef.current = null
  }, [moves])

  useFrame((_, _delta) => {
    if (done || moveIdx >= moves.length) return
    const now = performance.now()
    if (startTimeRef.current === null) startTimeRef.current = now
    const elapsed = now - startTimeRef.current
    const raw = Math.min(elapsed / QUARTER_TURN_MS, 1)
    // Ease-in-out cubic
    const eased = raw < 0.5
      ? 4 * raw * raw * raw
      : 1 - Math.pow(-2 * raw + 2, 3) / 2
    setProgress(eased)
    if (raw >= 1) {
      // Commit this move into the state, advance
      const newState = applyMove(state, moves[moveIdx])
      const nextIdx = moveIdx + 1
      setState(newState)
      setMoveIdx(nextIdx)
      setProgress(0)
      startTimeRef.current = null
      if (nextIdx >= moves.length) setDone(true)
    }
  })

  const animation = (!done && moveIdx < moves.length)
    ? {
        face: moves[moveIdx].face,
        progressRadians: progress * PI_OVER_2 *
          (moves[moveIdx].dir === 'cw' ? -1 : 1),
      }
    : undefined

  return <CubeMesh state={state} animation={animation} />
}
```

(The Replay button is added in Task 6 to keep this task focused.)

- [ ] **Step 2: TS check**

```bash
cd /c/Users/mihirp/lean4game/client
npx tsc --noEmit -p . 2>&1 | head -20
```
Expected: no errors in our new files. Pre-existing lean4game errors (if any) are not ours to fix.

- [ ] **Step 3: Commit**

```bash
cd /c/Users/mihirp/lean4game
git add client/src/components/RubiksCube3D/index.tsx
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "RubiksCube3D: index.tsx (public component with animation loop)"
```

---

## Task 6: Add the Replay button overlay

**Files:**
- Modify: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\index.tsx`

- [ ] **Step 1: Restructure to lift "done" state into RubiksCube3D**

Path: `C:\Users\mihirp\lean4game\client\src\components\RubiksCube3D\index.tsx`

Replace the entire file content with:
```tsx
import { Canvas, useFrame } from '@react-three/fiber'
import { OrbitControls } from '@react-three/drei'
import { useCallback, useEffect, useRef, useState } from 'react'
import { initialState, applyMove, type CubeState, type Move } from './cube-state'
import { parseMoves } from './parse-moves'
import { CubeMesh } from './cube-mesh'

const QUARTER_TURN_MS = 500
const PI_OVER_2 = Math.PI / 2

export type RubiksCube3DProps = {
  moves: string
  altText?: string
}

export function RubiksCube3D({ moves, altText }: RubiksCube3DProps) {
  const parsed = parseMoves(moves)
  const [runId, setRunId] = useState(0)
  const [done, setDone] = useState(parsed.length === 0)
  const replay = useCallback(() => {
    setDone(parsed.length === 0)
    setRunId(id => id + 1)
  }, [parsed.length])

  return (
    <div style={{
      position: 'relative',
      width: 280,
      height: 280,
      margin: '8px auto',
      borderRadius: 6,
      overflow: 'hidden',
      background: '#f3f4f6'
    }} aria-label={altText}>
      <Canvas camera={{ position: [3.2, 3.2, 4.5], fov: 35 }}>
        <ambientLight intensity={0.7} />
        <directionalLight position={[5, 5, 5]} intensity={0.6} />
        <OrbitControls enablePan={false} enableZoom={false} />
        <Player key={runId} moves={parsed} onDone={() => setDone(true)} />
      </Canvas>
      {done && parsed.length > 0 && (
        <button
          onClick={replay}
          aria-label="Replay cube animation"
          style={{
            position: 'absolute',
            bottom: 8,
            right: 8,
            padding: '4px 10px',
            fontSize: 12,
            background: 'rgba(30, 41, 59, 0.9)',
            color: 'white',
            border: 'none',
            borderRadius: 4,
            cursor: 'pointer',
          }}
        >
          ↻ Replay
        </button>
      )}
    </div>
  )
}

function Player({ moves, onDone }: { moves: Move[]; onDone: () => void }) {
  const [state, setState] = useState<CubeState>(() => initialState())
  const [moveIdx, setMoveIdx] = useState(0)
  const [progress, setProgress] = useState(0)
  const startTimeRef = useRef<number | null>(null)
  const finishedRef = useRef(false)

  useEffect(() => {
    // Player is keyed on runId by parent — this effect runs once per mount.
    if (moves.length === 0) {
      finishedRef.current = true
      onDone()
    }
  }, [moves, onDone])

  useFrame(() => {
    if (finishedRef.current) return
    if (moveIdx >= moves.length) return
    const now = performance.now()
    if (startTimeRef.current === null) startTimeRef.current = now
    const elapsed = now - startTimeRef.current
    const raw = Math.min(elapsed / QUARTER_TURN_MS, 1)
    const eased = raw < 0.5
      ? 4 * raw * raw * raw
      : 1 - Math.pow(-2 * raw + 2, 3) / 2
    setProgress(eased)
    if (raw >= 1) {
      const newState = applyMove(state, moves[moveIdx])
      const nextIdx = moveIdx + 1
      setState(newState)
      setMoveIdx(nextIdx)
      setProgress(0)
      startTimeRef.current = null
      if (nextIdx >= moves.length) {
        finishedRef.current = true
        onDone()
      }
    }
  })

  const inflight = moveIdx < moves.length && !finishedRef.current
  const animation = inflight
    ? {
        face: moves[moveIdx].face,
        progressRadians: progress * PI_OVER_2 *
          (moves[moveIdx].dir === 'cw' ? -1 : 1),
      }
    : undefined

  return <CubeMesh state={state} animation={animation} />
}
```

The key change: `<Player key={runId} ... />` — incrementing `runId` remounts the player, which resets all state including the initial cube.

- [ ] **Step 2: TS check**

```bash
cd /c/Users/mihirp/lean4game/client
npx tsc --noEmit -p . 2>&1 | head -10
```
Expected: no errors in our files.

- [ ] **Step 3: Commit**

```bash
cd /c/Users/mihirp/lean4game
git add client/src/components/RubiksCube3D/index.tsx
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "RubiksCube3D: Replay button (remounts Player via runId key)"
```

---

## Task 7: Modify `markdown.tsx` to intercept `cube:` sentinels

**Files:**
- Modify: `C:\Users\mihirp\lean4game\client\src\components\markdown.tsx`

- [ ] **Step 1: Read the file to understand the existing structure**

```bash
cd /c/Users/mihirp/lean4game/client/src/components
cat markdown.tsx
```
Expected: a ~30-line file using `ReactMarkdown` with `remarkPlugins` etc. Read the structure to find the `<ReactMarkdown>` invocation.

- [ ] **Step 2: Edit the file to add the custom `components` prop**

Path: `C:\Users\mihirp\lean4game\client\src\components\markdown.tsx`

Add at the top of the file (after existing imports):
```tsx
import { RubiksCube3D } from './RubiksCube3D'
import type { Components } from 'react-markdown'
```

Add this constant near the top (after imports):
```tsx
const markdownComponents: Components = {
  img: ({ src, alt }) => {
    if (typeof src === 'string' && src.startsWith('cube:')) {
      const moves = decodeURIComponent(src.slice('cube:'.length))
      return <RubiksCube3D moves={moves} altText={alt ?? ''} />
    }
    return <img src={src} alt={alt ?? ''} />
  },
}
```

Locate the existing `<ReactMarkdown ...>` invocation (around line 25-32 per the prior survey). Add `components={markdownComponents}` to its prop list. The result should look like:
```tsx
<ReactMarkdown
  // ... existing props (remarkPlugins, rehypePlugins, etc.)
  components={markdownComponents}
>
  {children}
</ReactMarkdown>
```

- [ ] **Step 3: Verify the dev server hot-reloads cleanly**

If `npm start` is running, save the file — Vite will hot-reload. Check the browser tab and the npm start terminal for errors. Open any level page — existing image embeds (the placeholder cube on title screen and world image) should still render normally. No cube yet (no level uses the sentinel).

If errors appear:
- "Cannot find module './RubiksCube3D'" → check Task 5/6 were committed in lean4game's git, and that `client/src/components/RubiksCube3D/index.tsx` exists.
- TypeScript errors about `Components` type → ensure `@types/react-markdown` matches lean4game's `react-markdown` version (10.x).

- [ ] **Step 4: Commit**

```bash
cd /c/Users/mihirp/lean4game
git add client/src/components/markdown.tsx
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "markdown.tsx: intercept cube: sentinel URLs, render RubiksCube3D"
```

---

## Task 8: Update L02 Introduction to use the cube sentinel

**Files:**
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L02_InverseCancel.lean`

We swap L02 first because it's the simplest visual test (U then U⁻¹ returns to solved). Verify it works before doing the other levels.

- [ ] **Step 1: Edit L02**

In `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L02_InverseCancel.lean`, replace:
```
![cube placeholder — stage 2 will show the actual move](images/cube-placeholder.png)
```
with:
```
![U then U⁻¹ — they cancel](cube:U,U')
```

- [ ] **Step 2: Lake build verifies the level still compiles**

```bash
cd /c/Users/mihirp/rubiks-cube-game
export PATH="/c/Users/mihirp/AppData/Local/Microsoft/WinGet/Links:$PATH"
lake build
```
Expected: clean build. The `Introduction` string is opaque to the framework — it accepts any markdown content.

- [ ] **Step 3: Verify in browser**

Open `http://localhost:3000/#/g/local/rubiks-cube-game/world/Tutorial/level/2`. Expected:
- Intro panel shows the 3D Rubik's cube canvas where the placeholder image used to be.
- The cube auto-plays: U (rotates up face clockwise), pause, U⁻¹ (rotates back), pause, ends at solved.
- A "↻ Replay" button appears in the lower-right of the canvas.
- Clicking Replay restarts from solved.
- Drag-rotating the canvas changes the view angle.

If the cube doesn't render: check browser console for errors. Most-likely cause: the `cube:` URL is being mangled by react-markdown's URL parser (some markdown parsers reject non-http schemes). If so, do this fix:
- Convert the `<img>` interception to also accept `cube://U,U'` (double-colon, looks more URL-like)
- Or use a fallback sentinel like `images/_cube/U,U' .png` (relies on the existing `images/` rewrite path)

- [ ] **Step 4: Commit (in game repo)**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Levels/Tutorial/L02_InverseCancel.lean
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "L02: replace placeholder image with cube:U,U' sentinel"
```

---

## Task 9: Update L01, L03, L04, L05 in one pass

**Files:**
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L01_Identity.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L03_Assoc.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L04_Cancel.lean`
- Modify: `C:\Users\mihirp\rubiks-cube-game\Game\Levels\Tutorial\L05_Payoff.lean`

L02 worked, so we trust the integration. Apply the same pattern to the rest in one task.

- [ ] **Step 1: Edit L01**

Replace the placeholder image line with:
```
![identity — no moves performed](cube:)
```
(Empty after the colon → static solved cube.)

- [ ] **Step 2: Edit L03**

Replace with:
```
![U then R then F — three moves, no cancellation](cube:U,R,F)
```

- [ ] **Step 3: Edit L04**

Replace with:
```
![U⁻¹ then U then R — the first two cancel, R remains](cube:U',U,R)
```

- [ ] **Step 4: Edit L05**

Replace with:
```
![U R R⁻¹ U⁻¹ — the reversal returns to solved](cube:U,R,R',U')
```

- [ ] **Step 5: Lake build**

```bash
cd /c/Users/mihirp/rubiks-cube-game
export PATH="/c/Users/mihirp/AppData/Local/Microsoft/WinGet/Links:$PATH"
lake build
```
Expected: clean.

- [ ] **Step 6: Browser verification for each level**

Walk through L01–L05 in the browser:
- L01: static solved cube, no animation, no Replay button.
- L03: U → R → F, ends at a non-solved (but reproducible) state.
- L04: U⁻¹ → U → R, ends with just R applied to a solved cube.
- L05: U → R → R⁻¹ → U⁻¹, ends solved (this is the "payoff" pedagogically).

Each level's intro should also still let you solve the proof (type the tactic, Execute, level completes). The cube panel doesn't interfere with the editor.

- [ ] **Step 7: Commit**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git add Game/Levels/Tutorial/L01_Identity.lean Game/Levels/Tutorial/L03_Assoc.lean Game/Levels/Tutorial/L04_Cancel.lean Game/Levels/Tutorial/L05_Payoff.lean
git -c user.email=mihirp@microsoft.com -c user.name=mihirp commit -m "L01/L03/L04/L05: cube sentinels for static + 3 / 3-with-cancellation / payoff"
```

---

## Task 10: Final acceptance sweep

**Files:** none changed (verification only)

Walk the spec's §2 acceptance criteria.

- [ ] **Step 1: Acceptance #1 — lean4game npm install + start**

If a clean state is needed:
```bash
cd /c/Users/mihirp/lean4game
export PATH="/c/Users/mihirp/AppData/Local/Microsoft/WinGet/Links:$PATH"
npm install
npm start
```
Expected: Vite ready, relay listening on 8080, no errors.

- [ ] **Step 2: Acceptance #2 — L02–L05 show 3D cube playing the sequence**

Browser walk-through of L02, L03, L04, L05 confirming each plays its expected sequence. Capture screenshots if useful.

- [ ] **Step 3: Acceptance #3 — L01 shows static solved cube**

Browser check L01. Confirm no animation, no errors in console.

- [ ] **Step 4: Acceptance #4 — Replay button works**

On L02 (after animation ends), click ↻ Replay. Expected: cube resets to solved, plays U then U⁻¹ again.

- [ ] **Step 5: Acceptance #5 — Drag-rotate works**

On any level with cube, click+drag inside the canvas. Expected: camera orbits around the cube. The cube's animation continues smoothly while dragging.

- [ ] **Step 6: Acceptance #6 — `lake build` stays clean**

```bash
cd /c/Users/mihirp/rubiks-cube-game
export PATH="/c/Users/mihirp/AppData/Local/Microsoft/WinGet/Links:$PATH"
lake build 2>&1 | grep -iE "sorry|^warning|^error" | head -10
```
Expected: no `sorry`, no "used but not introduced", no errors.

- [ ] **Step 7: Acceptance #7 — proof submission still works**

On any level (say L02), type `exact mul_inv_cancel U` into the editor, click Execute. Expected: "Level completed! 🎉" appears as before. The cube panel does not interfere.

- [ ] **Step 8: Tag stage 2**

```bash
cd /c/Users/mihirp/rubiks-cube-game
git tag -a stage-2-complete -m "Stage 2 complete: animated 3D cube in each Tutorial level's intro panel"
git log --oneline | head -15
```

---

## What's intentionally not in this plan

Per the spec's §3 (out of scope):
- No interactive twisting (stage 3 / C).
- No proof-coupling (stage 3 / C).
- No mobile / touch optimization.
- No accessibility (reduced-motion, keyboard).
- No `U2` / slice / wide / rotation move syntax.
- No world-image replacement.
- No bundle-size optimization (Three.js stays as-is for stage 2).

If you (the implementer) feel an urge to add any of these "while we're here," resist. Each is called out specifically in the spec as a cut point to keep stage 2 shippable.
