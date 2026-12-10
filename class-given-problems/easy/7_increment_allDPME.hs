-- Problem 7: Transform a list of lists (class HW3 Part I #4)
--
-- Add one to every number in every inner list.
--
-- Rules: Use map inside map. No explicit recursion.
--
-- Examples:
--   incrementAll [[1,2],[3,4,5],[],[10]]  -> [[2,3],[4,5,6],[],[11]]
--   incrementAll [[0.5]]                  -> [[1.5]]
--   incrementAll []                       -> []
--
-- Run the tests:  runghc 7_increment_all.hs

incrementAll :: Num a => [[a]] -> [[a]]
incrementAll [] = []
incrementAll xs = map (map (+1)) xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (incrementAll [[1,2],[3,4,5],[],[10]]) [[2,3],[4,5,6],[],[11]]
  check (incrementAll [[0.5]]) [[1.5]]
  check (incrementAll []) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
