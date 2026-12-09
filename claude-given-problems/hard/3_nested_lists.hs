-- Problem 3: Nested lists (lisp class list #3, #5, #9)
--
-- A Haskell list holds only one type, so a Lisp-style nested list needs its
-- own data type (given below). Write flatten (#9), deepContains (#3), and
-- countAtom (#5).
--
-- Examples:
--   flatten sample                                      -> [1,2,3,4,5]
--   deepContains 4 sample                               -> True
--   countAtom 2 (List [Elem 2, List [Elem 2, Elem 3]])  -> 2
--
-- Run the tests:  runghc 3_nested_lists.hs

data Nested a = Elem a | List [Nested a] deriving Show

-- '(1 (2 (3 4)) 5) in Lisp:
sample :: Nested Int
sample = List [Elem 1, List [Elem 2, List [Elem 3, Elem 4]], Elem 5]

flatten :: Nested a -> [a]
flatten = undefined

deepContains :: Eq a => a -> Nested a -> Bool
deepContains = undefined

countAtom :: Eq a => a -> Nested a -> Int
countAtom = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (flatten sample) [1,2,3,4,5]
  check (deepContains 4 sample) True
  check (deepContains 9 sample) False
  check (countAtom 2 (List [Elem 2, List [Elem 2, Elem 3], List []])) 2
  check (flatten (List [] :: Nested Int)) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
