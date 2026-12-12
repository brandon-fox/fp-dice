-- | The gate. Bump 'current' to the rung you are starting; its specs run
-- from then on. Rungs above 'current' show as pending, so CI stays green.
module Rungs (current, rung) where

import Test.Hspec

current :: Int
current = 0

-- | Run the specs for rung @n@ only once it has started.
rung :: Int -> String -> Spec -> Spec
rung n title specs =
  describe ("rung " ++ show n ++ ": " ++ title) $
    if n <= current
      then specs
      else it "not started" (pendingWith ("set Rungs.current to " ++ show n ++ " to start"))
