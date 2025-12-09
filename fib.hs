
fib :: Integer -> Integer
fib 0 = 0
fib 1 = 1
fib n = fib (n - 1) + fib (n - 2)

main :: IO ()
main = do
    putStrLn "Enter a number to calculate the Fibonacci value (using recursion):"
    input <- getLine
    let n = read input :: Integer
    print $ fib n

