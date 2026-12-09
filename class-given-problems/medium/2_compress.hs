-- Problem 2: Compress a list (class HW2 #1)
--
-- Remove consecutive duplicates, keeping one copy of each run. Only adjacent
-- repeats are removed.
--
-- Examples:
--   compress [1,1,1,2,2,3,1,1]  -> [1,2,3,1]
--   compress "aaabccccdd"       -> "abcd"
--   compress [1,2,3,4]          -> [1,2,3,4]
--
-- Run the tests:  runghc 2_compress.hs

compress :: Eq a => [a] -> [a]
compress = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (compress [1,1,1,2,2,3,1,1]) [1,2,3,1]
  check (compress "aaabccccdd") "abcd"
  check (compress [1,2,3,4]) [1,2,3,4]
  check (compress ([] :: [Int])) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
