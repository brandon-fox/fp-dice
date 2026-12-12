# fp-dice

Status: learning repo, rung 0 of 6. Not a library; not maintained for use by others.

Learning functional programming in Haskell by building one small thing: a
dice probability engine. `dice 3d6+2` parses the expression and prints the
exact probability of every total.

Personal project, written in a personal capacity. Not affiliated with or
endorsed by any employer.

## How it works

Six rungs, one concept each. Every rung has a feature file (the behaviour),
stub functions that call `todo n`, and hspec + QuickCheck tests that stay
pending until you start the rung. Specs, stubs and tests were written for
you; every function body is yours.

| Rung | Concept | Feature | Code | Reading ([Learn You a Haskell](https://learnyouahaskell.com/chapters)) |
|---|---|---|---|---|
| 1 | Pure functions, recursion | [feature](features/rung-1-pure-functions.feature) | `Dice.Basics` | Starting Out; Syntax in Functions; Recursion |
| 2 | Higher-order functions | [feature](features/rung-2-higher-order-functions.feature) | `Dice.Combinators` | Higher Order Functions |
| 3 | Algebraic data types | [feature](features/rung-3-algebraic-data-types.feature) | `Dice.Expr` | Making Our Own Types and Typeclasses |
| 4 | Type classes | [feature](features/rung-4-type-classes.feature) | `Dice.Dist`, `Dice.Pretty` | Types and Typeclasses; Functors, Applicative Functors and Monoids |
| 5 | Errors as values | [feature](features/rung-5-errors-as-values.feature) | `Dice.Parse` | Functionally Solving Problems |
| 6 | Monads, IO at the edge | [feature](features/rung-6-monads.feature) | `Dice.Dist`, `Dice.Eval`, `Dice.Cli`, `app/Main.hs` | A Fistful of Monads; Input and Output |

Second source if a chapter doesn't land: the University of Helsinki's
[Haskell MOOC](https://haskell.mooc.fi/).

## Per rung

1. Read the feature file and the reading.
2. Set `current` in [`test/Rungs.hs`](test/Rungs.hs) to the rung number.
3. Replace each `todo n` with your own code until `cabal test` is green.
4. Commit with the rung number in the message.

## Setup

Install GHC and Cabal with [GHCup](https://www.haskell.org/ghcup/install/)
(the route [haskell.org recommends](https://www.haskell.org/get-started/)), then:

```sh
git config core.hooksPath .githooks   # once: runs the action-pin check
cabal test                            # build and run the specs
cabal run dice -- 3d6+2               # after rung 6
```

## Design

[Design doc](docs/superpowers/specs/2026-12-12-fp-dice-design.md) ·
[ADR 0001](docs/adr/0001-learning-ladder.md)

## Licence

MIT, copyright Brandon Fox. See [LICENSE](LICENSE).
