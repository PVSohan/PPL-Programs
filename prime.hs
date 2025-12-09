isPrime :: Int -> Bool
isPrime n
    | n <= 1    = False
    | otherwise = null [ x | x <- [2..isqrt n], n `mod` x == 0 ]
  where
    isqrt = floor . sqrt . fromIntegral

main :: IO ()
main = do
    putStrLn "Enter an integer to check if it's prime:"
    input <- getLine
    let number = read input :: Int
    if isPrime number
        then putStrLn $ show number ++ " is a prime number."
        else putStrLn $ show number ++ " is not a prime number."
