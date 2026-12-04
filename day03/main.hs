{-# LANGUAGE OverloadedRecordDot #-}

type Map = [[Char]]
data Position = Position {x :: Int, y :: Int} deriving (Eq)
data Square = Square {x1 :: Int, x2 :: Int, y1 :: Int, y2 :: Int}

input :: IO Map
input = lines <$> readFile "./input.txt"

positions :: Map -> [Position]
positions inp =
  [ Position{x, y}
  | (x, ys) <- zip [0 ..] inp
  , (y, s) <- zip [0 ..] ys
  , s == '#'
  ]

squares :: [Position] -> [Square]
squares ps =
  [ Square{x1 = p1.x, x2 = p2.x, y1 = p1.y, y2 = p3.y}
  | p1 <- ps
  , p2 <- ps
  , p2.x > p1.x
  , p2.y == p1.y
  , p3 <- ps
  , p2.x - p1.x == p3.y - p1.y
  , p3.x == p1.x
  , p4 <- ps
  , p4.x == p2.x
  , p4.y == p3.y
  ]

solve :: Map -> Int
solve = length . squares . positions

main :: IO ()
main = input >>= print . solve
