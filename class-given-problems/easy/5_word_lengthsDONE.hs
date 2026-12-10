-- Problem 5: Measure the words (class HW3 Part I #3)
--
-- Return the length of each string.
--
-- Rules: Use map. No explicit recursion, no list comprehensions.
--
-- Examples:
--   wordLengths ["Haskell","is","interesting"]  -> [7,2,11]
--   wordLengths ["one","","three"]              -> [3,0,5]
--   wordLengths []                              -> []
--
-- Run the tests:  runghc 5_word_lengths.hs



wordLengths :: [String] -> [Int]
wordLengths xs = map (\x -> length x) xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (wordLengths ["Haskell","is","interesting"]) [7,2,11]
  check (wordLengths ["one","","three"]) [3,0,5]
  check (wordLengths []) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
