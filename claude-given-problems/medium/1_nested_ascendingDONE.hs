-- Problem 1: Nested ascending (lisp class list #2)
--
-- Return True if every inner list is in ascending order. Copy in your
-- ascending from easy #13.
--
-- Examples:
--   nestedAscending [[1,2,3],[9],[4,5]]    -> True
--   nestedAscending [[1,2,3],[3,2],[1,2]]  -> False
--   nestedAscending [[],[],[3,2]]          -> False
--
-- Bonus: once it works, write nestedAscending again in one line using map.
--
-- Run the tests:  runghc 1_nested_ascending.hs

ascending :: Ord a => [a] -> Bool
ascending [] = True
ascending [x] = True
ascending (x:y:xs)
  | x <= y && ascending (y:xs) = True
  | otherwise = False

nestedAscending :: Ord a => [[a]] -> Bool
nestedAscending xs = and (map ascending xs)


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (nestedAscending [[1,2,3],[9],[4,5]]) True
  check (nestedAscending [[1,2,3],[3,2],[1,2]]) False
  check (nestedAscending [[],[],[3,2]]) False
  check (nestedAscending ([] :: [[Int]])) True

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
