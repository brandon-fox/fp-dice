-- | Rung 5: errors as values.
-- Feature: features/rung-5-errors-as-values.feature
--
-- Rules for this rung: no exceptions, no 'error', no 'read' on raw input.
-- Every failure is a 'ParseError' value.
module Dice.Parse (ParseError (..), parse) where

import Dice.Expr (Expr)
import Dice.Todo (todo)

-- | Why the input is not a dice expression. Positions are 0-based indexes
-- into the original input string.
data ParseError
  = EmptyInput -- ^ nothing but spaces
  | UnexpectedChar Int Char -- ^ a character that can't go here
  | UnexpectedEnd -- ^ input stopped mid-term, e.g. @"3d"@ or @"3d6+"@
  | InvalidDie Int Int -- ^ count or sides below 1, e.g. @"0d6"@, @"2d0"@
  deriving (Eq, Show)

-- | Parse dice notation: terms joined by @+@ or @-@, left to right.
-- A term is @NdS@ or a non-negative integer. Spaces are ignored.
-- @parse "3d6 + 2" == Right (Add (Dice 3 6) (Lit 2))@
parse :: String -> Either ParseError Expr
parse = todo 5
