module Rung5Spec (spec) where

import Dice.Expr
import Dice.Parse
import Gen (Chain (..))
import Rungs (rung)
import Test.Hspec
import Test.QuickCheck

spec :: Spec
spec = rung 5 "errors as values" $ do
  describe "parse, valid input" $ do
    it "parses 3d6+2" $ parse "3d6+2" `shouldBe` Right (Add (Dice 3 6) (Lit 2))
    it "ignores spaces" $ parse " 3d6 + 2 " `shouldBe` Right (Add (Dice 3 6) (Lit 2))
    it "nests to the left" $
      parse "1d4-1+2" `shouldBe` Right (Add (Sub (Dice 1 4) (Lit 1)) (Lit 2))
    it "round-trips with render" $ property $ \(Chain e) ->
      parse (render e) === Right e

  describe "parse, invalid input" $ do
    it "rejects empty input" $ parse "  " `shouldBe` Left EmptyInput
    it "rejects a stray character" $ parse "3x6" `shouldBe` Left (UnexpectedChar 1 'x')
    it "rejects a dangling operator" $ parse "3d6+" `shouldBe` Left UnexpectedEnd
    it "rejects a missing side count" $ parse "3d" `shouldBe` Left UnexpectedEnd
    it "rejects zero dice" $ parse "0d6" `shouldBe` Left (InvalidDie 0 6)
    it "rejects zero sides" $ parse "2d0" `shouldBe` Left (InvalidDie 2 0)
