-- Problem 3: Merge sorted (lisp class list #10)
--
-- Merge two ascending lists into one ascending list.
--
-- Examples:
--   mergeSorted [1,4,6] [2,3,7]  -> [1,2,3,4,6,7]
--   mergeSorted [] [1,2]         -> [1,2]
--   mergeSorted [1,1] [1]        -> [1,1,1]
--   mergeSorted "adf" "bce"      -> "abcdef"
--
-- Run the tests:  runghc 3_merge_sorted.hs

mergeSorted :: Ord a => [a] -> [a] -> [a]
mergeSorted = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (mergeSorted [1,4,6] [2,3,7]) [1,2,3,4,6,7]
  check (mergeSorted [] [1,2]) [1,2]
  check (mergeSorted [1,1] [1]) [1,1,1]
  check (mergeSorted "adf" "bce") "abcdef"

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
