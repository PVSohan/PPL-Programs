expression :: [integer] 
expression = [x | x <- [1..100], x 'mod' 30 == 0]

main :: IO()
main = print expression