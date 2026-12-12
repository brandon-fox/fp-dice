module Rung1Spec (spec) where

import Dice.Basics
import Rungs (rung)
import Test.Hspec
import Test.QuickCheck hiding (total)

spec :: Spec
spec = rung 1 "pure functions" $ do
  describe "faces" $ do
    it "lists a d6" $ faces 6 `shouldBe` [1 .. 6]
    it "is empty below one side" $ faces 0 `shouldBe` []
    it "has n faces, each between 1 and n" $
      forAll (chooseInt (-3, 50)) $ \n ->
        let fs = faces n
         in length fs === max 0 n .&&. all (\f -> f >= 1 && f <= n) fs

  describe "total" $ do
    it "is 0 for no rolls" $ total [] `shouldBe` 0
    it "agrees with sum" $ property $ \xs -> total xs === sum xs

  describe "mean" $ do
    it "is 7/2 for a d6" $ mean 6 `shouldBe` 7 / 2
    it "is the average face" $
      forAll (chooseInt (1, 100)) $ \n ->
        mean n === fromIntegral (sum [1 .. n]) / fromIntegral n
