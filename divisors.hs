divisors :: Int -> [Int]
divisors p = [f | f <- [1..p], p `mod` f == 0]