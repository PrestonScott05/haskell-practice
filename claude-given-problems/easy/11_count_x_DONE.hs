-- Problem 11: Count x (lisp friend's list)
--
-- Return how many times x appears in the list.
--
-- Examples:
--   countX 1 [1,2,3,4,5,6,7,8,7,6,5,4,3,2,1,1]  -> 3
--   countX 8 [1,2,3,4,5,6,7,8,7,6,5,4,3,2,1,1]  -> 1
--   countX 'a' "banana"                         -> 3
--   countX 0 []                                 -> 0
--
-- Run the tests:  runghc 11_count_x.hs

countX :: Eq a => a -> [a] -> Int
countX a [] = 0
countX a (x:xs)
  | x == a = 1 + countX a xs
  |otherwise = countX a xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (countX 1 [1,2,3,4,5,6,7,8,7,6,5,4,3,2,1,1]) 3
  check (countX 8 [1,2,3,4,5,6,7,8,7,6,5,4,3,2,1,1]) 1
  check (countX 'a' "banana") 3
  check (countX 0 []) 0

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
