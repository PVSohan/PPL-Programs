quicksort :: (Ord a) => [a] -> [a]
quicksort[] = []
quicksort(x:xs) = quicksort[y | y <- xs, y<=x] ++ [x] ++ quicksort[y | y <- xs, y > x]

main :: IO()
main = print(quicksort[3,1,4,1,5,9,2,6,5,3,5])