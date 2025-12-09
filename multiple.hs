main :: IO ()
main = print [(x, y) | x <- [1..20], y <- [1..20], x + y == 20]
