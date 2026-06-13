import Game.Levels.KleinFour.L01_ASq
import Game.Levels.KleinFour.L02_AInv
import Game.Levels.KleinFour.L03_ABTimes

World "KleinFour"
Title "Side Trip: The Klein Four-Group"

Introduction "
**Three levels. Another side trip — and a sharp contrast.**

The earlier side trips (`Mod4`, `Square`) showed three different
objects sharing one algebra. That left an impression that *order
determines structure* — that any two groups of size 4 are the same.

**They're not.** The Klein four-group `V4` has four elements like
`Mod4`, but it isn't cyclic. No single element generates the whole
thing: instead, two independent generators `a` and `b` each have
order 2, and the third non-identity element is their product `a*b`.

You'll prove the three identities that pin V4 down. After this, the
two distinct groups of order 4 — cyclic and Klein — are both familiar
faces.

![an abstract group with no cube illustration](cube:)
"

Image "images/cube-placeholder.png"
