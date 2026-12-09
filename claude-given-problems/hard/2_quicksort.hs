-- Problem 2: Sort (lisp class list #7)
--
-- Sort a list using quicksort, with the first element as the pivot.
--
-- Rules: Use filter or list comprehensions. Don't use sort.
--
-- Examples:
--   quicksort [3,1,4,1,5,9,2,6]  -> [1,1,2,3,4,5,6,9]
--   quicksort "haskell"          -> "aehklls"
--   quicksort [5,4,3,2,1]        -> [1,2,3,4,5]
--
-- Bonus: write insertionSort too.
--
-- Run the tests:  runghc 2_quicksort.hs

quicksort :: Ord a => [a] -> [a]
quicksort = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (quicksort [3,1,4,1,5,9,2,6]) [1,1,2,3,4,5,6,9]
  check (quicksort "haskell") "aehklls"
  check (quicksort [5,4,3,2,1]) [1,2,3,4,5]
  check (quicksort ([] :: [Int])) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
