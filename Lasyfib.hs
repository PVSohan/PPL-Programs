
fib :: [Integer]
fib = 1 : 1 : zipWith (+) fib (tail fib)

main :: IO ()
main = do
    putStrLn "Enter the number of Fibonacci terms to display:"
    n <- getLine
    let num = read n :: Int
    print $ take num fib

