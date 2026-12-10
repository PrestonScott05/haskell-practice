-- Problem 14: Append (lisp class list #11)
--
-- Join two lists into one.
--
-- Rules: Don't use ++.
--
-- Examples:
--   myAppend [1,2] [3,4]  -> [1,2,3,4]
--   myAppend "ab" "cd"    -> "abcd"
--   myAppend [] [5]       -> [5]
--   myAppend [5] []       -> [5]
--
-- Run the tests:  runghc 14_my_append.hs

myAppend :: [a] -> [a] -> [a]
myAppend [] [] = []
myAppend xs [] = xs
myAppend [] ys = ys
myAppend (x:xs) ys = x : myAppend xs ys



-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (myAppend [1,2] [3,4]) [1,2,3,4]
  check (myAppend "ab" "cd") "abcd"
  check (myAppend [] [5]) [5]
  check (myAppend [5] []) [5]

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
