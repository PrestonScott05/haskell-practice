-- Problem 10: Remove duplicates (new)
--
-- Remove every repeated element and keep the first copy of each. Unlike
-- compress, the repeats don't have to be next to each other.
--
-- Examples:
--   removeDups [1,2,1,3,2]    -> [1,2,3]
--   removeDups "mississippi"  -> "misp"
--   removeDups [1,1,1]        -> [1]
--
-- Run the tests:  runghc 10_remove_dups.hs

removeDups :: Eq a => [a] -> [a]
removeDups = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (removeDups [1,2,1,3,2]) [1,2,3]
  check (removeDups "mississippi") "misp"
  check (removeDups [1,1,1]) [1]
  check (removeDups ([] :: [Int])) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
