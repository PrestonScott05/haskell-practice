-- Problem 14: List comprehensions (new)
--
-- Write each one with a list comprehension:
--
--     [ expression | x <- list, condition ]
--
-- pythagorean n returns every (a, b, c) with a < b, a^2 + b^2 == c^2, and
-- c <= n, in order of c.
--
-- Examples:
--   evensSquared [1,2,3,4]  -> [4,16]
--   allPairs [1,2] "ab"     -> [(1,'a'),(1,'b'),(2,'a'),(2,'b')]
--   pythagorean 13          -> [(3,4,5),(6,8,10),(5,12,13)]
--   pythagorean 4           -> []
--
-- Run the tests:  runghc 14_list_comprehensions.hs

evensSquared :: [Int] -> [Int]
evensSquared = undefined

allPairs :: [a] -> [b] -> [(a, b)]
allPairs = undefined

pythagorean :: Int -> [(Int, Int, Int)]
pythagorean = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (evensSquared [1,2,3,4]) [4,16]
  check (allPairs [1,2] "ab") [(1,'a'),(1,'b'),(2,'a'),(2,'b')]
  check (pythagorean 13) [(3,4,5),(6,8,10),(5,12,13)]
  check (pythagorean 4) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
