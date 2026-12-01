module Auxiliar where
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)
{-
Función que inserta un elemento manteniendo el orden de un Árbol Binario de Búsqueda
-}
insertar :: Ord a => a -> Arbol a -> Arbol a
insertar x Vacio = AB x Vacio Vacio
insertar x (AB r izq der)
  | x <= r    = AB r (insertar x izq) der
  | otherwise = AB r izq (insertar x der)


