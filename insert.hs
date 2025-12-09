import Data.List (intercalate)

insertAt :: a -> Int -> [a] -> [a]
insertAt elem pos xs
    | pos <= 0  = elem : xs  -- Insert at the beginning if pos is negative or zero
    | otherwise = let (ys, zs) = splitAt pos xs in ys ++ [elem] ++ zs

main :: IO ()
main = do
    putStrLn "Enter a space-separated list of integers (e.g., 1 2 3):"
    inputList <- getLine
    putStrLn "Enter the element to insert:"
    inputElem <- getLine
    putStrLn "Enter the position to insert the element at (0-based index):"
    inputPos <- getLine
    
    -- Convert input strings to appropriate types
    let list = map read (words inputList) :: [Int]
        elem = read inputElem :: Int
        pos  = read inputPos :: Int
    
    putStrLn $ "The new list is: " ++ unwords (map show (insertAt elem pos list))
