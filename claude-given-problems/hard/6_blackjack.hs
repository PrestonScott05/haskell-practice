-- Problem 6: Blackjack (lisp class list #18)
--
-- Score a hand of 2 to 5 cards. Cards are 1-13: 1 is an Ace (worth 1 or 11),
-- 11-13 are face cards (worth 10), and the rest are worth their number.
-- Return the highest score that is 21 or under. If every way of counting goes
-- over 21, return the lowest score.
--
-- Examples:
--   blackjackScore [1,13]       -> 21
--   blackjackScore [1,1,10,11]  -> 22
--   blackjackScore [1,1,9]      -> 21
--   blackjackScore [5,6]        -> 11
--
-- Run the tests:  runghc 6_blackjack.hs

blackjackScore :: [Int] -> Int
blackjackScore = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (blackjackScore [1,13]) 21
  check (blackjackScore [1,1,10,11]) 22
  check (blackjackScore [1,1,9]) 21
  check (blackjackScore [5,6]) 11
  check (blackjackScore [10,5,6]) 21
  check (blackjackScore [12,13,2]) 22
  check (blackjackScore [1,1,1,1,7]) 21

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
