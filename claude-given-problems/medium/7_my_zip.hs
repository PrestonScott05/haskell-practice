-- Problem 7: Zip and zipWith (new: tuples)
--
-- myZip pairs up elements from two lists and stops at the shorter one.
-- myZipWith combines each pair with a function instead.
--
-- Rules: Don't use zip or zipWith.
--
-- Examples:
--   myZip [1,2,3] "abc"               -> [(1,'a'),(2,'b'),(3,'c')]
--   myZip [1,2] "xyz"                 -> [(1,'x'),(2,'y')]
--   myZipWith (+) [1,2,3] [10,20,30]  -> [11,22,33]
--   myZipWith max [1,9] [5,2]         -> [5,9]
--
-- Run the tests:  runghc 7_my_zip.hs

myZip :: [a] -> [b] -> [(a, b)]
myZip = undefined

myZipWith :: (a -> b -> c) -> [a] -> [b] -> [c]
myZipWith = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (myZip [1,2,3] "abc") [(1,'a'),(2,'b'),(3,'c')]
  check (myZip [1,2] "xyz") [(1,'x'),(2,'y')]
  check (myZipWith (+) [1,2,3] [10,20,30]) [11,22,33]
  check (myZipWith max [1,9] [5,2]) [5,9]

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
