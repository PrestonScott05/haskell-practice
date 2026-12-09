-- Problem 5: Keep matching strings (class HW4 Part I #2)
--
-- Keep only nonempty strings whose first and last characters are the same.
--
-- Rules: Use filter. Write the predicate for one string with pattern
--        matching.
--
-- Examples:
--   sameEnds ["level","hello","radar","abc","a",""]  -> ["level","radar","a"]
--   sameEnds ["xx","xy"]                             -> ["xx"]
--   sameEnds []                                      -> []
--
-- Run the tests:  runghc 5_same_ends.hs

sameEnds :: [String] -> [String]
sameEnds = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (sameEnds ["level","hello","radar","abc","a",""]) ["level","radar","a"]
  check (sameEnds ["xx","xy"]) ["xx"]
  check (sameEnds []) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
