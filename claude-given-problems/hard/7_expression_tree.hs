-- Problem 7: Expression tree (lisp class list #12 and #13)
--
-- An arithmetic expression as a tree (type given below). Write eval, then
-- print the tree three ways: infix with full parentheses, prefix, and
-- postfix. Operators are '+', '-', and '*'.
--
-- Examples:
--   eval sample       -> 14
--   toInfix sample    -> "((3 + 4) * 2)"
--   toPrefix sample   -> "* + 3 4 2"
--   toPostfix sample  -> "3 4 + 2 *"
--
-- Hint: show turns an Int into a String (show 42 == "42"), and [c] turns a
-- Char into a String.
--
-- Run the tests:  runghc 7_expression_tree.hs

data Expr = Num Int | Op Char Expr Expr deriving Show

-- (3 + 4) * 2
sample :: Expr
sample = Op '*' (Op '+' (Num 3) (Num 4)) (Num 2)

eval :: Expr -> Int
eval = undefined

toInfix :: Expr -> String
toInfix = undefined

toPrefix :: Expr -> String
toPrefix = undefined

toPostfix :: Expr -> String
toPostfix = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (eval sample) 14
  check (toInfix sample) "((3 + 4) * 2)"
  check (toPrefix sample) "* + 3 4 2"
  check (toPostfix sample) "3 4 + 2 *"
  check (toInfix (Num 7)) "7"
  check (eval (Op '-' (Num 10) (Op '*' (Num 2) (Num 3)))) 4

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
