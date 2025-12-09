
allEven :: [Int] -> [Int]
allEven lst = [x | x <- lst, even x]

main :: IO ()
main = do
    putStrLn "Enter a list of integers separated by spaces (e.g., 1 2 3 4 5):"
    input <- getLine
    let lst = map read (words input) :: [Int]
    putStrLn "Even numbers using list comprehension:"
    print $ allEven lst
