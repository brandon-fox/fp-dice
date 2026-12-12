module Rung4Spec (spec) where

import Dice.Dist
import Dice.Expr
import Dice.Pretty
import Gen (SmallDist (..))
import Rungs (rung)
import Test.Hspec
import Test.QuickCheck

norm :: Dist Int -> [(Int, Rational)]
norm = outcomes . normalize

spec :: Spec
spec = rung 4 "type classes" $ do
  describe "uniform and normalize" $ do
    it "gives each face 1/6" $
      norm (uniform [1 .. 6]) `shouldBe` [(k, 1 / 6) | k <- [1 .. 6]]
    it "adds up duplicates" $
      norm (uniform [2, 1, 2]) `shouldBe` [(1, 1 / 3), (2, 2 / 3)]
    it "keeps total probability at 1" $ property $ \(SmallDist d) ->
      sum (map snd (norm d)) === 1

  describe "probOf" $ do
    it "is 1/2 for an even d6" $ probOf even (uniform [1 .. 6 :: Int]) `shouldBe` 1 / 2
    it "is 1 for anything" $ property $ \(SmallDist d) -> probOf (const True) d === 1

  describe "Functor Dist" $ do
    it "preserves identity" $ property $ \(SmallDist d) ->
      norm (fmap id d) === norm d
    it "preserves composition" $ property $ \(SmallDist d) ->
      norm (fmap ((* 2) . (+ 1)) d) === norm ((fmap (* 2) . fmap (+ 1)) d)

  describe "Pretty" $ do
    it "matches render for expressions" $
      pretty (Add (Dice 3 6) (Lit 2)) `shouldBe` "3d6+2"
    it "prints one line per outcome" $
      pretty (normalize (uniform [1, 2, 2 :: Int]))
        `shouldBe` "1 33.33%\n2 66.67%"
