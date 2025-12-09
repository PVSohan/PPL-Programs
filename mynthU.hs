
mynth :: Int -> [a] -> a
mynth 0 (x:_)  = x         
mynth _ []     = error "Index out of bounds" 
mynth n (_:xs) = mynth (n - 1) xs 

main :: IO ()
main = do
    putStrLn "Enter a list of numbers separated by spaces (e.g., 1 2 3 4):"
    input <- getLine
    putStrLn "Enter the index of the element to retrieve:"
    n <- getLine
    let list = map read (words input) :: [Int]
    let num = read n :: Int
    putStrLn "Result of mynth:"
    print $ mynth num list
