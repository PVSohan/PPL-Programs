import Data.Char (digitToInt, isDigit)

digitval :: Char -> Maybe Int
digitval c
    | isDigit c = Just (digitToInt c)
    | otherwise = Nothing

main :: IO ()
main = do
    let char = '5'
    case digitval char of
        Just n  -> print n
        Nothing -> putStrLn "Not a digit character."
