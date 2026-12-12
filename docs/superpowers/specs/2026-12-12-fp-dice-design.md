# fp-dice: design

Status: approved 2026-12-12. Short design (one small learning repo).

## Intent

Learn functional programming by building one small, real thing: a dice
probability engine. `dice 3d6+2` parses the expression and prints the exact
probability of every total. Each concept is learned by implementing one part
of that engine.

The why is the paradigm itself: thinking in pure functions, higher-order
functions and types. This is not a résumé line and not a port of other work.

## Goals

- Six rungs, one concept each, in this order:
  1. Pure functions and recursion
  2. Higher-order functions: map, filter, fold, composition, currying
  3. Algebraic data types and pattern matching
  4. Type classes (Functor and one class of your own)
  5. Errors as values (`Either`)
  6. Monads, with a pure core and IO only at the edge
- Each rung has one `.feature` file (the behaviour), stub functions, and
  hspec + QuickCheck tests that start pending.
- The last rung's `Dist` monad is one you built yourself, not a library's.

## Non-goals

- Dice rolling with randomness. The engine computes exact distributions.
- Performance. `rolls` is exponential on purpose; it teaches, it doesn't scale.
- Libraries beyond `base`, `hspec` and `QuickCheck`.
- Parser combinators libraries (megaparsec etc.). Rung 5 parses by hand.

## Anti-goals (failure even if it works)

- Claude writes the implementations. Specs, stubs and tests are Claude's;
  every function body under `src/` and `app/` is Brandon's.
- Any import from, port of, or dependency on vindicta-engine.
- Rungs added before rung 6 is done.

## Constraints

- Public repo, MIT, Brandon Fox as copyright holder, noreply authorship.
- Personal-capacity notice in the README.
- GitHub Actions pinned to commit SHAs, enforced by a script that runs in CI
  and in a pre-commit hook.
- CI stays green while rungs are unstarted: tests for a rung run only once
  `Rungs.current` in `test/Rungs.hs` is bumped to that rung.

## Approaches considered

| Approach | Trade-off | Verdict |
|---|---|---|
| Haskell | Purity enforced by the compiler; steep start; least hiring pull | **Picked** |
| Python, functional style | No new toolchain; the language lets you cheat | Rejected: learns less |
| Scala | JVM familiarity; easy to write Java in Scala | Rejected: same leak risk |

Within Haskell: Cabal over Stack (fewer moving parts, the Haskell.org default
toolchain via GHCup); hspec + QuickCheck over doctest-only (properties are the
point of rung 1 onward).

## Decisions

- Build tool: Cabal. CI: GHC 9.6 via haskell-actions/setup. Local check was
  run on GHC 9.4.7.
- Stubs call `todo n`, which errors with `rung n: not implemented yet`.
- Gate: `test/Rungs.hs` holds `current :: Int`. A rung's specs run when
  `current >= n`; otherwise they show as pending.
- Expressions are left-nested chains of `+`/`-` over `NdS` dice and
  non-negative literals. No parentheses, no multiplication.
- `Dist a` is a list of `(outcome, Rational)` pairs. `normalize` merges equal
  outcomes and sorts them; tests compare normalized distributions.
- `main` is a thin shell over a pure `Dice.Cli.run`, so the CLI is testable.

## Left to the builder (Brandon)

- Every function body, instance method and `main`.
- Output formatting details beyond what the feature files fix.
- Whether to refactor stubs into helper functions; signatures stay.

## Plan

The ladder is the plan: one rung per sitting, in order. Per rung:

1. Read the rung's feature file and the linked reading.
2. Bump `Rungs.current` to the rung number.
3. Implement until `cabal test` is green.
4. Commit with the rung number in the message.

## Kill criteria (Brandon judges)

- No rung finished after three weekends: archive the repo.
- Any import from or port of vindicta-engine: stop, it's scope creep.

## VERIFY register

| ID | Item | Resolution |
|---|---|---|
| V1 | repo-template fits a Haskell repo | Resolved, not used: its tree is Python-shaped (pyproject.toml, Python pre-commit hooks). Pin check, notice and licence written for this repo instead. |
| V2 | Scaffold compiles and every test is pending at `current = 0` | Resolved: compiles with `-Wall -Werror` on GHC 9.4.7; 6 pending, 0 failures. |
| V2b | The tests are satisfiable | Resolved: a throwaway reference solution, never committed, passed all 49 examples; it was deleted before commit. |
| V3 | GHC 9.6 in CI | Resolved by the first CI run. |
