-- Problem 6: Write foldr (new: folds)
--
-- foldr replaces each (:) in a list with f and the final [] with z:
--
--     foldr f z [x1, x2, x3]  =  f x1 (f x2 (f x3 z))
--
-- Write myFoldr. Then write sumF, lengthF, and mapF using myFoldr, with no
-- recursion in those three.
--
-- Examples:
--   myFoldr (+) 0 [1,2,3]  -> 6
--   myFoldr (:) [] "abc"   -> "abc"
--   sumF [1,2,3,4]         -> 10
--   lengthF "hello"        -> 5
--   mapF (*10) [1,2]       -> [10,20]
--
-- Run the tests:  runghc 6_my_foldr.hs

myFoldr :: (a -> b -> b) -> b -> [a] -> b
myFoldr = undefined

sumF :: [Int] -> Int
sumF = undefined

lengthF :: [a] -> Int
lengthF = undefined

mapF :: (a -> b) -> [a] -> [b]
mapF = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (myFoldr (+) 0 [1,2,3]) 6
  check (myFoldr (:) [] "abc") "abc"
  check (sumF [1,2,3,4]) 10
  check (lengthF "hello") 5
  check (mapF (*10) [1,2]) [10,20]
  check (sumF []) 0

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
