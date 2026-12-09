-- Problem 8: Postfix to infix (lisp class list #13)
--
-- Parse a postfix string into an Expr, then write postfixToInfix. Copy
-- toInfix from hard #7.
--
-- Examples:
--   fromPostfix "3 4 +"         -> Op '+' (Num 3) (Num 4)
--   postfixToInfix "3 4 + 2 *"  -> "((3 + 4) * 2)"
--
-- Hint: words "3 4 +" == ["3","4","+"], and read "42" :: Int == 42.
--
-- Run the tests:  runghc 8_postfix_to_infix.hs

data Expr = Num Int | Op Char Expr Expr deriving (Show, Eq)

fromPostfix :: String -> Expr
fromPostfix = undefined

toInfix :: Expr -> String
toInfix = undefined

postfixToInfix :: String -> String
postfixToInfix = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (fromPostfix "3 4 +") (Op '+' (Num 3) (Num 4))
  check (fromPostfix "42") (Num 42)
  check (fromPostfix "3 4 + 2 *") (Op '*' (Op '+' (Num 3) (Num 4)) (Num 2))
  check (postfixToInfix "3 4 + 2 *") "((3 + 4) * 2)"
  check (postfixToInfix "5 1 2 + 4 * + 3 -") "((5 + ((1 + 2) * 4)) - 3)"

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
