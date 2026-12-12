-- | Rung 3: algebraic data types and pattern matching.
-- Feature: features/rung-3-algebraic-data-types.feature
module Dice.Expr (Expr (..), render, bounds) where

import Dice.Todo (todo)

-- | A dice expression. Only left-nested chains are in scope:
-- the right operand of 'Add' and 'Sub' is always 'Dice' or 'Lit'.
data Expr
  = Dice Int Int -- ^ @Dice n s@ is NdS: n dice with s sides each
  | Lit Int -- ^ a non-negative constant
  | Add Expr Expr
  | Sub Expr Expr
  deriving (Eq, Show)

-- | Render back to dice notation.
-- @render (Add (Dice 3 6) (Lit 2)) == "3d6+2"@
render :: Expr -> String
render = todo 3

-- | The lowest and highest possible totals.
-- @bounds (Sub (Dice 2 6) (Lit 1)) == (1, 11)@
bounds :: Expr -> (Int, Int)
bounds = todo 3
