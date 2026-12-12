module Rung2Spec (spec) where

import Data.List (sort)
import Dice.Combinators
import Gen (sides)
import Rungs (rung)
import Test.Hspec
import Test.QuickCheck

spec :: Spec
spec = rung 2 "higher-order functions" $ do
  describe "countWhere" $
    it "agrees with length . filter" $ property $ \xs ->
      countWhere even xs === length (filter even (xs :: [Int]))

  describe "rolls" $ do
    it "has one empty roll for zero dice" $ rolls 0 6 `shouldBe` [[]]
    it "has s^n rolls of length n" $
      forAll ((,) <$> chooseInt (0, 4) <*> sides) $ \(n, s) ->
        let rs = rolls n s
         in length rs === s ^ n .&&. all ((== n) . length) rs

  describe "histogram" $ do
    it "counts each value" $ histogram [3, 1, 3 :: Int] `shouldBe` [(1, 1), (3, 2)]
    it "has ascending keys and counts that add up" $ property $ \xs ->
      let h = histogram (xs :: [Int])
       in map fst h === sort (map fst h) .&&. sum (map snd h) === length xs

  describe "sumsOf" $ do
    it "has six ways to make 7 on 2d6" $ lookup 7 (sumsOf 2 6) `shouldBe` Just 6
    it "covers totals n to n*s" $
      forAll ((,) <$> chooseInt (1, 3) <*> sides) $ \(n, s) ->
        map fst (sumsOf n s) === [n .. n * s]
