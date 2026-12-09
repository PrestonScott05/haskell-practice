-- Problem 9: Infinite primes (new: laziness)
--
-- Haskell lists are lazy, so they can be infinite: nothing is computed until
-- something asks for it. Write sieve (the Sieve of Eratosthenes: given a list
-- that starts at 2, return the primes in it), primes (the infinite list of
-- all primes), and primesUpTo n (the primes up to n).
--
-- Examples:
--   take 10 primes  -> [2,3,5,7,11,13,17,19,23,29]
--   primesUpTo 20   -> [2,3,5,7,11,13,17,19]
--   primesUpTo 1    -> []
--   primes !! 99    -> 541
--
-- Try it: take 5 primes works, but length primes never finishes. Why?
--
-- Run the tests:  runghc 9_primes.hs

sieve :: [Int] -> [Int]
sieve = undefined

primes :: [Int]
primes = undefined

primesUpTo :: Int -> [Int]
primesUpTo = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (take 10 primes) [2,3,5,7,11,13,17,19,23,29]
  check (primesUpTo 20) [2,3,5,7,11,13,17,19]
  check (primesUpTo 1) []
  check (primes !! 99) 541

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
