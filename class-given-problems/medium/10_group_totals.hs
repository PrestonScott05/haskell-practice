-- Problem 10: Process groups of numbers (class HW4 Part II #3)
--
-- Sum each inner list, then keep only totals greater than 20.
--
-- Rules: Write your own recursive mySum (no sum). Build groupTotals from map,
--        filter, and (.).
--
-- Examples:
--   groupTotals [[1,2,3],[10,15],[4,5,6],[30]]  -> [25,30]
--   mySum [1,2,3]                               -> 6
--   mySum []                                    -> 0
--   groupTotals [[20],[21]]                     -> [21]
--
-- Run the tests:  runghc 10_group_totals.hs

mySum :: [Int] -> Int
mySum = undefined

groupTotals :: [[Int]] -> [Int]
groupTotals = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (groupTotals [[1,2,3],[10,15],[4,5,6],[30]]) [25,30]
  check (mySum [1,2,3]) 6
  check (mySum []) 0
  check (groupTotals [[20],[21]]) [21]

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
