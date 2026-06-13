# GitHub Discussion proposal: lean4game

**Where to post:**
[lean4game Discussions](https://github.com/leanprover-community/lean4game/discussions)
→ "Ideas" category → new discussion.

**Why a discussion before a PR:** the cube renderer touches the
markdown pipeline and proposes a plugin pattern. Worth surfacing the
design before shipping code so maintainers can steer.

---

## Title

**Proposal: custom markdown image-scheme renderers for game-specific visualizations**

## Body

### The pattern

Lots of games would benefit from interactive visualizations in level
intros — not just static images. Examples:

- **Rubik's Cube Group Game**: animated 3D cube rendering move sequences
- **Set Theory Game**: Venn diagram / element-membership pictures
- **Knights and Knaves**: truth tables, island diagrams
- **Linear Algebra Game**: vector diagrams, matrix visualizations
- **Real Analysis Game**: function plots

Today the only path is to fork the client. I have a working fork for
the cube game ([code-cntrl/rubiks-cube-game](https://github.com/code-cntrl/rubiks-cube-game)),
but the fork can't be published through the official `adam.math.hhu.de`
flow — so the hosted version renders my interactive cube panels as
broken images.

### Proposed mechanism

Introduce an extension point in `client/src/components/markdown.tsx`
that maps a custom **URL scheme** (e.g. `cube:`, `venn:`, `plot:`) to
a React component:

```typescript
// client/src/markdown-extensions.ts (new)
export type MarkdownExtension = {
  scheme: string                                    // e.g. "cube"
  render: (payload: string, alt?: string) => JSX.Element
}

export const markdownExtensions: MarkdownExtension[] = []
```

Games register their renderers via a small `extensions.ts` file
co-located with the game (the build pipeline copies the file in via
the existing `client/src/config.json` mechanism, or via a similar
hook).

`markdown.tsx` then intercepts image URLs whose scheme matches a
registered extension, calls the renderer, and falls back to standard
`<img>` rendering for anything else. Concrete: `![alt](cube:U,R,F)`
becomes a call to `markdownExtensions["cube"].render("U,R,F", "alt")`.

### Why a registry, not a plugin import system

- **Build-time only**: no runtime code loading, no security surface.
- **Tree-shakable**: games that don't register anything cost zero
  bundle size.
- **Discoverable**: maintainers can audit every registered extension
  in the registry file at review time.
- **Game-local**: extensions ship in the game's repo, so different
  games can have different visualizations without colliding.

### Migration path for my fork

I can offer two PRs after this discussion settles:

1. **Mechanism PR** to lean4game: the registry, the markdown.tsx
   interception, docs explaining how a game ships its own renderer.
   No new dependencies.
2. **Cube renderer**, shipped in [code-cntrl/rubiks-cube-game](https://github.com/code-cntrl/rubiks-cube-game)
   as an extension consumed via the new mechanism. Brings the
   `three` + `@react-three/fiber` + `@react-three/drei` deps with it,
   in *that* repo, not in lean4game's bundle.

### Separately portable fixes I already have

While building the cube game I also hit and fixed several issues that
look like general lean4game bugs. Happy to send each as its own tiny
PR after the architecture conversation, regardless of how the
extension mechanism settles:

- **Typewriter mode defaults to `false`**: every fresh visit lands in
  raw editor mode, which surprises beginners. Flipping the default to
  `true` matches NNG and most other games.
  ([atom default](https://github.com/leanprover-community/lean4game/blob/main/client/src/store/editor-atoms.ts))
- **`goals.tsx` retry loop on `Game.getProofState`**: accumulates pending
  promises across re-renders, leading to browser OOM crashes on long
  sessions. Simplifying to a single attempt fixes it.
- **"Crashed!" banner misfires on initial level load**: the banner
  triggers when a valid proof state arrives with an `unsolved goals`
  diagnostic, which is normal for fresh proofs. Gating on
  `lastStepHasErrors(proof)` instead resolves it.

### Open questions for maintainers

1. Is the registry-in-game pattern the right shape, or do you want
   plugin loading at runtime?
2. Should the extension file live in the game repo (and be wired in via
   `config.json`) or in a known path the game ships under
   `client/extensions/`?
3. Is there an existing pattern in lean4game I'm missing — e.g. for
   the i18n piece or the cover-image piece — that should inform this?

Happy to spike the mechanism PR once direction is set.

---
