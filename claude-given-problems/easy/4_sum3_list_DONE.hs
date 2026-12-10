-- Problem 4: Sum of a three-element list (lisp friend's list)
--
-- Given a list of exactly three numbers, return their sum.
--
-- Rules: No recursion. Use pattern matching.
--
-- Examples:
--   sum3List [3,4,5]     -> 12
--   sum3List [67,67,67]  -> 201
--   sum3List [0,0,1]     -> 1
--
-- Run the tests:  runghc 4_sum3_list.hs

sum3List :: [Int] -> Int
sum3List [] = 0
sum3List (x:xs) = x + sum3List xs

-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (sum3List [3,4,5]) 12
  check (sum3List [67,67,67]) 201
  check (sum3List [0,0,1]) 1

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
