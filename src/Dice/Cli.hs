-- | Rung 6: the pure core of the command line.
-- Feature: features/rung-6-monads.feature
module Dice.Cli (Outcome (..), run) where

import Dice.Todo (todo)

-- | What the program should do, decided without touching IO.
data Outcome
  = Print String -- ^ write to stdout, exit 0
  | Fail String -- ^ write to stderr, exit 1
  deriving (Eq, Show)

-- | Turn command-line arguments into an outcome.
-- Exactly one argument, a dice expression: print its distribution.
-- Anything else: a usage message or the parse error.
run :: [String] -> Outcome
run = todo 6
