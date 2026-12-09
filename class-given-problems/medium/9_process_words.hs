-- Problem 9: Process words (class HW4 Part II #2)
--
-- Add "!" to every string, then keep only strings whose new length is from 5
-- to 10.
--
-- Rules: Write it as a pipeline of map and filter joined with (.).
--
-- Examples:
--   processWords ["cat","Haskell","computer","yes","programming"]  -> ["Haskell!","computer!"]
--   processWords ["abcd"]                                          -> ["abcd!"]
--   processWords ["abcdefghij"]                                    -> []
--   processWords []                                                -> []
--
-- Run the tests:  runghc 9_process_words.hs

processWords :: [String] -> [String]
processWords = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (processWords ["cat","Haskell","computer","yes","programming"]) ["Haskell!","computer!"]
  check (processWords ["abcd"]) ["abcd!"]
  check (processWords ["abcdefghij"]) []
  check (processWords []) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
