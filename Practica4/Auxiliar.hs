module Auxiliar where

data Entero = Zero | Succ Entero | Neg Entero deriving (Show, Eq)
data Nat = Cero | Suc Nat deriving  (Show)

a_entero :: Nat -> Int
a_entero Cero = 0
a_entero (Suc n) = 1 + a_entero n

