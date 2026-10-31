import Auxiliar hiding (a_entero)
{-
Función:a_entero
Uso:La función  que lleve un dato Natural a su valor entero.
-}
a_entero :: Nat -> Int
a_entero Cero = 0 
a_entero  (Suc n) = 1 + a_entero n

{-
Función: multiEnt
Uso: Toma dos enteros y regresa el producto de ellos 
-}

multiEnt :: Entero -> Entero -> Entero
multiEnt Zero _ = Zero
multiEnt _ Zero = Zero

multiEnt (Succ x) y = sumaEnt y (multiEnt x y)

multiEnt (Neg x) y = Neg (multiEnt (Succ x) y)

sumaEnt :: Entero -> Entero -> Entero
sumaEnt Zero y = y
sumaEnt (Succ x) y = Succ (sumaEnt x y)
sumaEnt (Neg x) y  = Neg (sumaEnt x y)

