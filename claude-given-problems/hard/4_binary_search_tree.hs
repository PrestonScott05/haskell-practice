-- Problem 4: Binary search tree (new: data types)
--
-- A binary search tree keeps smaller values on the left and larger values on
-- the right. Equal values go right. Write insertTree, fromList (build a tree
-- from a list), toList (the values in ascending order), and treeSort (sort a
-- list using the tree).
--
-- Examples:
--   insertTree 2 (Node Leaf 5 Leaf)  -> Node (Node Leaf 2 Leaf) 5 Leaf
--   toList (fromList [5,2,8,1])      -> [1,2,5,8]
--   treeSort [3,1,2,3]               -> [1,2,3,3]
--   treeSort "tree"                  -> "eert"
--
-- Run the tests:  runghc 4_binary_search_tree.hs

data Tree a = Leaf | Node (Tree a) a (Tree a) deriving (Show, Eq)

insertTree :: Ord a => a -> Tree a -> Tree a
insertTree = undefined

fromList :: Ord a => [a] -> Tree a
fromList = undefined

toList :: Tree a -> [a]
toList = undefined

treeSort :: Ord a => [a] -> [a]
treeSort = undefined


-- Tests ---------------------------------------------------------------------

main :: IO ()
main = do
  check (insertTree 2 (Node Leaf 5 Leaf)) (Node (Node Leaf 2 Leaf) 5 Leaf)
  check (toList (fromList [5,2,8,1])) [1,2,5,8]
  check (treeSort [3,1,2,3]) [1,2,3,3]
  check (treeSort "tree") "eert"
  check (insertTree 5 (Node Leaf 5 Leaf)) (Node Leaf 5 (Node Leaf 5 Leaf))
  check (toList (Leaf :: Tree Int)) []

check :: (Eq a, Show a) => a -> a -> IO ()
check got want
  | got == want = putStrLn "PASS"
  | otherwise   = putStrLn ("FAIL: got " ++ show got ++ ", expected " ++ show want)
