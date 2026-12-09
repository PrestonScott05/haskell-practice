-- Problem 2: Is it a subsequence? (class HW2 #4)
--
-- Return True if the first list's elements appear in the second list in the
-- same order. They don't have to be next to each other.
--
-- Rules: Don't sort either list. Order matters.
--
-- Examples:
--   isSubsequence [2,4,6] [1,2,3,4,5,6]  -> True
--   isSubsequence [2,5,4] [1,2,3,4,5,6]  -> False
--   isSubsequence "cat" "concatenate"    -> True
--   isSubsequence [] [1,2,3]             -> True
--   isSubsequence [1] []                 -> False
--
-- Run the tests:  runghc 2_is_subsequence.hs

isSubsequence :: Eq a => [a] -> [a] -> Bool
isSubsequence = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (isSubsequence [2,4,6] [1,2,3,4,5,6]) True
  check (isSubsequence [2,5,4] [1,2,3,4,5,6]) False
  check (isSubsequence "cat" "concatenate") True
  check (isSubsequence [] [1,2,3]) True
  check (isSubsequence [1] []) False

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
