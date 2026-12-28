import Auxiliar
data Recorrido = InOrden | PreOrden | PostOrden 
{-
Función: nVacios
Descripción: Devulve el total de nodos vacíos en el arbol
Uso: nVacios ((AB4(Vacio)(AB3Vacio Vacio))) = 3
-}
nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB _ t1 t2) = nVacios t1 + nVacios t2

{-
Función: refleja
Descripción: Hace que todos los subárboles izquierdos se vuelvan subárboles
derechos y viceversa.
Uso: refleja ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) = AB 4 ( AB 3 ( AB 5 Vacio Vacio ) Vacio ) Vacio
-}

refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio
refleja (AB x t1 t2) = AB x (refleja t2) (refleja t1)

{-
Función: minimo
Descripcion: Devuelve el elemento máximo o mínimo de un árbol; elige solo
una de las dos funciones.
Uso:minimo (AB 9.0 (AB 4.0 Vacio (AB 5.0 Vacio (AB 6.1 Vacio Vacio)))Vacio)= 4.0
-}

minimo :: Ord a => Arbol a -> a
minimo Vacio = error "no hay elementos"
minimo (AB x Vacio Vacio) = x
minimo (AB x t1 Vacio) = min x (minimo t1)
minimo (AB x Vacio t2) = min x (minimo t2)  
minimo (AB x t1 t2) = min x (min (minimo t1) (minimo t2))

{-
Función: recorrido
Descripción: Devuelve una lista con los elementos de un árbol de acuerdo con algunos de los tres recorridos. 
Uso: recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) InOrden = [4 ,3 ,5]
-}

recorrido :: Arbol a -> Recorrido -> [a]
recorrido Vacio _ = []
recorrido (AB x t1 t2) InOrden = recorrido t1 InOrden ++ [x] ++ recorrido t2 InOrden 
recorrido (AB x t1 t2) PostOrden = recorrido t1 PostOrden ++ recorrido t2 PostOrden ++ [x]
recorrido (AB x t1 t2) PreOrden = [x] ++ recorrido t1 PreOrden ++ recorrido t2 PreOrden

{-
Función: esBalanceado
Descripción: Verifica si un árbol está balanceado; si lo está regresa True,
de lo contrario False.
Uso: esBalanceado ( AB 1 ( AB 2 Vacio Vacio ) ( AB 3 Vacio Vacio ) ) = True
-}
igualcantnodos :: Arbol a -> Int
igualcantnodos Vacio = 0
igualcantnodos (AB _ t1 t2) = 1 + igualcantnodos t1 + igualcantnodos t2

esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB _ t1 t2) = igualcantnodos t1 == igualcantnodos t2 && esBalanceado t1 && esBalanceado t2
 
{-
Finción: listaArbol
Descripción:Recibe una lista de elementos cualesquiera y regresa un árbol
binario de búsqueda, no necesariamente balanceado.
Uso: listaArbol [5 ,3 ,7 ,1 ,9] = AB 5 ( AB 3 ( AB 1 Vacio Vacio ) Vacio ) ( AB 7 Vacio ( AB 9 Vacio
Vacio ) )
-}
listaArbol :: Ord a => [a] -> Arbol a
listaArbol xs = auxiliar Vacio xs
  where
    auxiliar arbol [] = arbol
    auxiliar arbol (x:xs) = auxiliar (insertar x arbol) xs

