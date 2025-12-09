squares :: [Integer]
squares = [x*x | x <- [1..10]]

main :: IO()
main = print squares  