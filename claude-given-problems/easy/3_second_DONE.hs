-- Problem 3: Second (lisp friend's list)
--
-- Return the second element wrapped in Just, or Nothing if the list has fewer
-- than two elements. Maybe is how Haskell says "there might not be an answer"
-- (where Lisp would return nil).
--
-- Examples:
--   second "abcd"     -> Just 'b'
--   second [1,2,3,4]  -> Just 2
--   second [5]        -> Nothing
--
-- Run the tests:  runghc 3_second.hs

second :: [a] -> Maybe a
second (_ : y : _) = Just y
second _ = Nothing


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (second "abcd") (Just 'b')
  check (second [1,2,3,4]) (Just 2)
  check (second [5]) Nothing
  check (second ([] :: [Int])) Nothing

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
