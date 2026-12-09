-- Problem 8: takeWhile and dropWhile (new)
--
-- myTakeWhile keeps elements from the front while the test is True and stops
-- at the first False. myDropWhile throws those same elements away and keeps
-- the rest.
--
-- Rules: Don't use takeWhile, dropWhile, or span.
--
-- Examples:
--   myTakeWhile (< 3) [1,2,3,4,1]       -> [1,2]
--   myDropWhile (< 3) [1,2,3,4,1]       -> [3,4,1]
--   myTakeWhile (/= ' ') "hello world"  -> "hello"
--   myDropWhile even [2,4,5,6]          -> [5,6]
--
-- Run the tests:  runghc 8_take_while.hs

myTakeWhile :: (a -> Bool) -> [a] -> [a]
myTakeWhile = undefined

myDropWhile :: (a -> Bool) -> [a] -> [a]
myDropWhile = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (myTakeWhile (< 3) [1,2,3,4,1]) [1,2]
  check (myDropWhile (< 3) [1,2,3,4,1]) [3,4,1]
  check (myTakeWhile (/= ' ') "hello world") "hello"
  check (myDropWhile even [2,4,5,6]) [5,6]

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
