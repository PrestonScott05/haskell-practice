# List
this is a list of the homework problems given in class.

## 1
Short Haskell Programming Assignments

NO LIBRARIES. Pretend the libraries do not exist. Find a way.

You may use the standard Prelude features that we have discussed in class, but do not import additional modules or use library functions that directly solve the assigned problem. To emphasize pattern matching and recursion reverse, elem and functions that might solve the problem directly are forbidden.

Part 1. Basic Functions

Write four Haskell functions.

These are small programming assignments. Pay attention to the types, parameter order, and function names. The grading program will expect exactly what is specified.

1. isPalindrome

isPalindrome :: (Eq a) => [a] -> Bool

Given a list, return True if the list reads the same forward and backward.

Examples:

isPalindrome [1,2,3,2,1] → True
isPalindrome "racecar" → True
isPalindrome [1,2,3,4] → False
isPalindrome [] → True
You may not use reverse.

2. arePalindromes

arePalindromes :: (Eq a) => [[a]] -> Bool

Given a list of lists, return True if every sublist is a palindrome.

You MUST use your function from #1.

Examples:

arePalindromes [[1,2,1],[3,4,3]] → True
arePalindromes ["racecar","level","radar"] → True
arePalindromes [[1,2,1],[3,4,5]] → False
arePalindromes [] → True
3. hasNoDuplicates

hasNoDuplicates :: (Eq a) => [a] -> Bool

Given a list, return True if no value occurs more than once.

Examples:

hasNoDuplicates [1,2,3,4] → True
hasNoDuplicates [1,2,3,2] → False
hasNoDuplicates "computer" → True
hasNoDuplicates "mississippi" → False
hasNoDuplicates [] → True
4. sharesElement

sharesElement :: (Eq a) => [a] -> [a] -> Bool

Given two lists, return True if the lists have at least one element in common.

Examples:

sharesElement [1,2,3] [4,5,3] → True
sharesElement "computer" "science" → True
sharesElement [1,2,3] [4,5,6] → False
sharesElement [] [1,2,3] → False

## 2
Homework 2 — Recursion and List Structure

This assignment focuses on recognizing patterns in lists. Several problems that initially look different can be solved by examining one element and recursively processing the remainder.

1. Compress a List

Write a function:

compress :: Eq a => [a] -> [a]

The function should remove consecutive duplicate elements, retaining one copy of each consecutive run.

Examples:

compress [1,1,1,2,2,3,1,1]  -- [1,2,3,1]

compress "aaabccccdd"       -- "abcd"

compress [1,2,3,4]          -- [1,2,3,4]

compress []                 -- []

Notice that this does not remove every duplicate in the list. Only adjacent duplicates are compressed.

2. Interleave Two Lists

Write:

interleave :: [a] -> [a] -> [a]

Alternate elements from the two lists, beginning with the first list. If one list runs out, append the remaining elements of the other list.

Examples:

interleave [1,2,3] [10,20,30]

-- [1,10,2,20,3,30]



interleave "abc" "XY"

-- "aXbYc"



interleave [1,2,3,4] [9]

-- [1,9,2,3,4]

3. Every Other Element

Write:

everyOther :: [a] -> [a]

Return the elements at positions 0, 2, 4, 6, and so on. The first element is at position zero.

Examples:

everyOther [10,20,30,40,50,60]  -- [10,30,50]

everyOther "functional"          -- "fntoa"

everyOther [7]                   -- [7]

everyOther []                    -- []

4. Is One List a Subsequence of Another?

Write:

isSubsequence :: Eq a => [a] -> [a] -> Bool

The first list is a subsequence of the second if its elements occur in the same order, although they do not have to be adjacent.

Examples:

isSubsequence [2,4,6] [1,2,3,4,5,6]  -- True

isSubsequence [2,5,4] [1,2,3,4,5,6]  -- False

isSubsequence "cat" "concatenate"     -- True

isSubsequence [] [1,2,3]              -- True

Do not sort either list. The original ordering matters.

## 3
his set is slightly longer....given in two parts. Part I focuses on map, Part II on function composition



Part I — Transforming Lists with map

The purpose of this assignment is to recognize that many list-processing functions share the same structure: each element is transformed independently, and the resulting elements remain in their original order.

Use map. Do not use explicit recursion or list comprehensions to implement the functions in this assignment.

1. Affine Transformation

Write:

transform :: Num a => a -> a -> [a] -> [a]

Given two values, m and b, transform every element x into:

[

mx+b

]

Examples:

transform 2 3 [1,2,3,4]  -- [5,7,9,11]

transform 1 0 [4,5,6]    -- [4,5,6]

transform 0 7 [1,2,3]    -- [7,7,7]

2. Describe Each Number

Write:

describe :: [Int] -> [String]

Convert each integer into a descriptive string:

Negative numbers become "negative".
Zero becomes "zero".
Positive numbers become "positive".
Examples:

describe [-4,0,8,-2,3]

-- ["negative","zero","positive","negative","positive"]

Define a separate function to classify a single integer. Then use map.

3. Measure the Words

Write:

wordLengths :: [String] -> [Int]

Return a list containing the length of each string.

Examples:

wordLengths ["Haskell","is","interesting"]

