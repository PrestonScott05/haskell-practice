-- Problem 1: Shares element (class HW1 #4)
--
-- Return True if the two lists have at least one element in common.
--
-- Rules: No imports. Don't use elem.
--
-- Examples:
--   sharesElement [1,2,3] [4,5,3]       -> True
--   sharesElement "computer" "science"  -> True
--   sharesElement [1,2,3] [4,5,6]       -> False
--   sharesElement [] [1,2,3]            -> False
--
-- Run the tests:  runghc 1_shares_element.hs

contains :: Eq a => a -> [a] -> Bool
contains a [] = False
contains a (x:xs)
  | a == x = True
  | otherwise = contains a xs

sharesElement :: Eq a => [a] -> [a] -> Bool
sharesElement [] ys = False
sharesElement (x:xs) ys
  | contains x ys = True
  | otherwise = sharesElement xs ys


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (sharesElement [1,2,3] [4,5,3]) True
  check (sharesElement "computer" "science") True
  check (sharesElement [1,2,3] [4,5,6]) False
  check (sharesElement [] [1,2,3]) False
  check (sharesElement [1,2,3] []) False

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
