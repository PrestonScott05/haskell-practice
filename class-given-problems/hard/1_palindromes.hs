-- Problem 1: Palindromes (class HW1 #1 and #2)
--
-- isPalindrome: True if the list reads the same forward and backward.
--
-- arePalindromes: True if every inner list is a palindrome. It must use
-- isPalindrome.
--
-- Rules: No imports. Don't use reverse or elem.
--
-- Examples:
--   isPalindrome [1,2,3,2,1]                    -> True
--   isPalindrome "racecar"                      -> True
--   isPalindrome [1,2,3,4]                      -> False
--   arePalindromes [[1,2,1],[3,4,3]]            -> True
--   arePalindromes ["racecar","level","radar"]  -> True
--
-- Run the tests:  runghc 1_palindromes.hs

isPalindrome :: Eq a => [a] -> Bool
isPalindrome = undefined

arePalindromes :: Eq a => [[a]] -> Bool
arePalindromes = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (isPalindrome [1,2,3,2,1]) True
  check (isPalindrome "racecar") True
  check (isPalindrome [1,2,3,4]) False
  check (isPalindrome ([] :: [Int])) True
  check (arePalindromes [[1,2,1],[3,4,3]]) True
  check (arePalindromes ["racecar","level","radar"]) True
  check (arePalindromes [[1,2,1],[3,4,5]]) False
  check (arePalindromes ([] :: [[Int]])) True

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