-- [7,2,11]



wordLengths ["one","","three"]

-- [3,0,5]

Use map with an appropriate function.

4. Transform a List of Lists

Write:

incrementAll :: Num a => [[a]] -> [[a]]

Add one to every number in every inner list.

Examples:

incrementAll [[1,2],[3,4,5],[],[10]]

-- [[2,3],[4,5,6],[],[11]]

Use nested applications of map. Do not write an explicit recursive traversal.







Part II — Function Composition

Function composition allows us to build more complicated operations from smaller functions.

Recall:

(f . g) x = f (g x)

The function on the right executes first.

For this assignment, use function composition rather than writing out the intermediate function applications.

1. Build a Numeric Transformation

Define the following functions:

addSeven :: Int -> Int

triple   :: Int -> Int

subtractTwo :: Int -> Int

Then write:

numericPipeline :: Int -> Int

It should perform these operations, in order:

Add seven.
Triple the result.
Subtract two.
Write numericPipeline using (.), not an explicit argument.

What is the result of:

numericPipeline 5

2. Wrap a String

Write:

wrap :: String -> String

The function should place "<<" at the beginning of a string and ">>" at the end.

Use function composition and operator sections. Do not write a lambda expression.

Examples:

wrap "hello"  -- "<<hello>>"

wrap ""       -- "<<>>"

3. Repeat a Transformation

Define:

double :: Num a => a -> a

Then use composition to define:

quadruple :: Num a => a -> a

octuple   :: Num a => a -> a

Do not write multiplication expressions in quadruple or octuple. Build them by composing double with itself.

4. Compose Transformations Over a List

Write:

processNumbers :: [Int] -> [Int]

For each number:

Square it.
Subtract three.
Multiply the result by two.
Use map and function composition. Do not use a lambda expression.

## 4
Part I — Filtering Lists

A transformation changes an element. A filter decides whether an element should remain in a list.

For this assignment, use filter. Define helper predicates when appropriate.

1. Keep Multiples

Write:

multiplesOfThree :: [Int] -> [Int]

Keep only the integers evenly divisible by three.

Examples:

multiplesOfThree [1,3,6,8,9,10,12]

-- [3,6,9,12]

2. Keep Matching Strings

Write:

sameEnds :: [String] -> [String]

Keep only nonempty strings whose first and last characters are the same.

Examples:

sameEnds ["level","hello","radar","abc","a",""]

-- ["level","radar","a"]

Use pattern matching to define a predicate for an individual string.

3. Keep Lists with Enough Elements

Write:

longLists :: [[a]] -> [[a]]

Keep only those inner lists containing at least three elements.

Examples:

longLists [[1],[2,3],[4,5,6],[],[7,8,9,10]]

-- [[4,5,6],[7,8,9,10]]

You may write a recursive helper function to determine whether a list has at least three elements.

4. Keep Strings Without Adjacent Repeats

Write:

noAdjacentRepeats :: [String] -> [String]

Keep only strings that do not contain two identical adjacent characters.

Examples:

noAdjacentRepeats ["cat","book","letter","dog","miss"]

-- ["cat","dog"]

Define a recursive predicate to determine whether a string contains adjacent repeated characters. Then use filter.







Part II — List Pipelines

This assignment combines transformation, filtering, and function composition. Each problem should be solved as a pipeline rather than by explicitly traversing a list.

1. Process Scores

Write:

processScores :: [Int] -> [Int]

A collection of exam scores must be adjusted as follows:

Add five points to every score.
Keep only scores that are at least 70.
Keep only scores that do not exceed 100.
Examples:

processScores [60,65,66,90,98,100]

-- [70,71,95,100]

Use map, filter, and function composition.

2. Process Words

Write:

processWords :: [String] -> [String]

Perform the following operations:

Append an exclamation mark to every string.
Remove strings whose resulting length is less than five.
Remove strings whose resulting length is greater than ten.
Examples:

processWords ["cat","Haskell","computer","yes","programming"]

-- ["Haskell!","computer!"]

Use map, filter, and function composition.

3. Process Groups of Numbers

Write:

groupTotals :: [[Int]] -> [Int]

Each inner list represents a group of numbers.

Calculate the sum of each group.
Keep only totals greater than 20.
Examples:

groupTotals [[1,2,3],[10,15],[4,5,6],[30]]

-- [25,30]

Write your own recursive mySum function. Then use map and filter to construct groupTotals.

4. Does Order Matter?

Consider these two expressions:

filter even . map (*2)

and

map (*2) . filter even

Using the input:

[1,2,3,4,5]

Answer the following:

What does the first expression produce?
What does the second expression produce?
Explain why the results are different.
Are there inputs for which the two expressions produce the same result? Give an example and explain.
You do not need to write a program for this question. Your explanation should demonstrate that you understand the relationship between transformation and selection.







Final Challenge

Write a function:

pipeline :: [Int] -> [Int]

It should:

Square every number.
Add ten to every result.
Keep only values divisible by three.
Subtract one from each remaining value.
Write the entire function as a composition of map and filter operations. You may define small helper functions, but the final pipeline should not use explicit recursion or list comprehensions.

Explain the order in which the operations are performed.