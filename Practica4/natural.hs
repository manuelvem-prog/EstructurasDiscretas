import Auxiliar
{-
Función:a_natural 
Uso:La toma un numero entero y lo lleva a su estructura de datos Natural 
-}
a_natural :: Int -> Nat
a_natural 0 = Cero
a_natural x = Suc(a_natural(x - 1))

{-
Función: PotenciaNat
Uso:
-}
potenciaNat :: Int -> Nat -> Int
potenciaNat m Cero = 1 
potenciaNat m (Suc n) = m * potenciaNat m n

{-
Fucnión: factNat
Uso:Devuelve el factorial de un natural dado.
-}
facNat :: Nat -> Nat
facNat Cero = Suc Cero
facNat (Suc n) = a_natural (a_entero (Suc n) * a_entero (facNat n))

