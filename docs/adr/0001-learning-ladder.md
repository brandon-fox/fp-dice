# ADR 0001: A learning ladder where the learner writes the code

Status: accepted, 2026-12-12

## Context

This repo exists to learn functional programming. Code written by an agent
teaches nothing.

## Decision

- Agents may write and change: feature files, type signatures, stubs, tests,
  docs, CI.
- Agents must not write function bodies, instance methods or `main`. Those
  replace `todo n` calls and are the learner's.
- Agents must not raise `Rungs.current`; starting a rung is the learner's call.
- Haskell, Cabal, `base` + `hspec` + `QuickCheck` only. No dependency on any
  other project of the author's.
- GitHub Actions are pinned to commit SHAs; `scripts/check_action_pins.sh`
  enforces it in CI and in the pre-commit hook.

## Consequences

- Progress is visible as `todo` calls disappearing and `Rungs.current` rising.
- An agent asked for help explains, hints or reviews; it does not hand over
  an implementation.

Full design: [docs/superpowers/specs/2026-12-12-fp-dice-design.md](../superpowers/specs/2026-12-12-fp-dice-design.md)
