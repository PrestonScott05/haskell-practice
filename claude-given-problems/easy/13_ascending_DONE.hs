-- Problem 13: Ascending order (lisp class list #1)
--
-- Return True if each element is less than or equal to the next one.
--
-- Examples:
--   ascending [1,2,2,5]  -> True
--   ascending [1,3,2]    -> False
--   ascending "abc"      -> True
--   ascending [7]        -> True
--
-- Run the tests:  runghc 13_ascending.hs

ascending :: Ord a => [a] -> Bool
ascending [] = True
ascending [x] = True
ascending (x: y: xs)
  | x <= y && ascending (y:xs) = True
  | otherwise = False


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (ascending [1,2,2,5]) True
  check (ascending [1,3,2]) False
  check (ascending "abc") True
  check (ascending [7]) True
  check (ascending ([] :: [Int])) True

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
