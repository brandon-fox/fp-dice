module Main (main) where

import qualified Rung1Spec
import qualified Rung2Spec
import qualified Rung3Spec
import qualified Rung4Spec
import qualified Rung5Spec
import qualified Rung6Spec
import Test.Hspec

main :: IO ()
main = hspec $ do
  Rung1Spec.spec
  Rung2Spec.spec
  Rung3Spec.spec
  Rung4Spec.spec
  Rung5Spec.spec
  Rung6Spec.spec
