-- | Test data generators. Small on purpose: rolls are exponential.
module Gen (Chain (..), SmallDist (..), smallDie, sides) where

import Dice.Dist (Dist (..))
import Dice.Expr (Expr (..))
import Test.QuickCheck

-- | Die sides between 1 and 6.
sides :: Gen Int
sides = chooseInt (1, 6)

-- | A small die term: 1 to 3 dice of 1 to 6 sides.
smallDie :: Gen Expr
smallDie = Dice <$> chooseInt (1, 3) <*> sides

term :: Gen Expr
term = oneof [smallDie, Lit <$> chooseInt (0, 20)]

-- | A left-nested chain of up to three terms, the only shape in scope.
newtype Chain = Chain Expr deriving (Show)

instance Arbitrary Chain where
  arbitrary = do
    first <- term
    rest <- resize 2 (listOf ((,) <$> elements [Add, Sub] <*> term))
    pure (Chain (foldl (\acc (op, t) -> op acc t) first rest))

-- | A distribution over 1 to 4 small integers with positive weights
-- summing to 1.
newtype SmallDist = SmallDist (Dist Int) deriving (Show)

instance Arbitrary SmallDist where
  arbitrary = do
    n <- chooseInt (1, 4)
    xs <- vectorOf n (chooseInt (-5, 5))
    ws <- vectorOf n (chooseInt (1, 9))
    let t = fromIntegral (sum ws)
    pure (SmallDist (Dist (zip xs [fromIntegral w / t | w <- ws])))
