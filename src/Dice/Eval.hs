-- | Rung 6: monads.
-- Feature: features/rung-6-monads.feature
module Dice.Eval (die, eval) where

import Dice.Dist (Dist)
import Dice.Expr (Expr)
import Dice.Todo (todo)

-- | One die with @s@ sides. Build it from your rung 1 and 4 functions.
die :: Int -> Dist Int
die = todo 6

-- | The exact, normalized distribution of an expression's total.
-- Write it with do-notation over your own 'Dist' monad.
eval :: Expr -> Dist Int
eval = todo 6
