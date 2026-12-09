-- Problem 1: Most frequent (lisp class list #6)
--
-- Return (n, count): the number that occurs most often, and how many times.
-- On a tie, pick the one that appears first in the list. Assume the list is
-- not empty.
--
-- Examples:
--   mostFrequent [1,2,2,3,2,1]  -> (2,3)
--   mostFrequent [5,1,1,5]      -> (5,2)
--   mostFrequent [4]            -> (4,1)
--   mostFrequent [7,8,9]        -> (7,1)
--
-- Run the tests:  runghc 1_most_frequent.hs

mostFrequent :: [Int] -> (Int, Int)
mostFrequent = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (mostFrequent [1,2,2,3,2,1]) (2,3)
  check (mostFrequent [5,1,1,5]) (5,2)
  check (mostFrequent [4]) (4,1)
  check (mostFrequent [7,8,9]) (7,1)

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
