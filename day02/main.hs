{-# OPTIONS_GHC -Wno-x-partial #-}

import Data.List (sortOn)
import Data.Ord (Down (Down))
import Debug.Trace (traceShowId)

type Program = [Char]
type Waypoints = [(Int, Char)]

program :: IO Program
program = head . lines <$> readFile "./test-input.txt"

waypoints :: Waypoints
waypoints = tail $ zip [0 ..] (cycle "roygbv")

-- rearrange :: Waypoints -> Program -> Program
-- rearrange w = sortOn (Down . distance)
--  where
--   distance l = length $ takeWhile ((== l) . snd) w

rearrange :: Waypoints -> Program -> Program
rearrange w p = fst <$> sorted
 where
  distance l = length $ takeWhile ((/= l) . snd) w
  distances = zip p (distance <$> p)
  sorted = sortOn (Down . snd) (traceShowId distances)

step :: Char -> Waypoints -> Waypoints
step w = dropWhile ((/= w) . snd) . tail

travel :: Waypoints -> Program -> Waypoints
travel w [] = w
travel w p = travel w' p'
 where
  (x : xs) = rearrange w (traceShowId p)
  w' = step x w
  p' = xs

solve :: Waypoints -> Program -> Int
solve w = fst . head . travel w

main :: IO ()
main = program >>= print . solve waypoints
