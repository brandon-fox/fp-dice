module Rung3Spec (spec) where

import Dice.Expr
import Gen (Chain (..))
import Rungs (rung)
import Test.Hspec
import Test.QuickCheck

spec :: Spec
spec = rung 3 "algebraic data types" $ do
  describe "render" $ do
    it "renders 3d6+2" $ render (Add (Dice 3 6) (Lit 2)) `shouldBe` "3d6+2"
    it "renders 2d6-1+1d4" $
      render (Add (Sub (Dice 2 6) (Lit 1)) (Dice 1 4)) `shouldBe` "2d6-1+1d4"
    it "renders a lone literal" $ render (Lit 5) `shouldBe` "5"

  describe "bounds" $ do
    it "is (n, n*s) for dice" $
      forAll ((,) <$> chooseInt (1, 10) <*> chooseInt (1, 20)) $ \(n, s) ->
        bounds (Dice n s) === (n, n * s)
    it "subtracts the other side's extremes" $
      bounds (Sub (Dice 2 6) (Lit 1)) `shouldBe` (1, 11)
    it "never has low above high" $ property $ \(Chain e) ->
      let (lo, hi) = bounds e in lo <= hi
