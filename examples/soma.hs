soma :: [Int] -> Int
soma []     = 0
soma (x:xs) = x + soma xs

main :: IO ()
main = print (soma [2,3,5])
