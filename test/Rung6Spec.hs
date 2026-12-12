module Rung6Spec (spec) where

import Dice.Cli
import Dice.Dist
import Dice.Eval
import Dice.Expr
import Gen (Chain (..), SmallDist (..))
import Rungs (rung)
import Test.Hspec
import Test.QuickCheck

norm :: Dist Int -> [(Int, Rational)]
norm = outcomes . normalize

-- Two fixed experiments that depend on their input.
f, g :: Int -> Dist Int
f x = uniform [x, x + 1]
g x = Dist [(x * 2, 1 / 4), (x - 1, 3 / 4)]

isFail :: Outcome -> Bool
isFail (Fail _) = True
isFail _ = False

spec :: Spec
spec = rung 6 "monads" $ do
  describe "Monad Dist laws" $ do
    it "left identity" $ property $ \x -> norm (pure x >>= f) === norm (f x)
    it "right identity" $ property $ \(SmallDist d) -> norm (d >>= pure) === norm d
    it "associativity" $ property $ \(SmallDist d) ->
      norm ((d >>= f) >>= g) === norm (d >>= (\x -> f x >>= g))

  describe "eval" $ do
    it "makes a d6 uniform" $ outcomes (eval (Dice 1 6)) `shouldBe` norm (uniform [1 .. 6])
    it "gives 7 on 2d6 a 1/6 chance" $ probOf (== 7) (eval (Dice 2 6)) `shouldBe` 1 / 6
    it "keeps every total inside bounds" $ property $ \(Chain e) ->
      let (lo, hi) = bounds e
       in all (\(t, _) -> t >= lo && t <= hi) (outcomes (eval e))
    it "has total probability 1" $ property $ \(Chain e) ->
      sum (map snd (outcomes (eval e))) === 1

  describe "run" $ do
    it "prints a distribution for one expression" $
      run ["1d2"] `shouldBe` Print "1 50.00%\n2 50.00%"
    it "fails without arguments" $ run [] `shouldSatisfy` isFail
    it "fails on a parse error" $ run ["3d0"] `shouldSatisfy` isFail
