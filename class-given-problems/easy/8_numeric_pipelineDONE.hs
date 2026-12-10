-- Problem 8: Numeric pipeline (class HW3 Part II #1)
--
-- Write addSeven, triple, and subtractTwo. Then write numericPipeline, which
-- adds seven, triples, then subtracts two. What is numericPipeline 5? Work it
-- out by hand before running the tests.
--
-- Rules: Write numericPipeline with (.) and no argument: numericPipeline =
--        ...
--
-- Examples:
--   addSeven 1         -> 8
--   triple 4           -> 12
--   subtractTwo 10     -> 8
--   numericPipeline 0  -> 19
--
-- Run the tests:  runghc 8_numeric_pipeline.hs

addSeven :: Int -> Int
addSeven x = x + 7

triple :: Int -> Int
triple x = x * 3

subtractTwo :: Int -> Int
subtractTwo x = x - 2

numericPipeline :: Int -> Int
numericPipeline = subtractTwo . triple . addSeven


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (addSeven 1) 8
  check (triple 4) 12
  check (subtractTwo 10) 8
  check (numericPipeline 0) 19

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
