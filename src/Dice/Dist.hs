-- | Rungs 4 and 6: a probability distribution, built by hand.
-- Features: features/rung-4-type-classes.feature,
--           features/rung-6-monads.feature
module Dice.Dist (Dist (..), uniform, normalize, probOf) where

import Dice.Todo (todo)

-- | Outcomes paired with their probabilities. Probabilities are exact.
-- The same outcome may appear more than once until 'normalize'.
newtype Dist a = Dist {outcomes :: [(a, Rational)]}
  deriving (Show)

-- | Rung 4: apply a function to every outcome, keeping probabilities.
instance Functor Dist where
  fmap = todo 4

-- | Rung 6: 'pure' is a certain outcome; '<*>' combines independent events.
instance Applicative Dist where
  pure = todo 6
  (<*>) = todo 6

-- | Rung 6: '>>=' runs a second experiment that depends on the first outcome.
instance Monad Dist where
  (>>=) = todo 6

-- | Rung 4: every element equally likely. Duplicates add up.
uniform :: [a] -> Dist a
uniform = todo 4

-- | Rung 4: merge equal outcomes (adding probabilities), sort ascending,
-- drop zero-probability outcomes.
normalize :: Ord a => Dist a -> Dist a
normalize = todo 4

-- | Rung 4: the total probability of outcomes that satisfy the predicate.
probOf :: (a -> Bool) -> Dist a -> Rational
probOf = todo 4
