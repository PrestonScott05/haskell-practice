-- Problem 1: Has no duplicates (class HW1 #3)
--
-- Return True if no value occurs more than once.
--
-- Rules: No imports. Don't use elem.
--
-- Examples:
--   hasNoDuplicates [1,2,3,4]      -> True
--   hasNoDuplicates [1,2,3,2]      -> False
--   hasNoDuplicates "computer"     -> True
--   hasNoDuplicates "mississippi"  -> False
--
-- Run the tests:  runghc 1_has_no_duplicates.hs

hasNoDuplicates :: Eq a => [a] -> Bool
hasNoDuplicates = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (hasNoDuplicates [1,2,3,4]) True
  check (hasNoDuplicates [1,2,3,2]) False
  check (hasNoDuplicates "computer") True
  check (hasNoDuplicates "mississippi") False
  check (hasNoDuplicates ([] :: [Int])) True

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
