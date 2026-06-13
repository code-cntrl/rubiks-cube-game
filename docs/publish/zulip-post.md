# Zulip post: announcing the Rubik's Cube Group Game

**Stream:** `#lean4game`
**Topic:** `Rubik's Cube Group Game`

---

Hi all,

I built a lean4game project that teaches abstract group theory through
the algebra of Rubik's cube moves: **47 levels across 13 worlds**, no
Mathlib (the cube algebra is hand-rolled in `Game/Algebra/Cube.lean`,
so cold-start is 3–5s instead of 30–60s).

- **Live:** https://adam.math.hhu.de/#/g/code-cntrl/rubiks-cube-game
- **Source:** https://github.com/code-cntrl/rubiks-cube-game

Main story takes you from `rfl` through associativity, the inverse-of-
product theorem, powers, commutators, conjugation, and the cube-
specific axiom `U^4 = 1`. Then four parallel side trips (modular
arithmetic, square rotations, Klein four-group, dihedral D₄) re-prove
the same theorems in different groups so the "groups are universal"
message lands. Capstone is homomorphisms + direct products.

I also built a custom 3D cube renderer that animates the move sequences
in each level's intro panel (it lives in a fork of lean4game). On the
official server those come through as broken images, but I'm planning
to PR it as a generic markdown-extension mechanism — would love feedback
on the design before I open it.

Would be great to have the game added to the curated games list if it
fits the bill.

Cheers,
mihir
