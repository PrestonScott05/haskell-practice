-- Problem 3: Wrap a string (class HW3 Part II #2)
--
-- Put "<<" at the start of a string and ">>" at the end.
--
-- Rules: Use (.) and operator sections. No lambda, no argument.
--
-- Examples:
--   wrap "hello"  -> "<<hello>>"
--   wrap ""       -> "<<>>"
--   wrap "a b"    -> "<<a b>>"
--
-- Run the tests:  runghc 3_wrap.hs

wrap :: String -> String
wrap = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (wrap "hello") "<<hello>>"
  check (wrap "") "<<>>"
  check (wrap "a b") "<<a b>>"

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
