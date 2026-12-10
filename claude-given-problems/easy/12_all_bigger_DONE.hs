-- Problem 12: All bigger (lisp friend's list)
--
-- Return True if every element is greater than n. An empty list gives True.
--
-- Rules: Don't use all.
--
-- Examples:
--   allBigger 9 [1,2,3]     -> False
--   allBigger 0 [1,2,3]     -> True
--   allBigger 1 [10,10,10]  -> True
--   allBigger 5 []          -> True
--
-- Run the tests:  runghc 12_all_bigger.hs

allBigger :: Int -> [Int] -> Bool
allBigger a [] = True
allBigger a (x:xs) 
  | x > a  && allBigger a xs = True
  | otherwise = False


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (allBigger 9 [1,2,3]) False
  check (allBigger 0 [1,2,3]) True
  check (allBigger 1 [10,10,10]) True
  check (allBigger 5 []) True
  check (allBigger 5 [6,7,5]) False

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
