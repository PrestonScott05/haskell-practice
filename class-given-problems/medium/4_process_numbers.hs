-- Problem 4: Compose over a list (class HW3 Part II #4)
--
-- For each number: square it, subtract three, then multiply by two.
--
-- Rules: Use map and (.). No lambda.
--
-- Examples:
--   processNumbers [1,2,3]  -> [-4,2,12]
--   processNumbers [-2,5]   -> [2,44]
--   processNumbers [0]      -> [-6]
--   processNumbers []       -> []
--
-- Watch out: (-3) is the number negative three, not a section.
--
-- Run the tests:  runghc 4_process_numbers.hs

processNumbers :: [Int] -> [Int]
processNumbers = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (processNumbers [1,2,3]) [-4,2,12]
  check (processNumbers [-2,5]) [2,44]
  check (processNumbers [0]) [-6]
  check (processNumbers []) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
