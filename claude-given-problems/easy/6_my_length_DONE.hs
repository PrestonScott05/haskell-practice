-- Problem 6: Count (lisp friend's list)
--
-- Return the number of elements in a list.
--
-- Rules: Don't use length.
--
-- Examples:
--   myLength [6,7,6,7,6]  -> 5
--   myLength "potatoes"   -> 8
--
-- Run the tests:  runghc 6_my_length.hs

myLength :: [a] -> Int
myLength [] = 0
myLength (x : xs) = 1 + myLength xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (myLength [6,7,6,7,6]) 5
  check (myLength "potatoes") 8
  check (myLength ([] :: [Int])) 0

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
