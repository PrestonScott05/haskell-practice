-- Problem 15: Reverse (lisp class list #16)
--
-- Reverse a list.
--
-- Rules: Don't use reverse.
--
-- Examples:
--   myReverse [1,2,3]     -> [3,2,1]
--   myReverse "stressed"  -> "desserts"
--
-- Run the tests:  runghc 15_my_reverse.hs

myReverse :: [a] -> [a]
myReverse [] = []
myReverse (x:xs) = myReverse xs ++ [x]


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (myReverse [1,2,3]) [3,2,1]
  check (myReverse "stressed") "desserts"
  check (myReverse ([] :: [Int])) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
