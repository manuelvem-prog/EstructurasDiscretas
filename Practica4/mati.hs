data Matrioshka = Mati | Cont Matrioshka deriving (Eq, Show)
{-
Función:mayorIgual
Uso:compara dos matrioscas y devuelve la matrioska que esta adentro
-}

mayorIgual :: Matrioshka -> Matrioshka -> Bool
mayorIgual Mati Mati = True
mayorIgual Mati (Cont _) = False
mayorIgual (Cont _) Mati = True
mayorIgual (Cont m1) (Cont m2) = mayorIgual m1 m2

{-
Función:aplana
Uso:convierte una matrioshka aniadaba en una lista plana de todas las matrioshkas que la componen, desde la más externa hasta la más interna 
-}
aplana :: Matrioshka -> [Matrioshka]
aplana Mati = [Mati]
aplana (Cont m) = Cont m : aplana m
