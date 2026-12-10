-- Problem 10: Keep multiples (class HW4 Part I #1)
--
-- Keep only the integers evenly divisible by three.
--
-- Rules: Use filter with a helper predicate.
--
-- Examples:
--   multiplesOfThree [1,3,6,8,9,10,12]  -> [3,6,9,12]
--   multiplesOfThree [1,2,4]            -> []
--   multiplesOfThree [0,-3,5]           -> [0,-3]
--
-- Hint: x `mod` 3 is the remainder of x divided by 3.
--
-- Run the tests:  runghc 10_multiples_of_three.hs
isMultipleOfThree :: Int -> Bool
isMultipleOfThree x = x `mod` 3 == 0

multiplesOfThree :: [Int] -> [Int]
multiplesOfThree [] = []
multiplesOfThree xs = filter isMultipleOfThree xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (multiplesOfThree [1,3,6,8,9,10,12]) [3,6,9,12]
  check (multiplesOfThree [1,2,4]) []
  check (multiplesOfThree [0,-3,5]) [0,-3]

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
