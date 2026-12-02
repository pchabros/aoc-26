import Control.Arrow ((&&&))
import Data.List (group, sort, sortOn)
import Data.Ord (Down (Down))

input :: IO [Int]
input = map read . lines <$> readFile "./input.txt"

count :: (Ord a) => [a] -> [(a, Int)]
count = map (head &&& length) . group . sort

solve :: [Int] -> Int
solve xs = product top3
 where
  top3 = fst <$> take 3 counts
  counts = sortOn (Down . snd) (count xs)

main :: IO ()
main = input >>= print . solve

