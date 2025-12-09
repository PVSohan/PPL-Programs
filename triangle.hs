
triangleArea :: IO ()
triangleArea = do
    putStrLn "The base?"
    b <- getLine
    putStrLn "The height?"
    h <- getLine
    let base = read b :: Double  -- Explicit type annotation
        height = read h :: Double
        area = 0.5 * base * height
    putStrLn ("The area of the triangle is " ++ show area)

main :: IO ()
main = triangleArea  -- Ensures execution when run as a script
