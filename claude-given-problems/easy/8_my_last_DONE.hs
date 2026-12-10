-- Problem 8: Last (lisp friend's list)
--
-- Return the last element of a non-empty list.
--
-- Rules: Don't use last.
--
-- Examples:
--   myLast [1,2,3,4,5]    -> 5
--   myLast "orangeJuice"  -> 'e'
--   myLast [True]         -> True
--
-- Run the tests:  runghc 8_my_last.hs

myLast :: [a] -> a
myLast [x] = x
myLast (_ : xs) = myLast xs 

-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (myLast [1,2,3,4,5]) 5
  check (myLast "orangeJuice") 'e'
  check (myLast [True]) True

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
