 name2 = do
 putStrLn "Name?"
 name <- getLine
 putStrLn (message name)
 where greatLanguage = "Haskell is a great programming language."
 message "Simon" = greatLanguage
 message "John" = greatLanguage
 message "Phil" = greatLanguage
 message "Koen" = "Debugging haskell is fun."
 message _ = "I don't know you."