-- Problem 11: Functions as values (new: composition)
--
-- applyN n f x applies f to x, n times. composeAll joins a list of functions
-- into one: composeAll [f, g, h] = f . g . h.
--
-- Examples:
--   applyN 3 (*2) 1            -> 8
--   applyN 0 (+1) 5            -> 5
--   applyN 2 ('a':) ""         -> "aa"
--   composeAll [(+1), (*2)] 5  -> 11
--   composeAll [] 7            -> 7
--
-- Run the tests:  runghc 11_apply_n.hs

applyN :: Int -> (a -> a) -> a -> a
applyN = undefined

composeAll :: [a -> a] -> (a -> a)
composeAll = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (applyN 3 (*2) 1) 8
  check (applyN 0 (+1) 5) 5
  check (applyN 2 ('a':) "") "aa"
  check (composeAll [(+1), (*2)] 5) 11
  check (composeAll [] 7) 7

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
