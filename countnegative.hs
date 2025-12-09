
countNegatives :: [Int] -> Int
countNegatives xs = length [x | x <- xs, x < 0]

main :: IO ()
main = do
    let numbers = [5, -3, 0, -1, 4, -7, 2]
    print $ countNegatives numbers
