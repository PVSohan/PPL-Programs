
reverseList :: [a] -> [a]
reverseList [] = []                  
reverseList (x:xs) = reverseList xs ++ [x] 

main :: IO ()
main = do
    putStrLn "Enter a list of numbers separated by spaces (e.g., 1 2 3 4):"
    input <- getLine
    let list = map read (words input) :: [Int]
    putStrLn "Reversed list:"
    print $ reverseList list
