-- Problem 5: Write map and filter (new: higher-order functions)
--
-- Write your own map and filter. A function can take another function as an
-- argument: look at the types.
--
-- Rules: Don't use map, filter, or list comprehensions.
--
-- Examples:
--   myMap (*2) [1,2,3]           -> [2,4,6]
--   myMap length ["hi","there"]  -> [2,5]
--   myFilter even [1,2,3,4]      -> [2,4]
--   myFilter (> 'm') "haskell"   -> "s"
--
-- Run the tests:  runghc 5_my_map_filter.hs

myMap :: (a -> b) -> [a] -> [b]
myMap = undefined

myFilter :: (a -> Bool) -> [a] -> [a]
myFilter = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (myMap (*2) [1,2,3]) [2,4,6]
  check (myMap length ["hi","there"]) [2,5]
  check (myFilter even [1,2,3,4]) [2,4]
  check (myFilter (> 'm') "haskell") "s"
  check (myMap (+1) ([] :: [Int])) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
