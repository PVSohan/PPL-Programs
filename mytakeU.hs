
mytake :: Int -> [a] -> [a]
mytake 0 _      = []      
mytake _ []     = []      
mytake n (x:xs) = x : mytake (n - 1) xs 


main :: IO ()
main = do
    putStrLn "Enter a list of numbers separated by spaces (e.g., 1 2 3 4):"
    input <- getLine
    putStrLn "Enter the number of elements to take:"
    n <- getLine
    let list = map read (words input) :: [Int]
    let num = read n :: Int
    putStrLn "Result of mytake:"
    print $ mytake num list

