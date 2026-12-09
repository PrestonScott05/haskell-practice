-- Problem 9: Run-length encoding (new: tuples)
--
-- Turn each run of equal adjacent elements into (element, count).
--
-- Examples:
--   encode "aaabcc"   -> [('a',3),('b',1),('c',2)]
--   encode [1,1,2,1]  -> [(1,2),(2,1),(1,1)]
--   encode "x"        -> [('x',1)]
--   encode ""         -> []
--
-- Run the tests:  runghc 9_run_length.hs

encode :: Eq a => [a] -> [(a, Int)]
encode = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (encode "aaabcc") [('a',3),('b',1),('c',2)]
  check (encode [1,1,2,1]) [(1,2),(2,1),(1,1)]
  check (encode "x") [('x',1)]
  check (encode "") []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
