-- Problem 4: Affine transformation (class HW3 Part I #1)
--
-- Turn every element x into m*x + b.
--
-- Rules: Use map. No explicit recursion, no list comprehensions.
--
-- Examples:
--   transform 2 3 [1,2,3,4]  -> [5,7,9,11]
--   transform 1 0 [4,5,6]    -> [4,5,6]
--   transform 1 0 [4,5,6]    -> [4,5,6]
--   transform 0 7 [1,2,3]    -> [7,7,7]
--
-- Run the tests:  runghc 4_transform.hs

transform :: Num a => a -> a -> [a] -> [a]
transform a b xs = map (\x -> ((x * a) + b)) xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (transform 2 3 [1,2,3,4]) [5,7,9,11]
  check (transform 1 0 [4,5,6]) [4,5,6]
  check (transform 0 7 [1,2,3]) [7,7,7]

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
