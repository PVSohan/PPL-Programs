
mydrop :: Int -> [a] -> [a]
mydrop 0 lst     = lst     
mydrop _ []      = []      
mydrop n (_:xs)  = mydrop (n - 1) xs 

main :: IO ()
main = do
    putStrLn "Enter a list of numbers separated by spaces (e.g., 1 2 3 4):"
    input <- getLine
    putStrLn "Enter the number of elements to drop:"
    n <- getLine
    let list = map read (words input) :: [Int]
    let num = read n :: Int
    putStrLn "Result of mydrop:"
    print $ mydrop num list
