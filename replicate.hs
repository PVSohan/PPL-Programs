replicate2 :: Int -> a -> [a]
replicate2 0 _ = []            -- Base case: If n is 0, return an empty list
replicate2 n x 
    | n > 0     = x : replicate2 (n - 1) x  -- Recursive case
    | otherwise = []  -- Handle negative numbers gracefully
