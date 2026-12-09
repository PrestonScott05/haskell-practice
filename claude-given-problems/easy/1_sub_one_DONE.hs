-- Problem 1: Sub one (lisp friend's list)
--
-- Return the number minus one. Warmup: a type signature and one equation.
--
-- Examples:
--   subOne 3     -> 2
--   subOne 0     -> -1
--   subOne 1000  -> 999
--
-- Run the tests:  runghc 1_sub_one.hs

subOne :: Int -> Int
subOne x = x - 1


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (subOne 3) 2
  check (subOne 0) (-1)
  check (subOne 1000) 999

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
