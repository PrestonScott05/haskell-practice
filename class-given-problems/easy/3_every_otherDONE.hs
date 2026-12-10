-- Problem 3: Every other element (class HW2 #3)
--
-- Return the elements at positions 0, 2, 4, ... (the first element is
-- position 0).
--
-- Examples:
--   everyOther [10,20,30,40,50,60]  -> [10,30,50]
--   everyOther "functional"         -> "fntoa"
--   everyOther [7]                  -> [7]
--
-- Run the tests:  runghc 3_every_other.hs

everyOther :: [a] -> [a]
everyOther [] = []
everyOther [x] = [x]
everyOther (x : _ : xs) = x : everyOther xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (everyOther [10,20,30,40,50,60]) [10,30,50]
  check (everyOther "functional") "fntoa"
  check (everyOther [7]) [7]
  check (everyOther ([] :: [Int])) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
