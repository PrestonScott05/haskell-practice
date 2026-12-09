-- Problem 5: Median of three (lisp class list #4)
--
-- Return the middle value of three numbers.
--
-- Examples:
--   medianOfThree 1 2 3  -> 2
--   medianOfThree 3 1 2  -> 2
--   medianOfThree 5 5 1  -> 5
--
-- Run the tests:  runghc 5_median_of_three.hs

medianOfThree :: Int -> Int -> Int -> Int
medianOfThree = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (medianOfThree 1 2 3) 2
  check (medianOfThree 3 1 2) 2
  check (medianOfThree 5 5 1) 5
  check (medianOfThree 2 3 1) 2
  check (medianOfThree 7 7 7) 7
  check (medianOfThree 9 1 4) 4

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
