import Control.Arrow (Arrow (first))
import Data.List (nub)

type Barcode = [(Int, Char)]

input :: IO [String]
input = lines <$> readFile "./input.txt"

parse :: [String] -> [Barcode]
parse = map $ filter ((/= '?') . snd) . zip [1 ..]

unique :: (Eq a) => [a] -> Bool
unique xs = length (nub xs) == length xs

test :: Barcode -> Int -> Bool
test b n = unique ind
 where
  ind = fst <$> nub (first (`mod` n) <$> b)

minimum' :: Barcode -> Int
minimum' [] = 1
minimum' b = go n
 where
  go n'
    | test b n' = n'
    | otherwise = go (n' + 1)
  n = length $ nub $ snd <$> b

solve :: [Barcode] -> Int
solve = sum . map minimum'

main :: IO ()
main = input >>= print . solve . parse
