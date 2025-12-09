gcd' :: Int -> Int -> Int
gcd' a 0 = a
gcd' a b = gcd' b (a `mod` b)

main :: IO ()
main = do
    putStrLn "Enter the first positive integer:"
    input1 <- getLine
    putStrLn "Enter the second positive integer:"
    input2 <- getLine
    let num1 = read input1 :: Int
        num2 = read input2 :: Int
    putStrLn $ "The GCD of " ++ show num1 ++ " and " ++ show num2 ++ " is " ++ show (gcd' num1 num2) ++ "."
