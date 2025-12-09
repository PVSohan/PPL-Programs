
divisors :: Int -> [Int]
divisors n = [x | x <- [1..n], n `mod` x == 0]

main :: IO ()
main = do
    let number = 28
    print $ divisors number
