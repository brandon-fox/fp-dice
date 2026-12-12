-- | Rung 1: pure functions and recursion.
-- Feature: features/rung-1-pure-functions.feature
--
-- Rules for this rung: no sum, length or folds. Range syntax like [1 .. n]
-- is fine. Write the recursion yourself.
module Dice.Basics (faces, total, mean) where

import Dice.Todo (todo)

-- | The faces of a die with @n@ sides, lowest first.
-- @faces 6 == [1,2,3,4,5,6]@; @faces n == []@ when @n < 1@.
faces :: Int -> [Int]
faces = todo 1

-- | The sum of a list of rolls, by explicit recursion (no 'sum').
total :: [Int] -> Int
total = todo 1

-- | The expected value of one roll of a die with @n@ sides (@n >= 1@).
-- @mean 6 == 7 / 2@
mean :: Int -> Rational
mean = todo 1
