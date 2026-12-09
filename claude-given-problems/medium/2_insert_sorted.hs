-- Problem 2: Insert sorted (lisp class list #14)
--
-- Insert x into an ascending list so the result is still ascending.
--
-- Examples:
--   insertSorted 4 [1,3,5,7]  -> [1,3,4,5,7]
--   insertSorted 0 [1,2]      -> [0,1,2]
--   insertSorted 9 [1,2]      -> [1,2,9]
--   insertSorted 'c' "abde"   -> "abcde"
--
-- Run the tests:  runghc 2_insert_sorted.hs

insertSorted :: Ord a => a -> [a] -> [a]
insertSorted = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (insertSorted 4 [1,3,5,7]) [1,3,4,5,7]
  check (insertSorted 0 [1,2]) [0,1,2]
  check (insertSorted 9 [1,2]) [1,2,9]
  check (insertSorted 'c' "abde") "abcde"
  check (insertSorted 5 []) [5]

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
