-- | Rung 2: higher-order functions.
-- Feature: features/rung-2-higher-order-functions.feature
--
-- Rules for this rung: use map, filter, foldr and (.) instead of explicit
-- recursion. 'sumsOf' is a composition of the other functions.
module Dice.Combinators (countWhere, rolls, histogram, sumsOf) where

import Dice.Todo (todo)

-- | How many elements satisfy the predicate. Write it with 'foldr'.
countWhere :: (a -> Bool) -> [a] -> Int
countWhere = todo 2

-- | Every sequence of @n@ rolls of a die with @s@ sides.
-- @length (rolls n s) == s ^ n@; @rolls 0 s == [[]]@.
rolls :: Int -> Int -> [[Int]]
rolls = todo 2

-- | Count each distinct value, keys ascending.
-- @histogram [3,1,3] == [(1,1),(3,2)]@
histogram :: Ord a => [a] -> [(a, Int)]
histogram = todo 2

-- | How many ways each total can come up on @n@ dice with @s@ sides.
-- Define it as a composition: histogram . map total . rolls n.
sumsOf :: Int -> Int -> [(Int, Int)]
sumsOf = todo 2
