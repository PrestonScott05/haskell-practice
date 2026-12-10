-- Problem 7: Sum list (lisp friend's list)
--
-- Return the sum of a list. The sum of [] is 0.
--
-- Rules: Don't use sum.
--
-- Examples:
--   sumList [1,2,3,4,5]              -> 15
--   sumList [1,2,3,4,5,6,5,4,3,2,1]  -> 36
--   sumList []                       -> 0
--
-- Run the tests:  runghc 7_sum_list.hs

sumList :: [Int] -> Int
sumList [] = 0
sumList (x:xs) = x + sumList xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (sumList [1,2,3,4,5]) 15
  check (sumList [1,2,3,4,5,6,5,4,3,2,1]) 36
  check (sumList []) 0

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
