-- Problem 3: Does order matter? (class HW4 Part II #4)
--
-- Compare these two pipelines on the input [1,2,3,4,5]:
--
--     filter even . map (*2)
--     map (*2) . filter even
--
-- You don't write any functions here. Work out the answers by hand, fill in
-- the values, and answer the questions in the comments.
--
-- Run the tests:  runghc 3_does_order_matter.hs

-- 1. What does each pipeline produce on [1,2,3,4,5]?

answerA :: [Int]   -- (filter even . map (*2)) [1,2,3,4,5]
answerA = undefined

answerB :: [Int]   -- (map (*2) . filter even) [1,2,3,4,5]
answerB = undefined

-- 2. Why are the two results different?
--
--

-- 3. Find a nonempty input where both pipelines give the same result.

sameInput :: [Int]
sameInput = undefined

-- Why do they agree on that input?
--
--


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check answerA ((filter even . map (*2)) [1,2,3,4,5])
  check answerB ((map (*2) . filter even) [1,2,3,4,5])
  check (null sameInput) False
  check ((filter even . map (*2)) sameInput) ((map (*2) . filter even) sameInput)

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
