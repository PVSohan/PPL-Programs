 name1 = do
 putStrLn "Name?"
 name <- getLine
 if name == "Simon" || name == "John" || name == "Phil"
 then putStrLn "Haskell is a great programming language."
 else if name == "Koen" 
then putStrLn "Debugging Haskell is fun."
 else putStrLn "I don't know you."