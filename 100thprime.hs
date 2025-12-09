
isPrime :: Int -> Bool
isPrime n
    | n < 2     = False
    | otherwise = null [x | x <- [2..isqrt n], n `mod` x == 0]
  where
    isqrt = floor . sqrt . fromIntegral

primes :: [Int]
primes = [x | x <- [2..], isPrime x]

nthPrime :: Int -> Int
nthPrime n = primes !! n

main :: IO ()
main = print $ nthPrime 99
