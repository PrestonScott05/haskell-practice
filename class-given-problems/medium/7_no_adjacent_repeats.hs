-- Problem 7: Strings without adjacent repeats (class HW4 Part I #4)
--
-- Keep only strings that don't have two identical characters next to each
-- other.
--
-- Rules: Write the recursive predicate hasAdjacentRepeat, then use filter.
--
-- Examples:
--   noAdjacentRepeats ["cat","book","letter","dog","miss"]  -> ["cat","dog"]
--   hasAdjacentRepeat "book"                                -> True
--   hasAdjacentRepeat "abc"                                 -> False
--   hasAdjacentRepeat ""                                    -> False
--
-- Run the tests:  runghc 7_no_adjacent_repeats.hs

hasAdjacentRepeat :: String -> Bool
hasAdjacentRepeat = undefined

noAdjacentRepeats :: [String] -> [String]
noAdjacentRepeats = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (noAdjacentRepeats ["cat","book","letter","dog","miss"]) ["cat","dog"]
  check (hasAdjacentRepeat "book") True
  check (hasAdjacentRepeat "abc") False
  check (hasAdjacentRepeat "") False

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
