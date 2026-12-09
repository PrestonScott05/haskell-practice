-- Problem 5: Bowling (lisp class list #17)
--
-- Score a game from the list of pins knocked down by each ball. A strike (10
-- on the first ball of a frame) scores 10 plus the next two balls. A spare
-- (the frame's two balls add up to 10) scores 10 plus the next ball. Any
-- other frame scores its two balls. A game is 10 frames. Bonus balls for a
-- strike or spare in the 10th frame are at the end of the list, but they
-- don't start new frames.
--
-- Examples:
--   bowlingScore [10,10,10,10,10,10,10,10,10,10,10,10]     -> 300
--   bowlingScore [10,7,3,9,0,10,0,8,8,2,0,6,10,10,10,8,1]  -> 167
--   bowlingScore (replicate 20 0)                          -> 0
--
-- Run the tests:  runghc 5_bowling.hs

bowlingScore :: [Int] -> Int
bowlingScore = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (bowlingScore [10,10,10,10,10,10,10,10,10,10,10,10]) 300
  check (bowlingScore [10,7,3,9,0,10,0,8,8,2,0,6,10,10,10,8,1]) 167
  check (bowlingScore (replicate 20 0)) 0
  check (bowlingScore (replicate 21 5)) 150
  check (bowlingScore ([10,3,4] ++ replicate 16 0)) 24
  check (bowlingScore ([9,1,3] ++ replicate 17 0)) 16

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
