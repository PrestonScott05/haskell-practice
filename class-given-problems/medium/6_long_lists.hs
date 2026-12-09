-- Problem 6: Keep lists with enough elements (class HW4 Part I #3)
--
-- Keep only the inner lists that have at least three elements.
--
-- Rules: Use filter. Write your own recursive helper for "has at least three
--        elements" (try it without length).
--
-- Examples:
--   longLists [[1],[2,3],[4,5,6],[],[7,8,9,10]]  -> [[4,5,6],[7,8,9,10]]
--   longLists ["ab","abc"]                       -> ["abc"]
--   longLists [[1,2]]                            -> []
--
-- Run the tests:  runghc 6_long_lists.hs

longLists :: [[a]] -> [[a]]
longLists = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (longLists [[1],[2,3],[4,5,6],[],[7,8,9,10]]) [[4,5,6],[7,8,9,10]]
  check (longLists ["ab","abc"]) ["abc"]
  check (longLists [[1,2]]) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
