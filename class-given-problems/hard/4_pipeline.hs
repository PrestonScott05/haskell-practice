-- Problem 4: Final challenge pipeline (class HW4 final challenge)
--
-- Square every number, add ten, keep only the values divisible by three, then
-- subtract one from each remaining value.
--
-- Rules: Only map, filter, and (.). No explicit recursion, no list
--        comprehensions. Small helper functions are fine.
--
-- Run the tests:  runghc 4_pipeline.hs

pipeline :: [Int] -> [Int]
pipeline = undefined

-- In what order do the operations run? (Read a (.) chain right to left.)
--
--

-- Bonus: run  pipeline [1..100]  in ghci and explain the result.
--
--


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (pipeline [1,2,3,4,5,6,7,8,9,10]) []
  check (pipeline [3,6,9]) []
  check (pipeline []) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
