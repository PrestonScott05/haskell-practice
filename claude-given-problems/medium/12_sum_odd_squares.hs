-- Problem 12: Sum of odd squares (new: pipelines)
--
-- Square the odd numbers in a list and add them up.
--
-- Rules: Write your own recursive mySum. Then write sumOddSquares as one
--        pipeline: sumOddSquares = ... . ... . ... (no argument, no
--        recursion).
--
-- Examples:
--   sumOddSquares [1,2,3,4,5]  -> 35
--   sumOddSquares [2,4]        -> 0
--   sumOddSquares [-3]         -> 9
--   sumOddSquares []           -> 0
--
-- Run the tests:  runghc 12_sum_odd_squares.hs

mySum :: [Int] -> Int
mySum = undefined

sumOddSquares :: [Int] -> Int
sumOddSquares = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (sumOddSquares [1,2,3,4,5]) 35
  check (sumOddSquares [2,4]) 0
  check (sumOddSquares [-3]) 9
  check (sumOddSquares []) 0

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
