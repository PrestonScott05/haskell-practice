-- Problem 9: Repeat a transformation (class HW3 Part II #3)
--
-- Write double. Then build quadruple and octuple by composing double with
-- itself.
--
-- Rules: No * in quadruple or octuple. Use (.).
--
-- Examples:
--   double 5     -> 10
--   quadruple 3  -> 12
--   octuple 2    -> 16
--   octuple 1.5  -> 12.0
--
-- Run the tests:  runghc 9_quadruple_octuple.hs

double :: Num a => a -> a
double a = a * 2

quadruple :: Num a => a -> a
quadruple a = a * 4

octuple :: Num a => a -> a
octuple a = a * 8


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (double 5) 10
  check (quadruple 3) 12
  check (octuple 2) 16
  check (octuple 1.5) 12.0

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
