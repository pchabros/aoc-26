import Control.Arrow (Arrow (first))
import Data.List (nub)

type Barcode = [(Int, Char)]

input :: IO String
input = concat . lines <$> readFile "./input.txt"

parse :: String -> Barcode
parse = filter ((/= '?') . snd) . zip [1 ..]

test :: Barcode -> Int -> Bool
test b n = go ind []
 where
  go [] _ = True
  go ((i, c) : xs) s =
    maybe True (== c) (i `lookup` s)
      && go xs ((i, c) : s)
  ind = first (`mod` n) <$> b

solve :: Barcode -> Int
solve [] = 1
solve b = until (test b) (+ 1) n
 where
  n = length $ nub $ snd <$> b

main :: IO ()
main = input >>= print . solve . parse
