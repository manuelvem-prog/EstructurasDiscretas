module Auxiliar where
bin :: Int -> [Int]
bin 0 = []
bin x = bin (x `div` 2) ++ [x `mod` 2]
