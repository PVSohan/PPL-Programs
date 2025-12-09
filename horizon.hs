multiplicationTable :: [(Int, Int, Int)]
multiplicationTable = [(x, y, x * y) | x <- [1..12], y <- [1..12]]

main :: IO ()
main = do
    putStrLn "Childhood Multiplication Table (1 to 12):"
    putStrLn $ unwords [show (x, y, z) | (x, y, z) <- multiplicationTable]
