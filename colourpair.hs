
pairColors :: [String] -> [(String, String)]
pairColors colors = [(colors !! i, colors !! j) | i <- [0..n-1], j <- [i+1..n-1]]
    where n = length colors

main :: IO ()
main = do
    let colors = ["black", "white", "blue", "yellow", "red"]
    let colorPairs = pairColors colors
    putStrLn "All possible unique combinations of two colors:"
    mapM_ print colorPairs

