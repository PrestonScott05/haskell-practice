-- Problem 9: Product (lisp friend's list)
--
-- Return the product of a list. The product of [] is 1.
--
-- Rules: Don't use product.
--
-- Examples:
--   productList [1,2,3,4,5]   -> 120
--   productList [1,2,0,4,5]   -> 0
--   productList [1,2,3,4,50]  -> 1200
--   productList []            -> 1
--
-- Run the tests:  runghc 9_product_list.hs

productList :: [Int] -> Int
productList [] = 1
productList (x:xs) = x * productList xs


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (productList [1,2,3,4,5]) 120
  check (productList [1,2,0,4,5]) 0
  check (productList [1,2,3,4,50]) 1200
  check (productList []) 1

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
