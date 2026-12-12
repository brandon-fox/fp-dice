{-# LANGUAGE FlexibleInstances #-}

-- | Rung 4: a type class of your own.
-- Feature: features/rung-4-type-classes.feature
module Dice.Pretty (Pretty (..)) where

import Dice.Dist (Dist)
import Dice.Expr (Expr)
import Dice.Todo (todo)

-- | Things that have a human-readable form.
class Pretty a where
  pretty :: a -> String

-- | Dice notation, the same text as 'Dice.Expr.render'.
instance Pretty Expr where
  pretty = todo 4

-- | One line per outcome, ascending: the outcome, a space, and the
-- probability as a percentage with two decimals. Example line: @"7 16.67%"@
instance Pretty (Dist Int) where
  pretty = todo 4
