-- Problem 2: Bigger (lisp friend's list)
--
-- Return the larger of two numbers.
--
-- Rules: Use guards, not max.
--
-- Examples:
--   bigger 9 9        -> 9
--   bigger 5 6        -> 6
--   bigger 2 1        -> 2
--   bigger (-3) (-8)  -> -3
--
-- Run the tests:  runghc 2_bigger.hs

bigger :: Int -> Int -> Int
bigger a b
  | a == b = a
  | a > b = a
  | otherwise = b


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (bigger 9 9) 9
  check (bigger 5 6) 6
  check (bigger 2 1) 2
  check (bigger (-3) (-8)) (-3)

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
