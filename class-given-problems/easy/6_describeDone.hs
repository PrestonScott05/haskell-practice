-- Problem 6: Describe each number (class HW3 Part I #2)
--
-- Turn each integer into "negative", "zero", or "positive".
--
-- Rules: Write classify for a single Int. Then use map.
--
-- Examples:
--   describe [-4,0,8,-2,3]  -> ["negative","zero","positive","negative","positive"]
--   classify (-7)           -> "negative"
--   classify 0              -> "zero"
--   describe []             -> []
--
-- Run the tests:  runghc 6_describe.hs

classify :: Int -> String
classify x
  | x < 0 = "negative"
  | x > 0 = "positive"
  | x == 0 = "zero"

describe :: [Int] -> [String]
describe xs = map (\x -> classify x) xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (describe [-4,0,8,-2,3]) ["negative","zero","positive","negative","positive"]
  check (classify (-7)) "negative"
  check (classify 0) "zero"
  check (describe []) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
