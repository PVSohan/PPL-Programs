import Data.List (elemIndex)
import Data.Maybe (fromJust)

dateToString :: (Int, Int, Int) -> String
dateToString (day, month, year) = 
    let months = ["January", "February", "March", "April", "May", "June", 
                  "July", "August", "September", "October", "November", "December"]
        suffix d
            | d `elem` [11, 12, 13] = "th"
            | d `mod` 10 == 1       = "st"
            | d `mod` 10 == 2       = "nd"
            | d `mod` 10 == 3       = "rd"
            | otherwise             = "th"
        monthName = months !! (month - 1)
    in monthName ++ " " ++ show day ++ suffix day ++ ", " ++ show year

main :: IO ()
main = do
    let date = (15, 4, 1994)
    putStrLn $ dateToString date
