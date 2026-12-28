import Data.Char (toUpper)
import Auxiliar
{-
Función: hollerBack
Descripcion: Toma una cadena en minúnsculas y la devuelve en mayúsculas.
Uso: hollerBack haskell = HASKELL
-}
hollerBack :: String -> String
hollerBack [] = []
hollerBack (x:xs) = toUpper x : hollerBack xs

{-
Función: decimalBinario 
Descripción: Toma un entero en decimal y regresa una lista de enteros
en notación binaria.
Uso: decimalBinario 10 = [1,0,1,0] 
-}
decimalBinario :: Int -> [Int]
decimalBinario 0 = [0] 
decimalBinario n = bin (abs n ) 

{-
Función: replica 
Descripción: Toma un entero x, un entero n y devuelve una lista que consta de n apariciones de x.
Uso: replica 2 5 = [2,2,2,2,2]
-}
replica :: Int -> Int -> [Int]
replica x n
  | n <= 0    = []
  | otherwise = x : replica x (n - 1)

{-
Función: recuperaElemento 
Descripción: Toma una lista y devuelve el elemento del índice especificado en la lista.
Uso: [2 ,4 ,6] 1 = 4 
-}

recuperaElemento :: [n] -> Int -> n
recuperaElemento [] _ = error "el elemento no esta en el rango"
recuperaElemento (x:xs) i

    | i < 0 || i >= length (x:xs) = error "no esta en el rango"
    | i == 0                      = x
    | otherwise                   = recuperaElemento xs (i - 1)

{-
Función: rota
Descripción: Toma una lista y traslada el primer elemento de una lista xs al final. Se repite esta acción n veces usando la lista resultante en cada paso.
Uso:[1 ,2 ,3 ,4 ,5] 2 = [3 ,4 ,5 ,1 ,2]
-}
rota :: [a] -> Int -> [a]
rota [] _ = []
rota xs 0 = xs
rota (x:xs) n
    | n < 0     = error "Debes elegir un numero positivo"
    | otherwise = rota (xs ++ [x]) (n - 1)

{-
Función: extranio
Descripción: Dado un entero positivo regresa una lista de elementos del mismo tipo aplicando el siguiente algoritmo:
Uso: extranio 13 = [13 ,40 ,20 ,10 ,5 ,16 ,8 ,4 ,2 ,1]
-}

extranio :: Int -> [Int]
extranio n
    | n <= 0    = error "Solo se admiten los numero positivos"
    | n == 1    = [1]
    | even n    = n : extranio (n `div` 2)
    | otherwise = n : extranio (3 * n + 1)
