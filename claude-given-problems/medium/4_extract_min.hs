-- Problem 4: Extract min (lisp class list #8)
--
-- Return the smallest element and the list without it, as a tuple. Remove
-- only one copy and keep the rest in order. Assume the list is not empty.
--
-- Examples:
--   extractMin [3,1,2]    -> (1,[3,2])
--   extractMin [2,1,1,3]  -> (1,[2,1,3])
--   extractMin [5]        -> (5,[])
--   extractMin "hello"    -> ('e',"hllo")
--
-- Run the tests:  runghc 4_extract_min.hs

extractMin :: Ord a => [a] -> (a, [a])
extractMin = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (extractMin [3,1,2]) (1,[3,2])
  check (extractMin [2,1,1,3]) (1,[2,1,3])
  check (extractMin [5]) (5,[])
  check (extractMin "hello") ('e',"hllo")

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
