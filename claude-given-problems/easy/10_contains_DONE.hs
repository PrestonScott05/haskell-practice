-- Problem 10: Contains (lisp friend's list)
--
-- Return True if x is an element of the list.
--
-- Rules: Don't use elem.
--
-- Examples:
--   contains 'a' "123a45"   -> True
--   contains 3 [1,2,3,4,5]  -> True
--   contains 9 [1,2,3]      -> False
--   contains 1 []           -> False
--
-- Run the tests:  runghc 10_contains.hs

contains :: Eq a => a -> [a] -> Bool
contains a [] = False
contains a (x:xs) 
  | x == a = True
  | otherwise = contains a xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (contains 'a' "123a45") True
  check (contains 3 [1,2,3,4,5]) True
  check (contains 9 [1,2,3]) False
  check (contains 1 []) False

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
