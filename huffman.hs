import Data.List (sortOn, insertBy)
import Data.Ord (comparing)
import qualified Data.Map as Map

data HuffmanTree = Leaf Char Int | Node Int HuffmanTree HuffmanTree

frequencyList :: [(Char, Int)]
frequencyList = [('a', 45), ('b', 13), ('c', 12), ('d', 16), ('e', 9), ('f', 5)]

buildTree :: [(Char, Int)] -> HuffmanTree
buildTree = build . map (uncurry Leaf) . sortOn snd
  where
    build [t] = t
    build (t1:t2:ts) = build $ insertBy (comparing weight) (Node (weight t1 + weight t2) t1 t2) ts
    weight (Leaf _ w) = w
    weight (Node w _ _) = w

generateCodes :: HuffmanTree -> Map.Map Char String
generateCodes = go ""
  where
    go prefix (Leaf c _) = Map.singleton c prefix
    go prefix (Node _ left right) =
        Map.map ('0':) (go (prefix ++ "0") left) `Map.union`
        Map.map ('1':) (go (prefix ++ "1") right)

main :: IO ()
main = do
    let tree = buildTree frequencyList
        codes = generateCodes tree
    putStrLn "Huffman Codes:"
    mapM_ (\(c, code) -> putStrLn $ c : ": " ++ code) (Map.toList codes)
