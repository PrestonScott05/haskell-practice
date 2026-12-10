-- Problem 2: Interleave (class HW2 #2)
--
-- Alternate elements from the two lists, starting with the first list. When
-- one list runs out, append the rest of the other.
--
-- Examples:
--   interleave [1,2,3] [10,20,30]  -> [1,10,2,20,3,30]
--   interleave "abc" "XY"          -> "aXbYc"
--   interleave [1,2,3,4] [9]       -> [1,9,2,3,4]
--   interleave [] [5,6]            -> [5,6]
--
-- Run the tests:  runghc 2_interleave.hs

interleave :: [a] -> [a] -> [a]
interleave [] ys = ys
interleave xs [] = xs
interleave (x:xs) (y:ys) = x : y : interleave xs ys


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (interleave [1,2,3] [10,20,30]) [1,10,2,20,3,30]
  check (interleave "abc" "XY") "aXbYc"
  check (interleave [1,2,3,4] [9]) [1,9,2,3,4]
  check (interleave [] [5,6]) [5,6]

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
