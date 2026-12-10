-- Problem 16: map and filter warmup (new)
--
-- Four one-liners using map or filter with operator sections.
--
-- Rules: No explicit recursion.
--
-- Examples:
--   doubleAll [1,2,3]               -> [2,4,6]
--   onlyPositive [-1,0,3,-5,8]      -> [3,8]
--   addToAll 10 [1,2]               -> [11,12]
--   firstLetters ["hello","world"]  -> "hw"
--
-- Run the tests:  runghc 16_map_filter_warmup.hs

doubleAll :: [Int] -> [Int]
doubleAll xs = map (*2) xs

onlyPositive :: [Int] -> [Int]
onlyPositive xs = filter (>0) xs

addToAll :: Int -> [Int] -> [Int]
addToAll x xs = map(+x) xs
-- first letter of each word (assume no empty strings)
firstLetters :: [String] -> String
firstLetters xs = map (\(x:_) -> x) xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (doubleAll [1,2,3]) [2,4,6]
  check (onlyPositive [-1,0,3,-5,8]) [3,8]
  check (addToAll 10 [1,2]) [11,12]
  check (firstLetters ["hello","world"]) "hw"

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
