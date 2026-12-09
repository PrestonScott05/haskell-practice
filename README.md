# Haskell Practice
This repository is a record of my study of Haskell for the fall 2026 CS-403 Final.

## Layout

```
class-given-problems/    homework problems from class (full handout text in LIST.md)
  easy/ medium/ hard/
claude-given-problems/   extra practice: the lisp class list redone in Haskell,
  easy/ medium/ hard/    plus drills on folds, Maybe, tuples, and data types
```

Each problem is one file, `N_name.hs`:

1. a short problem statement at the top,
2. a stub to replace (`name = undefined`),
3. tests at the bottom that print `PASS` or `FAIL`.

When a problem is solved, rename it `N_name_DONE.hs`.

## Running

```
runghc class-given-problems/easy/1_shares_element.hs
```

Or load it in ghci to try things by hand:

```
ghci class-given-problems/easy/1_shares_element.hs
ghci> sharesElement [1,2] [2,3]
ghci> main        -- run the tests
ghci> :r          -- reload after editing
ghci> :t foldr    -- show a type
ghci> :q
```

Until the stub is replaced, the tests stop with `Prelude.undefined`.

## Rules

- No imports. Use only the Prelude.
- Don't use a library function that solves the problem directly (each file names the banned ones).
- Write the type signature first. The types tell you what the function has to do.

## Suggested order

1. `class-given-problems`: easy, then medium, then hard. These follow the homeworks: recursion, then map, then composition, then filter and pipelines.
2. `claude-given-problems/easy`: recursion warmups (the lisp friend's list and class list).
3. `claude-given-problems/medium`: higher-order functions, folds, tuples, list comprehensions.
4. `claude-given-problems/hard`: the harder lisp class problems, data types, and laziness.
