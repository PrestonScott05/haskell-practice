-- Problem 13: Chunks (new)
--
-- Split a list into pieces of length n. The last piece may be shorter. Assume
-- n > 0.
--
-- Examples:
--   chunksOf 2 [1,2,3,4,5]  -> [[1,2],[3,4],[5]]
--   chunksOf 3 "abcdef"     -> ["abc","def"]
--   chunksOf 5 [1,2]        -> [[1,2]]
--
-- Run the tests:  runghc 13_chunks.hs

chunksOf :: Int -> [a] -> [[a]]
chunksOf = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (chunksOf 2 [1,2,3,4,5]) [[1,2],[3,4],[5]]
  check (chunksOf 3 "abcdef") ["abc","def"]
  check (chunksOf 5 [1,2]) [[1,2]]
  check (chunksOf 2 ([] :: [Int])) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
