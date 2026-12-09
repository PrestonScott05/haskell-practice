-- Problem 8: Process scores (class HW4 Part II #1)
--
-- Add five points to every score, then keep only scores from 70 to 100.
--
-- Rules: Write it as a pipeline of map and filter joined with (.).
--
-- Examples:
--   processScores [60,65,66,90,98,100]  -> [70,71,95]
--   processScores [95,96]               -> [100]
--   processScores [64,65]               -> [70]
--   processScores []                    -> []
--
-- Note: the handout's example answer ends with 100, but 98+5 = 103 and
-- 100+5 = 105 are both over 100, so the answer is [70,71,95].
--
-- Run the tests:  runghc 8_process_scores.hs

processScores :: [Int] -> [Int]
processScores = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (processScores [60,65,66,90,98,100]) [70,71,95]
  check (processScores [95,96]) [100]
  check (processScores [64,65]) [70]
  check (processScores []) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
